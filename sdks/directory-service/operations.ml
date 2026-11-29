open Types
open Service_metadata

module Errors = struct
  type t =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ClientException of client_exception
    | `DirectoryAlreadySharedException of directory_already_shared_exception
    | `EntityDoesNotExistException of entity_does_not_exist_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `ServiceException of service_exception
    | `DirectoryUnavailableException of directory_unavailable_exception
    | `EntityAlreadyExistsException of entity_already_exists_exception
    | `IpRouteLimitExceededException of ip_route_limit_exceeded_exception
    | `AccessDeniedException of access_denied_exception
    | `DirectoryAlreadyInRegionException of directory_already_in_region_exception
    | `DirectoryDoesNotExistException of directory_does_not_exist_exception
    | `RegionLimitExceededException of region_limit_exceeded_exception
    | `UnsupportedOperationException of unsupported_operation_exception
    | `TagLimitExceededException of tag_limit_exceeded_exception
    | `DirectoryLimitExceededException of directory_limit_exceeded_exception
    | `AuthenticationFailedException of authentication_failed_exception
    | `ADAssessmentLimitExceededException of ad_assessment_limit_exceeded_exception
    | `InsufficientPermissionsException of insufficient_permissions_exception
    | `SnapshotLimitExceededException of snapshot_limit_exceeded_exception
    | `CertificateDoesNotExistException of certificate_does_not_exist_exception
    | `CertificateInUseException of certificate_in_use_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `DisableAlreadyInProgressException of disable_already_in_progress_exception
    | `InvalidClientAuthStatusException of invalid_client_auth_status_exception
    | `DirectoryInDesiredStateException of directory_in_desired_state_exception
    | `InvalidLDAPSStatusException of invalid_ldaps_status_exception
    | `EnableAlreadyInProgressException of enable_already_in_progress_exception
    | `NoAvailableCertificateException of no_available_certificate_exception
    | `CertificateAlreadyExistsException of certificate_already_exists_exception
    | `CertificateLimitExceededException of certificate_limit_exceeded_exception
    | `InvalidCertificateException of invalid_certificate_exception
    | `InvalidPasswordException of invalid_password_exception
    | `UserDoesNotExistException of user_does_not_exist_exception
    | `InvalidTargetException of invalid_target_exception
    | `OrganizationsException of organizations_exception
    | `ShareLimitExceededException of share_limit_exceeded_exception
    | `DirectoryNotSharedException of directory_not_shared_exception
    | `DomainControllerLimitExceededException of domain_controller_limit_exceeded_exception
    | `IncompatibleSettingsException of incompatible_settings_exception
    | `UnsupportedSettingsException of unsupported_settings_exception ]

  let error_to_string = function
    | `ClientException _ -> "com.amazonaws.directoryservice#ClientException"
    | `DirectoryAlreadySharedException _ ->
        "com.amazonaws.directoryservice#DirectoryAlreadySharedException"
    | `EntityDoesNotExistException _ -> "com.amazonaws.directoryservice#EntityDoesNotExistException"
    | `InvalidParameterException _ -> "com.amazonaws.directoryservice#InvalidParameterException"
    | `ServiceException _ -> "com.amazonaws.directoryservice#ServiceException"
    | `DirectoryUnavailableException _ ->
        "com.amazonaws.directoryservice#DirectoryUnavailableException"
    | `EntityAlreadyExistsException _ ->
        "com.amazonaws.directoryservice#EntityAlreadyExistsException"
    | `IpRouteLimitExceededException _ ->
        "com.amazonaws.directoryservice#IpRouteLimitExceededException"
    | `AccessDeniedException _ -> "com.amazonaws.directoryservice#AccessDeniedException"
    | `DirectoryAlreadyInRegionException _ ->
        "com.amazonaws.directoryservice#DirectoryAlreadyInRegionException"
    | `DirectoryDoesNotExistException _ ->
        "com.amazonaws.directoryservice#DirectoryDoesNotExistException"
    | `RegionLimitExceededException _ ->
        "com.amazonaws.directoryservice#RegionLimitExceededException"
    | `UnsupportedOperationException _ ->
        "com.amazonaws.directoryservice#UnsupportedOperationException"
    | `TagLimitExceededException _ -> "com.amazonaws.directoryservice#TagLimitExceededException"
    | `DirectoryLimitExceededException _ ->
        "com.amazonaws.directoryservice#DirectoryLimitExceededException"
    | `AuthenticationFailedException _ ->
        "com.amazonaws.directoryservice#AuthenticationFailedException"
    | `ADAssessmentLimitExceededException _ ->
        "com.amazonaws.directoryservice#ADAssessmentLimitExceededException"
    | `InsufficientPermissionsException _ ->
        "com.amazonaws.directoryservice#InsufficientPermissionsException"
    | `SnapshotLimitExceededException _ ->
        "com.amazonaws.directoryservice#SnapshotLimitExceededException"
    | `CertificateDoesNotExistException _ ->
        "com.amazonaws.directoryservice#CertificateDoesNotExistException"
    | `CertificateInUseException _ -> "com.amazonaws.directoryservice#CertificateInUseException"
    | `InvalidNextTokenException _ -> "com.amazonaws.directoryservice#InvalidNextTokenException"
    | `DisableAlreadyInProgressException _ ->
        "com.amazonaws.directoryservice#DisableAlreadyInProgressException"
    | `InvalidClientAuthStatusException _ ->
        "com.amazonaws.directoryservice#InvalidClientAuthStatusException"
    | `DirectoryInDesiredStateException _ ->
        "com.amazonaws.directoryservice#DirectoryInDesiredStateException"
    | `InvalidLDAPSStatusException _ -> "com.amazonaws.directoryservice#InvalidLDAPSStatusException"
    | `EnableAlreadyInProgressException _ ->
        "com.amazonaws.directoryservice#EnableAlreadyInProgressException"
    | `NoAvailableCertificateException _ ->
        "com.amazonaws.directoryservice#NoAvailableCertificateException"
    | `CertificateAlreadyExistsException _ ->
        "com.amazonaws.directoryservice#CertificateAlreadyExistsException"
    | `CertificateLimitExceededException _ ->
        "com.amazonaws.directoryservice#CertificateLimitExceededException"
    | `InvalidCertificateException _ -> "com.amazonaws.directoryservice#InvalidCertificateException"
    | `InvalidPasswordException _ -> "com.amazonaws.directoryservice#InvalidPasswordException"
    | `UserDoesNotExistException _ -> "com.amazonaws.directoryservice#UserDoesNotExistException"
    | `InvalidTargetException _ -> "com.amazonaws.directoryservice#InvalidTargetException"
    | `OrganizationsException _ -> "com.amazonaws.directoryservice#OrganizationsException"
    | `ShareLimitExceededException _ -> "com.amazonaws.directoryservice#ShareLimitExceededException"
    | `DirectoryNotSharedException _ -> "com.amazonaws.directoryservice#DirectoryNotSharedException"
    | `DomainControllerLimitExceededException _ ->
        "com.amazonaws.directoryservice#DomainControllerLimitExceededException"
    | `IncompatibleSettingsException _ ->
        "com.amazonaws.directoryservice#IncompatibleSettingsException"
    | `UnsupportedSettingsException _ ->
        "com.amazonaws.directoryservice#UnsupportedSettingsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "DirectoryAlreadySharedException" ->
          `DirectoryAlreadySharedException
            (Json_deserializers.directory_already_shared_exception_of_yojson tree path)
      | _, "EntityDoesNotExistException" ->
          `EntityDoesNotExistException
            (Json_deserializers.entity_does_not_exist_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "DirectoryUnavailableException" ->
          `DirectoryUnavailableException
            (Json_deserializers.directory_unavailable_exception_of_yojson tree path)
      | _, "EntityAlreadyExistsException" ->
          `EntityAlreadyExistsException
            (Json_deserializers.entity_already_exists_exception_of_yojson tree path)
      | _, "IpRouteLimitExceededException" ->
          `IpRouteLimitExceededException
            (Json_deserializers.ip_route_limit_exceeded_exception_of_yojson tree path)
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "DirectoryAlreadyInRegionException" ->
          `DirectoryAlreadyInRegionException
            (Json_deserializers.directory_already_in_region_exception_of_yojson tree path)
      | _, "DirectoryDoesNotExistException" ->
          `DirectoryDoesNotExistException
            (Json_deserializers.directory_does_not_exist_exception_of_yojson tree path)
      | _, "RegionLimitExceededException" ->
          `RegionLimitExceededException
            (Json_deserializers.region_limit_exceeded_exception_of_yojson tree path)
      | _, "UnsupportedOperationException" ->
          `UnsupportedOperationException
            (Json_deserializers.unsupported_operation_exception_of_yojson tree path)
      | _, "TagLimitExceededException" ->
          `TagLimitExceededException
            (Json_deserializers.tag_limit_exceeded_exception_of_yojson tree path)
      | _, "DirectoryLimitExceededException" ->
          `DirectoryLimitExceededException
            (Json_deserializers.directory_limit_exceeded_exception_of_yojson tree path)
      | _, "AuthenticationFailedException" ->
          `AuthenticationFailedException
            (Json_deserializers.authentication_failed_exception_of_yojson tree path)
      | _, "ADAssessmentLimitExceededException" ->
          `ADAssessmentLimitExceededException
            (Json_deserializers.ad_assessment_limit_exceeded_exception_of_yojson tree path)
      | _, "InsufficientPermissionsException" ->
          `InsufficientPermissionsException
            (Json_deserializers.insufficient_permissions_exception_of_yojson tree path)
      | _, "SnapshotLimitExceededException" ->
          `SnapshotLimitExceededException
            (Json_deserializers.snapshot_limit_exceeded_exception_of_yojson tree path)
      | _, "CertificateDoesNotExistException" ->
          `CertificateDoesNotExistException
            (Json_deserializers.certificate_does_not_exist_exception_of_yojson tree path)
      | _, "CertificateInUseException" ->
          `CertificateInUseException
            (Json_deserializers.certificate_in_use_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "DisableAlreadyInProgressException" ->
          `DisableAlreadyInProgressException
            (Json_deserializers.disable_already_in_progress_exception_of_yojson tree path)
      | _, "InvalidClientAuthStatusException" ->
          `InvalidClientAuthStatusException
            (Json_deserializers.invalid_client_auth_status_exception_of_yojson tree path)
      | _, "DirectoryInDesiredStateException" ->
          `DirectoryInDesiredStateException
            (Json_deserializers.directory_in_desired_state_exception_of_yojson tree path)
      | _, "InvalidLDAPSStatusException" ->
          `InvalidLDAPSStatusException
            (Json_deserializers.invalid_ldaps_status_exception_of_yojson tree path)
      | _, "EnableAlreadyInProgressException" ->
          `EnableAlreadyInProgressException
            (Json_deserializers.enable_already_in_progress_exception_of_yojson tree path)
      | _, "NoAvailableCertificateException" ->
          `NoAvailableCertificateException
            (Json_deserializers.no_available_certificate_exception_of_yojson tree path)
      | _, "CertificateAlreadyExistsException" ->
          `CertificateAlreadyExistsException
            (Json_deserializers.certificate_already_exists_exception_of_yojson tree path)
      | _, "CertificateLimitExceededException" ->
          `CertificateLimitExceededException
            (Json_deserializers.certificate_limit_exceeded_exception_of_yojson tree path)
      | _, "InvalidCertificateException" ->
          `InvalidCertificateException
            (Json_deserializers.invalid_certificate_exception_of_yojson tree path)
      | _, "InvalidPasswordException" ->
          `InvalidPasswordException
            (Json_deserializers.invalid_password_exception_of_yojson tree path)
      | _, "UserDoesNotExistException" ->
          `UserDoesNotExistException
            (Json_deserializers.user_does_not_exist_exception_of_yojson tree path)
      | _, "InvalidTargetException" ->
          `InvalidTargetException (Json_deserializers.invalid_target_exception_of_yojson tree path)
      | _, "OrganizationsException" ->
          `OrganizationsException (Json_deserializers.organizations_exception_of_yojson tree path)
      | _, "ShareLimitExceededException" ->
          `ShareLimitExceededException
            (Json_deserializers.share_limit_exceeded_exception_of_yojson tree path)
      | _, "DirectoryNotSharedException" ->
          `DirectoryNotSharedException
            (Json_deserializers.directory_not_shared_exception_of_yojson tree path)
      | _, "DomainControllerLimitExceededException" ->
          `DomainControllerLimitExceededException
            (Json_deserializers.domain_controller_limit_exceeded_exception_of_yojson tree path)
      | _, "IncompatibleSettingsException" ->
          `IncompatibleSettingsException
            (Json_deserializers.incompatible_settings_exception_of_yojson tree path)
      | _, "UnsupportedSettingsException" ->
          `UnsupportedSettingsException
            (Json_deserializers.unsupported_settings_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)
end

module AcceptSharedDirectory = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ClientException of client_exception
    | `DirectoryAlreadySharedException of directory_already_shared_exception
    | `EntityDoesNotExistException of entity_does_not_exist_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `ServiceException of service_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : accept_shared_directory_request) -> [])
      ~input_serializer:(fun (request : accept_shared_directory_request) ->
        Json_serializers.accept_shared_directory_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.AcceptSharedDirectory" ~service
      ~output_deserializer:Json_deserializers.accept_shared_directory_result_of_yojson
      ~error_deserializer

  let request context (request : accept_shared_directory_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : accept_shared_directory_request) =
    Smaws_Lib.Direct.call context operation request
end

module AddIpRoutes = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ClientException of client_exception
    | `DirectoryUnavailableException of directory_unavailable_exception
    | `EntityAlreadyExistsException of entity_already_exists_exception
    | `EntityDoesNotExistException of entity_does_not_exist_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `IpRouteLimitExceededException of ip_route_limit_exceeded_exception
    | `ServiceException of service_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : add_ip_routes_request) -> [])
      ~input_serializer:(fun (request : add_ip_routes_request) ->
        Json_serializers.add_ip_routes_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.AddIpRoutes" ~service
      ~output_deserializer:Json_deserializers.add_ip_routes_result_of_yojson ~error_deserializer

  let request context (request : add_ip_routes_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : add_ip_routes_request) =
    Smaws_Lib.Direct.call context operation request
end

module AddRegion = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ClientException of client_exception
    | `DirectoryAlreadyInRegionException of directory_already_in_region_exception
    | `DirectoryDoesNotExistException of directory_does_not_exist_exception
    | `DirectoryUnavailableException of directory_unavailable_exception
    | `EntityDoesNotExistException of entity_does_not_exist_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `RegionLimitExceededException of region_limit_exceeded_exception
    | `ServiceException of service_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : add_region_request) -> [])
      ~input_serializer:(fun (request : add_region_request) ->
        Json_serializers.add_region_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.AddRegion" ~service
      ~output_deserializer:Json_deserializers.add_region_result_of_yojson ~error_deserializer

  let request context (request : add_region_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : add_region_request) =
    Smaws_Lib.Direct.call context operation request
end

module AddTagsToResource = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ClientException of client_exception
    | `EntityDoesNotExistException of entity_does_not_exist_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `ServiceException of service_exception
    | `TagLimitExceededException of tag_limit_exceeded_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : add_tags_to_resource_request) -> [])
      ~input_serializer:(fun (request : add_tags_to_resource_request) ->
        Json_serializers.add_tags_to_resource_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.AddTagsToResource" ~service
      ~output_deserializer:Json_deserializers.add_tags_to_resource_result_of_yojson
      ~error_deserializer

  let request context (request : add_tags_to_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : add_tags_to_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module CancelSchemaExtension = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ClientException of client_exception
    | `EntityDoesNotExistException of entity_does_not_exist_exception
    | `ServiceException of service_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : cancel_schema_extension_request) -> [])
      ~input_serializer:(fun (request : cancel_schema_extension_request) ->
        Json_serializers.cancel_schema_extension_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.CancelSchemaExtension" ~service
      ~output_deserializer:Json_deserializers.cancel_schema_extension_result_of_yojson
      ~error_deserializer

  let request context (request : cancel_schema_extension_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : cancel_schema_extension_request) =
    Smaws_Lib.Direct.call context operation request
end

module ConnectDirectory = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ClientException of client_exception
    | `DirectoryLimitExceededException of directory_limit_exceeded_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `ServiceException of service_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : connect_directory_request) -> [])
      ~input_serializer:(fun (request : connect_directory_request) ->
        Json_serializers.connect_directory_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.ConnectDirectory" ~service
      ~output_deserializer:Json_deserializers.connect_directory_result_of_yojson ~error_deserializer

  let request context (request : connect_directory_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : connect_directory_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateAlias = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ClientException of client_exception
    | `EntityAlreadyExistsException of entity_already_exists_exception
    | `EntityDoesNotExistException of entity_does_not_exist_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `ServiceException of service_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_alias_request) -> [])
      ~input_serializer:(fun (request : create_alias_request) ->
        Json_serializers.create_alias_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.CreateAlias" ~service
      ~output_deserializer:Json_deserializers.create_alias_result_of_yojson ~error_deserializer

  let request context (request : create_alias_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_alias_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateComputer = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AuthenticationFailedException of authentication_failed_exception
    | `ClientException of client_exception
    | `DirectoryUnavailableException of directory_unavailable_exception
    | `EntityAlreadyExistsException of entity_already_exists_exception
    | `EntityDoesNotExistException of entity_does_not_exist_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `ServiceException of service_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_computer_request) -> [])
      ~input_serializer:(fun (request : create_computer_request) ->
        Json_serializers.create_computer_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.CreateComputer" ~service
      ~output_deserializer:Json_deserializers.create_computer_result_of_yojson ~error_deserializer

  let request context (request : create_computer_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_computer_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateConditionalForwarder = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ClientException of client_exception
    | `DirectoryUnavailableException of directory_unavailable_exception
    | `EntityAlreadyExistsException of entity_already_exists_exception
    | `EntityDoesNotExistException of entity_does_not_exist_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `ServiceException of service_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_conditional_forwarder_request) -> [])
      ~input_serializer:(fun (request : create_conditional_forwarder_request) ->
        Json_serializers.create_conditional_forwarder_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.CreateConditionalForwarder" ~service
      ~output_deserializer:Json_deserializers.create_conditional_forwarder_result_of_yojson
      ~error_deserializer

  let request context (request : create_conditional_forwarder_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_conditional_forwarder_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateDirectory = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ClientException of client_exception
    | `DirectoryLimitExceededException of directory_limit_exceeded_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `ServiceException of service_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_directory_request) -> [])
      ~input_serializer:(fun (request : create_directory_request) ->
        Json_serializers.create_directory_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.CreateDirectory" ~service
      ~output_deserializer:Json_deserializers.create_directory_result_of_yojson ~error_deserializer

  let request context (request : create_directory_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_directory_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateHybridAD = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ADAssessmentLimitExceededException of ad_assessment_limit_exceeded_exception
    | `ClientException of client_exception
    | `DirectoryLimitExceededException of directory_limit_exceeded_exception
    | `EntityDoesNotExistException of entity_does_not_exist_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `ServiceException of service_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_hybrid_ad_request) -> [])
      ~input_serializer:(fun (request : create_hybrid_ad_request) ->
        Json_serializers.create_hybrid_ad_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.CreateHybridAD" ~service
      ~output_deserializer:Json_deserializers.create_hybrid_ad_result_of_yojson ~error_deserializer

  let request context (request : create_hybrid_ad_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_hybrid_ad_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateLogSubscription = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ClientException of client_exception
    | `EntityAlreadyExistsException of entity_already_exists_exception
    | `EntityDoesNotExistException of entity_does_not_exist_exception
    | `InsufficientPermissionsException of insufficient_permissions_exception
    | `ServiceException of service_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_log_subscription_request) -> [])
      ~input_serializer:(fun (request : create_log_subscription_request) ->
        Json_serializers.create_log_subscription_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.CreateLogSubscription" ~service
      ~output_deserializer:Json_deserializers.create_log_subscription_result_of_yojson
      ~error_deserializer

  let request context (request : create_log_subscription_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_log_subscription_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateMicrosoftAD = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ClientException of client_exception
    | `DirectoryLimitExceededException of directory_limit_exceeded_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `ServiceException of service_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_microsoft_ad_request) -> [])
      ~input_serializer:(fun (request : create_microsoft_ad_request) ->
        Json_serializers.create_microsoft_ad_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.CreateMicrosoftAD" ~service
      ~output_deserializer:Json_deserializers.create_microsoft_ad_result_of_yojson
      ~error_deserializer

  let request context (request : create_microsoft_ad_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_microsoft_ad_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateSnapshot = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ClientException of client_exception
    | `EntityDoesNotExistException of entity_does_not_exist_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `ServiceException of service_exception
    | `SnapshotLimitExceededException of snapshot_limit_exceeded_exception ]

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
      ~shape_name:"DirectoryService_20150416.CreateSnapshot" ~service
      ~output_deserializer:Json_deserializers.create_snapshot_result_of_yojson ~error_deserializer

  let request context (request : create_snapshot_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_snapshot_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateTrust = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ClientException of client_exception
    | `EntityAlreadyExistsException of entity_already_exists_exception
    | `EntityDoesNotExistException of entity_does_not_exist_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `ServiceException of service_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_trust_request) -> [])
      ~input_serializer:(fun (request : create_trust_request) ->
        Json_serializers.create_trust_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.CreateTrust" ~service
      ~output_deserializer:Json_deserializers.create_trust_result_of_yojson ~error_deserializer

  let request context (request : create_trust_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_trust_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteADAssessment = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ClientException of client_exception
    | `EntityDoesNotExistException of entity_does_not_exist_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `ServiceException of service_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_ad_assessment_request) -> [])
      ~input_serializer:(fun (request : delete_ad_assessment_request) ->
        Json_serializers.delete_ad_assessment_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.DeleteADAssessment" ~service
      ~output_deserializer:Json_deserializers.delete_ad_assessment_result_of_yojson
      ~error_deserializer

  let request context (request : delete_ad_assessment_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_ad_assessment_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteConditionalForwarder = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ClientException of client_exception
    | `DirectoryUnavailableException of directory_unavailable_exception
    | `EntityDoesNotExistException of entity_does_not_exist_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `ServiceException of service_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_conditional_forwarder_request) -> [])
      ~input_serializer:(fun (request : delete_conditional_forwarder_request) ->
        Json_serializers.delete_conditional_forwarder_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.DeleteConditionalForwarder" ~service
      ~output_deserializer:Json_deserializers.delete_conditional_forwarder_result_of_yojson
      ~error_deserializer

  let request context (request : delete_conditional_forwarder_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_conditional_forwarder_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteDirectory = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ClientException of client_exception
    | `EntityDoesNotExistException of entity_does_not_exist_exception
    | `ServiceException of service_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_directory_request) -> [])
      ~input_serializer:(fun (request : delete_directory_request) ->
        Json_serializers.delete_directory_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.DeleteDirectory" ~service
      ~output_deserializer:Json_deserializers.delete_directory_result_of_yojson ~error_deserializer

  let request context (request : delete_directory_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_directory_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteLogSubscription = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ClientException of client_exception
    | `EntityDoesNotExistException of entity_does_not_exist_exception
    | `ServiceException of service_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_log_subscription_request) -> [])
      ~input_serializer:(fun (request : delete_log_subscription_request) ->
        Json_serializers.delete_log_subscription_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.DeleteLogSubscription" ~service
      ~output_deserializer:Json_deserializers.delete_log_subscription_result_of_yojson
      ~error_deserializer

  let request context (request : delete_log_subscription_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_log_subscription_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteSnapshot = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ClientException of client_exception
    | `EntityDoesNotExistException of entity_does_not_exist_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `ServiceException of service_exception ]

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
      ~shape_name:"DirectoryService_20150416.DeleteSnapshot" ~service
      ~output_deserializer:Json_deserializers.delete_snapshot_result_of_yojson ~error_deserializer

  let request context (request : delete_snapshot_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_snapshot_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteTrust = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ClientException of client_exception
    | `EntityDoesNotExistException of entity_does_not_exist_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `ServiceException of service_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_trust_request) -> [])
      ~input_serializer:(fun (request : delete_trust_request) ->
        Json_serializers.delete_trust_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.DeleteTrust" ~service
      ~output_deserializer:Json_deserializers.delete_trust_result_of_yojson ~error_deserializer

  let request context (request : delete_trust_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_trust_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeregisterCertificate = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `CertificateDoesNotExistException of certificate_does_not_exist_exception
    | `CertificateInUseException of certificate_in_use_exception
    | `ClientException of client_exception
    | `DirectoryDoesNotExistException of directory_does_not_exist_exception
    | `DirectoryUnavailableException of directory_unavailable_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `ServiceException of service_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : deregister_certificate_request) -> [])
      ~input_serializer:(fun (request : deregister_certificate_request) ->
        Json_serializers.deregister_certificate_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.DeregisterCertificate" ~service
      ~output_deserializer:Json_deserializers.deregister_certificate_result_of_yojson
      ~error_deserializer

  let request context (request : deregister_certificate_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : deregister_certificate_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeregisterEventTopic = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ClientException of client_exception
    | `EntityDoesNotExistException of entity_does_not_exist_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `ServiceException of service_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : deregister_event_topic_request) -> [])
      ~input_serializer:(fun (request : deregister_event_topic_request) ->
        Json_serializers.deregister_event_topic_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.DeregisterEventTopic" ~service
      ~output_deserializer:Json_deserializers.deregister_event_topic_result_of_yojson
      ~error_deserializer

  let request context (request : deregister_event_topic_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : deregister_event_topic_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeADAssessment = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ClientException of client_exception
    | `EntityDoesNotExistException of entity_does_not_exist_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `ServiceException of service_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_ad_assessment_request) -> [])
      ~input_serializer:(fun (request : describe_ad_assessment_request) ->
        Json_serializers.describe_ad_assessment_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.DescribeADAssessment" ~service
      ~output_deserializer:Json_deserializers.describe_ad_assessment_result_of_yojson
      ~error_deserializer

  let request context (request : describe_ad_assessment_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_ad_assessment_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeCAEnrollmentPolicy = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ClientException of client_exception
    | `DirectoryDoesNotExistException of directory_does_not_exist_exception
    | `ServiceException of service_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_ca_enrollment_policy_request) -> [])
      ~input_serializer:(fun (request : describe_ca_enrollment_policy_request) ->
        Json_serializers.describe_ca_enrollment_policy_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.DescribeCAEnrollmentPolicy" ~service
      ~output_deserializer:Json_deserializers.describe_ca_enrollment_policy_result_of_yojson
      ~error_deserializer

  let request context (request : describe_ca_enrollment_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_ca_enrollment_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeCertificate = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `CertificateDoesNotExistException of certificate_does_not_exist_exception
    | `ClientException of client_exception
    | `DirectoryDoesNotExistException of directory_does_not_exist_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `ServiceException of service_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_certificate_request) -> [])
      ~input_serializer:(fun (request : describe_certificate_request) ->
        Json_serializers.describe_certificate_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.DescribeCertificate" ~service
      ~output_deserializer:Json_deserializers.describe_certificate_result_of_yojson
      ~error_deserializer

  let request context (request : describe_certificate_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_certificate_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeClientAuthenticationSettings = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ClientException of client_exception
    | `DirectoryDoesNotExistException of directory_does_not_exist_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `ServiceException of service_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_client_authentication_settings_request) -> [])
      ~input_serializer:(fun (request : describe_client_authentication_settings_request) ->
        Json_serializers.describe_client_authentication_settings_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.DescribeClientAuthenticationSettings" ~service
      ~output_deserializer:
        Json_deserializers.describe_client_authentication_settings_result_of_yojson
      ~error_deserializer

  let request context (request : describe_client_authentication_settings_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_client_authentication_settings_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_client_authentication_settings_request)
          (output : describe_client_authentication_settings_result)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_client_authentication_settings_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_client_authentication_settings_result) =
    match output.client_authentication_settings_info with Some items -> items | None -> []
