open Types
open Service_metadata

module Errors = struct
  type t =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception
    | `ConflictException of conflict_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception ]

  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.mailmanager#AccessDeniedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.mailmanager#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.mailmanager#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.mailmanager#ValidationException"
    | `ConflictException _ -> "com.amazonaws.mailmanager#ConflictException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.mailmanager#ServiceQuotaExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)
end

module CreateAddressListImportJob = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_address_list_import_job_request) -> [])
      ~input_serializer:(fun (request : create_address_list_import_job_request) ->
        Json_serializers.create_address_list_import_job_request_to_yojson request)
      ~shape_name:"MailManagerSvc.CreateAddressListImportJob" ~service
      ~output_deserializer:Json_deserializers.create_address_list_import_job_response_of_yojson
      ~error_deserializer

  let request context (request : create_address_list_import_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_address_list_import_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeregisterMemberFromAddressList = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : deregister_member_from_address_list_request) -> [])
      ~input_serializer:(fun (request : deregister_member_from_address_list_request) ->
        Json_serializers.deregister_member_from_address_list_request_to_yojson request)
      ~shape_name:"MailManagerSvc.DeregisterMemberFromAddressList" ~service
      ~output_deserializer:Json_deserializers.deregister_member_from_address_list_response_of_yojson
      ~error_deserializer

  let request context (request : deregister_member_from_address_list_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : deregister_member_from_address_list_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetAddressListImportJob = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_address_list_import_job_request) -> [])
      ~input_serializer:(fun (request : get_address_list_import_job_request) ->
        Json_serializers.get_address_list_import_job_request_to_yojson request)
      ~shape_name:"MailManagerSvc.GetAddressListImportJob" ~service
      ~output_deserializer:Json_deserializers.get_address_list_import_job_response_of_yojson
      ~error_deserializer

  let request context (request : get_address_list_import_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_address_list_import_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetArchiveExport = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_archive_export_request) -> [])
      ~input_serializer:(fun (request : get_archive_export_request) ->
        Json_serializers.get_archive_export_request_to_yojson request)
      ~shape_name:"MailManagerSvc.GetArchiveExport" ~service
      ~output_deserializer:Json_deserializers.get_archive_export_response_of_yojson
      ~error_deserializer

  let request context (request : get_archive_export_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_archive_export_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetArchiveMessage = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_archive_message_request) -> [])
      ~input_serializer:(fun (request : get_archive_message_request) ->
        Json_serializers.get_archive_message_request_to_yojson request)
      ~shape_name:"MailManagerSvc.GetArchiveMessage" ~service
      ~output_deserializer:Json_deserializers.get_archive_message_response_of_yojson
      ~error_deserializer

  let request context (request : get_archive_message_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_archive_message_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetArchiveMessageContent = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_archive_message_content_request) -> [])
      ~input_serializer:(fun (request : get_archive_message_content_request) ->
        Json_serializers.get_archive_message_content_request_to_yojson request)
      ~shape_name:"MailManagerSvc.GetArchiveMessageContent" ~service
      ~output_deserializer:Json_deserializers.get_archive_message_content_response_of_yojson
      ~error_deserializer

  let request context (request : get_archive_message_content_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_archive_message_content_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetArchiveSearch = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_archive_search_request) -> [])
      ~input_serializer:(fun (request : get_archive_search_request) ->
        Json_serializers.get_archive_search_request_to_yojson request)
      ~shape_name:"MailManagerSvc.GetArchiveSearch" ~service
      ~output_deserializer:Json_deserializers.get_archive_search_response_of_yojson
      ~error_deserializer

  let request context (request : get_archive_search_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_archive_search_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetArchiveSearchResults = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_archive_search_results_request) -> [])
      ~input_serializer:(fun (request : get_archive_search_results_request) ->
        Json_serializers.get_archive_search_results_request_to_yojson request)
      ~shape_name:"MailManagerSvc.GetArchiveSearchResults" ~service
      ~output_deserializer:Json_deserializers.get_archive_search_results_response_of_yojson
      ~error_deserializer

  let request context (request : get_archive_search_results_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_archive_search_results_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetMemberOfAddressList = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_member_of_address_list_request) -> [])
      ~input_serializer:(fun (request : get_member_of_address_list_request) ->
        Json_serializers.get_member_of_address_list_request_to_yojson request)
      ~shape_name:"MailManagerSvc.GetMemberOfAddressList" ~service
      ~output_deserializer:Json_deserializers.get_member_of_address_list_response_of_yojson
      ~error_deserializer

  let request context (request : get_member_of_address_list_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_member_of_address_list_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListAddressListImportJobs = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_address_list_import_jobs_request) -> [])
      ~input_serializer:(fun (request : list_address_list_import_jobs_request) ->
        Json_serializers.list_address_list_import_jobs_request_to_yojson request)
      ~shape_name:"MailManagerSvc.ListAddressListImportJobs" ~service
      ~output_deserializer:Json_deserializers.list_address_list_import_jobs_response_of_yojson
      ~error_deserializer

  let request context (request : list_address_list_import_jobs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_address_list_import_jobs_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_address_list_import_jobs_request)
          (output : list_address_list_import_jobs_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_address_list_import_jobs_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_address_list_import_jobs_response) =
    match Some output.import_jobs with Some items -> items | None -> []
