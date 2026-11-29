open Types
open Service_metadata

module ActivateGateway = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : activate_gateway_input) -> [])
      ~input_serializer:(fun (request : activate_gateway_input) ->
        Json_serializers.activate_gateway_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.ActivateGateway" ~service
      ~output_deserializer:Json_deserializers.activate_gateway_output_of_yojson ~error_deserializer

  let request context (request : activate_gateway_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : activate_gateway_input) =
    Smaws_Lib.Direct.call context operation request
end

module AddCache = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : add_cache_input) -> [])
      ~input_serializer:(fun (request : add_cache_input) ->
        Json_serializers.add_cache_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.AddCache" ~service
      ~output_deserializer:Json_deserializers.add_cache_output_of_yojson ~error_deserializer

  let request context (request : add_cache_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : add_cache_input) =
    Smaws_Lib.Direct.call context operation request
end

module AddTagsToResource = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : add_tags_to_resource_input) -> [])
      ~input_serializer:(fun (request : add_tags_to_resource_input) ->
        Json_serializers.add_tags_to_resource_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.AddTagsToResource" ~service
      ~output_deserializer:Json_deserializers.add_tags_to_resource_output_of_yojson
      ~error_deserializer

  let request context (request : add_tags_to_resource_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : add_tags_to_resource_input) =
    Smaws_Lib.Direct.call context operation request
end

module AddUploadBuffer = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : add_upload_buffer_input) -> [])
      ~input_serializer:(fun (request : add_upload_buffer_input) ->
        Json_serializers.add_upload_buffer_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.AddUploadBuffer" ~service
      ~output_deserializer:Json_deserializers.add_upload_buffer_output_of_yojson ~error_deserializer

  let request context (request : add_upload_buffer_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : add_upload_buffer_input) =
    Smaws_Lib.Direct.call context operation request
end

module AddWorkingStorage = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : add_working_storage_input) -> [])
      ~input_serializer:(fun (request : add_working_storage_input) ->
        Json_serializers.add_working_storage_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.AddWorkingStorage" ~service
      ~output_deserializer:Json_deserializers.add_working_storage_output_of_yojson
      ~error_deserializer

  let request context (request : add_working_storage_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : add_working_storage_input) =
    Smaws_Lib.Direct.call context operation request
end

module AssignTapePool = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : assign_tape_pool_input) -> [])
      ~input_serializer:(fun (request : assign_tape_pool_input) ->
        Json_serializers.assign_tape_pool_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.AssignTapePool" ~service
      ~output_deserializer:Json_deserializers.assign_tape_pool_output_of_yojson ~error_deserializer

  let request context (request : assign_tape_pool_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : assign_tape_pool_input) =
    Smaws_Lib.Direct.call context operation request
end

module AssociateFileSystem = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : associate_file_system_input) -> [])
      ~input_serializer:(fun (request : associate_file_system_input) ->
        Json_serializers.associate_file_system_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.AssociateFileSystem" ~service
      ~output_deserializer:Json_deserializers.associate_file_system_output_of_yojson
      ~error_deserializer

  let request context (request : associate_file_system_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : associate_file_system_input) =
    Smaws_Lib.Direct.call context operation request
end

module AttachVolume = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : attach_volume_input) -> [])
      ~input_serializer:(fun (request : attach_volume_input) ->
        Json_serializers.attach_volume_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.AttachVolume" ~service
      ~output_deserializer:Json_deserializers.attach_volume_output_of_yojson ~error_deserializer

  let request context (request : attach_volume_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : attach_volume_input) =
    Smaws_Lib.Direct.call context operation request
end

module CancelArchival = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : cancel_archival_input) -> [])
      ~input_serializer:(fun (request : cancel_archival_input) ->
        Json_serializers.cancel_archival_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.CancelArchival" ~service
      ~output_deserializer:Json_deserializers.cancel_archival_output_of_yojson ~error_deserializer

  let request context (request : cancel_archival_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : cancel_archival_input) =
    Smaws_Lib.Direct.call context operation request
end

module CancelCacheReport = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : cancel_cache_report_input) -> [])
      ~input_serializer:(fun (request : cancel_cache_report_input) ->
        Json_serializers.cancel_cache_report_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.CancelCacheReport" ~service
      ~output_deserializer:Json_deserializers.cancel_cache_report_output_of_yojson
      ~error_deserializer

  let request context (request : cancel_cache_report_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : cancel_cache_report_input) =
    Smaws_Lib.Direct.call context operation request
end

module CancelRetrieval = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : cancel_retrieval_input) -> [])
      ~input_serializer:(fun (request : cancel_retrieval_input) ->
        Json_serializers.cancel_retrieval_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.CancelRetrieval" ~service
      ~output_deserializer:Json_deserializers.cancel_retrieval_output_of_yojson ~error_deserializer

  let request context (request : cancel_retrieval_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : cancel_retrieval_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateCachediSCSIVolume = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_cachedi_scsi_volume_input) -> [])
      ~input_serializer:(fun (request : create_cachedi_scsi_volume_input) ->
        Json_serializers.create_cachedi_scsi_volume_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.CreateCachediSCSIVolume" ~service
      ~output_deserializer:Json_deserializers.create_cachedi_scsi_volume_output_of_yojson
      ~error_deserializer

  let request context (request : create_cachedi_scsi_volume_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_cachedi_scsi_volume_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateNFSFileShare = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_nfs_file_share_input) -> [])
      ~input_serializer:(fun (request : create_nfs_file_share_input) ->
        Json_serializers.create_nfs_file_share_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.CreateNFSFileShare" ~service
      ~output_deserializer:Json_deserializers.create_nfs_file_share_output_of_yojson
      ~error_deserializer

  let request context (request : create_nfs_file_share_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_nfs_file_share_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateSMBFileShare = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_smb_file_share_input) -> [])
      ~input_serializer:(fun (request : create_smb_file_share_input) ->
        Json_serializers.create_smb_file_share_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.CreateSMBFileShare" ~service
      ~output_deserializer:Json_deserializers.create_smb_file_share_output_of_yojson
      ~error_deserializer

  let request context (request : create_smb_file_share_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_smb_file_share_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateSnapshot = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | `ServiceUnavailableError _ -> "com.amazonaws.storagegateway#ServiceUnavailableError"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _, "ServiceUnavailableError" ->
          `ServiceUnavailableError
            (Json_deserializers.service_unavailable_error_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_snapshot_input) -> [])
      ~input_serializer:(fun (request : create_snapshot_input) ->
        Json_serializers.create_snapshot_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.CreateSnapshot" ~service
      ~output_deserializer:Json_deserializers.create_snapshot_output_of_yojson ~error_deserializer

  let request context (request : create_snapshot_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_snapshot_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateSnapshotFromVolumeRecoveryPoint = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | `ServiceUnavailableError _ -> "com.amazonaws.storagegateway#ServiceUnavailableError"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _, "ServiceUnavailableError" ->
          `ServiceUnavailableError
            (Json_deserializers.service_unavailable_error_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_snapshot_from_volume_recovery_point_input) -> [])
      ~input_serializer:(fun (request : create_snapshot_from_volume_recovery_point_input) ->
        Json_serializers.create_snapshot_from_volume_recovery_point_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.CreateSnapshotFromVolumeRecoveryPoint" ~service
      ~output_deserializer:
        Json_deserializers.create_snapshot_from_volume_recovery_point_output_of_yojson
      ~error_deserializer

  let request context (request : create_snapshot_from_volume_recovery_point_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_snapshot_from_volume_recovery_point_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateStorediSCSIVolume = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_storedi_scsi_volume_input) -> [])
      ~input_serializer:(fun (request : create_storedi_scsi_volume_input) ->
        Json_serializers.create_storedi_scsi_volume_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.CreateStorediSCSIVolume" ~service
      ~output_deserializer:Json_deserializers.create_storedi_scsi_volume_output_of_yojson
      ~error_deserializer

  let request context (request : create_storedi_scsi_volume_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_storedi_scsi_volume_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateTapePool = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_tape_pool_input) -> [])
      ~input_serializer:(fun (request : create_tape_pool_input) ->
        Json_serializers.create_tape_pool_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.CreateTapePool" ~service
      ~output_deserializer:Json_deserializers.create_tape_pool_output_of_yojson ~error_deserializer

  let request context (request : create_tape_pool_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_tape_pool_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateTapes = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_tapes_input) -> [])
      ~input_serializer:(fun (request : create_tapes_input) ->
        Json_serializers.create_tapes_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.CreateTapes" ~service
      ~output_deserializer:Json_deserializers.create_tapes_output_of_yojson ~error_deserializer

  let request context (request : create_tapes_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_tapes_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateTapeWithBarcode = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_tape_with_barcode_input) -> [])
      ~input_serializer:(fun (request : create_tape_with_barcode_input) ->
        Json_serializers.create_tape_with_barcode_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.CreateTapeWithBarcode" ~service
      ~output_deserializer:Json_deserializers.create_tape_with_barcode_output_of_yojson
      ~error_deserializer

  let request context (request : create_tape_with_barcode_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_tape_with_barcode_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteAutomaticTapeCreationPolicy = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_automatic_tape_creation_policy_input) -> [])
      ~input_serializer:(fun (request : delete_automatic_tape_creation_policy_input) ->
        Json_serializers.delete_automatic_tape_creation_policy_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.DeleteAutomaticTapeCreationPolicy" ~service
      ~output_deserializer:Json_deserializers.delete_automatic_tape_creation_policy_output_of_yojson
      ~error_deserializer

  let request context (request : delete_automatic_tape_creation_policy_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_automatic_tape_creation_policy_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteBandwidthRateLimit = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_bandwidth_rate_limit_input) -> [])
      ~input_serializer:(fun (request : delete_bandwidth_rate_limit_input) ->
        Json_serializers.delete_bandwidth_rate_limit_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.DeleteBandwidthRateLimit" ~service
      ~output_deserializer:Json_deserializers.delete_bandwidth_rate_limit_output_of_yojson
      ~error_deserializer

  let request context (request : delete_bandwidth_rate_limit_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_bandwidth_rate_limit_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteCacheReport = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_cache_report_input) -> [])
      ~input_serializer:(fun (request : delete_cache_report_input) ->
        Json_serializers.delete_cache_report_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.DeleteCacheReport" ~service
      ~output_deserializer:Json_deserializers.delete_cache_report_output_of_yojson
      ~error_deserializer

  let request context (request : delete_cache_report_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_cache_report_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteChapCredentials = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_chap_credentials_input) -> [])
      ~input_serializer:(fun (request : delete_chap_credentials_input) ->
        Json_serializers.delete_chap_credentials_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.DeleteChapCredentials" ~service
      ~output_deserializer:Json_deserializers.delete_chap_credentials_output_of_yojson
      ~error_deserializer

  let request context (request : delete_chap_credentials_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_chap_credentials_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteFileShare = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_file_share_input) -> [])
      ~input_serializer:(fun (request : delete_file_share_input) ->
        Json_serializers.delete_file_share_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.DeleteFileShare" ~service
      ~output_deserializer:Json_deserializers.delete_file_share_output_of_yojson ~error_deserializer

  let request context (request : delete_file_share_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_file_share_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteGateway = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_gateway_input) -> [])
      ~input_serializer:(fun (request : delete_gateway_input) ->
        Json_serializers.delete_gateway_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.DeleteGateway" ~service
      ~output_deserializer:Json_deserializers.delete_gateway_output_of_yojson ~error_deserializer

  let request context (request : delete_gateway_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_gateway_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteSnapshotSchedule = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_snapshot_schedule_input) -> [])
      ~input_serializer:(fun (request : delete_snapshot_schedule_input) ->
        Json_serializers.delete_snapshot_schedule_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.DeleteSnapshotSchedule" ~service
      ~output_deserializer:Json_deserializers.delete_snapshot_schedule_output_of_yojson
      ~error_deserializer

  let request context (request : delete_snapshot_schedule_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_snapshot_schedule_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteTape = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_tape_input) -> [])
      ~input_serializer:(fun (request : delete_tape_input) ->
        Json_serializers.delete_tape_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.DeleteTape" ~service
      ~output_deserializer:Json_deserializers.delete_tape_output_of_yojson ~error_deserializer

  let request context (request : delete_tape_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_tape_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteTapeArchive = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_tape_archive_input) -> [])
      ~input_serializer:(fun (request : delete_tape_archive_input) ->
        Json_serializers.delete_tape_archive_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.DeleteTapeArchive" ~service
      ~output_deserializer:Json_deserializers.delete_tape_archive_output_of_yojson
      ~error_deserializer

  let request context (request : delete_tape_archive_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_tape_archive_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteTapePool = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_tape_pool_input) -> [])
      ~input_serializer:(fun (request : delete_tape_pool_input) ->
        Json_serializers.delete_tape_pool_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.DeleteTapePool" ~service
      ~output_deserializer:Json_deserializers.delete_tape_pool_output_of_yojson ~error_deserializer

  let request context (request : delete_tape_pool_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_tape_pool_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteVolume = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_volume_input) -> [])
      ~input_serializer:(fun (request : delete_volume_input) ->
        Json_serializers.delete_volume_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.DeleteVolume" ~service
      ~output_deserializer:Json_deserializers.delete_volume_output_of_yojson ~error_deserializer

  let request context (request : delete_volume_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_volume_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeAvailabilityMonitorTest = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_availability_monitor_test_input) -> [])
      ~input_serializer:(fun (request : describe_availability_monitor_test_input) ->
        Json_serializers.describe_availability_monitor_test_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.DescribeAvailabilityMonitorTest" ~service
      ~output_deserializer:Json_deserializers.describe_availability_monitor_test_output_of_yojson
      ~error_deserializer

  let request context (request : describe_availability_monitor_test_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_availability_monitor_test_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeBandwidthRateLimit = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_bandwidth_rate_limit_input) -> [])
      ~input_serializer:(fun (request : describe_bandwidth_rate_limit_input) ->
        Json_serializers.describe_bandwidth_rate_limit_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.DescribeBandwidthRateLimit" ~service
      ~output_deserializer:Json_deserializers.describe_bandwidth_rate_limit_output_of_yojson
      ~error_deserializer

  let request context (request : describe_bandwidth_rate_limit_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_bandwidth_rate_limit_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeBandwidthRateLimitSchedule = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_bandwidth_rate_limit_schedule_input) -> [])
      ~input_serializer:(fun (request : describe_bandwidth_rate_limit_schedule_input) ->
        Json_serializers.describe_bandwidth_rate_limit_schedule_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.DescribeBandwidthRateLimitSchedule" ~service
      ~output_deserializer:
        Json_deserializers.describe_bandwidth_rate_limit_schedule_output_of_yojson
      ~error_deserializer

  let request context (request : describe_bandwidth_rate_limit_schedule_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_bandwidth_rate_limit_schedule_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeCache = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_cache_input) -> [])
      ~input_serializer:(fun (request : describe_cache_input) ->
        Json_serializers.describe_cache_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.DescribeCache" ~service
      ~output_deserializer:Json_deserializers.describe_cache_output_of_yojson ~error_deserializer

  let request context (request : describe_cache_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_cache_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeCachediSCSIVolumes = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_cachedi_scsi_volumes_input) -> [])
      ~input_serializer:(fun (request : describe_cachedi_scsi_volumes_input) ->
        Json_serializers.describe_cachedi_scsi_volumes_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.DescribeCachediSCSIVolumes" ~service
      ~output_deserializer:Json_deserializers.describe_cachedi_scsi_volumes_output_of_yojson
      ~error_deserializer

  let request context (request : describe_cachedi_scsi_volumes_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_cachedi_scsi_volumes_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeCacheReport = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_cache_report_input) -> [])
      ~input_serializer:(fun (request : describe_cache_report_input) ->
        Json_serializers.describe_cache_report_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.DescribeCacheReport" ~service
      ~output_deserializer:Json_deserializers.describe_cache_report_output_of_yojson
      ~error_deserializer

  let request context (request : describe_cache_report_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_cache_report_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeChapCredentials = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_chap_credentials_input) -> [])
      ~input_serializer:(fun (request : describe_chap_credentials_input) ->
        Json_serializers.describe_chap_credentials_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.DescribeChapCredentials" ~service
      ~output_deserializer:Json_deserializers.describe_chap_credentials_output_of_yojson
      ~error_deserializer

  let request context (request : describe_chap_credentials_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_chap_credentials_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeFileSystemAssociations = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_file_system_associations_input) -> [])
      ~input_serializer:(fun (request : describe_file_system_associations_input) ->
        Json_serializers.describe_file_system_associations_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.DescribeFileSystemAssociations" ~service
      ~output_deserializer:Json_deserializers.describe_file_system_associations_output_of_yojson
      ~error_deserializer

  let request context (request : describe_file_system_associations_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_file_system_associations_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeGatewayInformation = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_gateway_information_input) -> [])
      ~input_serializer:(fun (request : describe_gateway_information_input) ->
        Json_serializers.describe_gateway_information_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.DescribeGatewayInformation" ~service
      ~output_deserializer:Json_deserializers.describe_gateway_information_output_of_yojson
      ~error_deserializer

  let request context (request : describe_gateway_information_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_gateway_information_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeMaintenanceStartTime = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_maintenance_start_time_input) -> [])
      ~input_serializer:(fun (request : describe_maintenance_start_time_input) ->
        Json_serializers.describe_maintenance_start_time_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.DescribeMaintenanceStartTime" ~service
      ~output_deserializer:Json_deserializers.describe_maintenance_start_time_output_of_yojson
      ~error_deserializer

  let request context (request : describe_maintenance_start_time_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_maintenance_start_time_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeNFSFileShares = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_nfs_file_shares_input) -> [])
      ~input_serializer:(fun (request : describe_nfs_file_shares_input) ->
        Json_serializers.describe_nfs_file_shares_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.DescribeNFSFileShares" ~service
      ~output_deserializer:Json_deserializers.describe_nfs_file_shares_output_of_yojson
      ~error_deserializer

  let request context (request : describe_nfs_file_shares_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_nfs_file_shares_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeSMBFileShares = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_smb_file_shares_input) -> [])
      ~input_serializer:(fun (request : describe_smb_file_shares_input) ->
        Json_serializers.describe_smb_file_shares_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.DescribeSMBFileShares" ~service
      ~output_deserializer:Json_deserializers.describe_smb_file_shares_output_of_yojson
      ~error_deserializer

  let request context (request : describe_smb_file_shares_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_smb_file_shares_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeSMBSettings = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_smb_settings_input) -> [])
      ~input_serializer:(fun (request : describe_smb_settings_input) ->
        Json_serializers.describe_smb_settings_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.DescribeSMBSettings" ~service
      ~output_deserializer:Json_deserializers.describe_smb_settings_output_of_yojson
      ~error_deserializer

  let request context (request : describe_smb_settings_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_smb_settings_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeSnapshotSchedule = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_snapshot_schedule_input) -> [])
      ~input_serializer:(fun (request : describe_snapshot_schedule_input) ->
        Json_serializers.describe_snapshot_schedule_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.DescribeSnapshotSchedule" ~service
      ~output_deserializer:Json_deserializers.describe_snapshot_schedule_output_of_yojson
      ~error_deserializer

  let request context (request : describe_snapshot_schedule_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_snapshot_schedule_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeStorediSCSIVolumes = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_storedi_scsi_volumes_input) -> [])
      ~input_serializer:(fun (request : describe_storedi_scsi_volumes_input) ->
        Json_serializers.describe_storedi_scsi_volumes_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.DescribeStorediSCSIVolumes" ~service
      ~output_deserializer:Json_deserializers.describe_storedi_scsi_volumes_output_of_yojson
      ~error_deserializer

  let request context (request : describe_storedi_scsi_volumes_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_storedi_scsi_volumes_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeTapeArchives = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_tape_archives_input) -> [])
      ~input_serializer:(fun (request : describe_tape_archives_input) ->
        Json_serializers.describe_tape_archives_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.DescribeTapeArchives" ~service
      ~output_deserializer:Json_deserializers.describe_tape_archives_output_of_yojson
      ~error_deserializer

  let request context (request : describe_tape_archives_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_tape_archives_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_tape_archives_input) (output : describe_tape_archives_output) ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_tape_archives_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_tape_archives_output) =
    match output.tape_archives with Some items -> items | None -> []
end

module DescribeTapeRecoveryPoints = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_tape_recovery_points_input) -> [])
      ~input_serializer:(fun (request : describe_tape_recovery_points_input) ->
        Json_serializers.describe_tape_recovery_points_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.DescribeTapeRecoveryPoints" ~service
      ~output_deserializer:Json_deserializers.describe_tape_recovery_points_output_of_yojson
      ~error_deserializer

  let request context (request : describe_tape_recovery_points_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_tape_recovery_points_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_tape_recovery_points_input)
          (output : describe_tape_recovery_points_output)
        ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_tape_recovery_points_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_tape_recovery_points_output) =
    match output.tape_recovery_point_infos with Some items -> items | None -> []
