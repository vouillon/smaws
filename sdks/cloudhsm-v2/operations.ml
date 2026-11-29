open Types
open Service_metadata

module CopyBackupToRegion = struct
  let error_to_string = function
    | `CloudHsmAccessDeniedException _ -> "com.amazonaws.cloudhsmv2#CloudHsmAccessDeniedException"
    | `CloudHsmInternalFailureException _ ->
        "com.amazonaws.cloudhsmv2#CloudHsmInternalFailureException"
    | `CloudHsmInvalidRequestException _ ->
        "com.amazonaws.cloudhsmv2#CloudHsmInvalidRequestException"
    | `CloudHsmResourceNotFoundException _ ->
        "com.amazonaws.cloudhsmv2#CloudHsmResourceNotFoundException"
    | `CloudHsmServiceException _ -> "com.amazonaws.cloudhsmv2#CloudHsmServiceException"
    | `CloudHsmTagException _ -> "com.amazonaws.cloudhsmv2#CloudHsmTagException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "CloudHsmAccessDeniedException" ->
          `CloudHsmAccessDeniedException
            (Json_deserializers.cloud_hsm_access_denied_exception_of_yojson tree path)
      | _, "CloudHsmInternalFailureException" ->
          `CloudHsmInternalFailureException
            (Json_deserializers.cloud_hsm_internal_failure_exception_of_yojson tree path)
      | _, "CloudHsmInvalidRequestException" ->
          `CloudHsmInvalidRequestException
            (Json_deserializers.cloud_hsm_invalid_request_exception_of_yojson tree path)
      | _, "CloudHsmResourceNotFoundException" ->
          `CloudHsmResourceNotFoundException
            (Json_deserializers.cloud_hsm_resource_not_found_exception_of_yojson tree path)
      | _, "CloudHsmServiceException" ->
          `CloudHsmServiceException
            (Json_deserializers.cloud_hsm_service_exception_of_yojson tree path)
      | _, "CloudHsmTagException" ->
          `CloudHsmTagException (Json_deserializers.cloud_hsm_tag_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : copy_backup_to_region_request) -> [])
      ~input_serializer:(fun (request : copy_backup_to_region_request) ->
        Json_serializers.copy_backup_to_region_request_to_yojson request)
      ~shape_name:"BaldrApiService.CopyBackupToRegion" ~service
      ~output_deserializer:Json_deserializers.copy_backup_to_region_response_of_yojson
      ~error_deserializer

  let request context (request : copy_backup_to_region_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : copy_backup_to_region_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateCluster = struct
  let error_to_string = function
    | `CloudHsmAccessDeniedException _ -> "com.amazonaws.cloudhsmv2#CloudHsmAccessDeniedException"
    | `CloudHsmInternalFailureException _ ->
        "com.amazonaws.cloudhsmv2#CloudHsmInternalFailureException"
    | `CloudHsmInvalidRequestException _ ->
        "com.amazonaws.cloudhsmv2#CloudHsmInvalidRequestException"
    | `CloudHsmResourceNotFoundException _ ->
        "com.amazonaws.cloudhsmv2#CloudHsmResourceNotFoundException"
    | `CloudHsmServiceException _ -> "com.amazonaws.cloudhsmv2#CloudHsmServiceException"
    | `CloudHsmTagException _ -> "com.amazonaws.cloudhsmv2#CloudHsmTagException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "CloudHsmAccessDeniedException" ->
          `CloudHsmAccessDeniedException
            (Json_deserializers.cloud_hsm_access_denied_exception_of_yojson tree path)
      | _, "CloudHsmInternalFailureException" ->
          `CloudHsmInternalFailureException
            (Json_deserializers.cloud_hsm_internal_failure_exception_of_yojson tree path)
      | _, "CloudHsmInvalidRequestException" ->
          `CloudHsmInvalidRequestException
            (Json_deserializers.cloud_hsm_invalid_request_exception_of_yojson tree path)
      | _, "CloudHsmResourceNotFoundException" ->
          `CloudHsmResourceNotFoundException
            (Json_deserializers.cloud_hsm_resource_not_found_exception_of_yojson tree path)
      | _, "CloudHsmServiceException" ->
          `CloudHsmServiceException
            (Json_deserializers.cloud_hsm_service_exception_of_yojson tree path)
      | _, "CloudHsmTagException" ->
          `CloudHsmTagException (Json_deserializers.cloud_hsm_tag_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_cluster_request) -> [])
      ~input_serializer:(fun (request : create_cluster_request) ->
        Json_serializers.create_cluster_request_to_yojson request)
      ~shape_name:"BaldrApiService.CreateCluster" ~service
      ~output_deserializer:Json_deserializers.create_cluster_response_of_yojson ~error_deserializer

  let request context (request : create_cluster_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_cluster_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateHsm = struct
  let error_to_string = function
    | `CloudHsmAccessDeniedException _ -> "com.amazonaws.cloudhsmv2#CloudHsmAccessDeniedException"
    | `CloudHsmInternalFailureException _ ->
        "com.amazonaws.cloudhsmv2#CloudHsmInternalFailureException"
    | `CloudHsmInvalidRequestException _ ->
        "com.amazonaws.cloudhsmv2#CloudHsmInvalidRequestException"
    | `CloudHsmResourceNotFoundException _ ->
        "com.amazonaws.cloudhsmv2#CloudHsmResourceNotFoundException"
    | `CloudHsmServiceException _ -> "com.amazonaws.cloudhsmv2#CloudHsmServiceException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "CloudHsmAccessDeniedException" ->
          `CloudHsmAccessDeniedException
            (Json_deserializers.cloud_hsm_access_denied_exception_of_yojson tree path)
      | _, "CloudHsmInternalFailureException" ->
          `CloudHsmInternalFailureException
            (Json_deserializers.cloud_hsm_internal_failure_exception_of_yojson tree path)
      | _, "CloudHsmInvalidRequestException" ->
          `CloudHsmInvalidRequestException
            (Json_deserializers.cloud_hsm_invalid_request_exception_of_yojson tree path)
      | _, "CloudHsmResourceNotFoundException" ->
          `CloudHsmResourceNotFoundException
            (Json_deserializers.cloud_hsm_resource_not_found_exception_of_yojson tree path)
      | _, "CloudHsmServiceException" ->
          `CloudHsmServiceException
            (Json_deserializers.cloud_hsm_service_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_hsm_request) -> [])
      ~input_serializer:(fun (request : create_hsm_request) ->
        Json_serializers.create_hsm_request_to_yojson request)
      ~shape_name:"BaldrApiService.CreateHsm" ~service
      ~output_deserializer:Json_deserializers.create_hsm_response_of_yojson ~error_deserializer

  let request context (request : create_hsm_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_hsm_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteBackup = struct
  let error_to_string = function
    | `CloudHsmAccessDeniedException _ -> "com.amazonaws.cloudhsmv2#CloudHsmAccessDeniedException"
    | `CloudHsmInternalFailureException _ ->
        "com.amazonaws.cloudhsmv2#CloudHsmInternalFailureException"
    | `CloudHsmInvalidRequestException _ ->
        "com.amazonaws.cloudhsmv2#CloudHsmInvalidRequestException"
    | `CloudHsmResourceNotFoundException _ ->
        "com.amazonaws.cloudhsmv2#CloudHsmResourceNotFoundException"
    | `CloudHsmServiceException _ -> "com.amazonaws.cloudhsmv2#CloudHsmServiceException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "CloudHsmAccessDeniedException" ->
          `CloudHsmAccessDeniedException
            (Json_deserializers.cloud_hsm_access_denied_exception_of_yojson tree path)
      | _, "CloudHsmInternalFailureException" ->
          `CloudHsmInternalFailureException
            (Json_deserializers.cloud_hsm_internal_failure_exception_of_yojson tree path)
      | _, "CloudHsmInvalidRequestException" ->
          `CloudHsmInvalidRequestException
            (Json_deserializers.cloud_hsm_invalid_request_exception_of_yojson tree path)
      | _, "CloudHsmResourceNotFoundException" ->
          `CloudHsmResourceNotFoundException
            (Json_deserializers.cloud_hsm_resource_not_found_exception_of_yojson tree path)
      | _, "CloudHsmServiceException" ->
          `CloudHsmServiceException
            (Json_deserializers.cloud_hsm_service_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_backup_request) -> [])
      ~input_serializer:(fun (request : delete_backup_request) ->
        Json_serializers.delete_backup_request_to_yojson request)
      ~shape_name:"BaldrApiService.DeleteBackup" ~service
      ~output_deserializer:Json_deserializers.delete_backup_response_of_yojson ~error_deserializer

  let request context (request : delete_backup_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_backup_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteCluster = struct
  let error_to_string = function
    | `CloudHsmAccessDeniedException _ -> "com.amazonaws.cloudhsmv2#CloudHsmAccessDeniedException"
    | `CloudHsmInternalFailureException _ ->
        "com.amazonaws.cloudhsmv2#CloudHsmInternalFailureException"
    | `CloudHsmInvalidRequestException _ ->
        "com.amazonaws.cloudhsmv2#CloudHsmInvalidRequestException"
    | `CloudHsmResourceNotFoundException _ ->
        "com.amazonaws.cloudhsmv2#CloudHsmResourceNotFoundException"
    | `CloudHsmServiceException _ -> "com.amazonaws.cloudhsmv2#CloudHsmServiceException"
    | `CloudHsmTagException _ -> "com.amazonaws.cloudhsmv2#CloudHsmTagException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "CloudHsmAccessDeniedException" ->
          `CloudHsmAccessDeniedException
            (Json_deserializers.cloud_hsm_access_denied_exception_of_yojson tree path)
      | _, "CloudHsmInternalFailureException" ->
          `CloudHsmInternalFailureException
            (Json_deserializers.cloud_hsm_internal_failure_exception_of_yojson tree path)
      | _, "CloudHsmInvalidRequestException" ->
          `CloudHsmInvalidRequestException
            (Json_deserializers.cloud_hsm_invalid_request_exception_of_yojson tree path)
      | _, "CloudHsmResourceNotFoundException" ->
          `CloudHsmResourceNotFoundException
            (Json_deserializers.cloud_hsm_resource_not_found_exception_of_yojson tree path)
      | _, "CloudHsmServiceException" ->
          `CloudHsmServiceException
            (Json_deserializers.cloud_hsm_service_exception_of_yojson tree path)
      | _, "CloudHsmTagException" ->
          `CloudHsmTagException (Json_deserializers.cloud_hsm_tag_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_cluster_request) -> [])
      ~input_serializer:(fun (request : delete_cluster_request) ->
        Json_serializers.delete_cluster_request_to_yojson request)
      ~shape_name:"BaldrApiService.DeleteCluster" ~service
      ~output_deserializer:Json_deserializers.delete_cluster_response_of_yojson ~error_deserializer

  let request context (request : delete_cluster_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_cluster_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteHsm = struct
  let error_to_string = function
    | `CloudHsmAccessDeniedException _ -> "com.amazonaws.cloudhsmv2#CloudHsmAccessDeniedException"
    | `CloudHsmInternalFailureException _ ->
        "com.amazonaws.cloudhsmv2#CloudHsmInternalFailureException"
    | `CloudHsmInvalidRequestException _ ->
        "com.amazonaws.cloudhsmv2#CloudHsmInvalidRequestException"
    | `CloudHsmResourceNotFoundException _ ->
        "com.amazonaws.cloudhsmv2#CloudHsmResourceNotFoundException"
    | `CloudHsmServiceException _ -> "com.amazonaws.cloudhsmv2#CloudHsmServiceException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "CloudHsmAccessDeniedException" ->
          `CloudHsmAccessDeniedException
            (Json_deserializers.cloud_hsm_access_denied_exception_of_yojson tree path)
      | _, "CloudHsmInternalFailureException" ->
          `CloudHsmInternalFailureException
            (Json_deserializers.cloud_hsm_internal_failure_exception_of_yojson tree path)
      | _, "CloudHsmInvalidRequestException" ->
          `CloudHsmInvalidRequestException
            (Json_deserializers.cloud_hsm_invalid_request_exception_of_yojson tree path)
      | _, "CloudHsmResourceNotFoundException" ->
          `CloudHsmResourceNotFoundException
            (Json_deserializers.cloud_hsm_resource_not_found_exception_of_yojson tree path)
      | _, "CloudHsmServiceException" ->
          `CloudHsmServiceException
            (Json_deserializers.cloud_hsm_service_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_hsm_request) -> [])
      ~input_serializer:(fun (request : delete_hsm_request) ->
        Json_serializers.delete_hsm_request_to_yojson request)
      ~shape_name:"BaldrApiService.DeleteHsm" ~service
      ~output_deserializer:Json_deserializers.delete_hsm_response_of_yojson ~error_deserializer

  let request context (request : delete_hsm_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_hsm_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteResourcePolicy = struct
  let error_to_string = function
    | `CloudHsmAccessDeniedException _ -> "com.amazonaws.cloudhsmv2#CloudHsmAccessDeniedException"
    | `CloudHsmInternalFailureException _ ->
        "com.amazonaws.cloudhsmv2#CloudHsmInternalFailureException"
    | `CloudHsmInvalidRequestException _ ->
        "com.amazonaws.cloudhsmv2#CloudHsmInvalidRequestException"
    | `CloudHsmResourceNotFoundException _ ->
        "com.amazonaws.cloudhsmv2#CloudHsmResourceNotFoundException"
    | `CloudHsmServiceException _ -> "com.amazonaws.cloudhsmv2#CloudHsmServiceException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "CloudHsmAccessDeniedException" ->
          `CloudHsmAccessDeniedException
            (Json_deserializers.cloud_hsm_access_denied_exception_of_yojson tree path)
      | _, "CloudHsmInternalFailureException" ->
          `CloudHsmInternalFailureException
            (Json_deserializers.cloud_hsm_internal_failure_exception_of_yojson tree path)
      | _, "CloudHsmInvalidRequestException" ->
          `CloudHsmInvalidRequestException
            (Json_deserializers.cloud_hsm_invalid_request_exception_of_yojson tree path)
      | _, "CloudHsmResourceNotFoundException" ->
          `CloudHsmResourceNotFoundException
            (Json_deserializers.cloud_hsm_resource_not_found_exception_of_yojson tree path)
      | _, "CloudHsmServiceException" ->
          `CloudHsmServiceException
            (Json_deserializers.cloud_hsm_service_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_resource_policy_request) -> [])
      ~input_serializer:(fun (request : delete_resource_policy_request) ->
        Json_serializers.delete_resource_policy_request_to_yojson request)
      ~shape_name:"BaldrApiService.DeleteResourcePolicy" ~service
      ~output_deserializer:Json_deserializers.delete_resource_policy_response_of_yojson
      ~error_deserializer

  let request context (request : delete_resource_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_resource_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeBackups = struct
  let error_to_string = function
    | `CloudHsmAccessDeniedException _ -> "com.amazonaws.cloudhsmv2#CloudHsmAccessDeniedException"
    | `CloudHsmInternalFailureException _ ->
        "com.amazonaws.cloudhsmv2#CloudHsmInternalFailureException"
    | `CloudHsmInvalidRequestException _ ->
        "com.amazonaws.cloudhsmv2#CloudHsmInvalidRequestException"
    | `CloudHsmResourceNotFoundException _ ->
        "com.amazonaws.cloudhsmv2#CloudHsmResourceNotFoundException"
    | `CloudHsmServiceException _ -> "com.amazonaws.cloudhsmv2#CloudHsmServiceException"
    | `CloudHsmTagException _ -> "com.amazonaws.cloudhsmv2#CloudHsmTagException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "CloudHsmAccessDeniedException" ->
          `CloudHsmAccessDeniedException
            (Json_deserializers.cloud_hsm_access_denied_exception_of_yojson tree path)
      | _, "CloudHsmInternalFailureException" ->
          `CloudHsmInternalFailureException
            (Json_deserializers.cloud_hsm_internal_failure_exception_of_yojson tree path)
      | _, "CloudHsmInvalidRequestException" ->
          `CloudHsmInvalidRequestException
            (Json_deserializers.cloud_hsm_invalid_request_exception_of_yojson tree path)
      | _, "CloudHsmResourceNotFoundException" ->
          `CloudHsmResourceNotFoundException
            (Json_deserializers.cloud_hsm_resource_not_found_exception_of_yojson tree path)
      | _, "CloudHsmServiceException" ->
          `CloudHsmServiceException
            (Json_deserializers.cloud_hsm_service_exception_of_yojson tree path)
      | _, "CloudHsmTagException" ->
          `CloudHsmTagException (Json_deserializers.cloud_hsm_tag_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_backups_request) -> [])
      ~input_serializer:(fun (request : describe_backups_request) ->
        Json_serializers.describe_backups_request_to_yojson request)
      ~shape_name:"BaldrApiService.DescribeBackups" ~service
      ~output_deserializer:Json_deserializers.describe_backups_response_of_yojson
      ~error_deserializer

  let request context (request : describe_backups_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_backups_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_backups_request) (output : describe_backups_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_backups_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module DescribeClusters = struct
  let error_to_string = function
    | `CloudHsmAccessDeniedException _ -> "com.amazonaws.cloudhsmv2#CloudHsmAccessDeniedException"
    | `CloudHsmInternalFailureException _ ->
        "com.amazonaws.cloudhsmv2#CloudHsmInternalFailureException"
    | `CloudHsmInvalidRequestException _ ->
        "com.amazonaws.cloudhsmv2#CloudHsmInvalidRequestException"
    | `CloudHsmServiceException _ -> "com.amazonaws.cloudhsmv2#CloudHsmServiceException"
    | `CloudHsmTagException _ -> "com.amazonaws.cloudhsmv2#CloudHsmTagException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "CloudHsmAccessDeniedException" ->
          `CloudHsmAccessDeniedException
            (Json_deserializers.cloud_hsm_access_denied_exception_of_yojson tree path)
      | _, "CloudHsmInternalFailureException" ->
          `CloudHsmInternalFailureException
            (Json_deserializers.cloud_hsm_internal_failure_exception_of_yojson tree path)
      | _, "CloudHsmInvalidRequestException" ->
          `CloudHsmInvalidRequestException
            (Json_deserializers.cloud_hsm_invalid_request_exception_of_yojson tree path)
      | _, "CloudHsmServiceException" ->
          `CloudHsmServiceException
            (Json_deserializers.cloud_hsm_service_exception_of_yojson tree path)
      | _, "CloudHsmTagException" ->
          `CloudHsmTagException (Json_deserializers.cloud_hsm_tag_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_clusters_request) -> [])
      ~input_serializer:(fun (request : describe_clusters_request) ->
        Json_serializers.describe_clusters_request_to_yojson request)
      ~shape_name:"BaldrApiService.DescribeClusters" ~service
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
end