end

module ListArchiveExports = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_archive_exports_request) -> [])
      ~input_serializer:(fun (request : list_archive_exports_request) ->
        Json_serializers.list_archive_exports_request_to_yojson request)
      ~shape_name:"MailManagerSvc.ListArchiveExports" ~service
      ~output_deserializer:Json_deserializers.list_archive_exports_response_of_yojson
      ~error_deserializer

  let request context (request : list_archive_exports_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_archive_exports_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_archive_exports_request) (output : list_archive_exports_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_archive_exports_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_archive_exports_response) =
    match output.exports with Some items -> items | None -> []
end

module ListArchiveSearches = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_archive_searches_request) -> [])
      ~input_serializer:(fun (request : list_archive_searches_request) ->
        Json_serializers.list_archive_searches_request_to_yojson request)
      ~shape_name:"MailManagerSvc.ListArchiveSearches" ~service
      ~output_deserializer:Json_deserializers.list_archive_searches_response_of_yojson
      ~error_deserializer

  let request context (request : list_archive_searches_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_archive_searches_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_archive_searches_request) (output : list_archive_searches_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_archive_searches_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_archive_searches_response) =
    match output.searches with Some items -> items | None -> []
end

module ListMembersOfAddressList = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_members_of_address_list_request) -> [])
      ~input_serializer:(fun (request : list_members_of_address_list_request) ->
        Json_serializers.list_members_of_address_list_request_to_yojson request)
      ~shape_name:"MailManagerSvc.ListMembersOfAddressList" ~service
      ~output_deserializer:Json_deserializers.list_members_of_address_list_response_of_yojson
      ~error_deserializer

  let request context (request : list_members_of_address_list_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_members_of_address_list_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_members_of_address_list_request)
          (output : list_members_of_address_list_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_members_of_address_list_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_members_of_address_list_response) =
    match Some output.addresses with Some items -> items | None -> []
end