end

module DescribeTapes = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_tapes_input) -> [])
      ~input_serializer:(fun (request : describe_tapes_input) ->
        Json_serializers.describe_tapes_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.DescribeTapes" ~service
      ~output_deserializer:Json_deserializers.describe_tapes_output_of_yojson ~error_deserializer

  let request context (request : describe_tapes_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_tapes_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_tapes_input) (output : describe_tapes_output) ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_tapes_input) = Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_tapes_output) =
    match output.tapes with Some items -> items | None -> []
end

module DescribeUploadBuffer = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_upload_buffer_input) -> [])
      ~input_serializer:(fun (request : describe_upload_buffer_input) ->
        Json_serializers.describe_upload_buffer_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.DescribeUploadBuffer" ~service
      ~output_deserializer:Json_deserializers.describe_upload_buffer_output_of_yojson
      ~error_deserializer

  let request context (request : describe_upload_buffer_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_upload_buffer_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeVTLDevices = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_vtl_devices_input) -> [])
      ~input_serializer:(fun (request : describe_vtl_devices_input) ->
        Json_serializers.describe_vtl_devices_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.DescribeVTLDevices" ~service
      ~output_deserializer:Json_deserializers.describe_vtl_devices_output_of_yojson
      ~error_deserializer

  let request context (request : describe_vtl_devices_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_vtl_devices_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_vtl_devices_input) (output : describe_vtl_devices_output) ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_vtl_devices_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_vtl_devices_output) =
    match output.vtl_devices with Some items -> items | None -> []