end

module DescribeConditionalForwarders = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ClientException of client_exception
    | `DirectoryUnavailableException of directory_unavailable_exception
    | `EntityDoesNotExistException of entity_does_not_exist_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `ServiceException of service_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_conditional_forwarders_request) -> [])
      ~input_serializer:(fun (request : describe_conditional_forwarders_request) ->
        Json_serializers.describe_conditional_forwarders_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.DescribeConditionalForwarders" ~service
      ~output_deserializer:Json_deserializers.describe_conditional_forwarders_result_of_yojson
      ~error_deserializer

  let request context (request : describe_conditional_forwarders_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_conditional_forwarders_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeDirectories = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ClientException of client_exception
    | `EntityDoesNotExistException of entity_does_not_exist_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `ServiceException of service_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_directories_request) -> [])
      ~input_serializer:(fun (request : describe_directories_request) ->
        Json_serializers.describe_directories_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.DescribeDirectories" ~service
      ~output_deserializer:Json_deserializers.describe_directories_result_of_yojson
      ~error_deserializer

  let request context (request : describe_directories_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_directories_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_directories_request) (output : describe_directories_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_directories_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_directories_result) =
    match output.directory_descriptions with Some items -> items | None -> []
end

module DescribeDirectoryDataAccess = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ClientException of client_exception
    | `DirectoryDoesNotExistException of directory_does_not_exist_exception
    | `ServiceException of service_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_directory_data_access_request) -> [])
      ~input_serializer:(fun (request : describe_directory_data_access_request) ->
        Json_serializers.describe_directory_data_access_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.DescribeDirectoryDataAccess" ~service
      ~output_deserializer:Json_deserializers.describe_directory_data_access_result_of_yojson
      ~error_deserializer

  let request context (request : describe_directory_data_access_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_directory_data_access_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeDomainControllers = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ClientException of client_exception
    | `EntityDoesNotExistException of entity_does_not_exist_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `ServiceException of service_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_domain_controllers_request) -> [])
      ~input_serializer:(fun (request : describe_domain_controllers_request) ->
        Json_serializers.describe_domain_controllers_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.DescribeDomainControllers" ~service
      ~output_deserializer:Json_deserializers.describe_domain_controllers_result_of_yojson
      ~error_deserializer

  let request context (request : describe_domain_controllers_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_domain_controllers_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_domain_controllers_request)
          (output : describe_domain_controllers_result)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_domain_controllers_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module DescribeEventTopics = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ClientException of client_exception
    | `EntityDoesNotExistException of entity_does_not_exist_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `ServiceException of service_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_event_topics_request) -> [])
      ~input_serializer:(fun (request : describe_event_topics_request) ->
        Json_serializers.describe_event_topics_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.DescribeEventTopics" ~service
      ~output_deserializer:Json_deserializers.describe_event_topics_result_of_yojson
      ~error_deserializer

  let request context (request : describe_event_topics_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_event_topics_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeHybridADUpdate = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ClientException of client_exception
    | `DirectoryDoesNotExistException of directory_does_not_exist_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `ServiceException of service_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_hybrid_ad_update_request) -> [])
      ~input_serializer:(fun (request : describe_hybrid_ad_update_request) ->
        Json_serializers.describe_hybrid_ad_update_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.DescribeHybridADUpdate" ~service
      ~output_deserializer:Json_deserializers.describe_hybrid_ad_update_result_of_yojson
      ~error_deserializer

  let request context (request : describe_hybrid_ad_update_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_hybrid_ad_update_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeLDAPSSettings = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ClientException of client_exception
    | `DirectoryDoesNotExistException of directory_does_not_exist_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `ServiceException of service_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_ldaps_settings_request) -> [])
      ~input_serializer:(fun (request : describe_ldaps_settings_request) ->
        Json_serializers.describe_ldaps_settings_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.DescribeLDAPSSettings" ~service
      ~output_deserializer:Json_deserializers.describe_ldaps_settings_result_of_yojson
      ~error_deserializer

  let request context (request : describe_ldaps_settings_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_ldaps_settings_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_ldaps_settings_request) (output : describe_ldaps_settings_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_ldaps_settings_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_ldaps_settings_result) =
    match output.ldaps_settings_info with Some items -> items | None -> []
end

module DescribeRegions = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ClientException of client_exception
    | `DirectoryDoesNotExistException of directory_does_not_exist_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `ServiceException of service_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_regions_request) -> [])
      ~input_serializer:(fun (request : describe_regions_request) ->
        Json_serializers.describe_regions_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.DescribeRegions" ~service
      ~output_deserializer:Json_deserializers.describe_regions_result_of_yojson ~error_deserializer

  let request context (request : describe_regions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_regions_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_regions_request) (output : describe_regions_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_regions_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_regions_result) =
    match output.regions_description with Some items -> items | None -> []
end

module DescribeSettings = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ClientException of client_exception
    | `DirectoryDoesNotExistException of directory_does_not_exist_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `ServiceException of service_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_settings_request) -> [])
      ~input_serializer:(fun (request : describe_settings_request) ->
        Json_serializers.describe_settings_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.DescribeSettings" ~service
      ~output_deserializer:Json_deserializers.describe_settings_result_of_yojson ~error_deserializer

  let request context (request : describe_settings_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_settings_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeSharedDirectories = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ClientException of client_exception
    | `EntityDoesNotExistException of entity_does_not_exist_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `ServiceException of service_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_shared_directories_request) -> [])
      ~input_serializer:(fun (request : describe_shared_directories_request) ->
        Json_serializers.describe_shared_directories_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.DescribeSharedDirectories" ~service
      ~output_deserializer:Json_deserializers.describe_shared_directories_result_of_yojson
      ~error_deserializer

  let request context (request : describe_shared_directories_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_shared_directories_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_shared_directories_request)
          (output : describe_shared_directories_result)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_shared_directories_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_shared_directories_result) =
    match output.shared_directories with Some items -> items | None -> []
end

module DescribeSnapshots = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ClientException of client_exception
    | `EntityDoesNotExistException of entity_does_not_exist_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `ServiceException of service_exception ]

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
      ~shape_name:"DirectoryService_20150416.DescribeSnapshots" ~service
      ~output_deserializer:Json_deserializers.describe_snapshots_result_of_yojson
      ~error_deserializer

  let request context (request : describe_snapshots_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_snapshots_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_snapshots_request) (output : describe_snapshots_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_snapshots_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_snapshots_result) =
    match output.snapshots with Some items -> items | None -> []
end

module DescribeTrusts = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ClientException of client_exception
    | `EntityDoesNotExistException of entity_does_not_exist_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `ServiceException of service_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_trusts_request) -> [])
      ~input_serializer:(fun (request : describe_trusts_request) ->
        Json_serializers.describe_trusts_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.DescribeTrusts" ~service
      ~output_deserializer:Json_deserializers.describe_trusts_result_of_yojson ~error_deserializer

  let request context (request : describe_trusts_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_trusts_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_trusts_request) (output : describe_trusts_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_trusts_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_trusts_result) =
    match output.trusts with Some items -> items | None -> []
end

module DescribeUpdateDirectory = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ClientException of client_exception
    | `DirectoryDoesNotExistException of directory_does_not_exist_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `ServiceException of service_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_update_directory_request) -> [])
      ~input_serializer:(fun (request : describe_update_directory_request) ->
        Json_serializers.describe_update_directory_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.DescribeUpdateDirectory" ~service
      ~output_deserializer:Json_deserializers.describe_update_directory_result_of_yojson
      ~error_deserializer

  let request context (request : describe_update_directory_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_update_directory_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_update_directory_request)
          (output : describe_update_directory_result)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_update_directory_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_update_directory_result) =
    match output.update_activities with Some items -> items | None -> []
end

module DisableCAEnrollmentPolicy = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ClientException of client_exception
    | `DirectoryDoesNotExistException of directory_does_not_exist_exception
    | `DirectoryUnavailableException of directory_unavailable_exception
    | `DisableAlreadyInProgressException of disable_already_in_progress_exception
    | `EntityDoesNotExistException of entity_does_not_exist_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `ServiceException of service_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : disable_ca_enrollment_policy_request) -> [])
      ~input_serializer:(fun (request : disable_ca_enrollment_policy_request) ->
        Json_serializers.disable_ca_enrollment_policy_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.DisableCAEnrollmentPolicy" ~service
      ~output_deserializer:Json_deserializers.disable_ca_enrollment_policy_result_of_yojson
      ~error_deserializer

  let request context (request : disable_ca_enrollment_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disable_ca_enrollment_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisableClientAuthentication = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ClientException of client_exception
    | `DirectoryDoesNotExistException of directory_does_not_exist_exception
    | `InvalidClientAuthStatusException of invalid_client_auth_status_exception
    | `ServiceException of service_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : disable_client_authentication_request) -> [])
      ~input_serializer:(fun (request : disable_client_authentication_request) ->
        Json_serializers.disable_client_authentication_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.DisableClientAuthentication" ~service
      ~output_deserializer:Json_deserializers.disable_client_authentication_result_of_yojson
      ~error_deserializer

  let request context (request : disable_client_authentication_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disable_client_authentication_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisableDirectoryDataAccess = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ClientException of client_exception
    | `DirectoryDoesNotExistException of directory_does_not_exist_exception
    | `DirectoryInDesiredStateException of directory_in_desired_state_exception
    | `DirectoryUnavailableException of directory_unavailable_exception
    | `ServiceException of service_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : disable_directory_data_access_request) -> [])
      ~input_serializer:(fun (request : disable_directory_data_access_request) ->
        Json_serializers.disable_directory_data_access_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.DisableDirectoryDataAccess" ~service
      ~output_deserializer:Json_deserializers.disable_directory_data_access_result_of_yojson
      ~error_deserializer

  let request context (request : disable_directory_data_access_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disable_directory_data_access_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisableLDAPS = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ClientException of client_exception
    | `DirectoryDoesNotExistException of directory_does_not_exist_exception
    | `DirectoryUnavailableException of directory_unavailable_exception
    | `InvalidLDAPSStatusException of invalid_ldaps_status_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `ServiceException of service_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : disable_ldaps_request) -> [])
      ~input_serializer:(fun (request : disable_ldaps_request) ->
        Json_serializers.disable_ldaps_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.DisableLDAPS" ~service
      ~output_deserializer:Json_deserializers.disable_ldaps_result_of_yojson ~error_deserializer

  let request context (request : disable_ldaps_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disable_ldaps_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisableRadius = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ClientException of client_exception
    | `EntityDoesNotExistException of entity_does_not_exist_exception
    | `ServiceException of service_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : disable_radius_request) -> [])
      ~input_serializer:(fun (request : disable_radius_request) ->
        Json_serializers.disable_radius_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.DisableRadius" ~service
      ~output_deserializer:Json_deserializers.disable_radius_result_of_yojson ~error_deserializer

  let request context (request : disable_radius_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disable_radius_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisableSso = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AuthenticationFailedException of authentication_failed_exception
    | `ClientException of client_exception
    | `EntityDoesNotExistException of entity_does_not_exist_exception
    | `InsufficientPermissionsException of insufficient_permissions_exception
    | `ServiceException of service_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : disable_sso_request) -> [])
      ~input_serializer:(fun (request : disable_sso_request) ->
        Json_serializers.disable_sso_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.DisableSso" ~service
      ~output_deserializer:Json_deserializers.disable_sso_result_of_yojson ~error_deserializer

  let request context (request : disable_sso_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disable_sso_request) =
    Smaws_Lib.Direct.call context operation request
end

module EnableCAEnrollmentPolicy = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ClientException of client_exception
    | `DirectoryDoesNotExistException of directory_does_not_exist_exception
    | `DirectoryUnavailableException of directory_unavailable_exception
    | `EnableAlreadyInProgressException of enable_already_in_progress_exception
    | `EntityAlreadyExistsException of entity_already_exists_exception
    | `EntityDoesNotExistException of entity_does_not_exist_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `ServiceException of service_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : enable_ca_enrollment_policy_request) -> [])
      ~input_serializer:(fun (request : enable_ca_enrollment_policy_request) ->
        Json_serializers.enable_ca_enrollment_policy_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.EnableCAEnrollmentPolicy" ~service
      ~output_deserializer:Json_deserializers.enable_ca_enrollment_policy_result_of_yojson
      ~error_deserializer

  let request context (request : enable_ca_enrollment_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : enable_ca_enrollment_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module EnableClientAuthentication = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ClientException of client_exception
    | `DirectoryDoesNotExistException of directory_does_not_exist_exception
    | `InvalidClientAuthStatusException of invalid_client_auth_status_exception
    | `NoAvailableCertificateException of no_available_certificate_exception
    | `ServiceException of service_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : enable_client_authentication_request) -> [])
      ~input_serializer:(fun (request : enable_client_authentication_request) ->
        Json_serializers.enable_client_authentication_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.EnableClientAuthentication" ~service
      ~output_deserializer:Json_deserializers.enable_client_authentication_result_of_yojson
      ~error_deserializer

  let request context (request : enable_client_authentication_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : enable_client_authentication_request) =
    Smaws_Lib.Direct.call context operation request
end

module EnableDirectoryDataAccess = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ClientException of client_exception
    | `DirectoryDoesNotExistException of directory_does_not_exist_exception
    | `DirectoryInDesiredStateException of directory_in_desired_state_exception
    | `DirectoryUnavailableException of directory_unavailable_exception
    | `ServiceException of service_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : enable_directory_data_access_request) -> [])
      ~input_serializer:(fun (request : enable_directory_data_access_request) ->
        Json_serializers.enable_directory_data_access_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.EnableDirectoryDataAccess" ~service
      ~output_deserializer:Json_deserializers.enable_directory_data_access_result_of_yojson
      ~error_deserializer

  let request context (request : enable_directory_data_access_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : enable_directory_data_access_request) =
    Smaws_Lib.Direct.call context operation request
end

module EnableLDAPS = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ClientException of client_exception
    | `DirectoryDoesNotExistException of directory_does_not_exist_exception
    | `DirectoryUnavailableException of directory_unavailable_exception
    | `InvalidLDAPSStatusException of invalid_ldaps_status_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NoAvailableCertificateException of no_available_certificate_exception
    | `ServiceException of service_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : enable_ldaps_request) -> [])
      ~input_serializer:(fun (request : enable_ldaps_request) ->
        Json_serializers.enable_ldaps_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.EnableLDAPS" ~service
      ~output_deserializer:Json_deserializers.enable_ldaps_result_of_yojson ~error_deserializer

  let request context (request : enable_ldaps_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : enable_ldaps_request) =
    Smaws_Lib.Direct.call context operation request
end

module EnableRadius = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ClientException of client_exception
    | `EntityAlreadyExistsException of entity_already_exists_exception
    | `EntityDoesNotExistException of entity_does_not_exist_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `ServiceException of service_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : enable_radius_request) -> [])
      ~input_serializer:(fun (request : enable_radius_request) ->
        Json_serializers.enable_radius_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.EnableRadius" ~service
      ~output_deserializer:Json_deserializers.enable_radius_result_of_yojson ~error_deserializer

  let request context (request : enable_radius_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : enable_radius_request) =
    Smaws_Lib.Direct.call context operation request
end

module EnableSso = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AuthenticationFailedException of authentication_failed_exception
    | `ClientException of client_exception
    | `EntityDoesNotExistException of entity_does_not_exist_exception
    | `InsufficientPermissionsException of insufficient_permissions_exception
    | `ServiceException of service_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : enable_sso_request) -> [])
      ~input_serializer:(fun (request : enable_sso_request) ->
        Json_serializers.enable_sso_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.EnableSso" ~service
      ~output_deserializer:Json_deserializers.enable_sso_result_of_yojson ~error_deserializer

  let request context (request : enable_sso_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : enable_sso_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetDirectoryLimits = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ClientException of client_exception
    | `EntityDoesNotExistException of entity_does_not_exist_exception
    | `ServiceException of service_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_directory_limits_request) -> [])
      ~input_serializer:(fun (request : get_directory_limits_request) ->
        Json_serializers.get_directory_limits_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.GetDirectoryLimits" ~service
      ~output_deserializer:Json_deserializers.get_directory_limits_result_of_yojson
      ~error_deserializer

  let request context (request : get_directory_limits_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_directory_limits_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetSnapshotLimits = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ClientException of client_exception
    | `EntityDoesNotExistException of entity_does_not_exist_exception
    | `ServiceException of service_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_snapshot_limits_request) -> [])
      ~input_serializer:(fun (request : get_snapshot_limits_request) ->
        Json_serializers.get_snapshot_limits_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.GetSnapshotLimits" ~service
      ~output_deserializer:Json_deserializers.get_snapshot_limits_result_of_yojson
      ~error_deserializer

  let request context (request : get_snapshot_limits_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_snapshot_limits_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListADAssessments = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ClientException of client_exception
    | `DirectoryDoesNotExistException of directory_does_not_exist_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `ServiceException of service_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_ad_assessments_request) -> [])
      ~input_serializer:(fun (request : list_ad_assessments_request) ->
        Json_serializers.list_ad_assessments_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.ListADAssessments" ~service
      ~output_deserializer:Json_deserializers.list_ad_assessments_result_of_yojson
      ~error_deserializer

  let request context (request : list_ad_assessments_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_ad_assessments_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_ad_assessments_request) (output : list_ad_assessments_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_ad_assessments_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_ad_assessments_result) =
    match output.assessments with Some items -> items | None -> []
end

module ListCertificates = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ClientException of client_exception
    | `DirectoryDoesNotExistException of directory_does_not_exist_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `ServiceException of service_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_certificates_request) -> [])
      ~input_serializer:(fun (request : list_certificates_request) ->
        Json_serializers.list_certificates_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.ListCertificates" ~service
      ~output_deserializer:Json_deserializers.list_certificates_result_of_yojson ~error_deserializer

  let request context (request : list_certificates_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_certificates_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_certificates_request) (output : list_certificates_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_certificates_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_certificates_result) =
    match output.certificates_info with Some items -> items | None -> []
end

module ListIpRoutes = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ClientException of client_exception
    | `EntityDoesNotExistException of entity_does_not_exist_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `ServiceException of service_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_ip_routes_request) -> [])
      ~input_serializer:(fun (request : list_ip_routes_request) ->
        Json_serializers.list_ip_routes_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.ListIpRoutes" ~service
      ~output_deserializer:Json_deserializers.list_ip_routes_result_of_yojson ~error_deserializer

  let request context (request : list_ip_routes_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_ip_routes_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_ip_routes_request) (output : list_ip_routes_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_ip_routes_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_ip_routes_result) =
    match output.ip_routes_info with Some items -> items | None -> []
end

module ListLogSubscriptions = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ClientException of client_exception
    | `EntityDoesNotExistException of entity_does_not_exist_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `ServiceException of service_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_log_subscriptions_request) -> [])
      ~input_serializer:(fun (request : list_log_subscriptions_request) ->
        Json_serializers.list_log_subscriptions_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.ListLogSubscriptions" ~service
      ~output_deserializer:Json_deserializers.list_log_subscriptions_result_of_yojson
      ~error_deserializer

  let request context (request : list_log_subscriptions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_log_subscriptions_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_log_subscriptions_request) (output : list_log_subscriptions_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_log_subscriptions_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_log_subscriptions_result) =
    match output.log_subscriptions with Some items -> items | None -> []
end

module ListSchemaExtensions = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ClientException of client_exception
    | `EntityDoesNotExistException of entity_does_not_exist_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `ServiceException of service_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_schema_extensions_request) -> [])
      ~input_serializer:(fun (request : list_schema_extensions_request) ->
        Json_serializers.list_schema_extensions_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.ListSchemaExtensions" ~service
      ~output_deserializer:Json_deserializers.list_schema_extensions_result_of_yojson
      ~error_deserializer

  let request context (request : list_schema_extensions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_schema_extensions_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_schema_extensions_request) (output : list_schema_extensions_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_schema_extensions_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_schema_extensions_result) =
    match output.schema_extensions_info with Some items -> items | None -> []
end

module ListTagsForResource = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ClientException of client_exception
    | `EntityDoesNotExistException of entity_does_not_exist_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `ServiceException of service_exception ]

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
      ~shape_name:"DirectoryService_20150416.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_result_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_tags_for_resource_request) (output : list_tags_for_resource_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_tags_for_resource_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_tags_for_resource_result) =
    match output.tags with Some items -> items | None -> []