module ListTagsForResource = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_tags_for_resource_request) -> [])
      ~input_serializer:(fun (request : list_tags_for_resource_request) ->
        Json_serializers.list_tags_for_resource_request_to_yojson request)
      ~shape_name:"MailManagerSvc.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_response_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateAddonInstance = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_addon_instance_request) -> [])
      ~input_serializer:(fun (request : create_addon_instance_request) ->
        Json_serializers.create_addon_instance_request_to_yojson request)
      ~shape_name:"MailManagerSvc.CreateAddonInstance" ~service
      ~output_deserializer:Json_deserializers.create_addon_instance_response_of_yojson
      ~error_deserializer

  let request context (request : create_addon_instance_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_addon_instance_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetAddonInstance = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_addon_instance_request) -> [])
      ~input_serializer:(fun (request : get_addon_instance_request) ->
        Json_serializers.get_addon_instance_request_to_yojson request)
      ~shape_name:"MailManagerSvc.GetAddonInstance" ~service
      ~output_deserializer:Json_deserializers.get_addon_instance_response_of_yojson
      ~error_deserializer

  let request context (request : get_addon_instance_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_addon_instance_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteAddonInstance = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_addon_instance_request) -> [])
      ~input_serializer:(fun (request : delete_addon_instance_request) ->
        Json_serializers.delete_addon_instance_request_to_yojson request)
      ~shape_name:"MailManagerSvc.DeleteAddonInstance" ~service
      ~output_deserializer:Json_deserializers.delete_addon_instance_response_of_yojson
      ~error_deserializer

  let request context (request : delete_addon_instance_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_addon_instance_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListAddonInstances = struct
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_addon_instances_request) -> [])
      ~input_serializer:(fun (request : list_addon_instances_request) ->
        Json_serializers.list_addon_instances_request_to_yojson request)
      ~shape_name:"MailManagerSvc.ListAddonInstances" ~service
      ~output_deserializer:Json_deserializers.list_addon_instances_response_of_yojson
      ~error_deserializer

  let request context (request : list_addon_instances_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_addon_instances_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_addon_instances_request) (output : list_addon_instances_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_addon_instances_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_addon_instances_response) =
    match output.addon_instances with Some items -> items | None -> []
end

module CreateAddonSubscription = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_addon_subscription_request) -> [])
      ~input_serializer:(fun (request : create_addon_subscription_request) ->
        Json_serializers.create_addon_subscription_request_to_yojson request)
      ~shape_name:"MailManagerSvc.CreateAddonSubscription" ~service
      ~output_deserializer:Json_deserializers.create_addon_subscription_response_of_yojson
      ~error_deserializer

  let request context (request : create_addon_subscription_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_addon_subscription_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetAddonSubscription = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_addon_subscription_request) -> [])
      ~input_serializer:(fun (request : get_addon_subscription_request) ->
        Json_serializers.get_addon_subscription_request_to_yojson request)
      ~shape_name:"MailManagerSvc.GetAddonSubscription" ~service
      ~output_deserializer:Json_deserializers.get_addon_subscription_response_of_yojson
      ~error_deserializer

  let request context (request : get_addon_subscription_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_addon_subscription_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteAddonSubscription = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_addon_subscription_request) -> [])
      ~input_serializer:(fun (request : delete_addon_subscription_request) ->
        Json_serializers.delete_addon_subscription_request_to_yojson request)
      ~shape_name:"MailManagerSvc.DeleteAddonSubscription" ~service
      ~output_deserializer:Json_deserializers.delete_addon_subscription_response_of_yojson
      ~error_deserializer

  let request context (request : delete_addon_subscription_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_addon_subscription_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListAddonSubscriptions = struct
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_addon_subscriptions_request) -> [])
      ~input_serializer:(fun (request : list_addon_subscriptions_request) ->
        Json_serializers.list_addon_subscriptions_request_to_yojson request)
      ~shape_name:"MailManagerSvc.ListAddonSubscriptions" ~service
      ~output_deserializer:Json_deserializers.list_addon_subscriptions_response_of_yojson
      ~error_deserializer

  let request context (request : list_addon_subscriptions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_addon_subscriptions_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_addon_subscriptions_request)
          (output : list_addon_subscriptions_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_addon_subscriptions_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_addon_subscriptions_response) =
    match output.addon_subscriptions with Some items -> items | None -> []
end