end

module DescribeWorkingStorage = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_working_storage_input) -> [])
      ~input_serializer:(fun (request : describe_working_storage_input) ->
        Json_serializers.describe_working_storage_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.DescribeWorkingStorage" ~service
      ~output_deserializer:Json_deserializers.describe_working_storage_output_of_yojson
      ~error_deserializer

  let request context (request : describe_working_storage_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_working_storage_input) =
    Smaws_Lib.Direct.call context operation request
end

module DetachVolume = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : detach_volume_input) -> [])
      ~input_serializer:(fun (request : detach_volume_input) ->
        Json_serializers.detach_volume_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.DetachVolume" ~service
      ~output_deserializer:Json_deserializers.detach_volume_output_of_yojson ~error_deserializer

  let request context (request : detach_volume_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : detach_volume_input) =
    Smaws_Lib.Direct.call context operation request
end

module DisableGateway = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : disable_gateway_input) -> [])
      ~input_serializer:(fun (request : disable_gateway_input) ->
        Json_serializers.disable_gateway_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.DisableGateway" ~service
      ~output_deserializer:Json_deserializers.disable_gateway_output_of_yojson ~error_deserializer

  let request context (request : disable_gateway_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disable_gateway_input) =
    Smaws_Lib.Direct.call context operation request
end

module DisassociateFileSystem = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : disassociate_file_system_input) -> [])
      ~input_serializer:(fun (request : disassociate_file_system_input) ->
        Json_serializers.disassociate_file_system_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.DisassociateFileSystem" ~service
      ~output_deserializer:Json_deserializers.disassociate_file_system_output_of_yojson
      ~error_deserializer

  let request context (request : disassociate_file_system_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disassociate_file_system_input) =
    Smaws_Lib.Direct.call context operation request
end

module EvictFilesFailingUpload = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : evict_files_failing_upload_input) -> [])
      ~input_serializer:(fun (request : evict_files_failing_upload_input) ->
        Json_serializers.evict_files_failing_upload_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.EvictFilesFailingUpload" ~service
      ~output_deserializer:Json_deserializers.evict_files_failing_upload_output_of_yojson
      ~error_deserializer

  let request context (request : evict_files_failing_upload_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : evict_files_failing_upload_input) =
    Smaws_Lib.Direct.call context operation request
end

module JoinDomain = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : join_domain_input) -> [])
      ~input_serializer:(fun (request : join_domain_input) ->
        Json_serializers.join_domain_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.JoinDomain" ~service
      ~output_deserializer:Json_deserializers.join_domain_output_of_yojson ~error_deserializer

  let request context (request : join_domain_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : join_domain_input) =
    Smaws_Lib.Direct.call context operation request
end

module ListAutomaticTapeCreationPolicies = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_automatic_tape_creation_policies_input) -> [])
      ~input_serializer:(fun (request : list_automatic_tape_creation_policies_input) ->
        Json_serializers.list_automatic_tape_creation_policies_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.ListAutomaticTapeCreationPolicies" ~service
      ~output_deserializer:Json_deserializers.list_automatic_tape_creation_policies_output_of_yojson
      ~error_deserializer

  let request context (request : list_automatic_tape_creation_policies_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_automatic_tape_creation_policies_input) =
    Smaws_Lib.Direct.call context operation request
end

module ListCacheReports = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_cache_reports_input) -> [])
      ~input_serializer:(fun (request : list_cache_reports_input) ->
        Json_serializers.list_cache_reports_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.ListCacheReports" ~service
      ~output_deserializer:Json_deserializers.list_cache_reports_output_of_yojson
      ~error_deserializer

  let request context (request : list_cache_reports_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_cache_reports_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_cache_reports_input) (output : list_cache_reports_output) ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { marker = Some token });
    }

  let pages context (input : list_cache_reports_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_cache_reports_output) =
    match output.cache_report_list with Some items -> items | None -> []
