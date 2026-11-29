open Types
open Service_metadata

module Errors = struct
  type t =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception ]

  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspacesinstances#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.workspacesinstances#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.workspacesinstances#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workspacesinstances#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.workspacesinstances#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.workspacesinstances#ValidationException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.workspacesinstances#ServiceQuotaExceededException"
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
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)
end

module AssociateVolume = struct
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
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : associate_volume_request) -> [])
         ~input_serializer:(fun (request : associate_volume_request) ->
           Json_serializers.associate_volume_request_to_yojson request)
         ~shape_name:"EUCMIFrontendAPIService.AssociateVolume" ~service
         ~output_deserializer:Json_deserializers.associate_volume_response_of_yojson
         ~error_deserializer)

  let request context (request : associate_volume_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : associate_volume_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateVolume = struct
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
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : create_volume_request) -> [])
         ~input_serializer:(fun (request : create_volume_request) ->
           Json_serializers.create_volume_request_to_yojson request)
         ~shape_name:"EUCMIFrontendAPIService.CreateVolume" ~service
         ~output_deserializer:Json_deserializers.create_volume_response_of_yojson
         ~error_deserializer)

  let request context (request : create_volume_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_volume_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateWorkspaceInstance = struct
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
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : create_workspace_instance_request) -> [])
         ~input_serializer:(fun (request : create_workspace_instance_request) ->
           Json_serializers.create_workspace_instance_request_to_yojson request)
         ~shape_name:"EUCMIFrontendAPIService.CreateWorkspaceInstance" ~service
         ~output_deserializer:Json_deserializers.create_workspace_instance_response_of_yojson
         ~error_deserializer)

  let request context (request : create_workspace_instance_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_workspace_instance_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteVolume = struct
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
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : delete_volume_request) -> [])
         ~input_serializer:(fun (request : delete_volume_request) ->
           Json_serializers.delete_volume_request_to_yojson request)
         ~shape_name:"EUCMIFrontendAPIService.DeleteVolume" ~service
         ~output_deserializer:Json_deserializers.delete_volume_response_of_yojson
         ~error_deserializer)

  let request context (request : delete_volume_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_volume_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteWorkspaceInstance = struct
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
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : delete_workspace_instance_request) -> [])
         ~input_serializer:(fun (request : delete_workspace_instance_request) ->
           Json_serializers.delete_workspace_instance_request_to_yojson request)
         ~shape_name:"EUCMIFrontendAPIService.DeleteWorkspaceInstance" ~service
         ~output_deserializer:Json_deserializers.delete_workspace_instance_response_of_yojson
         ~error_deserializer)

  let request context (request : delete_workspace_instance_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_workspace_instance_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisassociateVolume = struct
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
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : disassociate_volume_request) -> [])
         ~input_serializer:(fun (request : disassociate_volume_request) ->
           Json_serializers.disassociate_volume_request_to_yojson request)
         ~shape_name:"EUCMIFrontendAPIService.DisassociateVolume" ~service
         ~output_deserializer:Json_deserializers.disassociate_volume_response_of_yojson
         ~error_deserializer)

  let request context (request : disassociate_volume_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disassociate_volume_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetWorkspaceInstance = struct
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
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : get_workspace_instance_request) -> [])
         ~input_serializer:(fun (request : get_workspace_instance_request) ->
           Json_serializers.get_workspace_instance_request_to_yojson request)
         ~shape_name:"EUCMIFrontendAPIService.GetWorkspaceInstance" ~service
         ~output_deserializer:Json_deserializers.get_workspace_instance_response_of_yojson
         ~error_deserializer)

  let request context (request : get_workspace_instance_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_workspace_instance_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListInstanceTypes = struct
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
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : list_instance_types_request) -> [])
         ~input_serializer:(fun (request : list_instance_types_request) ->
           Json_serializers.list_instance_types_request_to_yojson request)
         ~shape_name:"EUCMIFrontendAPIService.ListInstanceTypes" ~service
         ~output_deserializer:Json_deserializers.list_instance_types_response_of_yojson
         ~error_deserializer)

  let request context (request : list_instance_types_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_instance_types_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_instance_types_request) (output : list_instance_types_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_instance_types_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_instance_types_response) =
    match Some output.instance_types with Some items -> items | None -> []
end

module ListRegions = struct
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
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : list_regions_request) -> [])
         ~input_serializer:(fun (request : list_regions_request) ->
           Json_serializers.list_regions_request_to_yojson request)
         ~shape_name:"EUCMIFrontendAPIService.ListRegions" ~service
         ~output_deserializer:Json_deserializers.list_regions_response_of_yojson ~error_deserializer)

  let request context (request : list_regions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_regions_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_regions_request) (output : list_regions_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_regions_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_regions_response) =
    match Some output.regions with Some items -> items | None -> []
end

module ListTagsForResource = struct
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
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : list_tags_for_resource_request) -> [])
         ~input_serializer:(fun (request : list_tags_for_resource_request) ->
           Json_serializers.list_tags_for_resource_request_to_yojson request)
         ~shape_name:"EUCMIFrontendAPIService.ListTagsForResource" ~service
         ~output_deserializer:Json_deserializers.list_tags_for_resource_response_of_yojson
         ~error_deserializer)

  let request context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListWorkspaceInstances = struct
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
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : list_workspace_instances_request) -> [])
         ~input_serializer:(fun (request : list_workspace_instances_request) ->
           Json_serializers.list_workspace_instances_request_to_yojson request)
         ~shape_name:"EUCMIFrontendAPIService.ListWorkspaceInstances" ~service
         ~output_deserializer:Json_deserializers.list_workspace_instances_response_of_yojson
         ~error_deserializer)

  let request context (request : list_workspace_instances_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_workspace_instances_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_workspace_instances_request)
          (output : list_workspace_instances_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_workspace_instances_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_workspace_instances_response) =
    match Some output.workspace_instances with Some items -> items | None -> []
end

module TagResource = struct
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
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : tag_resource_request) -> [])
         ~input_serializer:(fun (request : tag_resource_request) ->
           Json_serializers.tag_resource_request_to_yojson request)
         ~shape_name:"EUCMIFrontendAPIService.TagResource" ~service
         ~output_deserializer:Json_deserializers.tag_resource_response_of_yojson ~error_deserializer)

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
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
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : untag_resource_request) -> [])
         ~input_serializer:(fun (request : untag_resource_request) ->
           Json_serializers.untag_resource_request_to_yojson request)
         ~shape_name:"EUCMIFrontendAPIService.UntagResource" ~service
         ~output_deserializer:Json_deserializers.untag_resource_response_of_yojson
         ~error_deserializer)

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end