module CreateAddressList = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_address_list_request) -> [])
      ~input_serializer:(fun (request : create_address_list_request) ->
        Json_serializers.create_address_list_request_to_yojson request)
      ~shape_name:"MailManagerSvc.CreateAddressList" ~service
      ~output_deserializer:Json_deserializers.create_address_list_response_of_yojson
      ~error_deserializer

  let request context (request : create_address_list_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_address_list_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetAddressList = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_address_list_request) -> [])
      ~input_serializer:(fun (request : get_address_list_request) ->
        Json_serializers.get_address_list_request_to_yojson request)
      ~shape_name:"MailManagerSvc.GetAddressList" ~service
      ~output_deserializer:Json_deserializers.get_address_list_response_of_yojson
      ~error_deserializer

  let request context (request : get_address_list_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_address_list_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteAddressList = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_address_list_request) -> [])
      ~input_serializer:(fun (request : delete_address_list_request) ->
        Json_serializers.delete_address_list_request_to_yojson request)
      ~shape_name:"MailManagerSvc.DeleteAddressList" ~service
      ~output_deserializer:Json_deserializers.delete_address_list_response_of_yojson
      ~error_deserializer

  let request context (request : delete_address_list_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_address_list_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListAddressLists = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_address_lists_request) -> [])
      ~input_serializer:(fun (request : list_address_lists_request) ->
        Json_serializers.list_address_lists_request_to_yojson request)
      ~shape_name:"MailManagerSvc.ListAddressLists" ~service
      ~output_deserializer:Json_deserializers.list_address_lists_response_of_yojson
      ~error_deserializer

  let request context (request : list_address_lists_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_address_lists_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_address_lists_request) (output : list_address_lists_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_address_lists_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_address_lists_response) =
    match Some output.address_lists with Some items -> items | None -> []
end

module CreateArchive = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_archive_request) -> [])
      ~input_serializer:(fun (request : create_archive_request) ->
        Json_serializers.create_archive_request_to_yojson request)
      ~shape_name:"MailManagerSvc.CreateArchive" ~service
      ~output_deserializer:Json_deserializers.create_archive_response_of_yojson ~error_deserializer

  let request context (request : create_archive_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_archive_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetArchive = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_archive_request) -> [])
      ~input_serializer:(fun (request : get_archive_request) ->
        Json_serializers.get_archive_request_to_yojson request)
      ~shape_name:"MailManagerSvc.GetArchive" ~service
      ~output_deserializer:Json_deserializers.get_archive_response_of_yojson ~error_deserializer

  let request context (request : get_archive_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_archive_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteArchive = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_archive_request) -> [])
      ~input_serializer:(fun (request : delete_archive_request) ->
        Json_serializers.delete_archive_request_to_yojson request)
      ~shape_name:"MailManagerSvc.DeleteArchive" ~service
      ~output_deserializer:Json_deserializers.delete_archive_response_of_yojson ~error_deserializer

  let request context (request : delete_archive_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_archive_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListArchives = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_archives_request) -> [])
      ~input_serializer:(fun (request : list_archives_request) ->
        Json_serializers.list_archives_request_to_yojson request)
      ~shape_name:"MailManagerSvc.ListArchives" ~service
      ~output_deserializer:Json_deserializers.list_archives_response_of_yojson ~error_deserializer

  let request context (request : list_archives_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_archives_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_archives_request) (output : list_archives_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_archives_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_archives_response) =
    match Some output.archives with Some items -> items | None -> []
end

module CreateIngressPoint = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_ingress_point_request) -> [])
      ~input_serializer:(fun (request : create_ingress_point_request) ->
        Json_serializers.create_ingress_point_request_to_yojson request)
      ~shape_name:"MailManagerSvc.CreateIngressPoint" ~service
      ~output_deserializer:Json_deserializers.create_ingress_point_response_of_yojson
      ~error_deserializer

  let request context (request : create_ingress_point_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_ingress_point_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetIngressPoint = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_ingress_point_request) -> [])
      ~input_serializer:(fun (request : get_ingress_point_request) ->
        Json_serializers.get_ingress_point_request_to_yojson request)
      ~shape_name:"MailManagerSvc.GetIngressPoint" ~service
      ~output_deserializer:Json_deserializers.get_ingress_point_response_of_yojson
      ~error_deserializer

  let request context (request : get_ingress_point_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_ingress_point_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteIngressPoint = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_ingress_point_request) -> [])
      ~input_serializer:(fun (request : delete_ingress_point_request) ->
        Json_serializers.delete_ingress_point_request_to_yojson request)
      ~shape_name:"MailManagerSvc.DeleteIngressPoint" ~service
      ~output_deserializer:Json_deserializers.delete_ingress_point_response_of_yojson
      ~error_deserializer

  let request context (request : delete_ingress_point_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_ingress_point_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListIngressPoints = struct
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_ingress_points_request) -> [])
      ~input_serializer:(fun (request : list_ingress_points_request) ->
        Json_serializers.list_ingress_points_request_to_yojson request)
      ~shape_name:"MailManagerSvc.ListIngressPoints" ~service
      ~output_deserializer:Json_deserializers.list_ingress_points_response_of_yojson
      ~error_deserializer

  let request context (request : list_ingress_points_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_ingress_points_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_ingress_points_request) (output : list_ingress_points_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_ingress_points_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_ingress_points_response) =
    match output.ingress_points with Some items -> items | None -> []