end

module ListFileShares = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_file_shares_input) -> [])
      ~input_serializer:(fun (request : list_file_shares_input) ->
        Json_serializers.list_file_shares_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.ListFileShares" ~service
      ~output_deserializer:Json_deserializers.list_file_shares_output_of_yojson ~error_deserializer

  let request context (request : list_file_shares_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_file_shares_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_file_shares_input) (output : list_file_shares_output) ->
          match output.next_marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : list_file_shares_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_file_shares_output) =
    match output.file_share_info_list with Some items -> items | None -> []
end

module ListFileSystemAssociations = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_file_system_associations_input) -> [])
      ~input_serializer:(fun (request : list_file_system_associations_input) ->
        Json_serializers.list_file_system_associations_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.ListFileSystemAssociations" ~service
      ~output_deserializer:Json_deserializers.list_file_system_associations_output_of_yojson
      ~error_deserializer

  let request context (request : list_file_system_associations_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_file_system_associations_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_file_system_associations_input)
          (output : list_file_system_associations_output)
        ->
          match output.next_marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : list_file_system_associations_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_file_system_associations_output) =
    match output.file_system_association_summary_list with Some items -> items | None -> []
end

module ListGateways = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_gateways_input) -> [])
      ~input_serializer:(fun (request : list_gateways_input) ->
        Json_serializers.list_gateways_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.ListGateways" ~service
      ~output_deserializer:Json_deserializers.list_gateways_output_of_yojson ~error_deserializer

  let request context (request : list_gateways_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_gateways_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_gateways_input) (output : list_gateways_output) ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : list_gateways_input) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_gateways_output) =
    match output.gateways with Some items -> items | None -> []
