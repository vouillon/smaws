open Types
open Service_metadata

module AssociateDelegateToResource = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.workmail#EntityNotFoundException"
    | `EntityStateException _ -> "com.amazonaws.workmail#EntityStateException"
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | `UnsupportedOperationException _ -> "com.amazonaws.workmail#UnsupportedOperationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "EntityStateException" ->
          `EntityStateException (Json_deserializers.entity_state_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _, "UnsupportedOperationException" ->
          `UnsupportedOperationException
            (Json_deserializers.unsupported_operation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : associate_delegate_to_resource_request) -> [])
      ~input_serializer:(fun (request : associate_delegate_to_resource_request) ->
        Json_serializers.associate_delegate_to_resource_request_to_yojson request)
      ~shape_name:"WorkMailService.AssociateDelegateToResource" ~service
      ~output_deserializer:Json_deserializers.associate_delegate_to_resource_response_of_yojson
      ~error_deserializer

  let request context (request : associate_delegate_to_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : associate_delegate_to_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module AssociateMemberToGroup = struct
  let error_to_string = function
    | `DirectoryServiceAuthenticationFailedException _ ->
        "com.amazonaws.workmail#DirectoryServiceAuthenticationFailedException"
    | `DirectoryUnavailableException _ -> "com.amazonaws.workmail#DirectoryUnavailableException"
    | `EntityNotFoundException _ -> "com.amazonaws.workmail#EntityNotFoundException"
    | `EntityStateException _ -> "com.amazonaws.workmail#EntityStateException"
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | `UnsupportedOperationException _ -> "com.amazonaws.workmail#UnsupportedOperationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DirectoryServiceAuthenticationFailedException" ->
          `DirectoryServiceAuthenticationFailedException
            (Json_deserializers.directory_service_authentication_failed_exception_of_yojson tree
               path)
      | _, "DirectoryUnavailableException" ->
          `DirectoryUnavailableException
            (Json_deserializers.directory_unavailable_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "EntityStateException" ->
          `EntityStateException (Json_deserializers.entity_state_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _, "UnsupportedOperationException" ->
          `UnsupportedOperationException
            (Json_deserializers.unsupported_operation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : associate_member_to_group_request) -> [])
      ~input_serializer:(fun (request : associate_member_to_group_request) ->
        Json_serializers.associate_member_to_group_request_to_yojson request)
      ~shape_name:"WorkMailService.AssociateMemberToGroup" ~service
      ~output_deserializer:Json_deserializers.associate_member_to_group_response_of_yojson
      ~error_deserializer

  let request context (request : associate_member_to_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : associate_member_to_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module AssumeImpersonationRole = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workmail#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : assume_impersonation_role_request) -> [])
      ~input_serializer:(fun (request : assume_impersonation_role_request) ->
        Json_serializers.assume_impersonation_role_request_to_yojson request)
      ~shape_name:"WorkMailService.AssumeImpersonationRole" ~service
      ~output_deserializer:Json_deserializers.assume_impersonation_role_response_of_yojson
      ~error_deserializer

  let request context (request : assume_impersonation_role_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : assume_impersonation_role_request) =
    Smaws_Lib.Direct.call context operation request
end

module CancelMailboxExportJob = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.workmail#EntityNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : cancel_mailbox_export_job_request) -> [])
      ~input_serializer:(fun (request : cancel_mailbox_export_job_request) ->
        Json_serializers.cancel_mailbox_export_job_request_to_yojson request)
      ~shape_name:"WorkMailService.CancelMailboxExportJob" ~service
      ~output_deserializer:Json_deserializers.cancel_mailbox_export_job_response_of_yojson
      ~error_deserializer

  let request context (request : cancel_mailbox_export_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : cancel_mailbox_export_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateAlias = struct
  let error_to_string = function
    | `EmailAddressInUseException _ -> "com.amazonaws.workmail#EmailAddressInUseException"
    | `EntityNotFoundException _ -> "com.amazonaws.workmail#EntityNotFoundException"
    | `EntityStateException _ -> "com.amazonaws.workmail#EntityStateException"
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `LimitExceededException _ -> "com.amazonaws.workmail#LimitExceededException"
    | `MailDomainNotFoundException _ -> "com.amazonaws.workmail#MailDomainNotFoundException"
    | `MailDomainStateException _ -> "com.amazonaws.workmail#MailDomainStateException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EmailAddressInUseException" ->
          `EmailAddressInUseException
            (Json_deserializers.email_address_in_use_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "EntityStateException" ->
          `EntityStateException (Json_deserializers.entity_state_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "MailDomainNotFoundException" ->
          `MailDomainNotFoundException
            (Json_deserializers.mail_domain_not_found_exception_of_yojson tree path)
      | _, "MailDomainStateException" ->
          `MailDomainStateException
            (Json_deserializers.mail_domain_state_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_alias_request) -> [])
      ~input_serializer:(fun (request : create_alias_request) ->
        Json_serializers.create_alias_request_to_yojson request)
      ~shape_name:"WorkMailService.CreateAlias" ~service
      ~output_deserializer:Json_deserializers.create_alias_response_of_yojson ~error_deserializer

  let request context (request : create_alias_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_alias_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateAvailabilityConfiguration = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `LimitExceededException _ -> "com.amazonaws.workmail#LimitExceededException"
    | `NameAvailabilityException _ -> "com.amazonaws.workmail#NameAvailabilityException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NameAvailabilityException" ->
          `NameAvailabilityException
            (Json_deserializers.name_availability_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_availability_configuration_request) -> [])
      ~input_serializer:(fun (request : create_availability_configuration_request) ->
        Json_serializers.create_availability_configuration_request_to_yojson request)
      ~shape_name:"WorkMailService.CreateAvailabilityConfiguration" ~service
      ~output_deserializer:Json_deserializers.create_availability_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : create_availability_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_availability_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateGroup = struct
  let error_to_string = function
    | `DirectoryServiceAuthenticationFailedException _ ->
        "com.amazonaws.workmail#DirectoryServiceAuthenticationFailedException"
    | `DirectoryUnavailableException _ -> "com.amazonaws.workmail#DirectoryUnavailableException"
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `NameAvailabilityException _ -> "com.amazonaws.workmail#NameAvailabilityException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | `ReservedNameException _ -> "com.amazonaws.workmail#ReservedNameException"
    | `UnsupportedOperationException _ -> "com.amazonaws.workmail#UnsupportedOperationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DirectoryServiceAuthenticationFailedException" ->
          `DirectoryServiceAuthenticationFailedException
            (Json_deserializers.directory_service_authentication_failed_exception_of_yojson tree
               path)
      | _, "DirectoryUnavailableException" ->
          `DirectoryUnavailableException
            (Json_deserializers.directory_unavailable_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "NameAvailabilityException" ->
          `NameAvailabilityException
            (Json_deserializers.name_availability_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _, "ReservedNameException" ->
          `ReservedNameException (Json_deserializers.reserved_name_exception_of_yojson tree path)
      | _, "UnsupportedOperationException" ->
          `UnsupportedOperationException
            (Json_deserializers.unsupported_operation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_group_request) -> [])
      ~input_serializer:(fun (request : create_group_request) ->
        Json_serializers.create_group_request_to_yojson request)
      ~shape_name:"WorkMailService.CreateGroup" ~service
      ~output_deserializer:Json_deserializers.create_group_response_of_yojson ~error_deserializer

  let request context (request : create_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateIdentityCenterApplication = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_identity_center_application_request) -> [])
      ~input_serializer:(fun (request : create_identity_center_application_request) ->
        Json_serializers.create_identity_center_application_request_to_yojson request)
      ~shape_name:"WorkMailService.CreateIdentityCenterApplication" ~service
      ~output_deserializer:Json_deserializers.create_identity_center_application_response_of_yojson
      ~error_deserializer

  let request context (request : create_identity_center_application_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_identity_center_application_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateImpersonationRole = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.workmail#EntityNotFoundException"
    | `EntityStateException _ -> "com.amazonaws.workmail#EntityStateException"
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `LimitExceededException _ -> "com.amazonaws.workmail#LimitExceededException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "EntityStateException" ->
          `EntityStateException (Json_deserializers.entity_state_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_impersonation_role_request) -> [])
      ~input_serializer:(fun (request : create_impersonation_role_request) ->
        Json_serializers.create_impersonation_role_request_to_yojson request)
      ~shape_name:"WorkMailService.CreateImpersonationRole" ~service
      ~output_deserializer:Json_deserializers.create_impersonation_role_response_of_yojson
      ~error_deserializer

  let request context (request : create_impersonation_role_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_impersonation_role_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateMobileDeviceAccessRule = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `LimitExceededException _ -> "com.amazonaws.workmail#LimitExceededException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_mobile_device_access_rule_request) -> [])
      ~input_serializer:(fun (request : create_mobile_device_access_rule_request) ->
        Json_serializers.create_mobile_device_access_rule_request_to_yojson request)
      ~shape_name:"WorkMailService.CreateMobileDeviceAccessRule" ~service
      ~output_deserializer:Json_deserializers.create_mobile_device_access_rule_response_of_yojson
      ~error_deserializer

  let request context (request : create_mobile_device_access_rule_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_mobile_device_access_rule_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateOrganization = struct
  let error_to_string = function
    | `DirectoryInUseException _ -> "com.amazonaws.workmail#DirectoryInUseException"
    | `DirectoryUnavailableException _ -> "com.amazonaws.workmail#DirectoryUnavailableException"
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `LimitExceededException _ -> "com.amazonaws.workmail#LimitExceededException"
    | `NameAvailabilityException _ -> "com.amazonaws.workmail#NameAvailabilityException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DirectoryInUseException" ->
          `DirectoryInUseException
            (Json_deserializers.directory_in_use_exception_of_yojson tree path)
      | _, "DirectoryUnavailableException" ->
          `DirectoryUnavailableException
            (Json_deserializers.directory_unavailable_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NameAvailabilityException" ->
          `NameAvailabilityException
            (Json_deserializers.name_availability_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_organization_request) -> [])
      ~input_serializer:(fun (request : create_organization_request) ->
        Json_serializers.create_organization_request_to_yojson request)
      ~shape_name:"WorkMailService.CreateOrganization" ~service
      ~output_deserializer:Json_deserializers.create_organization_response_of_yojson
      ~error_deserializer

  let request context (request : create_organization_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_organization_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateResource = struct
  let error_to_string = function
    | `DirectoryServiceAuthenticationFailedException _ ->
        "com.amazonaws.workmail#DirectoryServiceAuthenticationFailedException"
    | `DirectoryUnavailableException _ -> "com.amazonaws.workmail#DirectoryUnavailableException"
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `NameAvailabilityException _ -> "com.amazonaws.workmail#NameAvailabilityException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | `ReservedNameException _ -> "com.amazonaws.workmail#ReservedNameException"
    | `UnsupportedOperationException _ -> "com.amazonaws.workmail#UnsupportedOperationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DirectoryServiceAuthenticationFailedException" ->
          `DirectoryServiceAuthenticationFailedException
            (Json_deserializers.directory_service_authentication_failed_exception_of_yojson tree
               path)
      | _, "DirectoryUnavailableException" ->
          `DirectoryUnavailableException
            (Json_deserializers.directory_unavailable_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "NameAvailabilityException" ->
          `NameAvailabilityException
            (Json_deserializers.name_availability_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _, "ReservedNameException" ->
          `ReservedNameException (Json_deserializers.reserved_name_exception_of_yojson tree path)
      | _, "UnsupportedOperationException" ->
          `UnsupportedOperationException
            (Json_deserializers.unsupported_operation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_resource_request) -> [])
      ~input_serializer:(fun (request : create_resource_request) ->
        Json_serializers.create_resource_request_to_yojson request)
      ~shape_name:"WorkMailService.CreateResource" ~service
      ~output_deserializer:Json_deserializers.create_resource_response_of_yojson ~error_deserializer

  let request context (request : create_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateUser = struct
  let error_to_string = function
    | `DirectoryServiceAuthenticationFailedException _ ->
        "com.amazonaws.workmail#DirectoryServiceAuthenticationFailedException"
    | `DirectoryUnavailableException _ -> "com.amazonaws.workmail#DirectoryUnavailableException"
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `InvalidPasswordException _ -> "com.amazonaws.workmail#InvalidPasswordException"
    | `NameAvailabilityException _ -> "com.amazonaws.workmail#NameAvailabilityException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | `ReservedNameException _ -> "com.amazonaws.workmail#ReservedNameException"
    | `UnsupportedOperationException _ -> "com.amazonaws.workmail#UnsupportedOperationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DirectoryServiceAuthenticationFailedException" ->
          `DirectoryServiceAuthenticationFailedException
            (Json_deserializers.directory_service_authentication_failed_exception_of_yojson tree
               path)
      | _, "DirectoryUnavailableException" ->
          `DirectoryUnavailableException
            (Json_deserializers.directory_unavailable_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "InvalidPasswordException" ->
          `InvalidPasswordException
            (Json_deserializers.invalid_password_exception_of_yojson tree path)
      | _, "NameAvailabilityException" ->
          `NameAvailabilityException
            (Json_deserializers.name_availability_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _, "ReservedNameException" ->
          `ReservedNameException (Json_deserializers.reserved_name_exception_of_yojson tree path)
      | _, "UnsupportedOperationException" ->
          `UnsupportedOperationException
            (Json_deserializers.unsupported_operation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_user_request) -> [])
      ~input_serializer:(fun (request : create_user_request) ->
        Json_serializers.create_user_request_to_yojson request)
      ~shape_name:"WorkMailService.CreateUser" ~service
      ~output_deserializer:Json_deserializers.create_user_response_of_yojson ~error_deserializer

  let request context (request : create_user_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_user_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteAccessControlRule = struct
  let error_to_string = function
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_access_control_rule_request) -> [])
      ~input_serializer:(fun (request : delete_access_control_rule_request) ->
        Json_serializers.delete_access_control_rule_request_to_yojson request)
      ~shape_name:"WorkMailService.DeleteAccessControlRule" ~service
      ~output_deserializer:Json_deserializers.delete_access_control_rule_response_of_yojson
      ~error_deserializer

  let request context (request : delete_access_control_rule_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_access_control_rule_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteAlias = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.workmail#EntityNotFoundException"
    | `EntityStateException _ -> "com.amazonaws.workmail#EntityStateException"
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "EntityStateException" ->
          `EntityStateException (Json_deserializers.entity_state_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_alias_request) -> [])
      ~input_serializer:(fun (request : delete_alias_request) ->
        Json_serializers.delete_alias_request_to_yojson request)
      ~shape_name:"WorkMailService.DeleteAlias" ~service
      ~output_deserializer:Json_deserializers.delete_alias_response_of_yojson ~error_deserializer

  let request context (request : delete_alias_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_alias_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteAvailabilityConfiguration = struct
  let error_to_string = function
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_availability_configuration_request) -> [])
      ~input_serializer:(fun (request : delete_availability_configuration_request) ->
        Json_serializers.delete_availability_configuration_request_to_yojson request)
      ~shape_name:"WorkMailService.DeleteAvailabilityConfiguration" ~service
      ~output_deserializer:Json_deserializers.delete_availability_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : delete_availability_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_availability_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteEmailMonitoringConfiguration = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_email_monitoring_configuration_request) -> [])
      ~input_serializer:(fun (request : delete_email_monitoring_configuration_request) ->
        Json_serializers.delete_email_monitoring_configuration_request_to_yojson request)
      ~shape_name:"WorkMailService.DeleteEmailMonitoringConfiguration" ~service
      ~output_deserializer:
        Json_deserializers.delete_email_monitoring_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : delete_email_monitoring_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_email_monitoring_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteGroup = struct
  let error_to_string = function
    | `DirectoryServiceAuthenticationFailedException _ ->
        "com.amazonaws.workmail#DirectoryServiceAuthenticationFailedException"
    | `DirectoryUnavailableException _ -> "com.amazonaws.workmail#DirectoryUnavailableException"
    | `EntityStateException _ -> "com.amazonaws.workmail#EntityStateException"
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | `UnsupportedOperationException _ -> "com.amazonaws.workmail#UnsupportedOperationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DirectoryServiceAuthenticationFailedException" ->
          `DirectoryServiceAuthenticationFailedException
            (Json_deserializers.directory_service_authentication_failed_exception_of_yojson tree
               path)
      | _, "DirectoryUnavailableException" ->
          `DirectoryUnavailableException
            (Json_deserializers.directory_unavailable_exception_of_yojson tree path)
      | _, "EntityStateException" ->
          `EntityStateException (Json_deserializers.entity_state_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _, "UnsupportedOperationException" ->
          `UnsupportedOperationException
            (Json_deserializers.unsupported_operation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_group_request) -> [])
      ~input_serializer:(fun (request : delete_group_request) ->
        Json_serializers.delete_group_request_to_yojson request)
      ~shape_name:"WorkMailService.DeleteGroup" ~service
      ~output_deserializer:Json_deserializers.delete_group_response_of_yojson ~error_deserializer

  let request context (request : delete_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteIdentityCenterApplication = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_identity_center_application_request) -> [])
      ~input_serializer:(fun (request : delete_identity_center_application_request) ->
        Json_serializers.delete_identity_center_application_request_to_yojson request)
      ~shape_name:"WorkMailService.DeleteIdentityCenterApplication" ~service
      ~output_deserializer:Json_deserializers.delete_identity_center_application_response_of_yojson
      ~error_deserializer

  let request context (request : delete_identity_center_application_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_identity_center_application_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteIdentityProviderConfiguration = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_identity_provider_configuration_request) -> [])
      ~input_serializer:(fun (request : delete_identity_provider_configuration_request) ->
        Json_serializers.delete_identity_provider_configuration_request_to_yojson request)
      ~shape_name:"WorkMailService.DeleteIdentityProviderConfiguration" ~service
      ~output_deserializer:
        Json_deserializers.delete_identity_provider_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : delete_identity_provider_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_identity_provider_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteImpersonationRole = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_impersonation_role_request) -> [])
      ~input_serializer:(fun (request : delete_impersonation_role_request) ->
        Json_serializers.delete_impersonation_role_request_to_yojson request)
      ~shape_name:"WorkMailService.DeleteImpersonationRole" ~service
      ~output_deserializer:Json_deserializers.delete_impersonation_role_response_of_yojson
      ~error_deserializer

  let request context (request : delete_impersonation_role_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_impersonation_role_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteMailboxPermissions = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.workmail#EntityNotFoundException"
    | `EntityStateException _ -> "com.amazonaws.workmail#EntityStateException"
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "EntityStateException" ->
          `EntityStateException (Json_deserializers.entity_state_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_mailbox_permissions_request) -> [])
      ~input_serializer:(fun (request : delete_mailbox_permissions_request) ->
        Json_serializers.delete_mailbox_permissions_request_to_yojson request)
      ~shape_name:"WorkMailService.DeleteMailboxPermissions" ~service
      ~output_deserializer:Json_deserializers.delete_mailbox_permissions_response_of_yojson
      ~error_deserializer

  let request context (request : delete_mailbox_permissions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_mailbox_permissions_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteMobileDeviceAccessOverride = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.workmail#EntityNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_mobile_device_access_override_request) -> [])
      ~input_serializer:(fun (request : delete_mobile_device_access_override_request) ->
        Json_serializers.delete_mobile_device_access_override_request_to_yojson request)
      ~shape_name:"WorkMailService.DeleteMobileDeviceAccessOverride" ~service
      ~output_deserializer:
        Json_deserializers.delete_mobile_device_access_override_response_of_yojson
      ~error_deserializer

  let request context (request : delete_mobile_device_access_override_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_mobile_device_access_override_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteMobileDeviceAccessRule = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_mobile_device_access_rule_request) -> [])
      ~input_serializer:(fun (request : delete_mobile_device_access_rule_request) ->
        Json_serializers.delete_mobile_device_access_rule_request_to_yojson request)
      ~shape_name:"WorkMailService.DeleteMobileDeviceAccessRule" ~service
      ~output_deserializer:Json_deserializers.delete_mobile_device_access_rule_response_of_yojson
      ~error_deserializer

  let request context (request : delete_mobile_device_access_rule_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_mobile_device_access_rule_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteOrganization = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_organization_request) -> [])
      ~input_serializer:(fun (request : delete_organization_request) ->
        Json_serializers.delete_organization_request_to_yojson request)
      ~shape_name:"WorkMailService.DeleteOrganization" ~service
      ~output_deserializer:Json_deserializers.delete_organization_response_of_yojson
      ~error_deserializer

  let request context (request : delete_organization_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_organization_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeletePersonalAccessToken = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_personal_access_token_request) -> [])
      ~input_serializer:(fun (request : delete_personal_access_token_request) ->
        Json_serializers.delete_personal_access_token_request_to_yojson request)
      ~shape_name:"WorkMailService.DeletePersonalAccessToken" ~service
      ~output_deserializer:Json_deserializers.delete_personal_access_token_response_of_yojson
      ~error_deserializer

  let request context (request : delete_personal_access_token_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_personal_access_token_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteResource = struct
  let error_to_string = function
    | `EntityStateException _ -> "com.amazonaws.workmail#EntityStateException"
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | `UnsupportedOperationException _ -> "com.amazonaws.workmail#UnsupportedOperationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityStateException" ->
          `EntityStateException (Json_deserializers.entity_state_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _, "UnsupportedOperationException" ->
          `UnsupportedOperationException
            (Json_deserializers.unsupported_operation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_resource_request) -> [])
      ~input_serializer:(fun (request : delete_resource_request) ->
        Json_serializers.delete_resource_request_to_yojson request)
      ~shape_name:"WorkMailService.DeleteResource" ~service
      ~output_deserializer:Json_deserializers.delete_resource_response_of_yojson ~error_deserializer

  let request context (request : delete_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteRetentionPolicy = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_retention_policy_request) -> [])
      ~input_serializer:(fun (request : delete_retention_policy_request) ->
        Json_serializers.delete_retention_policy_request_to_yojson request)
      ~shape_name:"WorkMailService.DeleteRetentionPolicy" ~service
      ~output_deserializer:Json_deserializers.delete_retention_policy_response_of_yojson
      ~error_deserializer

  let request context (request : delete_retention_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_retention_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteUser = struct
  let error_to_string = function
    | `DirectoryServiceAuthenticationFailedException _ ->
        "com.amazonaws.workmail#DirectoryServiceAuthenticationFailedException"
    | `DirectoryUnavailableException _ -> "com.amazonaws.workmail#DirectoryUnavailableException"
    | `EntityStateException _ -> "com.amazonaws.workmail#EntityStateException"
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | `UnsupportedOperationException _ -> "com.amazonaws.workmail#UnsupportedOperationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DirectoryServiceAuthenticationFailedException" ->
          `DirectoryServiceAuthenticationFailedException
            (Json_deserializers.directory_service_authentication_failed_exception_of_yojson tree
               path)
      | _, "DirectoryUnavailableException" ->
          `DirectoryUnavailableException
            (Json_deserializers.directory_unavailable_exception_of_yojson tree path)
      | _, "EntityStateException" ->
          `EntityStateException (Json_deserializers.entity_state_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _, "UnsupportedOperationException" ->
          `UnsupportedOperationException
            (Json_deserializers.unsupported_operation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_user_request) -> [])
      ~input_serializer:(fun (request : delete_user_request) ->
        Json_serializers.delete_user_request_to_yojson request)
      ~shape_name:"WorkMailService.DeleteUser" ~service
      ~output_deserializer:Json_deserializers.delete_user_response_of_yojson ~error_deserializer

  let request context (request : delete_user_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_user_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeregisterFromWorkMail = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.workmail#EntityNotFoundException"
    | `EntityStateException _ -> "com.amazonaws.workmail#EntityStateException"
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "EntityStateException" ->
          `EntityStateException (Json_deserializers.entity_state_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : deregister_from_work_mail_request) -> [])
      ~input_serializer:(fun (request : deregister_from_work_mail_request) ->
        Json_serializers.deregister_from_work_mail_request_to_yojson request)
      ~shape_name:"WorkMailService.DeregisterFromWorkMail" ~service
      ~output_deserializer:Json_deserializers.deregister_from_work_mail_response_of_yojson
      ~error_deserializer

  let request context (request : deregister_from_work_mail_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : deregister_from_work_mail_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeregisterMailDomain = struct
  let error_to_string = function
    | `InvalidCustomSesConfigurationException _ ->
        "com.amazonaws.workmail#InvalidCustomSesConfigurationException"
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `MailDomainInUseException _ -> "com.amazonaws.workmail#MailDomainInUseException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidCustomSesConfigurationException" ->
          `InvalidCustomSesConfigurationException
            (Json_deserializers.invalid_custom_ses_configuration_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "MailDomainInUseException" ->
          `MailDomainInUseException
            (Json_deserializers.mail_domain_in_use_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : deregister_mail_domain_request) -> [])
      ~input_serializer:(fun (request : deregister_mail_domain_request) ->
        Json_serializers.deregister_mail_domain_request_to_yojson request)
      ~shape_name:"WorkMailService.DeregisterMailDomain" ~service
      ~output_deserializer:Json_deserializers.deregister_mail_domain_response_of_yojson
      ~error_deserializer

  let request context (request : deregister_mail_domain_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : deregister_mail_domain_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeEmailMonitoringConfiguration = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workmail#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_email_monitoring_configuration_request) -> [])
      ~input_serializer:(fun (request : describe_email_monitoring_configuration_request) ->
        Json_serializers.describe_email_monitoring_configuration_request_to_yojson request)
      ~shape_name:"WorkMailService.DescribeEmailMonitoringConfiguration" ~service
      ~output_deserializer:
        Json_deserializers.describe_email_monitoring_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : describe_email_monitoring_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_email_monitoring_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeEntity = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.workmail#EntityNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_entity_request) -> [])
      ~input_serializer:(fun (request : describe_entity_request) ->
        Json_serializers.describe_entity_request_to_yojson request)
      ~shape_name:"WorkMailService.DescribeEntity" ~service
      ~output_deserializer:Json_deserializers.describe_entity_response_of_yojson ~error_deserializer

  let request context (request : describe_entity_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_entity_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeGroup = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.workmail#EntityNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_group_request) -> [])
      ~input_serializer:(fun (request : describe_group_request) ->
        Json_serializers.describe_group_request_to_yojson request)
      ~shape_name:"WorkMailService.DescribeGroup" ~service
      ~output_deserializer:Json_deserializers.describe_group_response_of_yojson ~error_deserializer

  let request context (request : describe_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeIdentityProviderConfiguration = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workmail#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_identity_provider_configuration_request) -> [])
      ~input_serializer:(fun (request : describe_identity_provider_configuration_request) ->
        Json_serializers.describe_identity_provider_configuration_request_to_yojson request)
      ~shape_name:"WorkMailService.DescribeIdentityProviderConfiguration" ~service
      ~output_deserializer:
        Json_deserializers.describe_identity_provider_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : describe_identity_provider_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_identity_provider_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeInboundDmarcSettings = struct
  let error_to_string = function
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_inbound_dmarc_settings_request) -> [])
      ~input_serializer:(fun (request : describe_inbound_dmarc_settings_request) ->
        Json_serializers.describe_inbound_dmarc_settings_request_to_yojson request)
      ~shape_name:"WorkMailService.DescribeInboundDmarcSettings" ~service
      ~output_deserializer:Json_deserializers.describe_inbound_dmarc_settings_response_of_yojson
      ~error_deserializer

  let request context (request : describe_inbound_dmarc_settings_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_inbound_dmarc_settings_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeMailboxExportJob = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.workmail#EntityNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_mailbox_export_job_request) -> [])
      ~input_serializer:(fun (request : describe_mailbox_export_job_request) ->
        Json_serializers.describe_mailbox_export_job_request_to_yojson request)
      ~shape_name:"WorkMailService.DescribeMailboxExportJob" ~service
      ~output_deserializer:Json_deserializers.describe_mailbox_export_job_response_of_yojson
      ~error_deserializer

  let request context (request : describe_mailbox_export_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_mailbox_export_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeOrganization = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_organization_request) -> [])
      ~input_serializer:(fun (request : describe_organization_request) ->
        Json_serializers.describe_organization_request_to_yojson request)
      ~shape_name:"WorkMailService.DescribeOrganization" ~service
      ~output_deserializer:Json_deserializers.describe_organization_response_of_yojson
      ~error_deserializer

  let request context (request : describe_organization_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_organization_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeResource = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.workmail#EntityNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | `UnsupportedOperationException _ -> "com.amazonaws.workmail#UnsupportedOperationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _, "UnsupportedOperationException" ->
          `UnsupportedOperationException
            (Json_deserializers.unsupported_operation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_resource_request) -> [])
      ~input_serializer:(fun (request : describe_resource_request) ->
        Json_serializers.describe_resource_request_to_yojson request)
      ~shape_name:"WorkMailService.DescribeResource" ~service
      ~output_deserializer:Json_deserializers.describe_resource_response_of_yojson
      ~error_deserializer

  let request context (request : describe_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeUser = struct
  let error_to_string = function
    | `DirectoryServiceAuthenticationFailedException _ ->
        "com.amazonaws.workmail#DirectoryServiceAuthenticationFailedException"
    | `DirectoryUnavailableException _ -> "com.amazonaws.workmail#DirectoryUnavailableException"
    | `EntityNotFoundException _ -> "com.amazonaws.workmail#EntityNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DirectoryServiceAuthenticationFailedException" ->
          `DirectoryServiceAuthenticationFailedException
            (Json_deserializers.directory_service_authentication_failed_exception_of_yojson tree
               path)
      | _, "DirectoryUnavailableException" ->
          `DirectoryUnavailableException
            (Json_deserializers.directory_unavailable_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_user_request) -> [])
      ~input_serializer:(fun (request : describe_user_request) ->
        Json_serializers.describe_user_request_to_yojson request)
      ~shape_name:"WorkMailService.DescribeUser" ~service
      ~output_deserializer:Json_deserializers.describe_user_response_of_yojson ~error_deserializer

  let request context (request : describe_user_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_user_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisassociateDelegateFromResource = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.workmail#EntityNotFoundException"
    | `EntityStateException _ -> "com.amazonaws.workmail#EntityStateException"
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | `UnsupportedOperationException _ -> "com.amazonaws.workmail#UnsupportedOperationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "EntityStateException" ->
          `EntityStateException (Json_deserializers.entity_state_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _, "UnsupportedOperationException" ->
          `UnsupportedOperationException
            (Json_deserializers.unsupported_operation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : disassociate_delegate_from_resource_request) -> [])
      ~input_serializer:(fun (request : disassociate_delegate_from_resource_request) ->
        Json_serializers.disassociate_delegate_from_resource_request_to_yojson request)
      ~shape_name:"WorkMailService.DisassociateDelegateFromResource" ~service
      ~output_deserializer:Json_deserializers.disassociate_delegate_from_resource_response_of_yojson
      ~error_deserializer

  let request context (request : disassociate_delegate_from_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disassociate_delegate_from_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisassociateMemberFromGroup = struct
  let error_to_string = function
    | `DirectoryServiceAuthenticationFailedException _ ->
        "com.amazonaws.workmail#DirectoryServiceAuthenticationFailedException"
    | `DirectoryUnavailableException _ -> "com.amazonaws.workmail#DirectoryUnavailableException"
    | `EntityNotFoundException _ -> "com.amazonaws.workmail#EntityNotFoundException"
    | `EntityStateException _ -> "com.amazonaws.workmail#EntityStateException"
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | `UnsupportedOperationException _ -> "com.amazonaws.workmail#UnsupportedOperationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DirectoryServiceAuthenticationFailedException" ->
          `DirectoryServiceAuthenticationFailedException
            (Json_deserializers.directory_service_authentication_failed_exception_of_yojson tree
               path)
      | _, "DirectoryUnavailableException" ->
          `DirectoryUnavailableException
            (Json_deserializers.directory_unavailable_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "EntityStateException" ->
          `EntityStateException (Json_deserializers.entity_state_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _, "UnsupportedOperationException" ->
          `UnsupportedOperationException
            (Json_deserializers.unsupported_operation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : disassociate_member_from_group_request) -> [])
      ~input_serializer:(fun (request : disassociate_member_from_group_request) ->
        Json_serializers.disassociate_member_from_group_request_to_yojson request)
      ~shape_name:"WorkMailService.DisassociateMemberFromGroup" ~service
      ~output_deserializer:Json_deserializers.disassociate_member_from_group_response_of_yojson
      ~error_deserializer

  let request context (request : disassociate_member_from_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disassociate_member_from_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetAccessControlEffect = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.workmail#EntityNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workmail#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_access_control_effect_request) -> [])
      ~input_serializer:(fun (request : get_access_control_effect_request) ->
        Json_serializers.get_access_control_effect_request_to_yojson request)
      ~shape_name:"WorkMailService.GetAccessControlEffect" ~service
      ~output_deserializer:Json_deserializers.get_access_control_effect_response_of_yojson
      ~error_deserializer

  let request context (request : get_access_control_effect_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_access_control_effect_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetDefaultRetentionPolicy = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.workmail#EntityNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_default_retention_policy_request) -> [])
      ~input_serializer:(fun (request : get_default_retention_policy_request) ->
        Json_serializers.get_default_retention_policy_request_to_yojson request)
      ~shape_name:"WorkMailService.GetDefaultRetentionPolicy" ~service
      ~output_deserializer:Json_deserializers.get_default_retention_policy_response_of_yojson
      ~error_deserializer

  let request context (request : get_default_retention_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_default_retention_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetImpersonationRole = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workmail#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_impersonation_role_request) -> [])
      ~input_serializer:(fun (request : get_impersonation_role_request) ->
        Json_serializers.get_impersonation_role_request_to_yojson request)
      ~shape_name:"WorkMailService.GetImpersonationRole" ~service
      ~output_deserializer:Json_deserializers.get_impersonation_role_response_of_yojson
      ~error_deserializer

  let request context (request : get_impersonation_role_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_impersonation_role_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetImpersonationRoleEffect = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.workmail#EntityNotFoundException"
    | `EntityStateException _ -> "com.amazonaws.workmail#EntityStateException"
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workmail#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "EntityStateException" ->
          `EntityStateException (Json_deserializers.entity_state_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_impersonation_role_effect_request) -> [])
      ~input_serializer:(fun (request : get_impersonation_role_effect_request) ->
        Json_serializers.get_impersonation_role_effect_request_to_yojson request)
      ~shape_name:"WorkMailService.GetImpersonationRoleEffect" ~service
      ~output_deserializer:Json_deserializers.get_impersonation_role_effect_response_of_yojson
      ~error_deserializer

  let request context (request : get_impersonation_role_effect_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_impersonation_role_effect_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetMailboxDetails = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.workmail#EntityNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_mailbox_details_request) -> [])
      ~input_serializer:(fun (request : get_mailbox_details_request) ->
        Json_serializers.get_mailbox_details_request_to_yojson request)
      ~shape_name:"WorkMailService.GetMailboxDetails" ~service
      ~output_deserializer:Json_deserializers.get_mailbox_details_response_of_yojson
      ~error_deserializer

  let request context (request : get_mailbox_details_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_mailbox_details_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetMailDomain = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `MailDomainNotFoundException _ -> "com.amazonaws.workmail#MailDomainNotFoundException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "MailDomainNotFoundException" ->
          `MailDomainNotFoundException
            (Json_deserializers.mail_domain_not_found_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_mail_domain_request) -> [])
      ~input_serializer:(fun (request : get_mail_domain_request) ->
        Json_serializers.get_mail_domain_request_to_yojson request)
      ~shape_name:"WorkMailService.GetMailDomain" ~service
      ~output_deserializer:Json_deserializers.get_mail_domain_response_of_yojson ~error_deserializer

  let request context (request : get_mail_domain_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_mail_domain_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetMobileDeviceAccessEffect = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_mobile_device_access_effect_request) -> [])
      ~input_serializer:(fun (request : get_mobile_device_access_effect_request) ->
        Json_serializers.get_mobile_device_access_effect_request_to_yojson request)
      ~shape_name:"WorkMailService.GetMobileDeviceAccessEffect" ~service
      ~output_deserializer:Json_deserializers.get_mobile_device_access_effect_response_of_yojson
      ~error_deserializer

  let request context (request : get_mobile_device_access_effect_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_mobile_device_access_effect_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetMobileDeviceAccessOverride = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.workmail#EntityNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workmail#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_mobile_device_access_override_request) -> [])
      ~input_serializer:(fun (request : get_mobile_device_access_override_request) ->
        Json_serializers.get_mobile_device_access_override_request_to_yojson request)
      ~shape_name:"WorkMailService.GetMobileDeviceAccessOverride" ~service
      ~output_deserializer:Json_deserializers.get_mobile_device_access_override_response_of_yojson
      ~error_deserializer

  let request context (request : get_mobile_device_access_override_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_mobile_device_access_override_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetPersonalAccessTokenMetadata = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workmail#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_personal_access_token_metadata_request) -> [])
      ~input_serializer:(fun (request : get_personal_access_token_metadata_request) ->
        Json_serializers.get_personal_access_token_metadata_request_to_yojson request)
      ~shape_name:"WorkMailService.GetPersonalAccessTokenMetadata" ~service
      ~output_deserializer:Json_deserializers.get_personal_access_token_metadata_response_of_yojson
      ~error_deserializer

  let request context (request : get_personal_access_token_metadata_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_personal_access_token_metadata_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListAccessControlRules = struct
  let error_to_string = function
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_access_control_rules_request) -> [])
      ~input_serializer:(fun (request : list_access_control_rules_request) ->
        Json_serializers.list_access_control_rules_request_to_yojson request)
      ~shape_name:"WorkMailService.ListAccessControlRules" ~service
      ~output_deserializer:Json_deserializers.list_access_control_rules_response_of_yojson
      ~error_deserializer

  let request context (request : list_access_control_rules_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_access_control_rules_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListAliases = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.workmail#EntityNotFoundException"
    | `EntityStateException _ -> "com.amazonaws.workmail#EntityStateException"
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "EntityStateException" ->
          `EntityStateException (Json_deserializers.entity_state_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_aliases_request) -> [])
      ~input_serializer:(fun (request : list_aliases_request) ->
        Json_serializers.list_aliases_request_to_yojson request)
      ~shape_name:"WorkMailService.ListAliases" ~service
      ~output_deserializer:Json_deserializers.list_aliases_response_of_yojson ~error_deserializer

  let request context (request : list_aliases_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_aliases_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_aliases_request) (output : list_aliases_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_aliases_request) = Smaws_Lib.Direct.pages context paginator input
end

module ListAvailabilityConfigurations = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_availability_configurations_request) -> [])
      ~input_serializer:(fun (request : list_availability_configurations_request) ->
        Json_serializers.list_availability_configurations_request_to_yojson request)
      ~shape_name:"WorkMailService.ListAvailabilityConfigurations" ~service
      ~output_deserializer:Json_deserializers.list_availability_configurations_response_of_yojson
      ~error_deserializer

  let request context (request : list_availability_configurations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_availability_configurations_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_availability_configurations_request)
          (output : list_availability_configurations_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_availability_configurations_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_availability_configurations_response) =
    match output.availability_configurations with Some items -> items | None -> []
end

module ListGroupMembers = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.workmail#EntityNotFoundException"
    | `EntityStateException _ -> "com.amazonaws.workmail#EntityStateException"
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "EntityStateException" ->
          `EntityStateException (Json_deserializers.entity_state_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_group_members_request) -> [])
      ~input_serializer:(fun (request : list_group_members_request) ->
        Json_serializers.list_group_members_request_to_yojson request)
      ~shape_name:"WorkMailService.ListGroupMembers" ~service
      ~output_deserializer:Json_deserializers.list_group_members_response_of_yojson
      ~error_deserializer

  let request context (request : list_group_members_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_group_members_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_group_members_request) (output : list_group_members_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_group_members_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListGroups = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.workmail#EntityNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_groups_request) -> [])
      ~input_serializer:(fun (request : list_groups_request) ->
        Json_serializers.list_groups_request_to_yojson request)
      ~shape_name:"WorkMailService.ListGroups" ~service
      ~output_deserializer:Json_deserializers.list_groups_response_of_yojson ~error_deserializer

  let request context (request : list_groups_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_groups_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_groups_request) (output : list_groups_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_groups_request) = Smaws_Lib.Direct.pages context paginator input
end

module ListGroupsForEntity = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.workmail#EntityNotFoundException"
    | `EntityStateException _ -> "com.amazonaws.workmail#EntityStateException"
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "EntityStateException" ->
          `EntityStateException (Json_deserializers.entity_state_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_groups_for_entity_request) -> [])
      ~input_serializer:(fun (request : list_groups_for_entity_request) ->
        Json_serializers.list_groups_for_entity_request_to_yojson request)
      ~shape_name:"WorkMailService.ListGroupsForEntity" ~service
      ~output_deserializer:Json_deserializers.list_groups_for_entity_response_of_yojson
      ~error_deserializer

  let request context (request : list_groups_for_entity_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_groups_for_entity_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_groups_for_entity_request) (output : list_groups_for_entity_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_groups_for_entity_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListImpersonationRoles = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_impersonation_roles_request) -> [])
      ~input_serializer:(fun (request : list_impersonation_roles_request) ->
        Json_serializers.list_impersonation_roles_request_to_yojson request)
      ~shape_name:"WorkMailService.ListImpersonationRoles" ~service
      ~output_deserializer:Json_deserializers.list_impersonation_roles_response_of_yojson
      ~error_deserializer

  let request context (request : list_impersonation_roles_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_impersonation_roles_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_impersonation_roles_request)
          (output : list_impersonation_roles_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_impersonation_roles_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListMailboxExportJobs = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_mailbox_export_jobs_request) -> [])
      ~input_serializer:(fun (request : list_mailbox_export_jobs_request) ->
        Json_serializers.list_mailbox_export_jobs_request_to_yojson request)
      ~shape_name:"WorkMailService.ListMailboxExportJobs" ~service
      ~output_deserializer:Json_deserializers.list_mailbox_export_jobs_response_of_yojson
      ~error_deserializer

  let request context (request : list_mailbox_export_jobs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_mailbox_export_jobs_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_mailbox_export_jobs_request)
          (output : list_mailbox_export_jobs_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_mailbox_export_jobs_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListMailboxPermissions = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.workmail#EntityNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_mailbox_permissions_request) -> [])
      ~input_serializer:(fun (request : list_mailbox_permissions_request) ->
        Json_serializers.list_mailbox_permissions_request_to_yojson request)
      ~shape_name:"WorkMailService.ListMailboxPermissions" ~service
      ~output_deserializer:Json_deserializers.list_mailbox_permissions_response_of_yojson
      ~error_deserializer

  let request context (request : list_mailbox_permissions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_mailbox_permissions_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_mailbox_permissions_request)
          (output : list_mailbox_permissions_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_mailbox_permissions_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListMailDomains = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_mail_domains_request) -> [])
      ~input_serializer:(fun (request : list_mail_domains_request) ->
        Json_serializers.list_mail_domains_request_to_yojson request)
      ~shape_name:"WorkMailService.ListMailDomains" ~service
      ~output_deserializer:Json_deserializers.list_mail_domains_response_of_yojson
      ~error_deserializer

  let request context (request : list_mail_domains_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_mail_domains_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_mail_domains_request) (output : list_mail_domains_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_mail_domains_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListMobileDeviceAccessOverrides = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.workmail#EntityNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_mobile_device_access_overrides_request) -> [])
      ~input_serializer:(fun (request : list_mobile_device_access_overrides_request) ->
        Json_serializers.list_mobile_device_access_overrides_request_to_yojson request)
      ~shape_name:"WorkMailService.ListMobileDeviceAccessOverrides" ~service
      ~output_deserializer:Json_deserializers.list_mobile_device_access_overrides_response_of_yojson
      ~error_deserializer

  let request context (request : list_mobile_device_access_overrides_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_mobile_device_access_overrides_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_mobile_device_access_overrides_request)
          (output : list_mobile_device_access_overrides_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_mobile_device_access_overrides_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListMobileDeviceAccessRules = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_mobile_device_access_rules_request) -> [])
      ~input_serializer:(fun (request : list_mobile_device_access_rules_request) ->
        Json_serializers.list_mobile_device_access_rules_request_to_yojson request)
      ~shape_name:"WorkMailService.ListMobileDeviceAccessRules" ~service
      ~output_deserializer:Json_deserializers.list_mobile_device_access_rules_response_of_yojson
      ~error_deserializer

  let request context (request : list_mobile_device_access_rules_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_mobile_device_access_rules_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListOrganizations = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_organizations_request) -> [])
      ~input_serializer:(fun (request : list_organizations_request) ->
        Json_serializers.list_organizations_request_to_yojson request)
      ~shape_name:"WorkMailService.ListOrganizations" ~service
      ~output_deserializer:Json_deserializers.list_organizations_response_of_yojson
      ~error_deserializer

  let request context (request : list_organizations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_organizations_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_organizations_request) (output : list_organizations_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_organizations_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListPersonalAccessTokens = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.workmail#EntityNotFoundException"
    | `EntityStateException _ -> "com.amazonaws.workmail#EntityStateException"
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "EntityStateException" ->
          `EntityStateException (Json_deserializers.entity_state_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_personal_access_tokens_request) -> [])
      ~input_serializer:(fun (request : list_personal_access_tokens_request) ->
        Json_serializers.list_personal_access_tokens_request_to_yojson request)
      ~shape_name:"WorkMailService.ListPersonalAccessTokens" ~service
      ~output_deserializer:Json_deserializers.list_personal_access_tokens_response_of_yojson
      ~error_deserializer

  let request context (request : list_personal_access_tokens_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_personal_access_tokens_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_personal_access_tokens_request)
          (output : list_personal_access_tokens_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_personal_access_tokens_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_personal_access_tokens_response) =
    match output.personal_access_token_summaries with Some items -> items | None -> []
end

module ListResourceDelegates = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.workmail#EntityNotFoundException"
    | `EntityStateException _ -> "com.amazonaws.workmail#EntityStateException"
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | `UnsupportedOperationException _ -> "com.amazonaws.workmail#UnsupportedOperationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "EntityStateException" ->
          `EntityStateException (Json_deserializers.entity_state_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _, "UnsupportedOperationException" ->
          `UnsupportedOperationException
            (Json_deserializers.unsupported_operation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_resource_delegates_request) -> [])
      ~input_serializer:(fun (request : list_resource_delegates_request) ->
        Json_serializers.list_resource_delegates_request_to_yojson request)
      ~shape_name:"WorkMailService.ListResourceDelegates" ~service
      ~output_deserializer:Json_deserializers.list_resource_delegates_response_of_yojson
      ~error_deserializer

  let request context (request : list_resource_delegates_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_resource_delegates_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_resource_delegates_request)
          (output : list_resource_delegates_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_resource_delegates_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListResources = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | `UnsupportedOperationException _ -> "com.amazonaws.workmail#UnsupportedOperationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _, "UnsupportedOperationException" ->
          `UnsupportedOperationException
            (Json_deserializers.unsupported_operation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_resources_request) -> [])
      ~input_serializer:(fun (request : list_resources_request) ->
        Json_serializers.list_resources_request_to_yojson request)
      ~shape_name:"WorkMailService.ListResources" ~service
      ~output_deserializer:Json_deserializers.list_resources_response_of_yojson ~error_deserializer

  let request context (request : list_resources_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_resources_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_resources_request) (output : list_resources_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_resources_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListTagsForResource = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.workmail#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_tags_for_resource_request) -> [])
      ~input_serializer:(fun (request : list_tags_for_resource_request) ->
        Json_serializers.list_tags_for_resource_request_to_yojson request)
      ~shape_name:"WorkMailService.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_response_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListUsers = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_users_request) -> [])
      ~input_serializer:(fun (request : list_users_request) ->
        Json_serializers.list_users_request_to_yojson request)
      ~shape_name:"WorkMailService.ListUsers" ~service
      ~output_deserializer:Json_deserializers.list_users_response_of_yojson ~error_deserializer

  let request context (request : list_users_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_users_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_users_request) (output : list_users_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_users_request) = Smaws_Lib.Direct.pages context paginator input
end

module PutAccessControlRule = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.workmail#EntityNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `LimitExceededException _ -> "com.amazonaws.workmail#LimitExceededException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workmail#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_access_control_rule_request) -> [])
      ~input_serializer:(fun (request : put_access_control_rule_request) ->
        Json_serializers.put_access_control_rule_request_to_yojson request)
      ~shape_name:"WorkMailService.PutAccessControlRule" ~service
      ~output_deserializer:Json_deserializers.put_access_control_rule_response_of_yojson
      ~error_deserializer

  let request context (request : put_access_control_rule_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_access_control_rule_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutEmailMonitoringConfiguration = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workmail#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_email_monitoring_configuration_request) -> [])
      ~input_serializer:(fun (request : put_email_monitoring_configuration_request) ->
        Json_serializers.put_email_monitoring_configuration_request_to_yojson request)
      ~shape_name:"WorkMailService.PutEmailMonitoringConfiguration" ~service
      ~output_deserializer:Json_deserializers.put_email_monitoring_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : put_email_monitoring_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_email_monitoring_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutIdentityProviderConfiguration = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workmail#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_identity_provider_configuration_request) -> [])
      ~input_serializer:(fun (request : put_identity_provider_configuration_request) ->
        Json_serializers.put_identity_provider_configuration_request_to_yojson request)
      ~shape_name:"WorkMailService.PutIdentityProviderConfiguration" ~service
      ~output_deserializer:Json_deserializers.put_identity_provider_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : put_identity_provider_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_identity_provider_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutInboundDmarcSettings = struct
  let error_to_string = function
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_inbound_dmarc_settings_request) -> [])
      ~input_serializer:(fun (request : put_inbound_dmarc_settings_request) ->
        Json_serializers.put_inbound_dmarc_settings_request_to_yojson request)
      ~shape_name:"WorkMailService.PutInboundDmarcSettings" ~service
      ~output_deserializer:Json_deserializers.put_inbound_dmarc_settings_response_of_yojson
      ~error_deserializer

  let request context (request : put_inbound_dmarc_settings_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_inbound_dmarc_settings_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutMailboxPermissions = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.workmail#EntityNotFoundException"
    | `EntityStateException _ -> "com.amazonaws.workmail#EntityStateException"
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "EntityStateException" ->
          `EntityStateException (Json_deserializers.entity_state_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_mailbox_permissions_request) -> [])
      ~input_serializer:(fun (request : put_mailbox_permissions_request) ->
        Json_serializers.put_mailbox_permissions_request_to_yojson request)
      ~shape_name:"WorkMailService.PutMailboxPermissions" ~service
      ~output_deserializer:Json_deserializers.put_mailbox_permissions_response_of_yojson
      ~error_deserializer

  let request context (request : put_mailbox_permissions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_mailbox_permissions_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutMobileDeviceAccessOverride = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.workmail#EntityNotFoundException"
    | `EntityStateException _ -> "com.amazonaws.workmail#EntityStateException"
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "EntityStateException" ->
          `EntityStateException (Json_deserializers.entity_state_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_mobile_device_access_override_request) -> [])
      ~input_serializer:(fun (request : put_mobile_device_access_override_request) ->
        Json_serializers.put_mobile_device_access_override_request_to_yojson request)
      ~shape_name:"WorkMailService.PutMobileDeviceAccessOverride" ~service
      ~output_deserializer:Json_deserializers.put_mobile_device_access_override_response_of_yojson
      ~error_deserializer

  let request context (request : put_mobile_device_access_override_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_mobile_device_access_override_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutRetentionPolicy = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `LimitExceededException _ -> "com.amazonaws.workmail#LimitExceededException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_retention_policy_request) -> [])
      ~input_serializer:(fun (request : put_retention_policy_request) ->
        Json_serializers.put_retention_policy_request_to_yojson request)
      ~shape_name:"WorkMailService.PutRetentionPolicy" ~service
      ~output_deserializer:Json_deserializers.put_retention_policy_response_of_yojson
      ~error_deserializer

  let request context (request : put_retention_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_retention_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module RegisterMailDomain = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `LimitExceededException _ -> "com.amazonaws.workmail#LimitExceededException"
    | `MailDomainInUseException _ -> "com.amazonaws.workmail#MailDomainInUseException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "MailDomainInUseException" ->
          `MailDomainInUseException
            (Json_deserializers.mail_domain_in_use_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : register_mail_domain_request) -> [])
      ~input_serializer:(fun (request : register_mail_domain_request) ->
        Json_serializers.register_mail_domain_request_to_yojson request)
      ~shape_name:"WorkMailService.RegisterMailDomain" ~service
      ~output_deserializer:Json_deserializers.register_mail_domain_response_of_yojson
      ~error_deserializer

  let request context (request : register_mail_domain_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : register_mail_domain_request) =
    Smaws_Lib.Direct.call context operation request
end

module RegisterToWorkMail = struct
  let error_to_string = function
    | `DirectoryServiceAuthenticationFailedException _ ->
        "com.amazonaws.workmail#DirectoryServiceAuthenticationFailedException"
    | `DirectoryUnavailableException _ -> "com.amazonaws.workmail#DirectoryUnavailableException"
    | `EmailAddressInUseException _ -> "com.amazonaws.workmail#EmailAddressInUseException"
    | `EntityAlreadyRegisteredException _ ->
        "com.amazonaws.workmail#EntityAlreadyRegisteredException"
    | `EntityNotFoundException _ -> "com.amazonaws.workmail#EntityNotFoundException"
    | `EntityStateException _ -> "com.amazonaws.workmail#EntityStateException"
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `MailDomainNotFoundException _ -> "com.amazonaws.workmail#MailDomainNotFoundException"
    | `MailDomainStateException _ -> "com.amazonaws.workmail#MailDomainStateException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | `UnsupportedOperationException _ -> "com.amazonaws.workmail#UnsupportedOperationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DirectoryServiceAuthenticationFailedException" ->
          `DirectoryServiceAuthenticationFailedException
            (Json_deserializers.directory_service_authentication_failed_exception_of_yojson tree
               path)
      | _, "DirectoryUnavailableException" ->
          `DirectoryUnavailableException
            (Json_deserializers.directory_unavailable_exception_of_yojson tree path)
      | _, "EmailAddressInUseException" ->
          `EmailAddressInUseException
            (Json_deserializers.email_address_in_use_exception_of_yojson tree path)
      | _, "EntityAlreadyRegisteredException" ->
          `EntityAlreadyRegisteredException
            (Json_deserializers.entity_already_registered_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "EntityStateException" ->
          `EntityStateException (Json_deserializers.entity_state_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "MailDomainNotFoundException" ->
          `MailDomainNotFoundException
            (Json_deserializers.mail_domain_not_found_exception_of_yojson tree path)
      | _, "MailDomainStateException" ->
          `MailDomainStateException
            (Json_deserializers.mail_domain_state_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _, "UnsupportedOperationException" ->
          `UnsupportedOperationException
            (Json_deserializers.unsupported_operation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : register_to_work_mail_request) -> [])
      ~input_serializer:(fun (request : register_to_work_mail_request) ->
        Json_serializers.register_to_work_mail_request_to_yojson request)
      ~shape_name:"WorkMailService.RegisterToWorkMail" ~service
      ~output_deserializer:Json_deserializers.register_to_work_mail_response_of_yojson
      ~error_deserializer

  let request context (request : register_to_work_mail_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : register_to_work_mail_request) =
    Smaws_Lib.Direct.call context operation request
end

module ResetPassword = struct
  let error_to_string = function
    | `DirectoryServiceAuthenticationFailedException _ ->
        "com.amazonaws.workmail#DirectoryServiceAuthenticationFailedException"
    | `DirectoryUnavailableException _ -> "com.amazonaws.workmail#DirectoryUnavailableException"
    | `EntityNotFoundException _ -> "com.amazonaws.workmail#EntityNotFoundException"
    | `EntityStateException _ -> "com.amazonaws.workmail#EntityStateException"
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `InvalidPasswordException _ -> "com.amazonaws.workmail#InvalidPasswordException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | `UnsupportedOperationException _ -> "com.amazonaws.workmail#UnsupportedOperationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DirectoryServiceAuthenticationFailedException" ->
          `DirectoryServiceAuthenticationFailedException
            (Json_deserializers.directory_service_authentication_failed_exception_of_yojson tree
               path)
      | _, "DirectoryUnavailableException" ->
          `DirectoryUnavailableException
            (Json_deserializers.directory_unavailable_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "EntityStateException" ->
          `EntityStateException (Json_deserializers.entity_state_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "InvalidPasswordException" ->
          `InvalidPasswordException
            (Json_deserializers.invalid_password_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _, "UnsupportedOperationException" ->
          `UnsupportedOperationException
            (Json_deserializers.unsupported_operation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : reset_password_request) -> [])
      ~input_serializer:(fun (request : reset_password_request) ->
        Json_serializers.reset_password_request_to_yojson request)
      ~shape_name:"WorkMailService.ResetPassword" ~service
      ~output_deserializer:Json_deserializers.reset_password_response_of_yojson ~error_deserializer

  let request context (request : reset_password_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : reset_password_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartMailboxExportJob = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.workmail#EntityNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `LimitExceededException _ -> "com.amazonaws.workmail#LimitExceededException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_mailbox_export_job_request) -> [])
      ~input_serializer:(fun (request : start_mailbox_export_job_request) ->
        Json_serializers.start_mailbox_export_job_request_to_yojson request)
      ~shape_name:"WorkMailService.StartMailboxExportJob" ~service
      ~output_deserializer:Json_deserializers.start_mailbox_export_job_response_of_yojson
      ~error_deserializer

  let request context (request : start_mailbox_export_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_mailbox_export_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workmail#ResourceNotFoundException"
    | `TooManyTagsException _ -> "com.amazonaws.workmail#TooManyTagsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "TooManyTagsException" ->
          `TooManyTagsException (Json_deserializers.too_many_tags_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : tag_resource_request) -> [])
      ~input_serializer:(fun (request : tag_resource_request) ->
        Json_serializers.tag_resource_request_to_yojson request)
      ~shape_name:"WorkMailService.TagResource" ~service
      ~output_deserializer:Json_deserializers.tag_resource_response_of_yojson ~error_deserializer

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module TestAvailabilityConfiguration = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workmail#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : test_availability_configuration_request) -> [])
      ~input_serializer:(fun (request : test_availability_configuration_request) ->
        Json_serializers.test_availability_configuration_request_to_yojson request)
      ~shape_name:"WorkMailService.TestAvailabilityConfiguration" ~service
      ~output_deserializer:Json_deserializers.test_availability_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : test_availability_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : test_availability_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.workmail#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : untag_resource_request) -> [])
      ~input_serializer:(fun (request : untag_resource_request) ->
        Json_serializers.untag_resource_request_to_yojson request)
      ~shape_name:"WorkMailService.UntagResource" ~service
      ~output_deserializer:Json_deserializers.untag_resource_response_of_yojson ~error_deserializer

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateAvailabilityConfiguration = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workmail#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_availability_configuration_request) -> [])
      ~input_serializer:(fun (request : update_availability_configuration_request) ->
        Json_serializers.update_availability_configuration_request_to_yojson request)
      ~shape_name:"WorkMailService.UpdateAvailabilityConfiguration" ~service
      ~output_deserializer:Json_deserializers.update_availability_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : update_availability_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_availability_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateDefaultMailDomain = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `MailDomainNotFoundException _ -> "com.amazonaws.workmail#MailDomainNotFoundException"
    | `MailDomainStateException _ -> "com.amazonaws.workmail#MailDomainStateException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "MailDomainNotFoundException" ->
          `MailDomainNotFoundException
            (Json_deserializers.mail_domain_not_found_exception_of_yojson tree path)
      | _, "MailDomainStateException" ->
          `MailDomainStateException
            (Json_deserializers.mail_domain_state_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_default_mail_domain_request) -> [])
      ~input_serializer:(fun (request : update_default_mail_domain_request) ->
        Json_serializers.update_default_mail_domain_request_to_yojson request)
      ~shape_name:"WorkMailService.UpdateDefaultMailDomain" ~service
      ~output_deserializer:Json_deserializers.update_default_mail_domain_response_of_yojson
      ~error_deserializer

  let request context (request : update_default_mail_domain_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_default_mail_domain_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateGroup = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.workmail#EntityNotFoundException"
    | `EntityStateException _ -> "com.amazonaws.workmail#EntityStateException"
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | `UnsupportedOperationException _ -> "com.amazonaws.workmail#UnsupportedOperationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "EntityStateException" ->
          `EntityStateException (Json_deserializers.entity_state_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _, "UnsupportedOperationException" ->
          `UnsupportedOperationException
            (Json_deserializers.unsupported_operation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_group_request) -> [])
      ~input_serializer:(fun (request : update_group_request) ->
        Json_serializers.update_group_request_to_yojson request)
      ~shape_name:"WorkMailService.UpdateGroup" ~service
      ~output_deserializer:Json_deserializers.update_group_response_of_yojson ~error_deserializer

  let request context (request : update_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateImpersonationRole = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.workmail#EntityNotFoundException"
    | `EntityStateException _ -> "com.amazonaws.workmail#EntityStateException"
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `LimitExceededException _ -> "com.amazonaws.workmail#LimitExceededException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workmail#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "EntityStateException" ->
          `EntityStateException (Json_deserializers.entity_state_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_impersonation_role_request) -> [])
      ~input_serializer:(fun (request : update_impersonation_role_request) ->
        Json_serializers.update_impersonation_role_request_to_yojson request)
      ~shape_name:"WorkMailService.UpdateImpersonationRole" ~service
      ~output_deserializer:Json_deserializers.update_impersonation_role_response_of_yojson
      ~error_deserializer

  let request context (request : update_impersonation_role_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_impersonation_role_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateMailboxQuota = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.workmail#EntityNotFoundException"
    | `EntityStateException _ -> "com.amazonaws.workmail#EntityStateException"
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "EntityStateException" ->
          `EntityStateException (Json_deserializers.entity_state_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_mailbox_quota_request) -> [])
      ~input_serializer:(fun (request : update_mailbox_quota_request) ->
        Json_serializers.update_mailbox_quota_request_to_yojson request)
      ~shape_name:"WorkMailService.UpdateMailboxQuota" ~service
      ~output_deserializer:Json_deserializers.update_mailbox_quota_response_of_yojson
      ~error_deserializer

  let request context (request : update_mailbox_quota_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_mailbox_quota_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateMobileDeviceAccessRule = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.workmail#EntityNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_mobile_device_access_rule_request) -> [])
      ~input_serializer:(fun (request : update_mobile_device_access_rule_request) ->
        Json_serializers.update_mobile_device_access_rule_request_to_yojson request)
      ~shape_name:"WorkMailService.UpdateMobileDeviceAccessRule" ~service
      ~output_deserializer:Json_deserializers.update_mobile_device_access_rule_response_of_yojson
      ~error_deserializer

  let request context (request : update_mobile_device_access_rule_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_mobile_device_access_rule_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdatePrimaryEmailAddress = struct
  let error_to_string = function
    | `DirectoryServiceAuthenticationFailedException _ ->
        "com.amazonaws.workmail#DirectoryServiceAuthenticationFailedException"
    | `DirectoryUnavailableException _ -> "com.amazonaws.workmail#DirectoryUnavailableException"
    | `EmailAddressInUseException _ -> "com.amazonaws.workmail#EmailAddressInUseException"
    | `EntityNotFoundException _ -> "com.amazonaws.workmail#EntityNotFoundException"
    | `EntityStateException _ -> "com.amazonaws.workmail#EntityStateException"
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `MailDomainNotFoundException _ -> "com.amazonaws.workmail#MailDomainNotFoundException"
    | `MailDomainStateException _ -> "com.amazonaws.workmail#MailDomainStateException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | `UnsupportedOperationException _ -> "com.amazonaws.workmail#UnsupportedOperationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DirectoryServiceAuthenticationFailedException" ->
          `DirectoryServiceAuthenticationFailedException
            (Json_deserializers.directory_service_authentication_failed_exception_of_yojson tree
               path)
      | _, "DirectoryUnavailableException" ->
          `DirectoryUnavailableException
            (Json_deserializers.directory_unavailable_exception_of_yojson tree path)
      | _, "EmailAddressInUseException" ->
          `EmailAddressInUseException
            (Json_deserializers.email_address_in_use_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "EntityStateException" ->
          `EntityStateException (Json_deserializers.entity_state_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "MailDomainNotFoundException" ->
          `MailDomainNotFoundException
            (Json_deserializers.mail_domain_not_found_exception_of_yojson tree path)
      | _, "MailDomainStateException" ->
          `MailDomainStateException
            (Json_deserializers.mail_domain_state_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _, "UnsupportedOperationException" ->
          `UnsupportedOperationException
            (Json_deserializers.unsupported_operation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_primary_email_address_request) -> [])
      ~input_serializer:(fun (request : update_primary_email_address_request) ->
        Json_serializers.update_primary_email_address_request_to_yojson request)
      ~shape_name:"WorkMailService.UpdatePrimaryEmailAddress" ~service
      ~output_deserializer:Json_deserializers.update_primary_email_address_response_of_yojson
      ~error_deserializer

  let request context (request : update_primary_email_address_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_primary_email_address_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateResource = struct
  let error_to_string = function
    | `DirectoryUnavailableException _ -> "com.amazonaws.workmail#DirectoryUnavailableException"
    | `EmailAddressInUseException _ -> "com.amazonaws.workmail#EmailAddressInUseException"
    | `EntityNotFoundException _ -> "com.amazonaws.workmail#EntityNotFoundException"
    | `EntityStateException _ -> "com.amazonaws.workmail#EntityStateException"
    | `InvalidConfigurationException _ -> "com.amazonaws.workmail#InvalidConfigurationException"
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `MailDomainNotFoundException _ -> "com.amazonaws.workmail#MailDomainNotFoundException"
    | `MailDomainStateException _ -> "com.amazonaws.workmail#MailDomainStateException"
    | `NameAvailabilityException _ -> "com.amazonaws.workmail#NameAvailabilityException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | `UnsupportedOperationException _ -> "com.amazonaws.workmail#UnsupportedOperationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DirectoryUnavailableException" ->
          `DirectoryUnavailableException
            (Json_deserializers.directory_unavailable_exception_of_yojson tree path)
      | _, "EmailAddressInUseException" ->
          `EmailAddressInUseException
            (Json_deserializers.email_address_in_use_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "EntityStateException" ->
          `EntityStateException (Json_deserializers.entity_state_exception_of_yojson tree path)
      | _, "InvalidConfigurationException" ->
          `InvalidConfigurationException
            (Json_deserializers.invalid_configuration_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "MailDomainNotFoundException" ->
          `MailDomainNotFoundException
            (Json_deserializers.mail_domain_not_found_exception_of_yojson tree path)
      | _, "MailDomainStateException" ->
          `MailDomainStateException
            (Json_deserializers.mail_domain_state_exception_of_yojson tree path)
      | _, "NameAvailabilityException" ->
          `NameAvailabilityException
            (Json_deserializers.name_availability_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _, "UnsupportedOperationException" ->
          `UnsupportedOperationException
            (Json_deserializers.unsupported_operation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_resource_request) -> [])
      ~input_serializer:(fun (request : update_resource_request) ->
        Json_serializers.update_resource_request_to_yojson request)
      ~shape_name:"WorkMailService.UpdateResource" ~service
      ~output_deserializer:Json_deserializers.update_resource_response_of_yojson ~error_deserializer

  let request context (request : update_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateUser = struct
  let error_to_string = function
    | `DirectoryServiceAuthenticationFailedException _ ->
        "com.amazonaws.workmail#DirectoryServiceAuthenticationFailedException"
    | `DirectoryUnavailableException _ -> "com.amazonaws.workmail#DirectoryUnavailableException"
    | `EntityNotFoundException _ -> "com.amazonaws.workmail#EntityNotFoundException"
    | `EntityStateException _ -> "com.amazonaws.workmail#EntityStateException"
    | `InvalidParameterException _ -> "com.amazonaws.workmail#InvalidParameterException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.workmail#OrganizationNotFoundException"
    | `OrganizationStateException _ -> "com.amazonaws.workmail#OrganizationStateException"
    | `UnsupportedOperationException _ -> "com.amazonaws.workmail#UnsupportedOperationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DirectoryServiceAuthenticationFailedException" ->
          `DirectoryServiceAuthenticationFailedException
            (Json_deserializers.directory_service_authentication_failed_exception_of_yojson tree
               path)
      | _, "DirectoryUnavailableException" ->
          `DirectoryUnavailableException
            (Json_deserializers.directory_unavailable_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "EntityStateException" ->
          `EntityStateException (Json_deserializers.entity_state_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OrganizationNotFoundException" ->
          `OrganizationNotFoundException
            (Json_deserializers.organization_not_found_exception_of_yojson tree path)
      | _, "OrganizationStateException" ->
          `OrganizationStateException
            (Json_deserializers.organization_state_exception_of_yojson tree path)
      | _, "UnsupportedOperationException" ->
          `UnsupportedOperationException
            (Json_deserializers.unsupported_operation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_user_request) -> [])
      ~input_serializer:(fun (request : update_user_request) ->
        Json_serializers.update_user_request_to_yojson request)
      ~shape_name:"WorkMailService.UpdateUser" ~service
      ~output_deserializer:Json_deserializers.update_user_response_of_yojson ~error_deserializer

  let request context (request : update_user_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_user_request) =
    Smaws_Lib.Direct.call context operation request
end