end

module RegisterMemberToAddressList = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)
  let error_deserializer tree path = Errors.error_deserializer tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : register_member_to_address_list_request) -> [])
      ~input_serializer:(fun (request : register_member_to_address_list_request) ->
        Json_serializers.register_member_to_address_list_request_to_yojson request)
      ~shape_name:"MailManagerSvc.RegisterMemberToAddressList" ~service
      ~output_deserializer:Json_deserializers.register_member_to_address_list_response_of_yojson
      ~error_deserializer

  let request context (request : register_member_to_address_list_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : register_member_to_address_list_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateRelay = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_relay_request) -> [])
      ~input_serializer:(fun (request : create_relay_request) ->
        Json_serializers.create_relay_request_to_yojson request)
      ~shape_name:"MailManagerSvc.CreateRelay" ~service
      ~output_deserializer:Json_deserializers.create_relay_response_of_yojson ~error_deserializer

  let request context (request : create_relay_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_relay_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetRelay = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_relay_request) -> [])
      ~input_serializer:(fun (request : get_relay_request) ->
        Json_serializers.get_relay_request_to_yojson request)
      ~shape_name:"MailManagerSvc.GetRelay" ~service
      ~output_deserializer:Json_deserializers.get_relay_response_of_yojson ~error_deserializer

  let request context (request : get_relay_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_relay_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteRelay = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_relay_request) -> [])
      ~input_serializer:(fun (request : delete_relay_request) ->
        Json_serializers.delete_relay_request_to_yojson request)
      ~shape_name:"MailManagerSvc.DeleteRelay" ~service
      ~output_deserializer:Json_deserializers.delete_relay_response_of_yojson ~error_deserializer

  let request context (request : delete_relay_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_relay_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListRelays = struct
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_relays_request) -> [])
      ~input_serializer:(fun (request : list_relays_request) ->
        Json_serializers.list_relays_request_to_yojson request)
      ~shape_name:"MailManagerSvc.ListRelays" ~service
      ~output_deserializer:Json_deserializers.list_relays_response_of_yojson ~error_deserializer

  let request context (request : list_relays_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_relays_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_relays_request) (output : list_relays_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_relays_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_relays_response) =
    match Some output.relays with Some items -> items | None -> []
end

module CreateRuleSet = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_rule_set_request) -> [])
      ~input_serializer:(fun (request : create_rule_set_request) ->
        Json_serializers.create_rule_set_request_to_yojson request)
      ~shape_name:"MailManagerSvc.CreateRuleSet" ~service
      ~output_deserializer:Json_deserializers.create_rule_set_response_of_yojson ~error_deserializer

  let request context (request : create_rule_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_rule_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetRuleSet = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_rule_set_request) -> [])
      ~input_serializer:(fun (request : get_rule_set_request) ->
        Json_serializers.get_rule_set_request_to_yojson request)
      ~shape_name:"MailManagerSvc.GetRuleSet" ~service
      ~output_deserializer:Json_deserializers.get_rule_set_response_of_yojson ~error_deserializer

  let request context (request : get_rule_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_rule_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteRuleSet = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_rule_set_request) -> [])
      ~input_serializer:(fun (request : delete_rule_set_request) ->
        Json_serializers.delete_rule_set_request_to_yojson request)
      ~shape_name:"MailManagerSvc.DeleteRuleSet" ~service
      ~output_deserializer:Json_deserializers.delete_rule_set_response_of_yojson ~error_deserializer

  let request context (request : delete_rule_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_rule_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListRuleSets = struct
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_rule_sets_request) -> [])
      ~input_serializer:(fun (request : list_rule_sets_request) ->
        Json_serializers.list_rule_sets_request_to_yojson request)
      ~shape_name:"MailManagerSvc.ListRuleSets" ~service
      ~output_deserializer:Json_deserializers.list_rule_sets_response_of_yojson ~error_deserializer

  let request context (request : list_rule_sets_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_rule_sets_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_rule_sets_request) (output : list_rule_sets_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_rule_sets_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_rule_sets_response) =
    match Some output.rule_sets with Some items -> items | None -> []