end

module ListLocalDisks = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_local_disks_input) -> [])
      ~input_serializer:(fun (request : list_local_disks_input) ->
        Json_serializers.list_local_disks_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.ListLocalDisks" ~service
      ~output_deserializer:Json_deserializers.list_local_disks_output_of_yojson ~error_deserializer

  let request context (request : list_local_disks_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_local_disks_input) =
    Smaws_Lib.Direct.call context operation request
end

module ListTagsForResource = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_tags_for_resource_input) -> [])
      ~input_serializer:(fun (request : list_tags_for_resource_input) ->
        Json_serializers.list_tags_for_resource_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_output_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_tags_for_resource_input) (output : list_tags_for_resource_output) ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : list_tags_for_resource_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_tags_for_resource_output) =
    match output.tags with Some items -> items | None -> []
end

module ListTapePools = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_tape_pools_input) -> [])
      ~input_serializer:(fun (request : list_tape_pools_input) ->
        Json_serializers.list_tape_pools_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.ListTapePools" ~service
      ~output_deserializer:Json_deserializers.list_tape_pools_output_of_yojson ~error_deserializer

  let request context (request : list_tape_pools_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tape_pools_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_tape_pools_input) (output : list_tape_pools_output) ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : list_tape_pools_input) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_tape_pools_output) =
    match output.pool_infos with Some items -> items | None -> []