end

module RegisterCertificate = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `CertificateAlreadyExistsException of certificate_already_exists_exception
    | `CertificateLimitExceededException of certificate_limit_exceeded_exception
    | `ClientException of client_exception
    | `DirectoryDoesNotExistException of directory_does_not_exist_exception
    | `DirectoryUnavailableException of directory_unavailable_exception
    | `InvalidCertificateException of invalid_certificate_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `ServiceException of service_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : register_certificate_request) -> [])
      ~input_serializer:(fun (request : register_certificate_request) ->
        Json_serializers.register_certificate_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.RegisterCertificate" ~service
      ~output_deserializer:Json_deserializers.register_certificate_result_of_yojson
      ~error_deserializer

  let request context (request : register_certificate_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : register_certificate_request) =
    Smaws_Lib.Direct.call context operation request
end

module RegisterEventTopic = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ClientException of client_exception
    | `EntityDoesNotExistException of entity_does_not_exist_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `ServiceException of service_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : register_event_topic_request) -> [])
      ~input_serializer:(fun (request : register_event_topic_request) ->
        Json_serializers.register_event_topic_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.RegisterEventTopic" ~service
      ~output_deserializer:Json_deserializers.register_event_topic_result_of_yojson
      ~error_deserializer

  let request context (request : register_event_topic_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : register_event_topic_request) =
    Smaws_Lib.Direct.call context operation request
end

module RejectSharedDirectory = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ClientException of client_exception
    | `DirectoryAlreadySharedException of directory_already_shared_exception
    | `EntityDoesNotExistException of entity_does_not_exist_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `ServiceException of service_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : reject_shared_directory_request) -> [])
      ~input_serializer:(fun (request : reject_shared_directory_request) ->
        Json_serializers.reject_shared_directory_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.RejectSharedDirectory" ~service
      ~output_deserializer:Json_deserializers.reject_shared_directory_result_of_yojson
      ~error_deserializer

  let request context (request : reject_shared_directory_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : reject_shared_directory_request) =
    Smaws_Lib.Direct.call context operation request
end

module RemoveIpRoutes = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ClientException of client_exception
    | `DirectoryUnavailableException of directory_unavailable_exception
    | `EntityDoesNotExistException of entity_does_not_exist_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `ServiceException of service_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : remove_ip_routes_request) -> [])
      ~input_serializer:(fun (request : remove_ip_routes_request) ->
        Json_serializers.remove_ip_routes_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.RemoveIpRoutes" ~service
      ~output_deserializer:Json_deserializers.remove_ip_routes_result_of_yojson ~error_deserializer

  let request context (request : remove_ip_routes_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : remove_ip_routes_request) =
    Smaws_Lib.Direct.call context operation request
end

module RemoveRegion = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ClientException of client_exception
    | `DirectoryDoesNotExistException of directory_does_not_exist_exception
    | `DirectoryUnavailableException of directory_unavailable_exception
    | `ServiceException of service_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : remove_region_request) -> [])
      ~input_serializer:(fun (request : remove_region_request) ->
        Json_serializers.remove_region_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.RemoveRegion" ~service
      ~output_deserializer:Json_deserializers.remove_region_result_of_yojson ~error_deserializer

  let request context (request : remove_region_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : remove_region_request) =
    Smaws_Lib.Direct.call context operation request
end

module RemoveTagsFromResource = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ClientException of client_exception
    | `EntityDoesNotExistException of entity_does_not_exist_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `ServiceException of service_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : remove_tags_from_resource_request) -> [])
      ~input_serializer:(fun (request : remove_tags_from_resource_request) ->
        Json_serializers.remove_tags_from_resource_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.RemoveTagsFromResource" ~service
      ~output_deserializer:Json_deserializers.remove_tags_from_resource_result_of_yojson
      ~error_deserializer

  let request context (request : remove_tags_from_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : remove_tags_from_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module ResetUserPassword = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ClientException of client_exception
    | `DirectoryUnavailableException of directory_unavailable_exception
    | `EntityDoesNotExistException of entity_does_not_exist_exception
    | `InvalidPasswordException of invalid_password_exception
    | `ServiceException of service_exception
    | `UnsupportedOperationException of unsupported_operation_exception
    | `UserDoesNotExistException of user_does_not_exist_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : reset_user_password_request) -> [])
      ~input_serializer:(fun (request : reset_user_password_request) ->
        Json_serializers.reset_user_password_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.ResetUserPassword" ~service
      ~output_deserializer:Json_deserializers.reset_user_password_result_of_yojson
      ~error_deserializer

  let request context (request : reset_user_password_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : reset_user_password_request) =
    Smaws_Lib.Direct.call context operation request
end

module RestoreFromSnapshot = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ClientException of client_exception
    | `EntityDoesNotExistException of entity_does_not_exist_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `ServiceException of service_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : restore_from_snapshot_request) -> [])
      ~input_serializer:(fun (request : restore_from_snapshot_request) ->
        Json_serializers.restore_from_snapshot_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.RestoreFromSnapshot" ~service
      ~output_deserializer:Json_deserializers.restore_from_snapshot_result_of_yojson
      ~error_deserializer

  let request context (request : restore_from_snapshot_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : restore_from_snapshot_request) =
    Smaws_Lib.Direct.call context operation request
end

module ShareDirectory = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ClientException of client_exception
    | `DirectoryAlreadySharedException of directory_already_shared_exception
    | `EntityDoesNotExistException of entity_does_not_exist_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidTargetException of invalid_target_exception
    | `OrganizationsException of organizations_exception
    | `ServiceException of service_exception
    | `ShareLimitExceededException of share_limit_exceeded_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : share_directory_request) -> [])
      ~input_serializer:(fun (request : share_directory_request) ->
        Json_serializers.share_directory_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.ShareDirectory" ~service
      ~output_deserializer:Json_deserializers.share_directory_result_of_yojson ~error_deserializer

  let request context (request : share_directory_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : share_directory_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartADAssessment = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ADAssessmentLimitExceededException of ad_assessment_limit_exceeded_exception
    | `ClientException of client_exception
    | `DirectoryDoesNotExistException of directory_does_not_exist_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `ServiceException of service_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_ad_assessment_request) -> [])
      ~input_serializer:(fun (request : start_ad_assessment_request) ->
        Json_serializers.start_ad_assessment_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.StartADAssessment" ~service
      ~output_deserializer:Json_deserializers.start_ad_assessment_result_of_yojson
      ~error_deserializer

  let request context (request : start_ad_assessment_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_ad_assessment_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartSchemaExtension = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ClientException of client_exception
    | `DirectoryUnavailableException of directory_unavailable_exception
    | `EntityDoesNotExistException of entity_does_not_exist_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `ServiceException of service_exception
    | `SnapshotLimitExceededException of snapshot_limit_exceeded_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_schema_extension_request) -> [])
      ~input_serializer:(fun (request : start_schema_extension_request) ->
        Json_serializers.start_schema_extension_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.StartSchemaExtension" ~service
      ~output_deserializer:Json_deserializers.start_schema_extension_result_of_yojson
      ~error_deserializer

  let request context (request : start_schema_extension_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_schema_extension_request) =
    Smaws_Lib.Direct.call context operation request
end

module UnshareDirectory = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ClientException of client_exception
    | `DirectoryNotSharedException of directory_not_shared_exception
    | `EntityDoesNotExistException of entity_does_not_exist_exception
    | `InvalidTargetException of invalid_target_exception
    | `ServiceException of service_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : unshare_directory_request) -> [])
      ~input_serializer:(fun (request : unshare_directory_request) ->
        Json_serializers.unshare_directory_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.UnshareDirectory" ~service
      ~output_deserializer:Json_deserializers.unshare_directory_result_of_yojson ~error_deserializer

  let request context (request : unshare_directory_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : unshare_directory_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateConditionalForwarder = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ClientException of client_exception
    | `DirectoryUnavailableException of directory_unavailable_exception
    | `EntityDoesNotExistException of entity_does_not_exist_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `ServiceException of service_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_conditional_forwarder_request) -> [])
      ~input_serializer:(fun (request : update_conditional_forwarder_request) ->
        Json_serializers.update_conditional_forwarder_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.UpdateConditionalForwarder" ~service
      ~output_deserializer:Json_deserializers.update_conditional_forwarder_result_of_yojson
      ~error_deserializer

  let request context (request : update_conditional_forwarder_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_conditional_forwarder_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateDirectorySetup = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ClientException of client_exception
    | `DirectoryDoesNotExistException of directory_does_not_exist_exception
    | `DirectoryInDesiredStateException of directory_in_desired_state_exception
    | `DirectoryUnavailableException of directory_unavailable_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `ServiceException of service_exception
    | `SnapshotLimitExceededException of snapshot_limit_exceeded_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_directory_setup_request) -> [])
      ~input_serializer:(fun (request : update_directory_setup_request) ->
        Json_serializers.update_directory_setup_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.UpdateDirectorySetup" ~service
      ~output_deserializer:Json_deserializers.update_directory_setup_result_of_yojson
      ~error_deserializer

  let request context (request : update_directory_setup_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_directory_setup_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateHybridAD = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ADAssessmentLimitExceededException of ad_assessment_limit_exceeded_exception
    | `ClientException of client_exception
    | `DirectoryDoesNotExistException of directory_does_not_exist_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `ServiceException of service_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_hybrid_ad_request) -> [])
      ~input_serializer:(fun (request : update_hybrid_ad_request) ->
        Json_serializers.update_hybrid_ad_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.UpdateHybridAD" ~service
      ~output_deserializer:Json_deserializers.update_hybrid_ad_result_of_yojson ~error_deserializer

  let request context (request : update_hybrid_ad_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_hybrid_ad_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateNumberOfDomainControllers = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ClientException of client_exception
    | `DirectoryUnavailableException of directory_unavailable_exception
    | `DomainControllerLimitExceededException of domain_controller_limit_exceeded_exception
    | `EntityDoesNotExistException of entity_does_not_exist_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `ServiceException of service_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_number_of_domain_controllers_request) -> [])
      ~input_serializer:(fun (request : update_number_of_domain_controllers_request) ->
        Json_serializers.update_number_of_domain_controllers_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.UpdateNumberOfDomainControllers" ~service
      ~output_deserializer:Json_deserializers.update_number_of_domain_controllers_result_of_yojson
      ~error_deserializer

  let request context (request : update_number_of_domain_controllers_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_number_of_domain_controllers_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateRadius = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ClientException of client_exception
    | `EntityDoesNotExistException of entity_does_not_exist_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `ServiceException of service_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_radius_request) -> [])
      ~input_serializer:(fun (request : update_radius_request) ->
        Json_serializers.update_radius_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.UpdateRadius" ~service
      ~output_deserializer:Json_deserializers.update_radius_result_of_yojson ~error_deserializer

  let request context (request : update_radius_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_radius_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateSettings = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ClientException of client_exception
    | `DirectoryDoesNotExistException of directory_does_not_exist_exception
    | `DirectoryUnavailableException of directory_unavailable_exception
    | `IncompatibleSettingsException of incompatible_settings_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `ServiceException of service_exception
    | `UnsupportedOperationException of unsupported_operation_exception
    | `UnsupportedSettingsException of unsupported_settings_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_settings_request) -> [])
      ~input_serializer:(fun (request : update_settings_request) ->
        Json_serializers.update_settings_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.UpdateSettings" ~service
      ~output_deserializer:Json_deserializers.update_settings_result_of_yojson ~error_deserializer

  let request context (request : update_settings_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_settings_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateTrust = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ClientException of client_exception
    | `EntityDoesNotExistException of entity_does_not_exist_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `ServiceException of service_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_trust_request) -> [])
      ~input_serializer:(fun (request : update_trust_request) ->
        Json_serializers.update_trust_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.UpdateTrust" ~service
      ~output_deserializer:Json_deserializers.update_trust_result_of_yojson ~error_deserializer

  let request context (request : update_trust_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_trust_request) =
    Smaws_Lib.Direct.call context operation request
end

module VerifyTrust = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ClientException of client_exception
    | `EntityDoesNotExistException of entity_does_not_exist_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `ServiceException of service_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : verify_trust_request) -> [])
      ~input_serializer:(fun (request : verify_trust_request) ->
        Json_serializers.verify_trust_request_to_yojson request)
      ~shape_name:"DirectoryService_20150416.VerifyTrust" ~service
      ~output_deserializer:Json_deserializers.verify_trust_result_of_yojson ~error_deserializer

  let request context (request : verify_trust_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : verify_trust_request) =
    Smaws_Lib.Direct.call context operation request
end

module Waiters = struct
  let rec jmespath_of_describe_hybrid_ad_update_result (x : describe_hybrid_ad_update_result) =
    Smaws_Lib.Jmespath.Object
      [
        ( "NextToken",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.next_token );
        ( "UpdateActivities",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_hybrid_update_activities v)
            x.update_activities );
      ]

  and jmespath_of_hybrid_update_activities (x : hybrid_update_activities) =
    Smaws_Lib.Jmespath.Object
      [
        ( "HybridAdministratorAccount",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_hybrid_update_info_entries v)
            x.hybrid_administrator_account );
        ( "SelfManagedInstances",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_hybrid_update_info_entries v)
            x.self_managed_instances );
      ]

  and jmespath_of_hybrid_update_info_entries (x : hybrid_update_info_entries) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_hybrid_update_info_entry v) x)

  and jmespath_of_hybrid_update_info_entry (x : hybrid_update_info_entry) =
    Smaws_Lib.Jmespath.Object
      [
        ( "AssessmentId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.assessment_id
        );
        ( "LastUpdatedDateTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.last_updated_date_time );
        ( "StartTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.start_time );
        ( "PreviousValue",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_hybrid_update_value v)
            x.previous_value );
        ( "NewValue",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_hybrid_update_value v)
            x.new_value );
        ( "InitiatedBy",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.initiated_by
        );
        ( "StatusReason",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.status_reason
        );
        ( "Status",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_update_status v) x.status );
      ]

  and jmespath_of_hybrid_update_value (x : hybrid_update_value) =
    Smaws_Lib.Jmespath.Object
      [
        ( "DnsIps",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_customer_dns_ips v) x.dns_ips );
        ( "InstanceIds",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_assessment_instance_ids v)
            x.instance_ids );
      ]

  and jmespath_of_customer_dns_ips (x : customer_dns_ips) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_assessment_instance_ids (x : assessment_instance_ids) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_update_status (x : update_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | UPDATE_FAILED -> "UpdateFailed"
      | UPDATING -> "Updating"
      | UPDATED -> "Updated"
      | Unknown_value v -> v)

  let hybrid_ad_updated =
    {
      Smaws_Lib.Waiter.name = "HybridADUpdated";
      operation = DescribeHybridADUpdate.operation;
      to_jmespath = jmespath_of_describe_hybrid_ad_update_result;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "UpdateActivities.SelfManagedInstances[].Status";
                  expected = "Updated";
                  comparator = Smaws_Lib.Waiter.All_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "UpdateActivities.SelfManagedInstances[].Status";
                  expected = "UpdateFailed";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
        ];
      min_delay = 120.;
      max_delay = 120.;
    }

  let wait_until_hybrid_ad_updated context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait hybrid_ad_updated input
end