module GetResourcePolicy = struct
  let error_to_string = function
    | `CloudHsmAccessDeniedException _ -> "com.amazonaws.cloudhsmv2#CloudHsmAccessDeniedException"
    | `CloudHsmInternalFailureException _ ->
        "com.amazonaws.cloudhsmv2#CloudHsmInternalFailureException"
    | `CloudHsmInvalidRequestException _ ->
        "com.amazonaws.cloudhsmv2#CloudHsmInvalidRequestException"
    | `CloudHsmResourceNotFoundException _ ->
        "com.amazonaws.cloudhsmv2#CloudHsmResourceNotFoundException"
    | `CloudHsmServiceException _ -> "com.amazonaws.cloudhsmv2#CloudHsmServiceException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "CloudHsmAccessDeniedException" ->
          `CloudHsmAccessDeniedException
            (Json_deserializers.cloud_hsm_access_denied_exception_of_yojson tree path)
      | _, "CloudHsmInternalFailureException" ->
          `CloudHsmInternalFailureException
            (Json_deserializers.cloud_hsm_internal_failure_exception_of_yojson tree path)
      | _, "CloudHsmInvalidRequestException" ->
          `CloudHsmInvalidRequestException
            (Json_deserializers.cloud_hsm_invalid_request_exception_of_yojson tree path)
      | _, "CloudHsmResourceNotFoundException" ->
          `CloudHsmResourceNotFoundException
            (Json_deserializers.cloud_hsm_resource_not_found_exception_of_yojson tree path)
      | _, "CloudHsmServiceException" ->
          `CloudHsmServiceException
            (Json_deserializers.cloud_hsm_service_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_resource_policy_request) -> [])
      ~input_serializer:(fun (request : get_resource_policy_request) ->
        Json_serializers.get_resource_policy_request_to_yojson request)
      ~shape_name:"BaldrApiService.GetResourcePolicy" ~service
      ~output_deserializer:Json_deserializers.get_resource_policy_response_of_yojson
      ~error_deserializer

  let request context (request : get_resource_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_resource_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module InitializeCluster = struct
  let error_to_string = function
    | `CloudHsmAccessDeniedException _ -> "com.amazonaws.cloudhsmv2#CloudHsmAccessDeniedException"
    | `CloudHsmInternalFailureException _ ->
        "com.amazonaws.cloudhsmv2#CloudHsmInternalFailureException"
    | `CloudHsmInvalidRequestException _ ->
        "com.amazonaws.cloudhsmv2#CloudHsmInvalidRequestException"
    | `CloudHsmResourceNotFoundException _ ->
        "com.amazonaws.cloudhsmv2#CloudHsmResourceNotFoundException"
    | `CloudHsmServiceException _ -> "com.amazonaws.cloudhsmv2#CloudHsmServiceException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "CloudHsmAccessDeniedException" ->
          `CloudHsmAccessDeniedException
            (Json_deserializers.cloud_hsm_access_denied_exception_of_yojson tree path)
      | _, "CloudHsmInternalFailureException" ->
          `CloudHsmInternalFailureException
            (Json_deserializers.cloud_hsm_internal_failure_exception_of_yojson tree path)
      | _, "CloudHsmInvalidRequestException" ->
          `CloudHsmInvalidRequestException
            (Json_deserializers.cloud_hsm_invalid_request_exception_of_yojson tree path)
      | _, "CloudHsmResourceNotFoundException" ->
          `CloudHsmResourceNotFoundException
            (Json_deserializers.cloud_hsm_resource_not_found_exception_of_yojson tree path)
      | _, "CloudHsmServiceException" ->
          `CloudHsmServiceException
            (Json_deserializers.cloud_hsm_service_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : initialize_cluster_request) -> [])
      ~input_serializer:(fun (request : initialize_cluster_request) ->
        Json_serializers.initialize_cluster_request_to_yojson request)
      ~shape_name:"BaldrApiService.InitializeCluster" ~service
      ~output_deserializer:Json_deserializers.initialize_cluster_response_of_yojson
      ~error_deserializer

  let request context (request : initialize_cluster_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : initialize_cluster_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListTags = struct
  let error_to_string = function
    | `CloudHsmAccessDeniedException _ -> "com.amazonaws.cloudhsmv2#CloudHsmAccessDeniedException"
    | `CloudHsmInternalFailureException _ ->
        "com.amazonaws.cloudhsmv2#CloudHsmInternalFailureException"
    | `CloudHsmInvalidRequestException _ ->
        "com.amazonaws.cloudhsmv2#CloudHsmInvalidRequestException"
    | `CloudHsmResourceNotFoundException _ ->
        "com.amazonaws.cloudhsmv2#CloudHsmResourceNotFoundException"
    | `CloudHsmServiceException _ -> "com.amazonaws.cloudhsmv2#CloudHsmServiceException"
    | `CloudHsmTagException _ -> "com.amazonaws.cloudhsmv2#CloudHsmTagException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "CloudHsmAccessDeniedException" ->
          `CloudHsmAccessDeniedException
            (Json_deserializers.cloud_hsm_access_denied_exception_of_yojson tree path)
      | _, "CloudHsmInternalFailureException" ->
          `CloudHsmInternalFailureException
            (Json_deserializers.cloud_hsm_internal_failure_exception_of_yojson tree path)
      | _, "CloudHsmInvalidRequestException" ->
          `CloudHsmInvalidRequestException
            (Json_deserializers.cloud_hsm_invalid_request_exception_of_yojson tree path)
      | _, "CloudHsmResourceNotFoundException" ->
          `CloudHsmResourceNotFoundException
            (Json_deserializers.cloud_hsm_resource_not_found_exception_of_yojson tree path)
      | _, "CloudHsmServiceException" ->
          `CloudHsmServiceException
            (Json_deserializers.cloud_hsm_service_exception_of_yojson tree path)
      | _, "CloudHsmTagException" ->
          `CloudHsmTagException (Json_deserializers.cloud_hsm_tag_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_tags_request) -> [])
      ~input_serializer:(fun (request : list_tags_request) ->
        Json_serializers.list_tags_request_to_yojson request)
      ~shape_name:"BaldrApiService.ListTags" ~service
      ~output_deserializer:Json_deserializers.list_tags_response_of_yojson ~error_deserializer

  let request context (request : list_tags_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_tags_request) (output : list_tags_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_tags_request) = Smaws_Lib.Direct.pages context paginator input