end

module ListTapes = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_tapes_input) -> [])
      ~input_serializer:(fun (request : list_tapes_input) ->
        Json_serializers.list_tapes_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.ListTapes" ~service
      ~output_deserializer:Json_deserializers.list_tapes_output_of_yojson ~error_deserializer

  let request context (request : list_tapes_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tapes_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_tapes_input) (output : list_tapes_output) ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : list_tapes_input) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_tapes_output) =
    match output.tape_infos with Some items -> items | None -> []
end

module ListVolumeInitiators = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_volume_initiators_input) -> [])
      ~input_serializer:(fun (request : list_volume_initiators_input) ->
        Json_serializers.list_volume_initiators_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.ListVolumeInitiators" ~service
      ~output_deserializer:Json_deserializers.list_volume_initiators_output_of_yojson
      ~error_deserializer

  let request context (request : list_volume_initiators_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_volume_initiators_input) =
    Smaws_Lib.Direct.call context operation request
end

module ListVolumeRecoveryPoints = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_volume_recovery_points_input) -> [])
      ~input_serializer:(fun (request : list_volume_recovery_points_input) ->
        Json_serializers.list_volume_recovery_points_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.ListVolumeRecoveryPoints" ~service
      ~output_deserializer:Json_deserializers.list_volume_recovery_points_output_of_yojson
      ~error_deserializer

  let request context (request : list_volume_recovery_points_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_volume_recovery_points_input) =
    Smaws_Lib.Direct.call context operation request
end

module ListVolumes = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_volumes_input) -> [])
      ~input_serializer:(fun (request : list_volumes_input) ->
        Json_serializers.list_volumes_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.ListVolumes" ~service
      ~output_deserializer:Json_deserializers.list_volumes_output_of_yojson ~error_deserializer

  let request context (request : list_volumes_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_volumes_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_volumes_input) (output : list_volumes_output) ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : list_volumes_input) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_volumes_output) =
    match output.volume_infos with Some items -> items | None -> []
end

