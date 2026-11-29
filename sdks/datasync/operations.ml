open Types
open Service_metadata

module CancelTaskExecution = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.datasync#InternalException"
    | `InvalidRequestException _ -> "com.amazonaws.datasync#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : cancel_task_execution_request) -> [])
      ~input_serializer:(fun (request : cancel_task_execution_request) ->
        Json_serializers.cancel_task_execution_request_to_yojson request)
      ~shape_name:"FmrsService.CancelTaskExecution" ~service
      ~output_deserializer:Json_deserializers.cancel_task_execution_response_of_yojson
      ~error_deserializer

  let request context (request : cancel_task_execution_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : cancel_task_execution_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateAgent = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.datasync#InternalException"
    | `InvalidRequestException _ -> "com.amazonaws.datasync#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_agent_request) -> [])
      ~input_serializer:(fun (request : create_agent_request) ->
        Json_serializers.create_agent_request_to_yojson request)
      ~shape_name:"FmrsService.CreateAgent" ~service
      ~output_deserializer:Json_deserializers.create_agent_response_of_yojson ~error_deserializer

  let request context (request : create_agent_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_agent_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateLocationAzureBlob = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.datasync#InternalException"
    | `InvalidRequestException _ -> "com.amazonaws.datasync#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_location_azure_blob_request) -> [])
      ~input_serializer:(fun (request : create_location_azure_blob_request) ->
        Json_serializers.create_location_azure_blob_request_to_yojson request)
      ~shape_name:"FmrsService.CreateLocationAzureBlob" ~service
      ~output_deserializer:Json_deserializers.create_location_azure_blob_response_of_yojson
      ~error_deserializer

  let request context (request : create_location_azure_blob_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_location_azure_blob_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateLocationEfs = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.datasync#InternalException"
    | `InvalidRequestException _ -> "com.amazonaws.datasync#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_location_efs_request) -> [])
      ~input_serializer:(fun (request : create_location_efs_request) ->
        Json_serializers.create_location_efs_request_to_yojson request)
      ~shape_name:"FmrsService.CreateLocationEfs" ~service
      ~output_deserializer:Json_deserializers.create_location_efs_response_of_yojson
      ~error_deserializer

  let request context (request : create_location_efs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_location_efs_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateLocationFsxLustre = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.datasync#InternalException"
    | `InvalidRequestException _ -> "com.amazonaws.datasync#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_location_fsx_lustre_request) -> [])
      ~input_serializer:(fun (request : create_location_fsx_lustre_request) ->
        Json_serializers.create_location_fsx_lustre_request_to_yojson request)
      ~shape_name:"FmrsService.CreateLocationFsxLustre" ~service
      ~output_deserializer:Json_deserializers.create_location_fsx_lustre_response_of_yojson
      ~error_deserializer

  let request context (request : create_location_fsx_lustre_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_location_fsx_lustre_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateLocationFsxOntap = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.datasync#InternalException"
    | `InvalidRequestException _ -> "com.amazonaws.datasync#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_location_fsx_ontap_request) -> [])
      ~input_serializer:(fun (request : create_location_fsx_ontap_request) ->
        Json_serializers.create_location_fsx_ontap_request_to_yojson request)
      ~shape_name:"FmrsService.CreateLocationFsxOntap" ~service
      ~output_deserializer:Json_deserializers.create_location_fsx_ontap_response_of_yojson
      ~error_deserializer

  let request context (request : create_location_fsx_ontap_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_location_fsx_ontap_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateLocationFsxOpenZfs = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.datasync#InternalException"
    | `InvalidRequestException _ -> "com.amazonaws.datasync#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_location_fsx_open_zfs_request) -> [])
      ~input_serializer:(fun (request : create_location_fsx_open_zfs_request) ->
        Json_serializers.create_location_fsx_open_zfs_request_to_yojson request)
      ~shape_name:"FmrsService.CreateLocationFsxOpenZfs" ~service
      ~output_deserializer:Json_deserializers.create_location_fsx_open_zfs_response_of_yojson
      ~error_deserializer

  let request context (request : create_location_fsx_open_zfs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_location_fsx_open_zfs_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateLocationFsxWindows = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.datasync#InternalException"
    | `InvalidRequestException _ -> "com.amazonaws.datasync#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_location_fsx_windows_request) -> [])
      ~input_serializer:(fun (request : create_location_fsx_windows_request) ->
        Json_serializers.create_location_fsx_windows_request_to_yojson request)
      ~shape_name:"FmrsService.CreateLocationFsxWindows" ~service
      ~output_deserializer:Json_deserializers.create_location_fsx_windows_response_of_yojson
      ~error_deserializer

  let request context (request : create_location_fsx_windows_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_location_fsx_windows_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateLocationHdfs = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.datasync#InternalException"
    | `InvalidRequestException _ -> "com.amazonaws.datasync#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_location_hdfs_request) -> [])
      ~input_serializer:(fun (request : create_location_hdfs_request) ->
        Json_serializers.create_location_hdfs_request_to_yojson request)
      ~shape_name:"FmrsService.CreateLocationHdfs" ~service
      ~output_deserializer:Json_deserializers.create_location_hdfs_response_of_yojson
      ~error_deserializer

  let request context (request : create_location_hdfs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_location_hdfs_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateLocationNfs = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.datasync#InternalException"
    | `InvalidRequestException _ -> "com.amazonaws.datasync#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_location_nfs_request) -> [])
      ~input_serializer:(fun (request : create_location_nfs_request) ->
        Json_serializers.create_location_nfs_request_to_yojson request)
      ~shape_name:"FmrsService.CreateLocationNfs" ~service
      ~output_deserializer:Json_deserializers.create_location_nfs_response_of_yojson
      ~error_deserializer

  let request context (request : create_location_nfs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_location_nfs_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateLocationObjectStorage = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.datasync#InternalException"
    | `InvalidRequestException _ -> "com.amazonaws.datasync#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_location_object_storage_request) -> [])
      ~input_serializer:(fun (request : create_location_object_storage_request) ->
        Json_serializers.create_location_object_storage_request_to_yojson request)
      ~shape_name:"FmrsService.CreateLocationObjectStorage" ~service
      ~output_deserializer:Json_deserializers.create_location_object_storage_response_of_yojson
      ~error_deserializer

  let request context (request : create_location_object_storage_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_location_object_storage_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateLocationS3 = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.datasync#InternalException"
    | `InvalidRequestException _ -> "com.amazonaws.datasync#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_location_s3_request) -> [])
      ~input_serializer:(fun (request : create_location_s3_request) ->
        Json_serializers.create_location_s3_request_to_yojson request)
      ~shape_name:"FmrsService.CreateLocationS3" ~service
      ~output_deserializer:Json_deserializers.create_location_s3_response_of_yojson
      ~error_deserializer

  let request context (request : create_location_s3_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_location_s3_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateLocationSmb = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.datasync#InternalException"
    | `InvalidRequestException _ -> "com.amazonaws.datasync#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_location_smb_request) -> [])
      ~input_serializer:(fun (request : create_location_smb_request) ->
        Json_serializers.create_location_smb_request_to_yojson request)
      ~shape_name:"FmrsService.CreateLocationSmb" ~service
      ~output_deserializer:Json_deserializers.create_location_smb_response_of_yojson
      ~error_deserializer

  let request context (request : create_location_smb_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_location_smb_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateTask = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.datasync#InternalException"
    | `InvalidRequestException _ -> "com.amazonaws.datasync#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_task_request) -> [])
      ~input_serializer:(fun (request : create_task_request) ->
        Json_serializers.create_task_request_to_yojson request)
      ~shape_name:"FmrsService.CreateTask" ~service
      ~output_deserializer:Json_deserializers.create_task_response_of_yojson ~error_deserializer

  let request context (request : create_task_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_task_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteAgent = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.datasync#InternalException"
    | `InvalidRequestException _ -> "com.amazonaws.datasync#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_agent_request) -> [])
      ~input_serializer:(fun (request : delete_agent_request) ->
        Json_serializers.delete_agent_request_to_yojson request)
      ~shape_name:"FmrsService.DeleteAgent" ~service
      ~output_deserializer:Json_deserializers.delete_agent_response_of_yojson ~error_deserializer

  let request context (request : delete_agent_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_agent_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteLocation = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.datasync#InternalException"
    | `InvalidRequestException _ -> "com.amazonaws.datasync#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_location_request) -> [])
      ~input_serializer:(fun (request : delete_location_request) ->
        Json_serializers.delete_location_request_to_yojson request)
      ~shape_name:"FmrsService.DeleteLocation" ~service
      ~output_deserializer:Json_deserializers.delete_location_response_of_yojson ~error_deserializer

  let request context (request : delete_location_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_location_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteTask = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.datasync#InternalException"
    | `InvalidRequestException _ -> "com.amazonaws.datasync#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_task_request) -> [])
      ~input_serializer:(fun (request : delete_task_request) ->
        Json_serializers.delete_task_request_to_yojson request)
      ~shape_name:"FmrsService.DeleteTask" ~service
      ~output_deserializer:Json_deserializers.delete_task_response_of_yojson ~error_deserializer

  let request context (request : delete_task_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_task_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeAgent = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.datasync#InternalException"
    | `InvalidRequestException _ -> "com.amazonaws.datasync#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_agent_request) -> [])
      ~input_serializer:(fun (request : describe_agent_request) ->
        Json_serializers.describe_agent_request_to_yojson request)
      ~shape_name:"FmrsService.DescribeAgent" ~service
      ~output_deserializer:Json_deserializers.describe_agent_response_of_yojson ~error_deserializer

  let request context (request : describe_agent_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_agent_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeLocationAzureBlob = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.datasync#InternalException"
    | `InvalidRequestException _ -> "com.amazonaws.datasync#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_location_azure_blob_request) -> [])
      ~input_serializer:(fun (request : describe_location_azure_blob_request) ->
        Json_serializers.describe_location_azure_blob_request_to_yojson request)
      ~shape_name:"FmrsService.DescribeLocationAzureBlob" ~service
      ~output_deserializer:Json_deserializers.describe_location_azure_blob_response_of_yojson
      ~error_deserializer

  let request context (request : describe_location_azure_blob_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_location_azure_blob_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeLocationEfs = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.datasync#InternalException"
    | `InvalidRequestException _ -> "com.amazonaws.datasync#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_location_efs_request) -> [])
      ~input_serializer:(fun (request : describe_location_efs_request) ->
        Json_serializers.describe_location_efs_request_to_yojson request)
      ~shape_name:"FmrsService.DescribeLocationEfs" ~service
      ~output_deserializer:Json_deserializers.describe_location_efs_response_of_yojson
      ~error_deserializer

  let request context (request : describe_location_efs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_location_efs_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeLocationFsxLustre = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.datasync#InternalException"
    | `InvalidRequestException _ -> "com.amazonaws.datasync#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_location_fsx_lustre_request) -> [])
      ~input_serializer:(fun (request : describe_location_fsx_lustre_request) ->
        Json_serializers.describe_location_fsx_lustre_request_to_yojson request)
      ~shape_name:"FmrsService.DescribeLocationFsxLustre" ~service
      ~output_deserializer:Json_deserializers.describe_location_fsx_lustre_response_of_yojson
      ~error_deserializer

  let request context (request : describe_location_fsx_lustre_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_location_fsx_lustre_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeLocationFsxOntap = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.datasync#InternalException"
    | `InvalidRequestException _ -> "com.amazonaws.datasync#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_location_fsx_ontap_request) -> [])
      ~input_serializer:(fun (request : describe_location_fsx_ontap_request) ->
        Json_serializers.describe_location_fsx_ontap_request_to_yojson request)
      ~shape_name:"FmrsService.DescribeLocationFsxOntap" ~service
      ~output_deserializer:Json_deserializers.describe_location_fsx_ontap_response_of_yojson
      ~error_deserializer

  let request context (request : describe_location_fsx_ontap_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_location_fsx_ontap_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeLocationFsxOpenZfs = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.datasync#InternalException"
    | `InvalidRequestException _ -> "com.amazonaws.datasync#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_location_fsx_open_zfs_request) -> [])
      ~input_serializer:(fun (request : describe_location_fsx_open_zfs_request) ->
        Json_serializers.describe_location_fsx_open_zfs_request_to_yojson request)
      ~shape_name:"FmrsService.DescribeLocationFsxOpenZfs" ~service
      ~output_deserializer:Json_deserializers.describe_location_fsx_open_zfs_response_of_yojson
      ~error_deserializer

  let request context (request : describe_location_fsx_open_zfs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_location_fsx_open_zfs_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeLocationFsxWindows = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.datasync#InternalException"
    | `InvalidRequestException _ -> "com.amazonaws.datasync#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_location_fsx_windows_request) -> [])
      ~input_serializer:(fun (request : describe_location_fsx_windows_request) ->
        Json_serializers.describe_location_fsx_windows_request_to_yojson request)
      ~shape_name:"FmrsService.DescribeLocationFsxWindows" ~service
      ~output_deserializer:Json_deserializers.describe_location_fsx_windows_response_of_yojson
      ~error_deserializer

  let request context (request : describe_location_fsx_windows_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_location_fsx_windows_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeLocationHdfs = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.datasync#InternalException"
    | `InvalidRequestException _ -> "com.amazonaws.datasync#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_location_hdfs_request) -> [])
      ~input_serializer:(fun (request : describe_location_hdfs_request) ->
        Json_serializers.describe_location_hdfs_request_to_yojson request)
      ~shape_name:"FmrsService.DescribeLocationHdfs" ~service
      ~output_deserializer:Json_deserializers.describe_location_hdfs_response_of_yojson
      ~error_deserializer

  let request context (request : describe_location_hdfs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_location_hdfs_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeLocationNfs = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.datasync#InternalException"
    | `InvalidRequestException _ -> "com.amazonaws.datasync#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_location_nfs_request) -> [])
      ~input_serializer:(fun (request : describe_location_nfs_request) ->
        Json_serializers.describe_location_nfs_request_to_yojson request)
      ~shape_name:"FmrsService.DescribeLocationNfs" ~service
      ~output_deserializer:Json_deserializers.describe_location_nfs_response_of_yojson
      ~error_deserializer

  let request context (request : describe_location_nfs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_location_nfs_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeLocationObjectStorage = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.datasync#InternalException"
    | `InvalidRequestException _ -> "com.amazonaws.datasync#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_location_object_storage_request) -> [])
      ~input_serializer:(fun (request : describe_location_object_storage_request) ->
        Json_serializers.describe_location_object_storage_request_to_yojson request)
      ~shape_name:"FmrsService.DescribeLocationObjectStorage" ~service
      ~output_deserializer:Json_deserializers.describe_location_object_storage_response_of_yojson
      ~error_deserializer

  let request context (request : describe_location_object_storage_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_location_object_storage_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeLocationS3 = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.datasync#InternalException"
    | `InvalidRequestException _ -> "com.amazonaws.datasync#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_location_s3_request) -> [])
      ~input_serializer:(fun (request : describe_location_s3_request) ->
        Json_serializers.describe_location_s3_request_to_yojson request)
      ~shape_name:"FmrsService.DescribeLocationS3" ~service
      ~output_deserializer:Json_deserializers.describe_location_s3_response_of_yojson
      ~error_deserializer

  let request context (request : describe_location_s3_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_location_s3_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeLocationSmb = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.datasync#InternalException"
    | `InvalidRequestException _ -> "com.amazonaws.datasync#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_location_smb_request) -> [])
      ~input_serializer:(fun (request : describe_location_smb_request) ->
        Json_serializers.describe_location_smb_request_to_yojson request)
      ~shape_name:"FmrsService.DescribeLocationSmb" ~service
      ~output_deserializer:Json_deserializers.describe_location_smb_response_of_yojson
      ~error_deserializer

  let request context (request : describe_location_smb_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_location_smb_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeTask = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.datasync#InternalException"
    | `InvalidRequestException _ -> "com.amazonaws.datasync#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_task_request) -> [])
      ~input_serializer:(fun (request : describe_task_request) ->
        Json_serializers.describe_task_request_to_yojson request)
      ~shape_name:"FmrsService.DescribeTask" ~service
      ~output_deserializer:Json_deserializers.describe_task_response_of_yojson ~error_deserializer

  let request context (request : describe_task_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_task_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeTaskExecution = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.datasync#InternalException"
    | `InvalidRequestException _ -> "com.amazonaws.datasync#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_task_execution_request) -> [])
      ~input_serializer:(fun (request : describe_task_execution_request) ->
        Json_serializers.describe_task_execution_request_to_yojson request)
      ~shape_name:"FmrsService.DescribeTaskExecution" ~service
      ~output_deserializer:Json_deserializers.describe_task_execution_response_of_yojson
      ~error_deserializer

  let request context (request : describe_task_execution_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_task_execution_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListAgents = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.datasync#InternalException"
    | `InvalidRequestException _ -> "com.amazonaws.datasync#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_agents_request) -> [])
      ~input_serializer:(fun (request : list_agents_request) ->
        Json_serializers.list_agents_request_to_yojson request)
      ~shape_name:"FmrsService.ListAgents" ~service
      ~output_deserializer:Json_deserializers.list_agents_response_of_yojson ~error_deserializer

  let request context (request : list_agents_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_agents_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_agents_request) (output : list_agents_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_agents_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_agents_response) =
    match output.agents with Some items -> items | None -> []
end

module ListLocations = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.datasync#InternalException"
    | `InvalidRequestException _ -> "com.amazonaws.datasync#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_locations_request) -> [])
      ~input_serializer:(fun (request : list_locations_request) ->
        Json_serializers.list_locations_request_to_yojson request)
      ~shape_name:"FmrsService.ListLocations" ~service
      ~output_deserializer:Json_deserializers.list_locations_response_of_yojson ~error_deserializer

  let request context (request : list_locations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_locations_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_locations_request) (output : list_locations_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_locations_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_locations_response) =
    match output.locations with Some items -> items | None -> []
end

module ListTagsForResource = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.datasync#InternalException"
    | `InvalidRequestException _ -> "com.amazonaws.datasync#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_tags_for_resource_request) -> [])
      ~input_serializer:(fun (request : list_tags_for_resource_request) ->
        Json_serializers.list_tags_for_resource_request_to_yojson request)
      ~shape_name:"FmrsService.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_response_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_tags_for_resource_request) (output : list_tags_for_resource_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_tags_for_resource_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_tags_for_resource_response) =
    match output.tags with Some items -> items | None -> []
end

module ListTaskExecutions = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.datasync#InternalException"
    | `InvalidRequestException _ -> "com.amazonaws.datasync#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_task_executions_request) -> [])
      ~input_serializer:(fun (request : list_task_executions_request) ->
        Json_serializers.list_task_executions_request_to_yojson request)
      ~shape_name:"FmrsService.ListTaskExecutions" ~service
      ~output_deserializer:Json_deserializers.list_task_executions_response_of_yojson
      ~error_deserializer

  let request context (request : list_task_executions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_task_executions_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_task_executions_request) (output : list_task_executions_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_task_executions_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_task_executions_response) =
    match output.task_executions with Some items -> items | None -> []
end

module ListTasks = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.datasync#InternalException"
    | `InvalidRequestException _ -> "com.amazonaws.datasync#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_tasks_request) -> [])
      ~input_serializer:(fun (request : list_tasks_request) ->
        Json_serializers.list_tasks_request_to_yojson request)
      ~shape_name:"FmrsService.ListTasks" ~service
      ~output_deserializer:Json_deserializers.list_tasks_response_of_yojson ~error_deserializer

  let request context (request : list_tasks_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tasks_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_tasks_request) (output : list_tasks_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_tasks_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_tasks_response) =
    match output.tasks with Some items -> items | None -> []
end

module StartTaskExecution = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.datasync#InternalException"
    | `InvalidRequestException _ -> "com.amazonaws.datasync#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_task_execution_request) -> [])
      ~input_serializer:(fun (request : start_task_execution_request) ->
        Json_serializers.start_task_execution_request_to_yojson request)
      ~shape_name:"FmrsService.StartTaskExecution" ~service
      ~output_deserializer:Json_deserializers.start_task_execution_response_of_yojson
      ~error_deserializer

  let request context (request : start_task_execution_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_task_execution_request) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.datasync#InternalException"
    | `InvalidRequestException _ -> "com.amazonaws.datasync#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : tag_resource_request) -> [])
      ~input_serializer:(fun (request : tag_resource_request) ->
        Json_serializers.tag_resource_request_to_yojson request)
      ~shape_name:"FmrsService.TagResource" ~service
      ~output_deserializer:Json_deserializers.tag_resource_response_of_yojson ~error_deserializer

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.datasync#InternalException"
    | `InvalidRequestException _ -> "com.amazonaws.datasync#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : untag_resource_request) -> [])
      ~input_serializer:(fun (request : untag_resource_request) ->
        Json_serializers.untag_resource_request_to_yojson request)
      ~shape_name:"FmrsService.UntagResource" ~service
      ~output_deserializer:Json_deserializers.untag_resource_response_of_yojson ~error_deserializer

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateAgent = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.datasync#InternalException"
    | `InvalidRequestException _ -> "com.amazonaws.datasync#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_agent_request) -> [])
      ~input_serializer:(fun (request : update_agent_request) ->
        Json_serializers.update_agent_request_to_yojson request)
      ~shape_name:"FmrsService.UpdateAgent" ~service
      ~output_deserializer:Json_deserializers.update_agent_response_of_yojson ~error_deserializer

  let request context (request : update_agent_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_agent_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateLocationAzureBlob = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.datasync#InternalException"
    | `InvalidRequestException _ -> "com.amazonaws.datasync#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_location_azure_blob_request) -> [])
      ~input_serializer:(fun (request : update_location_azure_blob_request) ->
        Json_serializers.update_location_azure_blob_request_to_yojson request)
      ~shape_name:"FmrsService.UpdateLocationAzureBlob" ~service
      ~output_deserializer:Json_deserializers.update_location_azure_blob_response_of_yojson
      ~error_deserializer

  let request context (request : update_location_azure_blob_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_location_azure_blob_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateLocationEfs = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.datasync#InternalException"
    | `InvalidRequestException _ -> "com.amazonaws.datasync#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_location_efs_request) -> [])
      ~input_serializer:(fun (request : update_location_efs_request) ->
        Json_serializers.update_location_efs_request_to_yojson request)
      ~shape_name:"FmrsService.UpdateLocationEfs" ~service
      ~output_deserializer:Json_deserializers.update_location_efs_response_of_yojson
      ~error_deserializer

  let request context (request : update_location_efs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_location_efs_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateLocationFsxLustre = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.datasync#InternalException"
    | `InvalidRequestException _ -> "com.amazonaws.datasync#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_location_fsx_lustre_request) -> [])
      ~input_serializer:(fun (request : update_location_fsx_lustre_request) ->
        Json_serializers.update_location_fsx_lustre_request_to_yojson request)
      ~shape_name:"FmrsService.UpdateLocationFsxLustre" ~service
      ~output_deserializer:Json_deserializers.update_location_fsx_lustre_response_of_yojson
      ~error_deserializer

  let request context (request : update_location_fsx_lustre_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_location_fsx_lustre_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateLocationFsxOntap = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.datasync#InternalException"
    | `InvalidRequestException _ -> "com.amazonaws.datasync#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_location_fsx_ontap_request) -> [])
      ~input_serializer:(fun (request : update_location_fsx_ontap_request) ->
        Json_serializers.update_location_fsx_ontap_request_to_yojson request)
      ~shape_name:"FmrsService.UpdateLocationFsxOntap" ~service
      ~output_deserializer:Json_deserializers.update_location_fsx_ontap_response_of_yojson
      ~error_deserializer

  let request context (request : update_location_fsx_ontap_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_location_fsx_ontap_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateLocationFsxOpenZfs = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.datasync#InternalException"
    | `InvalidRequestException _ -> "com.amazonaws.datasync#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_location_fsx_open_zfs_request) -> [])
      ~input_serializer:(fun (request : update_location_fsx_open_zfs_request) ->
        Json_serializers.update_location_fsx_open_zfs_request_to_yojson request)
      ~shape_name:"FmrsService.UpdateLocationFsxOpenZfs" ~service
      ~output_deserializer:Json_deserializers.update_location_fsx_open_zfs_response_of_yojson
      ~error_deserializer

  let request context (request : update_location_fsx_open_zfs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_location_fsx_open_zfs_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateLocationFsxWindows = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.datasync#InternalException"
    | `InvalidRequestException _ -> "com.amazonaws.datasync#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_location_fsx_windows_request) -> [])
      ~input_serializer:(fun (request : update_location_fsx_windows_request) ->
        Json_serializers.update_location_fsx_windows_request_to_yojson request)
      ~shape_name:"FmrsService.UpdateLocationFsxWindows" ~service
      ~output_deserializer:Json_deserializers.update_location_fsx_windows_response_of_yojson
      ~error_deserializer

  let request context (request : update_location_fsx_windows_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_location_fsx_windows_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateLocationHdfs = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.datasync#InternalException"
    | `InvalidRequestException _ -> "com.amazonaws.datasync#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_location_hdfs_request) -> [])
      ~input_serializer:(fun (request : update_location_hdfs_request) ->
        Json_serializers.update_location_hdfs_request_to_yojson request)
      ~shape_name:"FmrsService.UpdateLocationHdfs" ~service
      ~output_deserializer:Json_deserializers.update_location_hdfs_response_of_yojson
      ~error_deserializer

  let request context (request : update_location_hdfs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_location_hdfs_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateLocationNfs = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.datasync#InternalException"
    | `InvalidRequestException _ -> "com.amazonaws.datasync#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_location_nfs_request) -> [])
      ~input_serializer:(fun (request : update_location_nfs_request) ->
        Json_serializers.update_location_nfs_request_to_yojson request)
      ~shape_name:"FmrsService.UpdateLocationNfs" ~service
      ~output_deserializer:Json_deserializers.update_location_nfs_response_of_yojson
      ~error_deserializer

  let request context (request : update_location_nfs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_location_nfs_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateLocationObjectStorage = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.datasync#InternalException"
    | `InvalidRequestException _ -> "com.amazonaws.datasync#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_location_object_storage_request) -> [])
      ~input_serializer:(fun (request : update_location_object_storage_request) ->
        Json_serializers.update_location_object_storage_request_to_yojson request)
      ~shape_name:"FmrsService.UpdateLocationObjectStorage" ~service
      ~output_deserializer:Json_deserializers.update_location_object_storage_response_of_yojson
      ~error_deserializer

  let request context (request : update_location_object_storage_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_location_object_storage_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateLocationS3 = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.datasync#InternalException"
    | `InvalidRequestException _ -> "com.amazonaws.datasync#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_location_s3_request) -> [])
      ~input_serializer:(fun (request : update_location_s3_request) ->
        Json_serializers.update_location_s3_request_to_yojson request)
      ~shape_name:"FmrsService.UpdateLocationS3" ~service
      ~output_deserializer:Json_deserializers.update_location_s3_response_of_yojson
      ~error_deserializer

  let request context (request : update_location_s3_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_location_s3_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateLocationSmb = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.datasync#InternalException"
    | `InvalidRequestException _ -> "com.amazonaws.datasync#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_location_smb_request) -> [])
      ~input_serializer:(fun (request : update_location_smb_request) ->
        Json_serializers.update_location_smb_request_to_yojson request)
      ~shape_name:"FmrsService.UpdateLocationSmb" ~service
      ~output_deserializer:Json_deserializers.update_location_smb_response_of_yojson
      ~error_deserializer

  let request context (request : update_location_smb_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_location_smb_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateTask = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.datasync#InternalException"
    | `InvalidRequestException _ -> "com.amazonaws.datasync#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_task_request) -> [])
      ~input_serializer:(fun (request : update_task_request) ->
        Json_serializers.update_task_request_to_yojson request)
      ~shape_name:"FmrsService.UpdateTask" ~service
      ~output_deserializer:Json_deserializers.update_task_response_of_yojson ~error_deserializer

  let request context (request : update_task_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_task_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateTaskExecution = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.datasync#InternalException"
    | `InvalidRequestException _ -> "com.amazonaws.datasync#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_task_execution_request) -> [])
      ~input_serializer:(fun (request : update_task_execution_request) ->
        Json_serializers.update_task_execution_request_to_yojson request)
      ~shape_name:"FmrsService.UpdateTaskExecution" ~service
      ~output_deserializer:Json_deserializers.update_task_execution_response_of_yojson
      ~error_deserializer

  let request context (request : update_task_execution_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_task_execution_request) =
    Smaws_Lib.Direct.call context operation request
end