end

module ModifyBackupAttributes = struct
  let error_to_string = function
    | `CloudHsmAccessDeniedException _ -> "com.amazonaws.cloudhsmv2#CloudHsmAccessDeniedException"
    | `CloudHsmInternalFailureException _ ->
        "com.amazonaws.cloudhsmv2#CloudHsmInternalFailureException"
    | `CloudHsmInvalidRequestException _ ->
        "com.amazonaws.cloudhsmv2#CloudHsmInvalidRequestException"
    | `CloudHsmResourceNotFoundException _ ->
        "com.amazonaws.cloudhsmv2#CloudHsmResourceNotFoundException"
    | `CloudHsmServiceException _ -> "com.amazonaws.cloudhsmv2#CloudHsmServiceException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "CloudHsmAccessDeniedException" ->
          `CloudHsmAccessDeniedException
            (Json_deserializers.cloud_hsm_access_denied_exception_of_yojson tree path)
      | _, "CloudHsmInternalFailureException" ->
          `CloudHsmInternalFailureException
            (Json_deserializers.cloud_hsm_internal_failure_exception_of_yojson tree path)
      | _, "CloudHsmInvalidRequestException" ->
          `CloudHsmInvalidRequestException
            (Json_deserializers.cloud_hsm_invalid_request_exception_of_yojson tree path)
      | _, "CloudHsmResourceNotFoundException" ->
          `CloudHsmResourceNotFoundException
            (Json_deserializers.cloud_hsm_resource_not_found_exception_of_yojson tree path)
      | _, "CloudHsmServiceException" ->
          `CloudHsmServiceException
            (Json_deserializers.cloud_hsm_service_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : modify_backup_attributes_request) -> [])
      ~input_serializer:(fun (request : modify_backup_attributes_request) ->
        Json_serializers.modify_backup_attributes_request_to_yojson request)
      ~shape_name:"BaldrApiService.ModifyBackupAttributes" ~service
      ~output_deserializer:Json_deserializers.modify_backup_attributes_response_of_yojson
      ~error_deserializer

  let request context (request : modify_backup_attributes_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_backup_attributes_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyCluster = struct
  let error_to_string = function
    | `CloudHsmAccessDeniedException _ -> "com.amazonaws.cloudhsmv2#CloudHsmAccessDeniedException"
    | `CloudHsmInternalFailureException _ ->
        "com.amazonaws.cloudhsmv2#CloudHsmInternalFailureException"
    | `CloudHsmInvalidRequestException _ ->
        "com.amazonaws.cloudhsmv2#CloudHsmInvalidRequestException"
    | `CloudHsmResourceNotFoundException _ ->
        "com.amazonaws.cloudhsmv2#CloudHsmResourceNotFoundException"
    | `CloudHsmServiceException _ -> "com.amazonaws.cloudhsmv2#CloudHsmServiceException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "CloudHsmAccessDeniedException" ->
          `CloudHsmAccessDeniedException
            (Json_deserializers.cloud_hsm_access_denied_exception_of_yojson tree path)
      | _, "CloudHsmInternalFailureException" ->
          `CloudHsmInternalFailureException
            (Json_deserializers.cloud_hsm_internal_failure_exception_of_yojson tree path)
      | _, "CloudHsmInvalidRequestException" ->
          `CloudHsmInvalidRequestException
            (Json_deserializers.cloud_hsm_invalid_request_exception_of_yojson tree path)
      | _, "CloudHsmResourceNotFoundException" ->
          `CloudHsmResourceNotFoundException
            (Json_deserializers.cloud_hsm_resource_not_found_exception_of_yojson tree path)
      | _, "CloudHsmServiceException" ->
          `CloudHsmServiceException
            (Json_deserializers.cloud_hsm_service_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : modify_cluster_request) -> [])
      ~input_serializer:(fun (request : modify_cluster_request) ->
        Json_serializers.modify_cluster_request_to_yojson request)
      ~shape_name:"BaldrApiService.ModifyCluster" ~service
      ~output_deserializer:Json_deserializers.modify_cluster_response_of_yojson ~error_deserializer

  let request context (request : modify_cluster_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_cluster_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutResourcePolicy = struct
  let error_to_string = function
    | `CloudHsmAccessDeniedException _ -> "com.amazonaws.cloudhsmv2#CloudHsmAccessDeniedException"
    | `CloudHsmInternalFailureException _ ->
        "com.amazonaws.cloudhsmv2#CloudHsmInternalFailureException"
    | `CloudHsmInvalidRequestException _ ->
        "com.amazonaws.cloudhsmv2#CloudHsmInvalidRequestException"
    | `CloudHsmResourceNotFoundException _ ->
        "com.amazonaws.cloudhsmv2#CloudHsmResourceNotFoundException"
    | `CloudHsmServiceException _ -> "com.amazonaws.cloudhsmv2#CloudHsmServiceException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "CloudHsmAccessDeniedException" ->
          `CloudHsmAccessDeniedException
            (Json_deserializers.cloud_hsm_access_denied_exception_of_yojson tree path)
      | _, "CloudHsmInternalFailureException" ->
          `CloudHsmInternalFailureException
            (Json_deserializers.cloud_hsm_internal_failure_exception_of_yojson tree path)
      | _, "CloudHsmInvalidRequestException" ->
          `CloudHsmInvalidRequestException
            (Json_deserializers.cloud_hsm_invalid_request_exception_of_yojson tree path)
      | _, "CloudHsmResourceNotFoundException" ->
          `CloudHsmResourceNotFoundException
            (Json_deserializers.cloud_hsm_resource_not_found_exception_of_yojson tree path)
      | _, "CloudHsmServiceException" ->
          `CloudHsmServiceException
            (Json_deserializers.cloud_hsm_service_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_resource_policy_request) -> [])
      ~input_serializer:(fun (request : put_resource_policy_request) ->
        Json_serializers.put_resource_policy_request_to_yojson request)
      ~shape_name:"BaldrApiService.PutResourcePolicy" ~service
      ~output_deserializer:Json_deserializers.put_resource_policy_response_of_yojson
      ~error_deserializer

  let request context (request : put_resource_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_resource_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module RestoreBackup = struct
  let error_to_string = function
    | `CloudHsmAccessDeniedException _ -> "com.amazonaws.cloudhsmv2#CloudHsmAccessDeniedException"
    | `CloudHsmInternalFailureException _ ->
        "com.amazonaws.cloudhsmv2#CloudHsmInternalFailureException"
    | `CloudHsmInvalidRequestException _ ->
        "com.amazonaws.cloudhsmv2#CloudHsmInvalidRequestException"
    | `CloudHsmResourceNotFoundException _ ->
        "com.amazonaws.cloudhsmv2#CloudHsmResourceNotFoundException"
    | `CloudHsmServiceException _ -> "com.amazonaws.cloudhsmv2#CloudHsmServiceException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "CloudHsmAccessDeniedException" ->
          `CloudHsmAccessDeniedException
            (Json_deserializers.cloud_hsm_access_denied_exception_of_yojson tree path)
      | _, "CloudHsmInternalFailureException" ->
          `CloudHsmInternalFailureException
            (Json_deserializers.cloud_hsm_internal_failure_exception_of_yojson tree path)
      | _, "CloudHsmInvalidRequestException" ->
          `CloudHsmInvalidRequestException
            (Json_deserializers.cloud_hsm_invalid_request_exception_of_yojson tree path)
      | _, "CloudHsmResourceNotFoundException" ->
          `CloudHsmResourceNotFoundException
            (Json_deserializers.cloud_hsm_resource_not_found_exception_of_yojson tree path)
      | _, "CloudHsmServiceException" ->
          `CloudHsmServiceException
            (Json_deserializers.cloud_hsm_service_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : restore_backup_request) -> [])
      ~input_serializer:(fun (request : restore_backup_request) ->
        Json_serializers.restore_backup_request_to_yojson request)
      ~shape_name:"BaldrApiService.RestoreBackup" ~service
      ~output_deserializer:Json_deserializers.restore_backup_response_of_yojson ~error_deserializer

  let request context (request : restore_backup_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : restore_backup_request) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  let error_to_string = function
    | `CloudHsmAccessDeniedException _ -> "com.amazonaws.cloudhsmv2#CloudHsmAccessDeniedException"
    | `CloudHsmInternalFailureException _ ->
        "com.amazonaws.cloudhsmv2#CloudHsmInternalFailureException"
    | `CloudHsmInvalidRequestException _ ->
        "com.amazonaws.cloudhsmv2#CloudHsmInvalidRequestException"
    | `CloudHsmResourceLimitExceededException _ ->
        "com.amazonaws.cloudhsmv2#CloudHsmResourceLimitExceededException"
    | `CloudHsmResourceNotFoundException _ ->
        "com.amazonaws.cloudhsmv2#CloudHsmResourceNotFoundException"
    | `CloudHsmServiceException _ -> "com.amazonaws.cloudhsmv2#CloudHsmServiceException"
    | `CloudHsmTagException _ -> "com.amazonaws.cloudhsmv2#CloudHsmTagException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "CloudHsmAccessDeniedException" ->
          `CloudHsmAccessDeniedException
            (Json_deserializers.cloud_hsm_access_denied_exception_of_yojson tree path)
      | _, "CloudHsmInternalFailureException" ->
          `CloudHsmInternalFailureException
            (Json_deserializers.cloud_hsm_internal_failure_exception_of_yojson tree path)
      | _, "CloudHsmInvalidRequestException" ->
          `CloudHsmInvalidRequestException
            (Json_deserializers.cloud_hsm_invalid_request_exception_of_yojson tree path)
      | _, "CloudHsmResourceLimitExceededException" ->
          `CloudHsmResourceLimitExceededException
            (Json_deserializers.cloud_hsm_resource_limit_exceeded_exception_of_yojson tree path)
      | _, "CloudHsmResourceNotFoundException" ->
          `CloudHsmResourceNotFoundException
            (Json_deserializers.cloud_hsm_resource_not_found_exception_of_yojson tree path)
      | _, "CloudHsmServiceException" ->
          `CloudHsmServiceException
            (Json_deserializers.cloud_hsm_service_exception_of_yojson tree path)
      | _, "CloudHsmTagException" ->
          `CloudHsmTagException (Json_deserializers.cloud_hsm_tag_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : tag_resource_request) -> [])
      ~input_serializer:(fun (request : tag_resource_request) ->
        Json_serializers.tag_resource_request_to_yojson request)
      ~shape_name:"BaldrApiService.TagResource" ~service
      ~output_deserializer:Json_deserializers.tag_resource_response_of_yojson ~error_deserializer

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  let error_to_string = function
    | `CloudHsmAccessDeniedException _ -> "com.amazonaws.cloudhsmv2#CloudHsmAccessDeniedException"
    | `CloudHsmInternalFailureException _ ->
        "com.amazonaws.cloudhsmv2#CloudHsmInternalFailureException"
    | `CloudHsmInvalidRequestException _ ->
        "com.amazonaws.cloudhsmv2#CloudHsmInvalidRequestException"
    | `CloudHsmResourceNotFoundException _ ->
        "com.amazonaws.cloudhsmv2#CloudHsmResourceNotFoundException"
    | `CloudHsmServiceException _ -> "com.amazonaws.cloudhsmv2#CloudHsmServiceException"
    | `CloudHsmTagException _ -> "com.amazonaws.cloudhsmv2#CloudHsmTagException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "CloudHsmAccessDeniedException" ->
          `CloudHsmAccessDeniedException
            (Json_deserializers.cloud_hsm_access_denied_exception_of_yojson tree path)
      | _, "CloudHsmInternalFailureException" ->
          `CloudHsmInternalFailureException
            (Json_deserializers.cloud_hsm_internal_failure_exception_of_yojson tree path)
      | _, "CloudHsmInvalidRequestException" ->
          `CloudHsmInvalidRequestException
            (Json_deserializers.cloud_hsm_invalid_request_exception_of_yojson tree path)
      | _, "CloudHsmResourceNotFoundException" ->
          `CloudHsmResourceNotFoundException
            (Json_deserializers.cloud_hsm_resource_not_found_exception_of_yojson tree path)
      | _, "CloudHsmServiceException" ->
          `CloudHsmServiceException
            (Json_deserializers.cloud_hsm_service_exception_of_yojson tree path)
      | _, "CloudHsmTagException" ->
          `CloudHsmTagException (Json_deserializers.cloud_hsm_tag_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : untag_resource_request) -> [])
      ~input_serializer:(fun (request : untag_resource_request) ->
        Json_serializers.untag_resource_request_to_yojson request)
      ~shape_name:"BaldrApiService.UntagResource" ~service
      ~output_deserializer:Json_deserializers.untag_resource_response_of_yojson ~error_deserializer

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end