end

module StartAddressListImportJob = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)
  let error_deserializer tree path = Errors.error_deserializer tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_address_list_import_job_request) -> [])
      ~input_serializer:(fun (request : start_address_list_import_job_request) ->
        Json_serializers.start_address_list_import_job_request_to_yojson request)
      ~shape_name:"MailManagerSvc.StartAddressListImportJob" ~service
      ~output_deserializer:Json_deserializers.start_address_list_import_job_response_of_yojson
      ~error_deserializer

  let request context (request : start_address_list_import_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_address_list_import_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartArchiveExport = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ResourceNotFoundException of resource_not_found_exception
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_archive_export_request) -> [])
      ~input_serializer:(fun (request : start_archive_export_request) ->
        Json_serializers.start_archive_export_request_to_yojson request)
      ~shape_name:"MailManagerSvc.StartArchiveExport" ~service
      ~output_deserializer:Json_deserializers.start_archive_export_response_of_yojson
      ~error_deserializer

  let request context (request : start_archive_export_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_archive_export_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartArchiveSearch = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)
  let error_deserializer tree path = Errors.error_deserializer tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_archive_search_request) -> [])
      ~input_serializer:(fun (request : start_archive_search_request) ->
        Json_serializers.start_archive_search_request_to_yojson request)
      ~shape_name:"MailManagerSvc.StartArchiveSearch" ~service
      ~output_deserializer:Json_deserializers.start_archive_search_response_of_yojson
      ~error_deserializer

  let request context (request : start_archive_search_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_archive_search_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopAddressListImportJob = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_address_list_import_job_request) -> [])
      ~input_serializer:(fun (request : stop_address_list_import_job_request) ->
        Json_serializers.stop_address_list_import_job_request_to_yojson request)
      ~shape_name:"MailManagerSvc.StopAddressListImportJob" ~service
      ~output_deserializer:Json_deserializers.stop_address_list_import_job_response_of_yojson
      ~error_deserializer

  let request context (request : stop_address_list_import_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_address_list_import_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopArchiveExport = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_archive_export_request) -> [])
      ~input_serializer:(fun (request : stop_archive_export_request) ->
        Json_serializers.stop_archive_export_request_to_yojson request)
      ~shape_name:"MailManagerSvc.StopArchiveExport" ~service
      ~output_deserializer:Json_deserializers.stop_archive_export_response_of_yojson
      ~error_deserializer

  let request context (request : stop_archive_export_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_archive_export_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopArchiveSearch = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_archive_search_request) -> [])
      ~input_serializer:(fun (request : stop_archive_search_request) ->
        Json_serializers.stop_archive_search_request_to_yojson request)
      ~shape_name:"MailManagerSvc.StopArchiveSearch" ~service
      ~output_deserializer:Json_deserializers.stop_archive_search_response_of_yojson
      ~error_deserializer

  let request context (request : stop_archive_search_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_archive_search_request) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception
    | `ValidationException of validation_exception ]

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
      ~shape_name:"MailManagerSvc.TagResource" ~service
      ~output_deserializer:Json_deserializers.tag_resource_response_of_yojson ~error_deserializer

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateTrafficPolicy = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_traffic_policy_request) -> [])
      ~input_serializer:(fun (request : create_traffic_policy_request) ->
        Json_serializers.create_traffic_policy_request_to_yojson request)
      ~shape_name:"MailManagerSvc.CreateTrafficPolicy" ~service
      ~output_deserializer:Json_deserializers.create_traffic_policy_response_of_yojson
      ~error_deserializer

  let request context (request : create_traffic_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_traffic_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetTrafficPolicy = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_traffic_policy_request) -> [])
      ~input_serializer:(fun (request : get_traffic_policy_request) ->
        Json_serializers.get_traffic_policy_request_to_yojson request)
      ~shape_name:"MailManagerSvc.GetTrafficPolicy" ~service
      ~output_deserializer:Json_deserializers.get_traffic_policy_response_of_yojson
      ~error_deserializer

  let request context (request : get_traffic_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_traffic_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteTrafficPolicy = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_traffic_policy_request) -> [])
      ~input_serializer:(fun (request : delete_traffic_policy_request) ->
        Json_serializers.delete_traffic_policy_request_to_yojson request)
      ~shape_name:"MailManagerSvc.DeleteTrafficPolicy" ~service
      ~output_deserializer:Json_deserializers.delete_traffic_policy_response_of_yojson
      ~error_deserializer

  let request context (request : delete_traffic_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_traffic_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListTrafficPolicies = struct
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_traffic_policies_request) -> [])
      ~input_serializer:(fun (request : list_traffic_policies_request) ->
        Json_serializers.list_traffic_policies_request_to_yojson request)
      ~shape_name:"MailManagerSvc.ListTrafficPolicies" ~service
      ~output_deserializer:Json_deserializers.list_traffic_policies_response_of_yojson
      ~error_deserializer

  let request context (request : list_traffic_policies_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_traffic_policies_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_traffic_policies_request) (output : list_traffic_policies_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_traffic_policies_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_traffic_policies_response) =
    match output.traffic_policies with Some items -> items | None -> []
end

module UntagResource = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : untag_resource_request) -> [])
      ~input_serializer:(fun (request : untag_resource_request) ->
        Json_serializers.untag_resource_request_to_yojson request)
      ~shape_name:"MailManagerSvc.UntagResource" ~service
      ~output_deserializer:Json_deserializers.untag_resource_response_of_yojson ~error_deserializer

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateArchive = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)
  let error_deserializer tree path = Errors.error_deserializer tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_archive_request) -> [])
      ~input_serializer:(fun (request : update_archive_request) ->
        Json_serializers.update_archive_request_to_yojson request)
      ~shape_name:"MailManagerSvc.UpdateArchive" ~service
      ~output_deserializer:Json_deserializers.update_archive_response_of_yojson ~error_deserializer

  let request context (request : update_archive_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_archive_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateIngressPoint = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_ingress_point_request) -> [])
      ~input_serializer:(fun (request : update_ingress_point_request) ->
        Json_serializers.update_ingress_point_request_to_yojson request)
      ~shape_name:"MailManagerSvc.UpdateIngressPoint" ~service
      ~output_deserializer:Json_deserializers.update_ingress_point_response_of_yojson
      ~error_deserializer

  let request context (request : update_ingress_point_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_ingress_point_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateRelay = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_relay_request) -> [])
      ~input_serializer:(fun (request : update_relay_request) ->
        Json_serializers.update_relay_request_to_yojson request)
      ~shape_name:"MailManagerSvc.UpdateRelay" ~service
      ~output_deserializer:Json_deserializers.update_relay_response_of_yojson ~error_deserializer

  let request context (request : update_relay_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_relay_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateRuleSet = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_rule_set_request) -> [])
      ~input_serializer:(fun (request : update_rule_set_request) ->
        Json_serializers.update_rule_set_request_to_yojson request)
      ~shape_name:"MailManagerSvc.UpdateRuleSet" ~service
      ~output_deserializer:Json_deserializers.update_rule_set_response_of_yojson ~error_deserializer

  let request context (request : update_rule_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_rule_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateTrafficPolicy = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_traffic_policy_request) -> [])
      ~input_serializer:(fun (request : update_traffic_policy_request) ->
        Json_serializers.update_traffic_policy_request_to_yojson request)
      ~shape_name:"MailManagerSvc.UpdateTrafficPolicy" ~service
      ~output_deserializer:Json_deserializers.update_traffic_policy_response_of_yojson
      ~error_deserializer

  let request context (request : update_traffic_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_traffic_policy_request) =
    Smaws_Lib.Direct.call context operation request
end