module NotifyWhenUploaded = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : notify_when_uploaded_input) -> [])
      ~input_serializer:(fun (request : notify_when_uploaded_input) ->
        Json_serializers.notify_when_uploaded_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.NotifyWhenUploaded" ~service
      ~output_deserializer:Json_deserializers.notify_when_uploaded_output_of_yojson
      ~error_deserializer

  let request context (request : notify_when_uploaded_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : notify_when_uploaded_input) =
    Smaws_Lib.Direct.call context operation request
end

module RefreshCache = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : refresh_cache_input) -> [])
      ~input_serializer:(fun (request : refresh_cache_input) ->
        Json_serializers.refresh_cache_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.RefreshCache" ~service
      ~output_deserializer:Json_deserializers.refresh_cache_output_of_yojson ~error_deserializer

  let request context (request : refresh_cache_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : refresh_cache_input) =
    Smaws_Lib.Direct.call context operation request
end

module RemoveTagsFromResource = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : remove_tags_from_resource_input) -> [])
      ~input_serializer:(fun (request : remove_tags_from_resource_input) ->
        Json_serializers.remove_tags_from_resource_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.RemoveTagsFromResource" ~service
      ~output_deserializer:Json_deserializers.remove_tags_from_resource_output_of_yojson
      ~error_deserializer

  let request context (request : remove_tags_from_resource_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : remove_tags_from_resource_input) =
    Smaws_Lib.Direct.call context operation request
end

module ResetCache = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : reset_cache_input) -> [])
      ~input_serializer:(fun (request : reset_cache_input) ->
        Json_serializers.reset_cache_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.ResetCache" ~service
      ~output_deserializer:Json_deserializers.reset_cache_output_of_yojson ~error_deserializer

  let request context (request : reset_cache_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : reset_cache_input) =
    Smaws_Lib.Direct.call context operation request
end

module RetrieveTapeArchive = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : retrieve_tape_archive_input) -> [])
      ~input_serializer:(fun (request : retrieve_tape_archive_input) ->
        Json_serializers.retrieve_tape_archive_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.RetrieveTapeArchive" ~service
      ~output_deserializer:Json_deserializers.retrieve_tape_archive_output_of_yojson
      ~error_deserializer

  let request context (request : retrieve_tape_archive_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : retrieve_tape_archive_input) =
    Smaws_Lib.Direct.call context operation request
end

module RetrieveTapeRecoveryPoint = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : retrieve_tape_recovery_point_input) -> [])
      ~input_serializer:(fun (request : retrieve_tape_recovery_point_input) ->
        Json_serializers.retrieve_tape_recovery_point_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.RetrieveTapeRecoveryPoint" ~service
      ~output_deserializer:Json_deserializers.retrieve_tape_recovery_point_output_of_yojson
      ~error_deserializer

  let request context (request : retrieve_tape_recovery_point_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : retrieve_tape_recovery_point_input) =
    Smaws_Lib.Direct.call context operation request
end

module SetLocalConsolePassword = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : set_local_console_password_input) -> [])
      ~input_serializer:(fun (request : set_local_console_password_input) ->
        Json_serializers.set_local_console_password_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.SetLocalConsolePassword" ~service
      ~output_deserializer:Json_deserializers.set_local_console_password_output_of_yojson
      ~error_deserializer

  let request context (request : set_local_console_password_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : set_local_console_password_input) =
    Smaws_Lib.Direct.call context operation request
end

module SetSMBGuestPassword = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : set_smb_guest_password_input) -> [])
      ~input_serializer:(fun (request : set_smb_guest_password_input) ->
        Json_serializers.set_smb_guest_password_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.SetSMBGuestPassword" ~service
      ~output_deserializer:Json_deserializers.set_smb_guest_password_output_of_yojson
      ~error_deserializer

  let request context (request : set_smb_guest_password_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : set_smb_guest_password_input) =
    Smaws_Lib.Direct.call context operation request
end

module ShutdownGateway = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : shutdown_gateway_input) -> [])
      ~input_serializer:(fun (request : shutdown_gateway_input) ->
        Json_serializers.shutdown_gateway_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.ShutdownGateway" ~service
      ~output_deserializer:Json_deserializers.shutdown_gateway_output_of_yojson ~error_deserializer

  let request context (request : shutdown_gateway_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : shutdown_gateway_input) =
    Smaws_Lib.Direct.call context operation request
end

module StartAvailabilityMonitorTest = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_availability_monitor_test_input) -> [])
      ~input_serializer:(fun (request : start_availability_monitor_test_input) ->
        Json_serializers.start_availability_monitor_test_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.StartAvailabilityMonitorTest" ~service
      ~output_deserializer:Json_deserializers.start_availability_monitor_test_output_of_yojson
      ~error_deserializer

  let request context (request : start_availability_monitor_test_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_availability_monitor_test_input) =
    Smaws_Lib.Direct.call context operation request
end

module StartCacheReport = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_cache_report_input) -> [])
      ~input_serializer:(fun (request : start_cache_report_input) ->
        Json_serializers.start_cache_report_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.StartCacheReport" ~service
      ~output_deserializer:Json_deserializers.start_cache_report_output_of_yojson
      ~error_deserializer

  let request context (request : start_cache_report_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_cache_report_input) =
    Smaws_Lib.Direct.call context operation request
end

module StartGateway = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_gateway_input) -> [])
      ~input_serializer:(fun (request : start_gateway_input) ->
        Json_serializers.start_gateway_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.StartGateway" ~service
      ~output_deserializer:Json_deserializers.start_gateway_output_of_yojson ~error_deserializer

  let request context (request : start_gateway_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_gateway_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateAutomaticTapeCreationPolicy = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_automatic_tape_creation_policy_input) -> [])
      ~input_serializer:(fun (request : update_automatic_tape_creation_policy_input) ->
        Json_serializers.update_automatic_tape_creation_policy_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.UpdateAutomaticTapeCreationPolicy" ~service
      ~output_deserializer:Json_deserializers.update_automatic_tape_creation_policy_output_of_yojson
      ~error_deserializer

  let request context (request : update_automatic_tape_creation_policy_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_automatic_tape_creation_policy_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateBandwidthRateLimit = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_bandwidth_rate_limit_input) -> [])
      ~input_serializer:(fun (request : update_bandwidth_rate_limit_input) ->
        Json_serializers.update_bandwidth_rate_limit_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.UpdateBandwidthRateLimit" ~service
      ~output_deserializer:Json_deserializers.update_bandwidth_rate_limit_output_of_yojson
      ~error_deserializer

  let request context (request : update_bandwidth_rate_limit_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_bandwidth_rate_limit_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateBandwidthRateLimitSchedule = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_bandwidth_rate_limit_schedule_input) -> [])
      ~input_serializer:(fun (request : update_bandwidth_rate_limit_schedule_input) ->
        Json_serializers.update_bandwidth_rate_limit_schedule_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.UpdateBandwidthRateLimitSchedule" ~service
      ~output_deserializer:Json_deserializers.update_bandwidth_rate_limit_schedule_output_of_yojson
      ~error_deserializer

  let request context (request : update_bandwidth_rate_limit_schedule_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_bandwidth_rate_limit_schedule_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateChapCredentials = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_chap_credentials_input) -> [])
      ~input_serializer:(fun (request : update_chap_credentials_input) ->
        Json_serializers.update_chap_credentials_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.UpdateChapCredentials" ~service
      ~output_deserializer:Json_deserializers.update_chap_credentials_output_of_yojson
      ~error_deserializer

  let request context (request : update_chap_credentials_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_chap_credentials_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateFileSystemAssociation = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_file_system_association_input) -> [])
      ~input_serializer:(fun (request : update_file_system_association_input) ->
        Json_serializers.update_file_system_association_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.UpdateFileSystemAssociation" ~service
      ~output_deserializer:Json_deserializers.update_file_system_association_output_of_yojson
      ~error_deserializer

  let request context (request : update_file_system_association_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_file_system_association_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateGatewayInformation = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_gateway_information_input) -> [])
      ~input_serializer:(fun (request : update_gateway_information_input) ->
        Json_serializers.update_gateway_information_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.UpdateGatewayInformation" ~service
      ~output_deserializer:Json_deserializers.update_gateway_information_output_of_yojson
      ~error_deserializer

  let request context (request : update_gateway_information_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_gateway_information_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateGatewaySoftwareNow = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_gateway_software_now_input) -> [])
      ~input_serializer:(fun (request : update_gateway_software_now_input) ->
        Json_serializers.update_gateway_software_now_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.UpdateGatewaySoftwareNow" ~service
      ~output_deserializer:Json_deserializers.update_gateway_software_now_output_of_yojson
      ~error_deserializer

  let request context (request : update_gateway_software_now_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_gateway_software_now_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateMaintenanceStartTime = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_maintenance_start_time_input) -> [])
      ~input_serializer:(fun (request : update_maintenance_start_time_input) ->
        Json_serializers.update_maintenance_start_time_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.UpdateMaintenanceStartTime" ~service
      ~output_deserializer:Json_deserializers.update_maintenance_start_time_output_of_yojson
      ~error_deserializer

  let request context (request : update_maintenance_start_time_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_maintenance_start_time_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateNFSFileShare = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_nfs_file_share_input) -> [])
      ~input_serializer:(fun (request : update_nfs_file_share_input) ->
        Json_serializers.update_nfs_file_share_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.UpdateNFSFileShare" ~service
      ~output_deserializer:Json_deserializers.update_nfs_file_share_output_of_yojson
      ~error_deserializer

  let request context (request : update_nfs_file_share_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_nfs_file_share_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateSMBFileShare = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_smb_file_share_input) -> [])
      ~input_serializer:(fun (request : update_smb_file_share_input) ->
        Json_serializers.update_smb_file_share_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.UpdateSMBFileShare" ~service
      ~output_deserializer:Json_deserializers.update_smb_file_share_output_of_yojson
      ~error_deserializer

  let request context (request : update_smb_file_share_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_smb_file_share_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateSMBFileShareVisibility = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_smb_file_share_visibility_input) -> [])
      ~input_serializer:(fun (request : update_smb_file_share_visibility_input) ->
        Json_serializers.update_smb_file_share_visibility_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.UpdateSMBFileShareVisibility" ~service
      ~output_deserializer:Json_deserializers.update_smb_file_share_visibility_output_of_yojson
      ~error_deserializer

  let request context (request : update_smb_file_share_visibility_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_smb_file_share_visibility_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateSMBLocalGroups = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_smb_local_groups_input) -> [])
      ~input_serializer:(fun (request : update_smb_local_groups_input) ->
        Json_serializers.update_smb_local_groups_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.UpdateSMBLocalGroups" ~service
      ~output_deserializer:Json_deserializers.update_smb_local_groups_output_of_yojson
      ~error_deserializer

  let request context (request : update_smb_local_groups_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_smb_local_groups_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateSMBSecurityStrategy = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_smb_security_strategy_input) -> [])
      ~input_serializer:(fun (request : update_smb_security_strategy_input) ->
        Json_serializers.update_smb_security_strategy_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.UpdateSMBSecurityStrategy" ~service
      ~output_deserializer:Json_deserializers.update_smb_security_strategy_output_of_yojson
      ~error_deserializer

  let request context (request : update_smb_security_strategy_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_smb_security_strategy_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateSnapshotSchedule = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_snapshot_schedule_input) -> [])
      ~input_serializer:(fun (request : update_snapshot_schedule_input) ->
        Json_serializers.update_snapshot_schedule_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.UpdateSnapshotSchedule" ~service
      ~output_deserializer:Json_deserializers.update_snapshot_schedule_output_of_yojson
      ~error_deserializer

  let request context (request : update_snapshot_schedule_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_snapshot_schedule_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateVTLDeviceType = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.storagegateway#InternalServerError"
    | `InvalidGatewayRequestException _ ->
        "com.amazonaws.storagegateway#InvalidGatewayRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidGatewayRequestException" ->
          `InvalidGatewayRequestException
            (Json_deserializers.invalid_gateway_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_vtl_device_type_input) -> [])
      ~input_serializer:(fun (request : update_vtl_device_type_input) ->
        Json_serializers.update_vtl_device_type_input_to_yojson request)
      ~shape_name:"StorageGateway_20130630.UpdateVTLDeviceType" ~service
      ~output_deserializer:Json_deserializers.update_vtl_device_type_output_of_yojson
      ~error_deserializer

  let request context (request : update_vtl_device_type_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_vtl_device_type_input) =
    Smaws_Lib.Direct.call context operation request
end
