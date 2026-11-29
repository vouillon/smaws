open Types
open Service_metadata

module AcceptAccountLinkInvitation = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.workspaces#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.workspaces#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workspaces#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.workspaces#ValidationException"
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
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : accept_account_link_invitation_request) -> [])
      ~input_serializer:(fun (request : accept_account_link_invitation_request) ->
        Json_serializers.accept_account_link_invitation_request_to_yojson request)
      ~shape_name:"WorkspacesService.AcceptAccountLinkInvitation" ~service
      ~output_deserializer:Json_deserializers.accept_account_link_invitation_result_of_yojson
      ~error_deserializer

  let request context (request : accept_account_link_invitation_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : accept_account_link_invitation_request) =
    Smaws_Lib.Direct.call context operation request
end

module AssociateConnectionAlias = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | `InvalidParameterValuesException _ ->
        "com.amazonaws.workspaces#InvalidParameterValuesException"
    | `InvalidResourceStateException _ -> "com.amazonaws.workspaces#InvalidResourceStateException"
    | `OperationNotSupportedException _ -> "com.amazonaws.workspaces#OperationNotSupportedException"
    | `ResourceAssociatedException _ -> "com.amazonaws.workspaces#ResourceAssociatedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workspaces#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidParameterValuesException" ->
          `InvalidParameterValuesException
            (Json_deserializers.invalid_parameter_values_exception_of_yojson tree path)
      | _, "InvalidResourceStateException" ->
          `InvalidResourceStateException
            (Json_deserializers.invalid_resource_state_exception_of_yojson tree path)
      | _, "OperationNotSupportedException" ->
          `OperationNotSupportedException
            (Json_deserializers.operation_not_supported_exception_of_yojson tree path)
      | _, "ResourceAssociatedException" ->
          `ResourceAssociatedException
            (Json_deserializers.resource_associated_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : associate_connection_alias_request) -> [])
      ~input_serializer:(fun (request : associate_connection_alias_request) ->
        Json_serializers.associate_connection_alias_request_to_yojson request)
      ~shape_name:"WorkspacesService.AssociateConnectionAlias" ~service
      ~output_deserializer:Json_deserializers.associate_connection_alias_result_of_yojson
      ~error_deserializer

  let request context (request : associate_connection_alias_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : associate_connection_alias_request) =
    Smaws_Lib.Direct.call context operation request
end

module AssociateIpGroups = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | `InvalidParameterValuesException _ ->
        "com.amazonaws.workspaces#InvalidParameterValuesException"
    | `InvalidResourceStateException _ -> "com.amazonaws.workspaces#InvalidResourceStateException"
    | `OperationNotSupportedException _ -> "com.amazonaws.workspaces#OperationNotSupportedException"
    | `ResourceLimitExceededException _ -> "com.amazonaws.workspaces#ResourceLimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workspaces#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidParameterValuesException" ->
          `InvalidParameterValuesException
            (Json_deserializers.invalid_parameter_values_exception_of_yojson tree path)
      | _, "InvalidResourceStateException" ->
          `InvalidResourceStateException
            (Json_deserializers.invalid_resource_state_exception_of_yojson tree path)
      | _, "OperationNotSupportedException" ->
          `OperationNotSupportedException
            (Json_deserializers.operation_not_supported_exception_of_yojson tree path)
      | _, "ResourceLimitExceededException" ->
          `ResourceLimitExceededException
            (Json_deserializers.resource_limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : associate_ip_groups_request) -> [])
      ~input_serializer:(fun (request : associate_ip_groups_request) ->
        Json_serializers.associate_ip_groups_request_to_yojson request)
      ~shape_name:"WorkspacesService.AssociateIpGroups" ~service
      ~output_deserializer:Json_deserializers.associate_ip_groups_result_of_yojson
      ~error_deserializer

  let request context (request : associate_ip_groups_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : associate_ip_groups_request) =
    Smaws_Lib.Direct.call context operation request
end

module AssociateWorkspaceApplication = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | `ApplicationNotSupportedException _ ->
        "com.amazonaws.workspaces#ApplicationNotSupportedException"
    | `ComputeNotCompatibleException _ -> "com.amazonaws.workspaces#ComputeNotCompatibleException"
    | `IncompatibleApplicationsException _ ->
        "com.amazonaws.workspaces#IncompatibleApplicationsException"
    | `InvalidParameterValuesException _ ->
        "com.amazonaws.workspaces#InvalidParameterValuesException"
    | `OperatingSystemNotCompatibleException _ ->
        "com.amazonaws.workspaces#OperatingSystemNotCompatibleException"
    | `OperationNotSupportedException _ -> "com.amazonaws.workspaces#OperationNotSupportedException"
    | `ResourceAlreadyExistsException _ -> "com.amazonaws.workspaces#ResourceAlreadyExistsException"
    | `ResourceInUseException _ -> "com.amazonaws.workspaces#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workspaces#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ApplicationNotSupportedException" ->
          `ApplicationNotSupportedException
            (Json_deserializers.application_not_supported_exception_of_yojson tree path)
      | _, "ComputeNotCompatibleException" ->
          `ComputeNotCompatibleException
            (Json_deserializers.compute_not_compatible_exception_of_yojson tree path)
      | _, "IncompatibleApplicationsException" ->
          `IncompatibleApplicationsException
            (Json_deserializers.incompatible_applications_exception_of_yojson tree path)
      | _, "InvalidParameterValuesException" ->
          `InvalidParameterValuesException
            (Json_deserializers.invalid_parameter_values_exception_of_yojson tree path)
      | _, "OperatingSystemNotCompatibleException" ->
          `OperatingSystemNotCompatibleException
            (Json_deserializers.operating_system_not_compatible_exception_of_yojson tree path)
      | _, "OperationNotSupportedException" ->
          `OperationNotSupportedException
            (Json_deserializers.operation_not_supported_exception_of_yojson tree path)
      | _, "ResourceAlreadyExistsException" ->
          `ResourceAlreadyExistsException
            (Json_deserializers.resource_already_exists_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : associate_workspace_application_request) -> [])
      ~input_serializer:(fun (request : associate_workspace_application_request) ->
        Json_serializers.associate_workspace_application_request_to_yojson request)
      ~shape_name:"WorkspacesService.AssociateWorkspaceApplication" ~service
      ~output_deserializer:Json_deserializers.associate_workspace_application_result_of_yojson
      ~error_deserializer

  let request context (request : associate_workspace_application_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : associate_workspace_application_request) =
    Smaws_Lib.Direct.call context operation request
end

module AuthorizeIpRules = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | `InvalidParameterValuesException _ ->
        "com.amazonaws.workspaces#InvalidParameterValuesException"
    | `InvalidResourceStateException _ -> "com.amazonaws.workspaces#InvalidResourceStateException"
    | `ResourceLimitExceededException _ -> "com.amazonaws.workspaces#ResourceLimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workspaces#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidParameterValuesException" ->
          `InvalidParameterValuesException
            (Json_deserializers.invalid_parameter_values_exception_of_yojson tree path)
      | _, "InvalidResourceStateException" ->
          `InvalidResourceStateException
            (Json_deserializers.invalid_resource_state_exception_of_yojson tree path)
      | _, "ResourceLimitExceededException" ->
          `ResourceLimitExceededException
            (Json_deserializers.resource_limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : authorize_ip_rules_request) -> [])
      ~input_serializer:(fun (request : authorize_ip_rules_request) ->
        Json_serializers.authorize_ip_rules_request_to_yojson request)
      ~shape_name:"WorkspacesService.AuthorizeIpRules" ~service
      ~output_deserializer:Json_deserializers.authorize_ip_rules_result_of_yojson
      ~error_deserializer

  let request context (request : authorize_ip_rules_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : authorize_ip_rules_request) =
    Smaws_Lib.Direct.call context operation request
end

module CopyWorkspaceImage = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | `InvalidParameterValuesException _ ->
        "com.amazonaws.workspaces#InvalidParameterValuesException"
    | `OperationNotSupportedException _ -> "com.amazonaws.workspaces#OperationNotSupportedException"
    | `ResourceAlreadyExistsException _ -> "com.amazonaws.workspaces#ResourceAlreadyExistsException"
    | `ResourceLimitExceededException _ -> "com.amazonaws.workspaces#ResourceLimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workspaces#ResourceNotFoundException"
    | `ResourceUnavailableException _ -> "com.amazonaws.workspaces#ResourceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidParameterValuesException" ->
          `InvalidParameterValuesException
            (Json_deserializers.invalid_parameter_values_exception_of_yojson tree path)
      | _, "OperationNotSupportedException" ->
          `OperationNotSupportedException
            (Json_deserializers.operation_not_supported_exception_of_yojson tree path)
      | _, "ResourceAlreadyExistsException" ->
          `ResourceAlreadyExistsException
            (Json_deserializers.resource_already_exists_exception_of_yojson tree path)
      | _, "ResourceLimitExceededException" ->
          `ResourceLimitExceededException
            (Json_deserializers.resource_limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ResourceUnavailableException" ->
          `ResourceUnavailableException
            (Json_deserializers.resource_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : copy_workspace_image_request) -> [])
      ~input_serializer:(fun (request : copy_workspace_image_request) ->
        Json_serializers.copy_workspace_image_request_to_yojson request)
      ~shape_name:"WorkspacesService.CopyWorkspaceImage" ~service
      ~output_deserializer:Json_deserializers.copy_workspace_image_result_of_yojson
      ~error_deserializer

  let request context (request : copy_workspace_image_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : copy_workspace_image_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateAccountLinkInvitation = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.workspaces#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.workspaces#InternalServerException"
    | `ValidationException _ -> "com.amazonaws.workspaces#ValidationException"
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
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_account_link_invitation_request) -> [])
      ~input_serializer:(fun (request : create_account_link_invitation_request) ->
        Json_serializers.create_account_link_invitation_request_to_yojson request)
      ~shape_name:"WorkspacesService.CreateAccountLinkInvitation" ~service
      ~output_deserializer:Json_deserializers.create_account_link_invitation_result_of_yojson
      ~error_deserializer

  let request context (request : create_account_link_invitation_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_account_link_invitation_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateConnectClientAddIn = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | `InvalidParameterValuesException _ ->
        "com.amazonaws.workspaces#InvalidParameterValuesException"
    | `ResourceAlreadyExistsException _ -> "com.amazonaws.workspaces#ResourceAlreadyExistsException"
    | `ResourceCreationFailedException _ ->
        "com.amazonaws.workspaces#ResourceCreationFailedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workspaces#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidParameterValuesException" ->
          `InvalidParameterValuesException
            (Json_deserializers.invalid_parameter_values_exception_of_yojson tree path)
      | _, "ResourceAlreadyExistsException" ->
          `ResourceAlreadyExistsException
            (Json_deserializers.resource_already_exists_exception_of_yojson tree path)
      | _, "ResourceCreationFailedException" ->
          `ResourceCreationFailedException
            (Json_deserializers.resource_creation_failed_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_connect_client_add_in_request) -> [])
      ~input_serializer:(fun (request : create_connect_client_add_in_request) ->
        Json_serializers.create_connect_client_add_in_request_to_yojson request)
      ~shape_name:"WorkspacesService.CreateConnectClientAddIn" ~service
      ~output_deserializer:Json_deserializers.create_connect_client_add_in_result_of_yojson
      ~error_deserializer

  let request context (request : create_connect_client_add_in_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_connect_client_add_in_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateConnectionAlias = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | `InvalidParameterValuesException _ ->
        "com.amazonaws.workspaces#InvalidParameterValuesException"
    | `InvalidResourceStateException _ -> "com.amazonaws.workspaces#InvalidResourceStateException"
    | `OperationNotSupportedException _ -> "com.amazonaws.workspaces#OperationNotSupportedException"
    | `ResourceAlreadyExistsException _ -> "com.amazonaws.workspaces#ResourceAlreadyExistsException"
    | `ResourceLimitExceededException _ -> "com.amazonaws.workspaces#ResourceLimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidParameterValuesException" ->
          `InvalidParameterValuesException
            (Json_deserializers.invalid_parameter_values_exception_of_yojson tree path)
      | _, "InvalidResourceStateException" ->
          `InvalidResourceStateException
            (Json_deserializers.invalid_resource_state_exception_of_yojson tree path)
      | _, "OperationNotSupportedException" ->
          `OperationNotSupportedException
            (Json_deserializers.operation_not_supported_exception_of_yojson tree path)
      | _, "ResourceAlreadyExistsException" ->
          `ResourceAlreadyExistsException
            (Json_deserializers.resource_already_exists_exception_of_yojson tree path)
      | _, "ResourceLimitExceededException" ->
          `ResourceLimitExceededException
            (Json_deserializers.resource_limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_connection_alias_request) -> [])
      ~input_serializer:(fun (request : create_connection_alias_request) ->
        Json_serializers.create_connection_alias_request_to_yojson request)
      ~shape_name:"WorkspacesService.CreateConnectionAlias" ~service
      ~output_deserializer:Json_deserializers.create_connection_alias_result_of_yojson
      ~error_deserializer

  let request context (request : create_connection_alias_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_connection_alias_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateIpGroup = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | `InvalidParameterValuesException _ ->
        "com.amazonaws.workspaces#InvalidParameterValuesException"
    | `ResourceAlreadyExistsException _ -> "com.amazonaws.workspaces#ResourceAlreadyExistsException"
    | `ResourceCreationFailedException _ ->
        "com.amazonaws.workspaces#ResourceCreationFailedException"
    | `ResourceLimitExceededException _ -> "com.amazonaws.workspaces#ResourceLimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidParameterValuesException" ->
          `InvalidParameterValuesException
            (Json_deserializers.invalid_parameter_values_exception_of_yojson tree path)
      | _, "ResourceAlreadyExistsException" ->
          `ResourceAlreadyExistsException
            (Json_deserializers.resource_already_exists_exception_of_yojson tree path)
      | _, "ResourceCreationFailedException" ->
          `ResourceCreationFailedException
            (Json_deserializers.resource_creation_failed_exception_of_yojson tree path)
      | _, "ResourceLimitExceededException" ->
          `ResourceLimitExceededException
            (Json_deserializers.resource_limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_ip_group_request) -> [])
      ~input_serializer:(fun (request : create_ip_group_request) ->
        Json_serializers.create_ip_group_request_to_yojson request)
      ~shape_name:"WorkspacesService.CreateIpGroup" ~service
      ~output_deserializer:Json_deserializers.create_ip_group_result_of_yojson ~error_deserializer

  let request context (request : create_ip_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_ip_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateStandbyWorkspaces = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | `InvalidParameterValuesException _ ->
        "com.amazonaws.workspaces#InvalidParameterValuesException"
    | `OperationNotSupportedException _ -> "com.amazonaws.workspaces#OperationNotSupportedException"
    | `ResourceLimitExceededException _ -> "com.amazonaws.workspaces#ResourceLimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workspaces#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidParameterValuesException" ->
          `InvalidParameterValuesException
            (Json_deserializers.invalid_parameter_values_exception_of_yojson tree path)
      | _, "OperationNotSupportedException" ->
          `OperationNotSupportedException
            (Json_deserializers.operation_not_supported_exception_of_yojson tree path)
      | _, "ResourceLimitExceededException" ->
          `ResourceLimitExceededException
            (Json_deserializers.resource_limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_standby_workspaces_request) -> [])
      ~input_serializer:(fun (request : create_standby_workspaces_request) ->
        Json_serializers.create_standby_workspaces_request_to_yojson request)
      ~shape_name:"WorkspacesService.CreateStandbyWorkspaces" ~service
      ~output_deserializer:Json_deserializers.create_standby_workspaces_result_of_yojson
      ~error_deserializer

  let request context (request : create_standby_workspaces_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_standby_workspaces_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateTags = struct
  let error_to_string = function
    | `InvalidParameterValuesException _ ->
        "com.amazonaws.workspaces#InvalidParameterValuesException"
    | `ResourceLimitExceededException _ -> "com.amazonaws.workspaces#ResourceLimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workspaces#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterValuesException" ->
          `InvalidParameterValuesException
            (Json_deserializers.invalid_parameter_values_exception_of_yojson tree path)
      | _, "ResourceLimitExceededException" ->
          `ResourceLimitExceededException
            (Json_deserializers.resource_limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_tags_request) -> [])
      ~input_serializer:(fun (request : create_tags_request) ->
        Json_serializers.create_tags_request_to_yojson request)
      ~shape_name:"WorkspacesService.CreateTags" ~service
      ~output_deserializer:Json_deserializers.create_tags_result_of_yojson ~error_deserializer

  let request context (request : create_tags_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_tags_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateUpdatedWorkspaceImage = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | `InvalidParameterValuesException _ ->
        "com.amazonaws.workspaces#InvalidParameterValuesException"
    | `InvalidResourceStateException _ -> "com.amazonaws.workspaces#InvalidResourceStateException"
    | `OperationNotSupportedException _ -> "com.amazonaws.workspaces#OperationNotSupportedException"
    | `ResourceAlreadyExistsException _ -> "com.amazonaws.workspaces#ResourceAlreadyExistsException"
    | `ResourceLimitExceededException _ -> "com.amazonaws.workspaces#ResourceLimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workspaces#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidParameterValuesException" ->
          `InvalidParameterValuesException
            (Json_deserializers.invalid_parameter_values_exception_of_yojson tree path)
      | _, "InvalidResourceStateException" ->
          `InvalidResourceStateException
            (Json_deserializers.invalid_resource_state_exception_of_yojson tree path)
      | _, "OperationNotSupportedException" ->
          `OperationNotSupportedException
            (Json_deserializers.operation_not_supported_exception_of_yojson tree path)
      | _, "ResourceAlreadyExistsException" ->
          `ResourceAlreadyExistsException
            (Json_deserializers.resource_already_exists_exception_of_yojson tree path)
      | _, "ResourceLimitExceededException" ->
          `ResourceLimitExceededException
            (Json_deserializers.resource_limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_updated_workspace_image_request) -> [])
      ~input_serializer:(fun (request : create_updated_workspace_image_request) ->
        Json_serializers.create_updated_workspace_image_request_to_yojson request)
      ~shape_name:"WorkspacesService.CreateUpdatedWorkspaceImage" ~service
      ~output_deserializer:Json_deserializers.create_updated_workspace_image_result_of_yojson
      ~error_deserializer

  let request context (request : create_updated_workspace_image_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_updated_workspace_image_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateWorkspaceBundle = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | `InvalidParameterValuesException _ ->
        "com.amazonaws.workspaces#InvalidParameterValuesException"
    | `ResourceAlreadyExistsException _ -> "com.amazonaws.workspaces#ResourceAlreadyExistsException"
    | `ResourceLimitExceededException _ -> "com.amazonaws.workspaces#ResourceLimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workspaces#ResourceNotFoundException"
    | `ResourceUnavailableException _ -> "com.amazonaws.workspaces#ResourceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidParameterValuesException" ->
          `InvalidParameterValuesException
            (Json_deserializers.invalid_parameter_values_exception_of_yojson tree path)
      | _, "ResourceAlreadyExistsException" ->
          `ResourceAlreadyExistsException
            (Json_deserializers.resource_already_exists_exception_of_yojson tree path)
      | _, "ResourceLimitExceededException" ->
          `ResourceLimitExceededException
            (Json_deserializers.resource_limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ResourceUnavailableException" ->
          `ResourceUnavailableException
            (Json_deserializers.resource_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_workspace_bundle_request) -> [])
      ~input_serializer:(fun (request : create_workspace_bundle_request) ->
        Json_serializers.create_workspace_bundle_request_to_yojson request)
      ~shape_name:"WorkspacesService.CreateWorkspaceBundle" ~service
      ~output_deserializer:Json_deserializers.create_workspace_bundle_result_of_yojson
      ~error_deserializer

  let request context (request : create_workspace_bundle_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_workspace_bundle_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateWorkspaceImage = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | `InvalidParameterValuesException _ ->
        "com.amazonaws.workspaces#InvalidParameterValuesException"
    | `InvalidResourceStateException _ -> "com.amazonaws.workspaces#InvalidResourceStateException"
    | `OperationNotSupportedException _ -> "com.amazonaws.workspaces#OperationNotSupportedException"
    | `ResourceAlreadyExistsException _ -> "com.amazonaws.workspaces#ResourceAlreadyExistsException"
    | `ResourceLimitExceededException _ -> "com.amazonaws.workspaces#ResourceLimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workspaces#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidParameterValuesException" ->
          `InvalidParameterValuesException
            (Json_deserializers.invalid_parameter_values_exception_of_yojson tree path)
      | _, "InvalidResourceStateException" ->
          `InvalidResourceStateException
            (Json_deserializers.invalid_resource_state_exception_of_yojson tree path)
      | _, "OperationNotSupportedException" ->
          `OperationNotSupportedException
            (Json_deserializers.operation_not_supported_exception_of_yojson tree path)
      | _, "ResourceAlreadyExistsException" ->
          `ResourceAlreadyExistsException
            (Json_deserializers.resource_already_exists_exception_of_yojson tree path)
      | _, "ResourceLimitExceededException" ->
          `ResourceLimitExceededException
            (Json_deserializers.resource_limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_workspace_image_request) -> [])
      ~input_serializer:(fun (request : create_workspace_image_request) ->
        Json_serializers.create_workspace_image_request_to_yojson request)
      ~shape_name:"WorkspacesService.CreateWorkspaceImage" ~service
      ~output_deserializer:Json_deserializers.create_workspace_image_result_of_yojson
      ~error_deserializer

  let request context (request : create_workspace_image_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_workspace_image_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateWorkspaces = struct
  let error_to_string = function
    | `InvalidParameterValuesException _ ->
        "com.amazonaws.workspaces#InvalidParameterValuesException"
    | `ResourceLimitExceededException _ -> "com.amazonaws.workspaces#ResourceLimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterValuesException" ->
          `InvalidParameterValuesException
            (Json_deserializers.invalid_parameter_values_exception_of_yojson tree path)
      | _, "ResourceLimitExceededException" ->
          `ResourceLimitExceededException
            (Json_deserializers.resource_limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_workspaces_request) -> [])
      ~input_serializer:(fun (request : create_workspaces_request) ->
        Json_serializers.create_workspaces_request_to_yojson request)
      ~shape_name:"WorkspacesService.CreateWorkspaces" ~service
      ~output_deserializer:Json_deserializers.create_workspaces_result_of_yojson ~error_deserializer

  let request context (request : create_workspaces_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_workspaces_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateWorkspacesPool = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | `InvalidParameterValuesException _ ->
        "com.amazonaws.workspaces#InvalidParameterValuesException"
    | `OperationNotSupportedException _ -> "com.amazonaws.workspaces#OperationNotSupportedException"
    | `ResourceAlreadyExistsException _ -> "com.amazonaws.workspaces#ResourceAlreadyExistsException"
    | `ResourceLimitExceededException _ -> "com.amazonaws.workspaces#ResourceLimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workspaces#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidParameterValuesException" ->
          `InvalidParameterValuesException
            (Json_deserializers.invalid_parameter_values_exception_of_yojson tree path)
      | _, "OperationNotSupportedException" ->
          `OperationNotSupportedException
            (Json_deserializers.operation_not_supported_exception_of_yojson tree path)
      | _, "ResourceAlreadyExistsException" ->
          `ResourceAlreadyExistsException
            (Json_deserializers.resource_already_exists_exception_of_yojson tree path)
      | _, "ResourceLimitExceededException" ->
          `ResourceLimitExceededException
            (Json_deserializers.resource_limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_workspaces_pool_request) -> [])
      ~input_serializer:(fun (request : create_workspaces_pool_request) ->
        Json_serializers.create_workspaces_pool_request_to_yojson request)
      ~shape_name:"WorkspacesService.CreateWorkspacesPool" ~service
      ~output_deserializer:Json_deserializers.create_workspaces_pool_result_of_yojson
      ~error_deserializer

  let request context (request : create_workspaces_pool_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_workspaces_pool_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteAccountLinkInvitation = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.workspaces#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.workspaces#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workspaces#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.workspaces#ValidationException"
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
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_account_link_invitation_request) -> [])
      ~input_serializer:(fun (request : delete_account_link_invitation_request) ->
        Json_serializers.delete_account_link_invitation_request_to_yojson request)
      ~shape_name:"WorkspacesService.DeleteAccountLinkInvitation" ~service
      ~output_deserializer:Json_deserializers.delete_account_link_invitation_result_of_yojson
      ~error_deserializer

  let request context (request : delete_account_link_invitation_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_account_link_invitation_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteClientBranding = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | `InvalidParameterValuesException _ ->
        "com.amazonaws.workspaces#InvalidParameterValuesException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workspaces#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidParameterValuesException" ->
          `InvalidParameterValuesException
            (Json_deserializers.invalid_parameter_values_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_client_branding_request) -> [])
      ~input_serializer:(fun (request : delete_client_branding_request) ->
        Json_serializers.delete_client_branding_request_to_yojson request)
      ~shape_name:"WorkspacesService.DeleteClientBranding" ~service
      ~output_deserializer:Json_deserializers.delete_client_branding_result_of_yojson
      ~error_deserializer

  let request context (request : delete_client_branding_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_client_branding_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteConnectClientAddIn = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | `InvalidParameterValuesException _ ->
        "com.amazonaws.workspaces#InvalidParameterValuesException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workspaces#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidParameterValuesException" ->
          `InvalidParameterValuesException
            (Json_deserializers.invalid_parameter_values_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_connect_client_add_in_request) -> [])
      ~input_serializer:(fun (request : delete_connect_client_add_in_request) ->
        Json_serializers.delete_connect_client_add_in_request_to_yojson request)
      ~shape_name:"WorkspacesService.DeleteConnectClientAddIn" ~service
      ~output_deserializer:Json_deserializers.delete_connect_client_add_in_result_of_yojson
      ~error_deserializer

  let request context (request : delete_connect_client_add_in_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_connect_client_add_in_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteConnectionAlias = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | `InvalidParameterValuesException _ ->
        "com.amazonaws.workspaces#InvalidParameterValuesException"
    | `InvalidResourceStateException _ -> "com.amazonaws.workspaces#InvalidResourceStateException"
    | `OperationNotSupportedException _ -> "com.amazonaws.workspaces#OperationNotSupportedException"
    | `ResourceAssociatedException _ -> "com.amazonaws.workspaces#ResourceAssociatedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workspaces#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidParameterValuesException" ->
          `InvalidParameterValuesException
            (Json_deserializers.invalid_parameter_values_exception_of_yojson tree path)
      | _, "InvalidResourceStateException" ->
          `InvalidResourceStateException
            (Json_deserializers.invalid_resource_state_exception_of_yojson tree path)
      | _, "OperationNotSupportedException" ->
          `OperationNotSupportedException
            (Json_deserializers.operation_not_supported_exception_of_yojson tree path)
      | _, "ResourceAssociatedException" ->
          `ResourceAssociatedException
            (Json_deserializers.resource_associated_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_connection_alias_request) -> [])
      ~input_serializer:(fun (request : delete_connection_alias_request) ->
        Json_serializers.delete_connection_alias_request_to_yojson request)
      ~shape_name:"WorkspacesService.DeleteConnectionAlias" ~service
      ~output_deserializer:Json_deserializers.delete_connection_alias_result_of_yojson
      ~error_deserializer

  let request context (request : delete_connection_alias_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_connection_alias_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteIpGroup = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | `InvalidParameterValuesException _ ->
        "com.amazonaws.workspaces#InvalidParameterValuesException"
    | `ResourceAssociatedException _ -> "com.amazonaws.workspaces#ResourceAssociatedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workspaces#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidParameterValuesException" ->
          `InvalidParameterValuesException
            (Json_deserializers.invalid_parameter_values_exception_of_yojson tree path)
      | _, "ResourceAssociatedException" ->
          `ResourceAssociatedException
            (Json_deserializers.resource_associated_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_ip_group_request) -> [])
      ~input_serializer:(fun (request : delete_ip_group_request) ->
        Json_serializers.delete_ip_group_request_to_yojson request)
      ~shape_name:"WorkspacesService.DeleteIpGroup" ~service
      ~output_deserializer:Json_deserializers.delete_ip_group_result_of_yojson ~error_deserializer

  let request context (request : delete_ip_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_ip_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteTags = struct
  let error_to_string = function
    | `InvalidParameterValuesException _ ->
        "com.amazonaws.workspaces#InvalidParameterValuesException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workspaces#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterValuesException" ->
          `InvalidParameterValuesException
            (Json_deserializers.invalid_parameter_values_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_tags_request) -> [])
      ~input_serializer:(fun (request : delete_tags_request) ->
        Json_serializers.delete_tags_request_to_yojson request)
      ~shape_name:"WorkspacesService.DeleteTags" ~service
      ~output_deserializer:Json_deserializers.delete_tags_result_of_yojson ~error_deserializer

  let request context (request : delete_tags_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_tags_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteWorkspaceBundle = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | `InvalidParameterValuesException _ ->
        "com.amazonaws.workspaces#InvalidParameterValuesException"
    | `ResourceAssociatedException _ -> "com.amazonaws.workspaces#ResourceAssociatedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workspaces#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidParameterValuesException" ->
          `InvalidParameterValuesException
            (Json_deserializers.invalid_parameter_values_exception_of_yojson tree path)
      | _, "ResourceAssociatedException" ->
          `ResourceAssociatedException
            (Json_deserializers.resource_associated_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_workspace_bundle_request) -> [])
      ~input_serializer:(fun (request : delete_workspace_bundle_request) ->
        Json_serializers.delete_workspace_bundle_request_to_yojson request)
      ~shape_name:"WorkspacesService.DeleteWorkspaceBundle" ~service
      ~output_deserializer:Json_deserializers.delete_workspace_bundle_result_of_yojson
      ~error_deserializer

  let request context (request : delete_workspace_bundle_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_workspace_bundle_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteWorkspaceImage = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | `InvalidResourceStateException _ -> "com.amazonaws.workspaces#InvalidResourceStateException"
    | `ResourceAssociatedException _ -> "com.amazonaws.workspaces#ResourceAssociatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidResourceStateException" ->
          `InvalidResourceStateException
            (Json_deserializers.invalid_resource_state_exception_of_yojson tree path)
      | _, "ResourceAssociatedException" ->
          `ResourceAssociatedException
            (Json_deserializers.resource_associated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_workspace_image_request) -> [])
      ~input_serializer:(fun (request : delete_workspace_image_request) ->
        Json_serializers.delete_workspace_image_request_to_yojson request)
      ~shape_name:"WorkspacesService.DeleteWorkspaceImage" ~service
      ~output_deserializer:Json_deserializers.delete_workspace_image_result_of_yojson
      ~error_deserializer

  let request context (request : delete_workspace_image_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_workspace_image_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeployWorkspaceApplications = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | `IncompatibleApplicationsException _ ->
        "com.amazonaws.workspaces#IncompatibleApplicationsException"
    | `InvalidParameterValuesException _ ->
        "com.amazonaws.workspaces#InvalidParameterValuesException"
    | `OperationNotSupportedException _ -> "com.amazonaws.workspaces#OperationNotSupportedException"
    | `ResourceInUseException _ -> "com.amazonaws.workspaces#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workspaces#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "IncompatibleApplicationsException" ->
          `IncompatibleApplicationsException
            (Json_deserializers.incompatible_applications_exception_of_yojson tree path)
      | _, "InvalidParameterValuesException" ->
          `InvalidParameterValuesException
            (Json_deserializers.invalid_parameter_values_exception_of_yojson tree path)
      | _, "OperationNotSupportedException" ->
          `OperationNotSupportedException
            (Json_deserializers.operation_not_supported_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : deploy_workspace_applications_request) -> [])
      ~input_serializer:(fun (request : deploy_workspace_applications_request) ->
        Json_serializers.deploy_workspace_applications_request_to_yojson request)
      ~shape_name:"WorkspacesService.DeployWorkspaceApplications" ~service
      ~output_deserializer:Json_deserializers.deploy_workspace_applications_result_of_yojson
      ~error_deserializer

  let request context (request : deploy_workspace_applications_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : deploy_workspace_applications_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeregisterWorkspaceDirectory = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | `InvalidParameterValuesException _ ->
        "com.amazonaws.workspaces#InvalidParameterValuesException"
    | `InvalidResourceStateException _ -> "com.amazonaws.workspaces#InvalidResourceStateException"
    | `OperationNotSupportedException _ -> "com.amazonaws.workspaces#OperationNotSupportedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workspaces#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidParameterValuesException" ->
          `InvalidParameterValuesException
            (Json_deserializers.invalid_parameter_values_exception_of_yojson tree path)
      | _, "InvalidResourceStateException" ->
          `InvalidResourceStateException
            (Json_deserializers.invalid_resource_state_exception_of_yojson tree path)
      | _, "OperationNotSupportedException" ->
          `OperationNotSupportedException
            (Json_deserializers.operation_not_supported_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : deregister_workspace_directory_request) -> [])
      ~input_serializer:(fun (request : deregister_workspace_directory_request) ->
        Json_serializers.deregister_workspace_directory_request_to_yojson request)
      ~shape_name:"WorkspacesService.DeregisterWorkspaceDirectory" ~service
      ~output_deserializer:Json_deserializers.deregister_workspace_directory_result_of_yojson
      ~error_deserializer

  let request context (request : deregister_workspace_directory_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : deregister_workspace_directory_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeAccount = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_account_request) -> [])
      ~input_serializer:(fun (request : describe_account_request) ->
        Json_serializers.describe_account_request_to_yojson request)
      ~shape_name:"WorkspacesService.DescribeAccount" ~service
      ~output_deserializer:Json_deserializers.describe_account_result_of_yojson ~error_deserializer

  let request context (request : describe_account_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_account_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeAccountModifications = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_account_modifications_request) -> [])
      ~input_serializer:(fun (request : describe_account_modifications_request) ->
        Json_serializers.describe_account_modifications_request_to_yojson request)
      ~shape_name:"WorkspacesService.DescribeAccountModifications" ~service
      ~output_deserializer:Json_deserializers.describe_account_modifications_result_of_yojson
      ~error_deserializer

  let request context (request : describe_account_modifications_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_account_modifications_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeApplicationAssociations = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | `InvalidParameterValuesException _ ->
        "com.amazonaws.workspaces#InvalidParameterValuesException"
    | `OperationNotSupportedException _ -> "com.amazonaws.workspaces#OperationNotSupportedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workspaces#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidParameterValuesException" ->
          `InvalidParameterValuesException
            (Json_deserializers.invalid_parameter_values_exception_of_yojson tree path)
      | _, "OperationNotSupportedException" ->
          `OperationNotSupportedException
            (Json_deserializers.operation_not_supported_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_application_associations_request) -> [])
      ~input_serializer:(fun (request : describe_application_associations_request) ->
        Json_serializers.describe_application_associations_request_to_yojson request)
      ~shape_name:"WorkspacesService.DescribeApplicationAssociations" ~service
      ~output_deserializer:Json_deserializers.describe_application_associations_result_of_yojson
      ~error_deserializer

  let request context (request : describe_application_associations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_application_associations_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_application_associations_request)
          (output : describe_application_associations_result)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_application_associations_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module DescribeApplications = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | `InvalidParameterValuesException _ ->
        "com.amazonaws.workspaces#InvalidParameterValuesException"
    | `OperationNotSupportedException _ -> "com.amazonaws.workspaces#OperationNotSupportedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workspaces#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidParameterValuesException" ->
          `InvalidParameterValuesException
            (Json_deserializers.invalid_parameter_values_exception_of_yojson tree path)
      | _, "OperationNotSupportedException" ->
          `OperationNotSupportedException
            (Json_deserializers.operation_not_supported_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_applications_request) -> [])
      ~input_serializer:(fun (request : describe_applications_request) ->
        Json_serializers.describe_applications_request_to_yojson request)
      ~shape_name:"WorkspacesService.DescribeApplications" ~service
      ~output_deserializer:Json_deserializers.describe_applications_result_of_yojson
      ~error_deserializer

  let request context (request : describe_applications_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_applications_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_applications_request) (output : describe_applications_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_applications_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module DescribeBundleAssociations = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | `InvalidParameterValuesException _ ->
        "com.amazonaws.workspaces#InvalidParameterValuesException"
    | `OperationNotSupportedException _ -> "com.amazonaws.workspaces#OperationNotSupportedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workspaces#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidParameterValuesException" ->
          `InvalidParameterValuesException
            (Json_deserializers.invalid_parameter_values_exception_of_yojson tree path)
      | _, "OperationNotSupportedException" ->
          `OperationNotSupportedException
            (Json_deserializers.operation_not_supported_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_bundle_associations_request) -> [])
      ~input_serializer:(fun (request : describe_bundle_associations_request) ->
        Json_serializers.describe_bundle_associations_request_to_yojson request)
      ~shape_name:"WorkspacesService.DescribeBundleAssociations" ~service
      ~output_deserializer:Json_deserializers.describe_bundle_associations_result_of_yojson
      ~error_deserializer

  let request context (request : describe_bundle_associations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_bundle_associations_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeClientBranding = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | `InvalidParameterValuesException _ ->
        "com.amazonaws.workspaces#InvalidParameterValuesException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workspaces#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidParameterValuesException" ->
          `InvalidParameterValuesException
            (Json_deserializers.invalid_parameter_values_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_client_branding_request) -> [])
      ~input_serializer:(fun (request : describe_client_branding_request) ->
        Json_serializers.describe_client_branding_request_to_yojson request)
      ~shape_name:"WorkspacesService.DescribeClientBranding" ~service
      ~output_deserializer:Json_deserializers.describe_client_branding_result_of_yojson
      ~error_deserializer

  let request context (request : describe_client_branding_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_client_branding_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeClientProperties = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | `InvalidParameterValuesException _ ->
        "com.amazonaws.workspaces#InvalidParameterValuesException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workspaces#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidParameterValuesException" ->
          `InvalidParameterValuesException
            (Json_deserializers.invalid_parameter_values_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_client_properties_request) -> [])
      ~input_serializer:(fun (request : describe_client_properties_request) ->
        Json_serializers.describe_client_properties_request_to_yojson request)
      ~shape_name:"WorkspacesService.DescribeClientProperties" ~service
      ~output_deserializer:Json_deserializers.describe_client_properties_result_of_yojson
      ~error_deserializer

  let request context (request : describe_client_properties_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_client_properties_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeConnectClientAddIns = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | `InvalidParameterValuesException _ ->
        "com.amazonaws.workspaces#InvalidParameterValuesException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workspaces#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidParameterValuesException" ->
          `InvalidParameterValuesException
            (Json_deserializers.invalid_parameter_values_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_connect_client_add_ins_request) -> [])
      ~input_serializer:(fun (request : describe_connect_client_add_ins_request) ->
        Json_serializers.describe_connect_client_add_ins_request_to_yojson request)
      ~shape_name:"WorkspacesService.DescribeConnectClientAddIns" ~service
      ~output_deserializer:Json_deserializers.describe_connect_client_add_ins_result_of_yojson
      ~error_deserializer

  let request context (request : describe_connect_client_add_ins_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_connect_client_add_ins_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeConnectionAliases = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | `InvalidParameterValuesException _ ->
        "com.amazonaws.workspaces#InvalidParameterValuesException"
    | `OperationNotSupportedException _ -> "com.amazonaws.workspaces#OperationNotSupportedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidParameterValuesException" ->
          `InvalidParameterValuesException
            (Json_deserializers.invalid_parameter_values_exception_of_yojson tree path)
      | _, "OperationNotSupportedException" ->
          `OperationNotSupportedException
            (Json_deserializers.operation_not_supported_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_connection_aliases_request) -> [])
      ~input_serializer:(fun (request : describe_connection_aliases_request) ->
        Json_serializers.describe_connection_aliases_request_to_yojson request)
      ~shape_name:"WorkspacesService.DescribeConnectionAliases" ~service
      ~output_deserializer:Json_deserializers.describe_connection_aliases_result_of_yojson
      ~error_deserializer

  let request context (request : describe_connection_aliases_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_connection_aliases_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeConnectionAliasPermissions = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | `InvalidParameterValuesException _ ->
        "com.amazonaws.workspaces#InvalidParameterValuesException"
    | `OperationNotSupportedException _ -> "com.amazonaws.workspaces#OperationNotSupportedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workspaces#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidParameterValuesException" ->
          `InvalidParameterValuesException
            (Json_deserializers.invalid_parameter_values_exception_of_yojson tree path)
      | _, "OperationNotSupportedException" ->
          `OperationNotSupportedException
            (Json_deserializers.operation_not_supported_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_connection_alias_permissions_request) -> [])
      ~input_serializer:(fun (request : describe_connection_alias_permissions_request) ->
        Json_serializers.describe_connection_alias_permissions_request_to_yojson request)
      ~shape_name:"WorkspacesService.DescribeConnectionAliasPermissions" ~service
      ~output_deserializer:Json_deserializers.describe_connection_alias_permissions_result_of_yojson
      ~error_deserializer

  let request context (request : describe_connection_alias_permissions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_connection_alias_permissions_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeCustomWorkspaceImageImport = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workspaces#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_custom_workspace_image_import_request) -> [])
      ~input_serializer:(fun (request : describe_custom_workspace_image_import_request) ->
        Json_serializers.describe_custom_workspace_image_import_request_to_yojson request)
      ~shape_name:"WorkspacesService.DescribeCustomWorkspaceImageImport" ~service
      ~output_deserializer:
        Json_deserializers.describe_custom_workspace_image_import_result_of_yojson
      ~error_deserializer

  let request context (request : describe_custom_workspace_image_import_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_custom_workspace_image_import_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeImageAssociations = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | `InvalidParameterValuesException _ ->
        "com.amazonaws.workspaces#InvalidParameterValuesException"
    | `OperationNotSupportedException _ -> "com.amazonaws.workspaces#OperationNotSupportedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workspaces#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidParameterValuesException" ->
          `InvalidParameterValuesException
            (Json_deserializers.invalid_parameter_values_exception_of_yojson tree path)
      | _, "OperationNotSupportedException" ->
          `OperationNotSupportedException
            (Json_deserializers.operation_not_supported_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_image_associations_request) -> [])
      ~input_serializer:(fun (request : describe_image_associations_request) ->
        Json_serializers.describe_image_associations_request_to_yojson request)
      ~shape_name:"WorkspacesService.DescribeImageAssociations" ~service
      ~output_deserializer:Json_deserializers.describe_image_associations_result_of_yojson
      ~error_deserializer

  let request context (request : describe_image_associations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_image_associations_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeIpGroups = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | `InvalidParameterValuesException _ ->
        "com.amazonaws.workspaces#InvalidParameterValuesException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidParameterValuesException" ->
          `InvalidParameterValuesException
            (Json_deserializers.invalid_parameter_values_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_ip_groups_request) -> [])
      ~input_serializer:(fun (request : describe_ip_groups_request) ->
        Json_serializers.describe_ip_groups_request_to_yojson request)
      ~shape_name:"WorkspacesService.DescribeIpGroups" ~service
      ~output_deserializer:Json_deserializers.describe_ip_groups_result_of_yojson
      ~error_deserializer

  let request context (request : describe_ip_groups_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_ip_groups_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeTags = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.workspaces#ResourceNotFoundException"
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
      ~endpoint_params:(fun (_ : describe_tags_request) -> [])
      ~input_serializer:(fun (request : describe_tags_request) ->
        Json_serializers.describe_tags_request_to_yojson request)
      ~shape_name:"WorkspacesService.DescribeTags" ~service
      ~output_deserializer:Json_deserializers.describe_tags_result_of_yojson ~error_deserializer

  let request context (request : describe_tags_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_tags_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeWorkspaceAssociations = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | `InvalidParameterValuesException _ ->
        "com.amazonaws.workspaces#InvalidParameterValuesException"
    | `OperationNotSupportedException _ -> "com.amazonaws.workspaces#OperationNotSupportedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workspaces#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidParameterValuesException" ->
          `InvalidParameterValuesException
            (Json_deserializers.invalid_parameter_values_exception_of_yojson tree path)
      | _, "OperationNotSupportedException" ->
          `OperationNotSupportedException
            (Json_deserializers.operation_not_supported_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_workspace_associations_request) -> [])
      ~input_serializer:(fun (request : describe_workspace_associations_request) ->
        Json_serializers.describe_workspace_associations_request_to_yojson request)
      ~shape_name:"WorkspacesService.DescribeWorkspaceAssociations" ~service
      ~output_deserializer:Json_deserializers.describe_workspace_associations_result_of_yojson
      ~error_deserializer

  let request context (request : describe_workspace_associations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_workspace_associations_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeWorkspaceBundles = struct
  let error_to_string = function
    | `InvalidParameterValuesException _ ->
        "com.amazonaws.workspaces#InvalidParameterValuesException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterValuesException" ->
          `InvalidParameterValuesException
            (Json_deserializers.invalid_parameter_values_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_workspace_bundles_request) -> [])
      ~input_serializer:(fun (request : describe_workspace_bundles_request) ->
        Json_serializers.describe_workspace_bundles_request_to_yojson request)
      ~shape_name:"WorkspacesService.DescribeWorkspaceBundles" ~service
      ~output_deserializer:Json_deserializers.describe_workspace_bundles_result_of_yojson
      ~error_deserializer

  let request context (request : describe_workspace_bundles_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_workspace_bundles_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_workspace_bundles_request)
          (output : describe_workspace_bundles_result)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_workspace_bundles_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_workspace_bundles_result) =
    match output.bundles with Some items -> items | None -> []
end

module DescribeWorkspaceDirectories = struct
  let error_to_string = function
    | `InvalidParameterValuesException _ ->
        "com.amazonaws.workspaces#InvalidParameterValuesException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterValuesException" ->
          `InvalidParameterValuesException
            (Json_deserializers.invalid_parameter_values_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_workspace_directories_request) -> [])
      ~input_serializer:(fun (request : describe_workspace_directories_request) ->
        Json_serializers.describe_workspace_directories_request_to_yojson request)
      ~shape_name:"WorkspacesService.DescribeWorkspaceDirectories" ~service
      ~output_deserializer:Json_deserializers.describe_workspace_directories_result_of_yojson
      ~error_deserializer

  let request context (request : describe_workspace_directories_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_workspace_directories_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_workspace_directories_request)
          (output : describe_workspace_directories_result)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_workspace_directories_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_workspace_directories_result) =
    match output.directories with Some items -> items | None -> []
end

module DescribeWorkspaceImagePermissions = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | `InvalidParameterValuesException _ ->
        "com.amazonaws.workspaces#InvalidParameterValuesException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workspaces#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidParameterValuesException" ->
          `InvalidParameterValuesException
            (Json_deserializers.invalid_parameter_values_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_workspace_image_permissions_request) -> [])
      ~input_serializer:(fun (request : describe_workspace_image_permissions_request) ->
        Json_serializers.describe_workspace_image_permissions_request_to_yojson request)
      ~shape_name:"WorkspacesService.DescribeWorkspaceImagePermissions" ~service
      ~output_deserializer:Json_deserializers.describe_workspace_image_permissions_result_of_yojson
      ~error_deserializer

  let request context (request : describe_workspace_image_permissions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_workspace_image_permissions_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeWorkspaceImages = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_workspace_images_request) -> [])
      ~input_serializer:(fun (request : describe_workspace_images_request) ->
        Json_serializers.describe_workspace_images_request_to_yojson request)
      ~shape_name:"WorkspacesService.DescribeWorkspaceImages" ~service
      ~output_deserializer:Json_deserializers.describe_workspace_images_result_of_yojson
      ~error_deserializer

  let request context (request : describe_workspace_images_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_workspace_images_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeWorkspaces = struct
  let error_to_string = function
    | `InvalidParameterValuesException _ ->
        "com.amazonaws.workspaces#InvalidParameterValuesException"
    | `ResourceUnavailableException _ -> "com.amazonaws.workspaces#ResourceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterValuesException" ->
          `InvalidParameterValuesException
            (Json_deserializers.invalid_parameter_values_exception_of_yojson tree path)
      | _, "ResourceUnavailableException" ->
          `ResourceUnavailableException
            (Json_deserializers.resource_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_workspaces_request) -> [])
      ~input_serializer:(fun (request : describe_workspaces_request) ->
        Json_serializers.describe_workspaces_request_to_yojson request)
      ~shape_name:"WorkspacesService.DescribeWorkspaces" ~service
      ~output_deserializer:Json_deserializers.describe_workspaces_result_of_yojson
      ~error_deserializer

  let request context (request : describe_workspaces_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_workspaces_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_workspaces_request) (output : describe_workspaces_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_workspaces_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_workspaces_result) =
    match output.workspaces with Some items -> items | None -> []
end

module DescribeWorkspacesConnectionStatus = struct
  let error_to_string = function
    | `InvalidParameterValuesException _ ->
        "com.amazonaws.workspaces#InvalidParameterValuesException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterValuesException" ->
          `InvalidParameterValuesException
            (Json_deserializers.invalid_parameter_values_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_workspaces_connection_status_request) -> [])
      ~input_serializer:(fun (request : describe_workspaces_connection_status_request) ->
        Json_serializers.describe_workspaces_connection_status_request_to_yojson request)
      ~shape_name:"WorkspacesService.DescribeWorkspacesConnectionStatus" ~service
      ~output_deserializer:Json_deserializers.describe_workspaces_connection_status_result_of_yojson
      ~error_deserializer

  let request context (request : describe_workspaces_connection_status_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_workspaces_connection_status_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeWorkspaceSnapshots = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | `InvalidParameterValuesException _ ->
        "com.amazonaws.workspaces#InvalidParameterValuesException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workspaces#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidParameterValuesException" ->
          `InvalidParameterValuesException
            (Json_deserializers.invalid_parameter_values_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_workspace_snapshots_request) -> [])
      ~input_serializer:(fun (request : describe_workspace_snapshots_request) ->
        Json_serializers.describe_workspace_snapshots_request_to_yojson request)
      ~shape_name:"WorkspacesService.DescribeWorkspaceSnapshots" ~service
      ~output_deserializer:Json_deserializers.describe_workspace_snapshots_result_of_yojson
      ~error_deserializer

  let request context (request : describe_workspace_snapshots_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_workspace_snapshots_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeWorkspacesPools = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | `InvalidParameterValuesException _ ->
        "com.amazonaws.workspaces#InvalidParameterValuesException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workspaces#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidParameterValuesException" ->
          `InvalidParameterValuesException
            (Json_deserializers.invalid_parameter_values_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_workspaces_pools_request) -> [])
      ~input_serializer:(fun (request : describe_workspaces_pools_request) ->
        Json_serializers.describe_workspaces_pools_request_to_yojson request)
      ~shape_name:"WorkspacesService.DescribeWorkspacesPools" ~service
      ~output_deserializer:Json_deserializers.describe_workspaces_pools_result_of_yojson
      ~error_deserializer

  let request context (request : describe_workspaces_pools_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_workspaces_pools_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeWorkspacesPoolSessions = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | `InvalidParameterValuesException _ ->
        "com.amazonaws.workspaces#InvalidParameterValuesException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workspaces#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidParameterValuesException" ->
          `InvalidParameterValuesException
            (Json_deserializers.invalid_parameter_values_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_workspaces_pool_sessions_request) -> [])
      ~input_serializer:(fun (request : describe_workspaces_pool_sessions_request) ->
        Json_serializers.describe_workspaces_pool_sessions_request_to_yojson request)
      ~shape_name:"WorkspacesService.DescribeWorkspacesPoolSessions" ~service
      ~output_deserializer:Json_deserializers.describe_workspaces_pool_sessions_result_of_yojson
      ~error_deserializer

  let request context (request : describe_workspaces_pool_sessions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_workspaces_pool_sessions_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisassociateConnectionAlias = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | `InvalidParameterValuesException _ ->
        "com.amazonaws.workspaces#InvalidParameterValuesException"
    | `InvalidResourceStateException _ -> "com.amazonaws.workspaces#InvalidResourceStateException"
    | `OperationNotSupportedException _ -> "com.amazonaws.workspaces#OperationNotSupportedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workspaces#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidParameterValuesException" ->
          `InvalidParameterValuesException
            (Json_deserializers.invalid_parameter_values_exception_of_yojson tree path)
      | _, "InvalidResourceStateException" ->
          `InvalidResourceStateException
            (Json_deserializers.invalid_resource_state_exception_of_yojson tree path)
      | _, "OperationNotSupportedException" ->
          `OperationNotSupportedException
            (Json_deserializers.operation_not_supported_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : disassociate_connection_alias_request) -> [])
      ~input_serializer:(fun (request : disassociate_connection_alias_request) ->
        Json_serializers.disassociate_connection_alias_request_to_yojson request)
      ~shape_name:"WorkspacesService.DisassociateConnectionAlias" ~service
      ~output_deserializer:Json_deserializers.disassociate_connection_alias_result_of_yojson
      ~error_deserializer

  let request context (request : disassociate_connection_alias_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disassociate_connection_alias_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisassociateIpGroups = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | `InvalidParameterValuesException _ ->
        "com.amazonaws.workspaces#InvalidParameterValuesException"
    | `InvalidResourceStateException _ -> "com.amazonaws.workspaces#InvalidResourceStateException"
    | `OperationNotSupportedException _ -> "com.amazonaws.workspaces#OperationNotSupportedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workspaces#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidParameterValuesException" ->
          `InvalidParameterValuesException
            (Json_deserializers.invalid_parameter_values_exception_of_yojson tree path)
      | _, "InvalidResourceStateException" ->
          `InvalidResourceStateException
            (Json_deserializers.invalid_resource_state_exception_of_yojson tree path)
      | _, "OperationNotSupportedException" ->
          `OperationNotSupportedException
            (Json_deserializers.operation_not_supported_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : disassociate_ip_groups_request) -> [])
      ~input_serializer:(fun (request : disassociate_ip_groups_request) ->
        Json_serializers.disassociate_ip_groups_request_to_yojson request)
      ~shape_name:"WorkspacesService.DisassociateIpGroups" ~service
      ~output_deserializer:Json_deserializers.disassociate_ip_groups_result_of_yojson
      ~error_deserializer

  let request context (request : disassociate_ip_groups_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disassociate_ip_groups_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisassociateWorkspaceApplication = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | `InvalidParameterValuesException _ ->
        "com.amazonaws.workspaces#InvalidParameterValuesException"
    | `OperationNotSupportedException _ -> "com.amazonaws.workspaces#OperationNotSupportedException"
    | `ResourceInUseException _ -> "com.amazonaws.workspaces#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workspaces#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidParameterValuesException" ->
          `InvalidParameterValuesException
            (Json_deserializers.invalid_parameter_values_exception_of_yojson tree path)
      | _, "OperationNotSupportedException" ->
          `OperationNotSupportedException
            (Json_deserializers.operation_not_supported_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : disassociate_workspace_application_request) -> [])
      ~input_serializer:(fun (request : disassociate_workspace_application_request) ->
        Json_serializers.disassociate_workspace_application_request_to_yojson request)
      ~shape_name:"WorkspacesService.DisassociateWorkspaceApplication" ~service
      ~output_deserializer:Json_deserializers.disassociate_workspace_application_result_of_yojson
      ~error_deserializer

  let request context (request : disassociate_workspace_application_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disassociate_workspace_application_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetAccountLink = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.workspaces#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workspaces#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.workspaces#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_account_link_request) -> [])
      ~input_serializer:(fun (request : get_account_link_request) ->
        Json_serializers.get_account_link_request_to_yojson request)
      ~shape_name:"WorkspacesService.GetAccountLink" ~service
      ~output_deserializer:Json_deserializers.get_account_link_result_of_yojson ~error_deserializer

  let request context (request : get_account_link_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_account_link_request) =
    Smaws_Lib.Direct.call context operation request
end

module ImportClientBranding = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | `InvalidParameterValuesException _ ->
        "com.amazonaws.workspaces#InvalidParameterValuesException"
    | `ResourceLimitExceededException _ -> "com.amazonaws.workspaces#ResourceLimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workspaces#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidParameterValuesException" ->
          `InvalidParameterValuesException
            (Json_deserializers.invalid_parameter_values_exception_of_yojson tree path)
      | _, "ResourceLimitExceededException" ->
          `ResourceLimitExceededException
            (Json_deserializers.resource_limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : import_client_branding_request) -> [])
      ~input_serializer:(fun (request : import_client_branding_request) ->
        Json_serializers.import_client_branding_request_to_yojson request)
      ~shape_name:"WorkspacesService.ImportClientBranding" ~service
      ~output_deserializer:Json_deserializers.import_client_branding_result_of_yojson
      ~error_deserializer

  let request context (request : import_client_branding_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : import_client_branding_request) =
    Smaws_Lib.Direct.call context operation request
end

module ImportCustomWorkspaceImage = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | `InvalidParameterValuesException _ ->
        "com.amazonaws.workspaces#InvalidParameterValuesException"
    | `OperationNotSupportedException _ -> "com.amazonaws.workspaces#OperationNotSupportedException"
    | `ResourceAlreadyExistsException _ -> "com.amazonaws.workspaces#ResourceAlreadyExistsException"
    | `ResourceLimitExceededException _ -> "com.amazonaws.workspaces#ResourceLimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workspaces#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidParameterValuesException" ->
          `InvalidParameterValuesException
            (Json_deserializers.invalid_parameter_values_exception_of_yojson tree path)
      | _, "OperationNotSupportedException" ->
          `OperationNotSupportedException
            (Json_deserializers.operation_not_supported_exception_of_yojson tree path)
      | _, "ResourceAlreadyExistsException" ->
          `ResourceAlreadyExistsException
            (Json_deserializers.resource_already_exists_exception_of_yojson tree path)
      | _, "ResourceLimitExceededException" ->
          `ResourceLimitExceededException
            (Json_deserializers.resource_limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : import_custom_workspace_image_request) -> [])
      ~input_serializer:(fun (request : import_custom_workspace_image_request) ->
        Json_serializers.import_custom_workspace_image_request_to_yojson request)
      ~shape_name:"WorkspacesService.ImportCustomWorkspaceImage" ~service
      ~output_deserializer:Json_deserializers.import_custom_workspace_image_result_of_yojson
      ~error_deserializer

  let request context (request : import_custom_workspace_image_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : import_custom_workspace_image_request) =
    Smaws_Lib.Direct.call context operation request
end

module ImportWorkspaceImage = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | `InvalidParameterValuesException _ ->
        "com.amazonaws.workspaces#InvalidParameterValuesException"
    | `OperationNotSupportedException _ -> "com.amazonaws.workspaces#OperationNotSupportedException"
    | `ResourceAlreadyExistsException _ -> "com.amazonaws.workspaces#ResourceAlreadyExistsException"
    | `ResourceLimitExceededException _ -> "com.amazonaws.workspaces#ResourceLimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workspaces#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidParameterValuesException" ->
          `InvalidParameterValuesException
            (Json_deserializers.invalid_parameter_values_exception_of_yojson tree path)
      | _, "OperationNotSupportedException" ->
          `OperationNotSupportedException
            (Json_deserializers.operation_not_supported_exception_of_yojson tree path)
      | _, "ResourceAlreadyExistsException" ->
          `ResourceAlreadyExistsException
            (Json_deserializers.resource_already_exists_exception_of_yojson tree path)
      | _, "ResourceLimitExceededException" ->
          `ResourceLimitExceededException
            (Json_deserializers.resource_limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : import_workspace_image_request) -> [])
      ~input_serializer:(fun (request : import_workspace_image_request) ->
        Json_serializers.import_workspace_image_request_to_yojson request)
      ~shape_name:"WorkspacesService.ImportWorkspaceImage" ~service
      ~output_deserializer:Json_deserializers.import_workspace_image_result_of_yojson
      ~error_deserializer

  let request context (request : import_workspace_image_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : import_workspace_image_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListAccountLinks = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.workspaces#InternalServerException"
    | `ValidationException _ -> "com.amazonaws.workspaces#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_account_links_request) -> [])
      ~input_serializer:(fun (request : list_account_links_request) ->
        Json_serializers.list_account_links_request_to_yojson request)
      ~shape_name:"WorkspacesService.ListAccountLinks" ~service
      ~output_deserializer:Json_deserializers.list_account_links_result_of_yojson
      ~error_deserializer

  let request context (request : list_account_links_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_account_links_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_account_links_request) (output : list_account_links_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_account_links_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_account_links_result) =
    match output.account_links with Some items -> items | None -> []
end

module ListAvailableManagementCidrRanges = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | `InvalidParameterValuesException _ ->
        "com.amazonaws.workspaces#InvalidParameterValuesException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidParameterValuesException" ->
          `InvalidParameterValuesException
            (Json_deserializers.invalid_parameter_values_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_available_management_cidr_ranges_request) -> [])
      ~input_serializer:(fun (request : list_available_management_cidr_ranges_request) ->
        Json_serializers.list_available_management_cidr_ranges_request_to_yojson request)
      ~shape_name:"WorkspacesService.ListAvailableManagementCidrRanges" ~service
      ~output_deserializer:Json_deserializers.list_available_management_cidr_ranges_result_of_yojson
      ~error_deserializer

  let request context (request : list_available_management_cidr_ranges_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_available_management_cidr_ranges_request) =
    Smaws_Lib.Direct.call context operation request
end

module MigrateWorkspace = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | `InvalidParameterValuesException _ ->
        "com.amazonaws.workspaces#InvalidParameterValuesException"
    | `OperationInProgressException _ -> "com.amazonaws.workspaces#OperationInProgressException"
    | `OperationNotSupportedException _ -> "com.amazonaws.workspaces#OperationNotSupportedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workspaces#ResourceNotFoundException"
    | `ResourceUnavailableException _ -> "com.amazonaws.workspaces#ResourceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidParameterValuesException" ->
          `InvalidParameterValuesException
            (Json_deserializers.invalid_parameter_values_exception_of_yojson tree path)
      | _, "OperationInProgressException" ->
          `OperationInProgressException
            (Json_deserializers.operation_in_progress_exception_of_yojson tree path)
      | _, "OperationNotSupportedException" ->
          `OperationNotSupportedException
            (Json_deserializers.operation_not_supported_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ResourceUnavailableException" ->
          `ResourceUnavailableException
            (Json_deserializers.resource_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : migrate_workspace_request) -> [])
      ~input_serializer:(fun (request : migrate_workspace_request) ->
        Json_serializers.migrate_workspace_request_to_yojson request)
      ~shape_name:"WorkspacesService.MigrateWorkspace" ~service
      ~output_deserializer:Json_deserializers.migrate_workspace_result_of_yojson ~error_deserializer

  let request context (request : migrate_workspace_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : migrate_workspace_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyAccount = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | `InvalidParameterValuesException _ ->
        "com.amazonaws.workspaces#InvalidParameterValuesException"
    | `InvalidResourceStateException _ -> "com.amazonaws.workspaces#InvalidResourceStateException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workspaces#ResourceNotFoundException"
    | `ResourceUnavailableException _ -> "com.amazonaws.workspaces#ResourceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidParameterValuesException" ->
          `InvalidParameterValuesException
            (Json_deserializers.invalid_parameter_values_exception_of_yojson tree path)
      | _, "InvalidResourceStateException" ->
          `InvalidResourceStateException
            (Json_deserializers.invalid_resource_state_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ResourceUnavailableException" ->
          `ResourceUnavailableException
            (Json_deserializers.resource_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : modify_account_request) -> [])
      ~input_serializer:(fun (request : modify_account_request) ->
        Json_serializers.modify_account_request_to_yojson request)
      ~shape_name:"WorkspacesService.ModifyAccount" ~service
      ~output_deserializer:Json_deserializers.modify_account_result_of_yojson ~error_deserializer

  let request context (request : modify_account_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_account_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyCertificateBasedAuthProperties = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | `InvalidParameterValuesException _ ->
        "com.amazonaws.workspaces#InvalidParameterValuesException"
    | `OperationNotSupportedException _ -> "com.amazonaws.workspaces#OperationNotSupportedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workspaces#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidParameterValuesException" ->
          `InvalidParameterValuesException
            (Json_deserializers.invalid_parameter_values_exception_of_yojson tree path)
      | _, "OperationNotSupportedException" ->
          `OperationNotSupportedException
            (Json_deserializers.operation_not_supported_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : modify_certificate_based_auth_properties_request) -> [])
      ~input_serializer:(fun (request : modify_certificate_based_auth_properties_request) ->
        Json_serializers.modify_certificate_based_auth_properties_request_to_yojson request)
      ~shape_name:"WorkspacesService.ModifyCertificateBasedAuthProperties" ~service
      ~output_deserializer:
        Json_deserializers.modify_certificate_based_auth_properties_result_of_yojson
      ~error_deserializer

  let request context (request : modify_certificate_based_auth_properties_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_certificate_based_auth_properties_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyClientProperties = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | `InvalidParameterValuesException _ ->
        "com.amazonaws.workspaces#InvalidParameterValuesException"
    | `OperationNotSupportedException _ -> "com.amazonaws.workspaces#OperationNotSupportedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workspaces#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidParameterValuesException" ->
          `InvalidParameterValuesException
            (Json_deserializers.invalid_parameter_values_exception_of_yojson tree path)
      | _, "OperationNotSupportedException" ->
          `OperationNotSupportedException
            (Json_deserializers.operation_not_supported_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : modify_client_properties_request) -> [])
      ~input_serializer:(fun (request : modify_client_properties_request) ->
        Json_serializers.modify_client_properties_request_to_yojson request)
      ~shape_name:"WorkspacesService.ModifyClientProperties" ~service
      ~output_deserializer:Json_deserializers.modify_client_properties_result_of_yojson
      ~error_deserializer

  let request context (request : modify_client_properties_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_client_properties_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyEndpointEncryptionMode = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | `OperationNotSupportedException _ -> "com.amazonaws.workspaces#OperationNotSupportedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workspaces#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "OperationNotSupportedException" ->
          `OperationNotSupportedException
            (Json_deserializers.operation_not_supported_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : modify_endpoint_encryption_mode_request) -> [])
      ~input_serializer:(fun (request : modify_endpoint_encryption_mode_request) ->
        Json_serializers.modify_endpoint_encryption_mode_request_to_yojson request)
      ~shape_name:"WorkspacesService.ModifyEndpointEncryptionMode" ~service
      ~output_deserializer:Json_deserializers.modify_endpoint_encryption_mode_response_of_yojson
      ~error_deserializer

  let request context (request : modify_endpoint_encryption_mode_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_endpoint_encryption_mode_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifySamlProperties = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | `InvalidParameterValuesException _ ->
        "com.amazonaws.workspaces#InvalidParameterValuesException"
    | `OperationNotSupportedException _ -> "com.amazonaws.workspaces#OperationNotSupportedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workspaces#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidParameterValuesException" ->
          `InvalidParameterValuesException
            (Json_deserializers.invalid_parameter_values_exception_of_yojson tree path)
      | _, "OperationNotSupportedException" ->
          `OperationNotSupportedException
            (Json_deserializers.operation_not_supported_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : modify_saml_properties_request) -> [])
      ~input_serializer:(fun (request : modify_saml_properties_request) ->
        Json_serializers.modify_saml_properties_request_to_yojson request)
      ~shape_name:"WorkspacesService.ModifySamlProperties" ~service
      ~output_deserializer:Json_deserializers.modify_saml_properties_result_of_yojson
      ~error_deserializer

  let request context (request : modify_saml_properties_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_saml_properties_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifySelfservicePermissions = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | `InvalidParameterValuesException _ ->
        "com.amazonaws.workspaces#InvalidParameterValuesException"
    | `OperationNotSupportedException _ -> "com.amazonaws.workspaces#OperationNotSupportedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workspaces#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidParameterValuesException" ->
          `InvalidParameterValuesException
            (Json_deserializers.invalid_parameter_values_exception_of_yojson tree path)
      | _, "OperationNotSupportedException" ->
          `OperationNotSupportedException
            (Json_deserializers.operation_not_supported_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : modify_selfservice_permissions_request) -> [])
      ~input_serializer:(fun (request : modify_selfservice_permissions_request) ->
        Json_serializers.modify_selfservice_permissions_request_to_yojson request)
      ~shape_name:"WorkspacesService.ModifySelfservicePermissions" ~service
      ~output_deserializer:Json_deserializers.modify_selfservice_permissions_result_of_yojson
      ~error_deserializer

  let request context (request : modify_selfservice_permissions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_selfservice_permissions_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyStreamingProperties = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | `InvalidParameterValuesException _ ->
        "com.amazonaws.workspaces#InvalidParameterValuesException"
    | `OperationNotSupportedException _ -> "com.amazonaws.workspaces#OperationNotSupportedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workspaces#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidParameterValuesException" ->
          `InvalidParameterValuesException
            (Json_deserializers.invalid_parameter_values_exception_of_yojson tree path)
      | _, "OperationNotSupportedException" ->
          `OperationNotSupportedException
            (Json_deserializers.operation_not_supported_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : modify_streaming_properties_request) -> [])
      ~input_serializer:(fun (request : modify_streaming_properties_request) ->
        Json_serializers.modify_streaming_properties_request_to_yojson request)
      ~shape_name:"WorkspacesService.ModifyStreamingProperties" ~service
      ~output_deserializer:Json_deserializers.modify_streaming_properties_result_of_yojson
      ~error_deserializer

  let request context (request : modify_streaming_properties_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_streaming_properties_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyWorkspaceAccessProperties = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | `InvalidParameterCombinationException _ ->
        "com.amazonaws.workspaces#InvalidParameterCombinationException"
    | `InvalidParameterValuesException _ ->
        "com.amazonaws.workspaces#InvalidParameterValuesException"
    | `OperationNotSupportedException _ -> "com.amazonaws.workspaces#OperationNotSupportedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workspaces#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidParameterCombinationException" ->
          `InvalidParameterCombinationException
            (Json_deserializers.invalid_parameter_combination_exception_of_yojson tree path)
      | _, "InvalidParameterValuesException" ->
          `InvalidParameterValuesException
            (Json_deserializers.invalid_parameter_values_exception_of_yojson tree path)
      | _, "OperationNotSupportedException" ->
          `OperationNotSupportedException
            (Json_deserializers.operation_not_supported_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : modify_workspace_access_properties_request) -> [])
      ~input_serializer:(fun (request : modify_workspace_access_properties_request) ->
        Json_serializers.modify_workspace_access_properties_request_to_yojson request)
      ~shape_name:"WorkspacesService.ModifyWorkspaceAccessProperties" ~service
      ~output_deserializer:Json_deserializers.modify_workspace_access_properties_result_of_yojson
      ~error_deserializer

  let request context (request : modify_workspace_access_properties_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_workspace_access_properties_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyWorkspaceCreationProperties = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | `InvalidParameterValuesException _ ->
        "com.amazonaws.workspaces#InvalidParameterValuesException"
    | `OperationNotSupportedException _ -> "com.amazonaws.workspaces#OperationNotSupportedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workspaces#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidParameterValuesException" ->
          `InvalidParameterValuesException
            (Json_deserializers.invalid_parameter_values_exception_of_yojson tree path)
      | _, "OperationNotSupportedException" ->
          `OperationNotSupportedException
            (Json_deserializers.operation_not_supported_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : modify_workspace_creation_properties_request) -> [])
      ~input_serializer:(fun (request : modify_workspace_creation_properties_request) ->
        Json_serializers.modify_workspace_creation_properties_request_to_yojson request)
      ~shape_name:"WorkspacesService.ModifyWorkspaceCreationProperties" ~service
      ~output_deserializer:Json_deserializers.modify_workspace_creation_properties_result_of_yojson
      ~error_deserializer

  let request context (request : modify_workspace_creation_properties_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_workspace_creation_properties_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyWorkspaceProperties = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | `InvalidParameterValuesException _ ->
        "com.amazonaws.workspaces#InvalidParameterValuesException"
    | `InvalidResourceStateException _ -> "com.amazonaws.workspaces#InvalidResourceStateException"
    | `OperationInProgressException _ -> "com.amazonaws.workspaces#OperationInProgressException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workspaces#ResourceNotFoundException"
    | `ResourceUnavailableException _ -> "com.amazonaws.workspaces#ResourceUnavailableException"
    | `UnsupportedWorkspaceConfigurationException _ ->
        "com.amazonaws.workspaces#UnsupportedWorkspaceConfigurationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidParameterValuesException" ->
          `InvalidParameterValuesException
            (Json_deserializers.invalid_parameter_values_exception_of_yojson tree path)
      | _, "InvalidResourceStateException" ->
          `InvalidResourceStateException
            (Json_deserializers.invalid_resource_state_exception_of_yojson tree path)
      | _, "OperationInProgressException" ->
          `OperationInProgressException
            (Json_deserializers.operation_in_progress_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ResourceUnavailableException" ->
          `ResourceUnavailableException
            (Json_deserializers.resource_unavailable_exception_of_yojson tree path)
      | _, "UnsupportedWorkspaceConfigurationException" ->
          `UnsupportedWorkspaceConfigurationException
            (Json_deserializers.unsupported_workspace_configuration_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : modify_workspace_properties_request) -> [])
      ~input_serializer:(fun (request : modify_workspace_properties_request) ->
        Json_serializers.modify_workspace_properties_request_to_yojson request)
      ~shape_name:"WorkspacesService.ModifyWorkspaceProperties" ~service
      ~output_deserializer:Json_deserializers.modify_workspace_properties_result_of_yojson
      ~error_deserializer

  let request context (request : modify_workspace_properties_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_workspace_properties_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyWorkspaceState = struct
  let error_to_string = function
    | `InvalidParameterValuesException _ ->
        "com.amazonaws.workspaces#InvalidParameterValuesException"
    | `InvalidResourceStateException _ -> "com.amazonaws.workspaces#InvalidResourceStateException"
    | `OperationNotSupportedException _ -> "com.amazonaws.workspaces#OperationNotSupportedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workspaces#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterValuesException" ->
          `InvalidParameterValuesException
            (Json_deserializers.invalid_parameter_values_exception_of_yojson tree path)
      | _, "InvalidResourceStateException" ->
          `InvalidResourceStateException
            (Json_deserializers.invalid_resource_state_exception_of_yojson tree path)
      | _, "OperationNotSupportedException" ->
          `OperationNotSupportedException
            (Json_deserializers.operation_not_supported_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : modify_workspace_state_request) -> [])
      ~input_serializer:(fun (request : modify_workspace_state_request) ->
        Json_serializers.modify_workspace_state_request_to_yojson request)
      ~shape_name:"WorkspacesService.ModifyWorkspaceState" ~service
      ~output_deserializer:Json_deserializers.modify_workspace_state_result_of_yojson
      ~error_deserializer

  let request context (request : modify_workspace_state_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_workspace_state_request) =
    Smaws_Lib.Direct.call context operation request
end

module RebootWorkspaces = struct
  let error_to_string = function
    | `OperationNotSupportedException _ -> "com.amazonaws.workspaces#OperationNotSupportedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "OperationNotSupportedException" ->
          `OperationNotSupportedException
            (Json_deserializers.operation_not_supported_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : reboot_workspaces_request) -> [])
      ~input_serializer:(fun (request : reboot_workspaces_request) ->
        Json_serializers.reboot_workspaces_request_to_yojson request)
      ~shape_name:"WorkspacesService.RebootWorkspaces" ~service
      ~output_deserializer:Json_deserializers.reboot_workspaces_result_of_yojson ~error_deserializer

  let request context (request : reboot_workspaces_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : reboot_workspaces_request) =
    Smaws_Lib.Direct.call context operation request
end

module RebuildWorkspaces = struct
  let error_to_string = function
    | `OperationNotSupportedException _ -> "com.amazonaws.workspaces#OperationNotSupportedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "OperationNotSupportedException" ->
          `OperationNotSupportedException
            (Json_deserializers.operation_not_supported_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : rebuild_workspaces_request) -> [])
      ~input_serializer:(fun (request : rebuild_workspaces_request) ->
        Json_serializers.rebuild_workspaces_request_to_yojson request)
      ~shape_name:"WorkspacesService.RebuildWorkspaces" ~service
      ~output_deserializer:Json_deserializers.rebuild_workspaces_result_of_yojson
      ~error_deserializer

  let request context (request : rebuild_workspaces_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : rebuild_workspaces_request) =
    Smaws_Lib.Direct.call context operation request
end

module RegisterWorkspaceDirectory = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | `InvalidParameterValuesException _ ->
        "com.amazonaws.workspaces#InvalidParameterValuesException"
    | `InvalidResourceStateException _ -> "com.amazonaws.workspaces#InvalidResourceStateException"
    | `OperationNotSupportedException _ -> "com.amazonaws.workspaces#OperationNotSupportedException"
    | `ResourceAlreadyExistsException _ -> "com.amazonaws.workspaces#ResourceAlreadyExistsException"
    | `ResourceLimitExceededException _ -> "com.amazonaws.workspaces#ResourceLimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workspaces#ResourceNotFoundException"
    | `UnsupportedNetworkConfigurationException _ ->
        "com.amazonaws.workspaces#UnsupportedNetworkConfigurationException"
    | `WorkspacesDefaultRoleNotFoundException _ ->
        "com.amazonaws.workspaces#WorkspacesDefaultRoleNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidParameterValuesException" ->
          `InvalidParameterValuesException
            (Json_deserializers.invalid_parameter_values_exception_of_yojson tree path)
      | _, "InvalidResourceStateException" ->
          `InvalidResourceStateException
            (Json_deserializers.invalid_resource_state_exception_of_yojson tree path)
      | _, "OperationNotSupportedException" ->
          `OperationNotSupportedException
            (Json_deserializers.operation_not_supported_exception_of_yojson tree path)
      | _, "ResourceAlreadyExistsException" ->
          `ResourceAlreadyExistsException
            (Json_deserializers.resource_already_exists_exception_of_yojson tree path)
      | _, "ResourceLimitExceededException" ->
          `ResourceLimitExceededException
            (Json_deserializers.resource_limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "UnsupportedNetworkConfigurationException" ->
          `UnsupportedNetworkConfigurationException
            (Json_deserializers.unsupported_network_configuration_exception_of_yojson tree path)
      | _, "WorkspacesDefaultRoleNotFoundException" ->
          `WorkspacesDefaultRoleNotFoundException
            (Json_deserializers.workspaces_default_role_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : register_workspace_directory_request) -> [])
      ~input_serializer:(fun (request : register_workspace_directory_request) ->
        Json_serializers.register_workspace_directory_request_to_yojson request)
      ~shape_name:"WorkspacesService.RegisterWorkspaceDirectory" ~service
      ~output_deserializer:Json_deserializers.register_workspace_directory_result_of_yojson
      ~error_deserializer

  let request context (request : register_workspace_directory_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : register_workspace_directory_request) =
    Smaws_Lib.Direct.call context operation request
end

module RejectAccountLinkInvitation = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.workspaces#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.workspaces#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workspaces#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.workspaces#ValidationException"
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
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : reject_account_link_invitation_request) -> [])
      ~input_serializer:(fun (request : reject_account_link_invitation_request) ->
        Json_serializers.reject_account_link_invitation_request_to_yojson request)
      ~shape_name:"WorkspacesService.RejectAccountLinkInvitation" ~service
      ~output_deserializer:Json_deserializers.reject_account_link_invitation_result_of_yojson
      ~error_deserializer

  let request context (request : reject_account_link_invitation_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : reject_account_link_invitation_request) =
    Smaws_Lib.Direct.call context operation request
end

module RestoreWorkspace = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | `InvalidParameterValuesException _ ->
        "com.amazonaws.workspaces#InvalidParameterValuesException"
    | `OperationNotSupportedException _ -> "com.amazonaws.workspaces#OperationNotSupportedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workspaces#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidParameterValuesException" ->
          `InvalidParameterValuesException
            (Json_deserializers.invalid_parameter_values_exception_of_yojson tree path)
      | _, "OperationNotSupportedException" ->
          `OperationNotSupportedException
            (Json_deserializers.operation_not_supported_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : restore_workspace_request) -> [])
      ~input_serializer:(fun (request : restore_workspace_request) ->
        Json_serializers.restore_workspace_request_to_yojson request)
      ~shape_name:"WorkspacesService.RestoreWorkspace" ~service
      ~output_deserializer:Json_deserializers.restore_workspace_result_of_yojson ~error_deserializer

  let request context (request : restore_workspace_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : restore_workspace_request) =
    Smaws_Lib.Direct.call context operation request
end

module RevokeIpRules = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | `InvalidParameterValuesException _ ->
        "com.amazonaws.workspaces#InvalidParameterValuesException"
    | `InvalidResourceStateException _ -> "com.amazonaws.workspaces#InvalidResourceStateException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workspaces#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidParameterValuesException" ->
          `InvalidParameterValuesException
            (Json_deserializers.invalid_parameter_values_exception_of_yojson tree path)
      | _, "InvalidResourceStateException" ->
          `InvalidResourceStateException
            (Json_deserializers.invalid_resource_state_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : revoke_ip_rules_request) -> [])
      ~input_serializer:(fun (request : revoke_ip_rules_request) ->
        Json_serializers.revoke_ip_rules_request_to_yojson request)
      ~shape_name:"WorkspacesService.RevokeIpRules" ~service
      ~output_deserializer:Json_deserializers.revoke_ip_rules_result_of_yojson ~error_deserializer

  let request context (request : revoke_ip_rules_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : revoke_ip_rules_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartWorkspaces = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_workspaces_request) -> [])
      ~input_serializer:(fun (request : start_workspaces_request) ->
        Json_serializers.start_workspaces_request_to_yojson request)
      ~shape_name:"WorkspacesService.StartWorkspaces" ~service
      ~output_deserializer:Json_deserializers.start_workspaces_result_of_yojson ~error_deserializer

  let request context (request : start_workspaces_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_workspaces_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartWorkspacesPool = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | `InvalidParameterValuesException _ ->
        "com.amazonaws.workspaces#InvalidParameterValuesException"
    | `InvalidResourceStateException _ -> "com.amazonaws.workspaces#InvalidResourceStateException"
    | `OperationInProgressException _ -> "com.amazonaws.workspaces#OperationInProgressException"
    | `OperationNotSupportedException _ -> "com.amazonaws.workspaces#OperationNotSupportedException"
    | `ResourceLimitExceededException _ -> "com.amazonaws.workspaces#ResourceLimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workspaces#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidParameterValuesException" ->
          `InvalidParameterValuesException
            (Json_deserializers.invalid_parameter_values_exception_of_yojson tree path)
      | _, "InvalidResourceStateException" ->
          `InvalidResourceStateException
            (Json_deserializers.invalid_resource_state_exception_of_yojson tree path)
      | _, "OperationInProgressException" ->
          `OperationInProgressException
            (Json_deserializers.operation_in_progress_exception_of_yojson tree path)
      | _, "OperationNotSupportedException" ->
          `OperationNotSupportedException
            (Json_deserializers.operation_not_supported_exception_of_yojson tree path)
      | _, "ResourceLimitExceededException" ->
          `ResourceLimitExceededException
            (Json_deserializers.resource_limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_workspaces_pool_request) -> [])
      ~input_serializer:(fun (request : start_workspaces_pool_request) ->
        Json_serializers.start_workspaces_pool_request_to_yojson request)
      ~shape_name:"WorkspacesService.StartWorkspacesPool" ~service
      ~output_deserializer:Json_deserializers.start_workspaces_pool_result_of_yojson
      ~error_deserializer

  let request context (request : start_workspaces_pool_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_workspaces_pool_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopWorkspaces = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_workspaces_request) -> [])
      ~input_serializer:(fun (request : stop_workspaces_request) ->
        Json_serializers.stop_workspaces_request_to_yojson request)
      ~shape_name:"WorkspacesService.StopWorkspaces" ~service
      ~output_deserializer:Json_deserializers.stop_workspaces_result_of_yojson ~error_deserializer

  let request context (request : stop_workspaces_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_workspaces_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopWorkspacesPool = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | `InvalidParameterValuesException _ ->
        "com.amazonaws.workspaces#InvalidParameterValuesException"
    | `InvalidResourceStateException _ -> "com.amazonaws.workspaces#InvalidResourceStateException"
    | `OperationInProgressException _ -> "com.amazonaws.workspaces#OperationInProgressException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workspaces#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidParameterValuesException" ->
          `InvalidParameterValuesException
            (Json_deserializers.invalid_parameter_values_exception_of_yojson tree path)
      | _, "InvalidResourceStateException" ->
          `InvalidResourceStateException
            (Json_deserializers.invalid_resource_state_exception_of_yojson tree path)
      | _, "OperationInProgressException" ->
          `OperationInProgressException
            (Json_deserializers.operation_in_progress_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_workspaces_pool_request) -> [])
      ~input_serializer:(fun (request : stop_workspaces_pool_request) ->
        Json_serializers.stop_workspaces_pool_request_to_yojson request)
      ~shape_name:"WorkspacesService.StopWorkspacesPool" ~service
      ~output_deserializer:Json_deserializers.stop_workspaces_pool_result_of_yojson
      ~error_deserializer

  let request context (request : stop_workspaces_pool_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_workspaces_pool_request) =
    Smaws_Lib.Direct.call context operation request
end

module TerminateWorkspaces = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : terminate_workspaces_request) -> [])
      ~input_serializer:(fun (request : terminate_workspaces_request) ->
        Json_serializers.terminate_workspaces_request_to_yojson request)
      ~shape_name:"WorkspacesService.TerminateWorkspaces" ~service
      ~output_deserializer:Json_deserializers.terminate_workspaces_result_of_yojson
      ~error_deserializer

  let request context (request : terminate_workspaces_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : terminate_workspaces_request) =
    Smaws_Lib.Direct.call context operation request
end

module TerminateWorkspacesPool = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | `InvalidParameterValuesException _ ->
        "com.amazonaws.workspaces#InvalidParameterValuesException"
    | `InvalidResourceStateException _ -> "com.amazonaws.workspaces#InvalidResourceStateException"
    | `OperationInProgressException _ -> "com.amazonaws.workspaces#OperationInProgressException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workspaces#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidParameterValuesException" ->
          `InvalidParameterValuesException
            (Json_deserializers.invalid_parameter_values_exception_of_yojson tree path)
      | _, "InvalidResourceStateException" ->
          `InvalidResourceStateException
            (Json_deserializers.invalid_resource_state_exception_of_yojson tree path)
      | _, "OperationInProgressException" ->
          `OperationInProgressException
            (Json_deserializers.operation_in_progress_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : terminate_workspaces_pool_request) -> [])
      ~input_serializer:(fun (request : terminate_workspaces_pool_request) ->
        Json_serializers.terminate_workspaces_pool_request_to_yojson request)
      ~shape_name:"WorkspacesService.TerminateWorkspacesPool" ~service
      ~output_deserializer:Json_deserializers.terminate_workspaces_pool_result_of_yojson
      ~error_deserializer

  let request context (request : terminate_workspaces_pool_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : terminate_workspaces_pool_request) =
    Smaws_Lib.Direct.call context operation request
end

module TerminateWorkspacesPoolSession = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | `InvalidParameterValuesException _ ->
        "com.amazonaws.workspaces#InvalidParameterValuesException"
    | `OperationInProgressException _ -> "com.amazonaws.workspaces#OperationInProgressException"
    | `OperationNotSupportedException _ -> "com.amazonaws.workspaces#OperationNotSupportedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workspaces#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidParameterValuesException" ->
          `InvalidParameterValuesException
            (Json_deserializers.invalid_parameter_values_exception_of_yojson tree path)
      | _, "OperationInProgressException" ->
          `OperationInProgressException
            (Json_deserializers.operation_in_progress_exception_of_yojson tree path)
      | _, "OperationNotSupportedException" ->
          `OperationNotSupportedException
            (Json_deserializers.operation_not_supported_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : terminate_workspaces_pool_session_request) -> [])
      ~input_serializer:(fun (request : terminate_workspaces_pool_session_request) ->
        Json_serializers.terminate_workspaces_pool_session_request_to_yojson request)
      ~shape_name:"WorkspacesService.TerminateWorkspacesPoolSession" ~service
      ~output_deserializer:Json_deserializers.terminate_workspaces_pool_session_result_of_yojson
      ~error_deserializer

  let request context (request : terminate_workspaces_pool_session_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : terminate_workspaces_pool_session_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateConnectClientAddIn = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | `InvalidParameterValuesException _ ->
        "com.amazonaws.workspaces#InvalidParameterValuesException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workspaces#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidParameterValuesException" ->
          `InvalidParameterValuesException
            (Json_deserializers.invalid_parameter_values_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_connect_client_add_in_request) -> [])
      ~input_serializer:(fun (request : update_connect_client_add_in_request) ->
        Json_serializers.update_connect_client_add_in_request_to_yojson request)
      ~shape_name:"WorkspacesService.UpdateConnectClientAddIn" ~service
      ~output_deserializer:Json_deserializers.update_connect_client_add_in_result_of_yojson
      ~error_deserializer

  let request context (request : update_connect_client_add_in_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_connect_client_add_in_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateConnectionAliasPermission = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | `InvalidParameterValuesException _ ->
        "com.amazonaws.workspaces#InvalidParameterValuesException"
    | `InvalidResourceStateException _ -> "com.amazonaws.workspaces#InvalidResourceStateException"
    | `OperationNotSupportedException _ -> "com.amazonaws.workspaces#OperationNotSupportedException"
    | `ResourceAssociatedException _ -> "com.amazonaws.workspaces#ResourceAssociatedException"
    | `ResourceLimitExceededException _ -> "com.amazonaws.workspaces#ResourceLimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workspaces#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidParameterValuesException" ->
          `InvalidParameterValuesException
            (Json_deserializers.invalid_parameter_values_exception_of_yojson tree path)
      | _, "InvalidResourceStateException" ->
          `InvalidResourceStateException
            (Json_deserializers.invalid_resource_state_exception_of_yojson tree path)
      | _, "OperationNotSupportedException" ->
          `OperationNotSupportedException
            (Json_deserializers.operation_not_supported_exception_of_yojson tree path)
      | _, "ResourceAssociatedException" ->
          `ResourceAssociatedException
            (Json_deserializers.resource_associated_exception_of_yojson tree path)
      | _, "ResourceLimitExceededException" ->
          `ResourceLimitExceededException
            (Json_deserializers.resource_limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_connection_alias_permission_request) -> [])
      ~input_serializer:(fun (request : update_connection_alias_permission_request) ->
        Json_serializers.update_connection_alias_permission_request_to_yojson request)
      ~shape_name:"WorkspacesService.UpdateConnectionAliasPermission" ~service
      ~output_deserializer:Json_deserializers.update_connection_alias_permission_result_of_yojson
      ~error_deserializer

  let request context (request : update_connection_alias_permission_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_connection_alias_permission_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateRulesOfIpGroup = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | `InvalidParameterValuesException _ ->
        "com.amazonaws.workspaces#InvalidParameterValuesException"
    | `InvalidResourceStateException _ -> "com.amazonaws.workspaces#InvalidResourceStateException"
    | `ResourceLimitExceededException _ -> "com.amazonaws.workspaces#ResourceLimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workspaces#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidParameterValuesException" ->
          `InvalidParameterValuesException
            (Json_deserializers.invalid_parameter_values_exception_of_yojson tree path)
      | _, "InvalidResourceStateException" ->
          `InvalidResourceStateException
            (Json_deserializers.invalid_resource_state_exception_of_yojson tree path)
      | _, "ResourceLimitExceededException" ->
          `ResourceLimitExceededException
            (Json_deserializers.resource_limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_rules_of_ip_group_request) -> [])
      ~input_serializer:(fun (request : update_rules_of_ip_group_request) ->
        Json_serializers.update_rules_of_ip_group_request_to_yojson request)
      ~shape_name:"WorkspacesService.UpdateRulesOfIpGroup" ~service
      ~output_deserializer:Json_deserializers.update_rules_of_ip_group_result_of_yojson
      ~error_deserializer

  let request context (request : update_rules_of_ip_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_rules_of_ip_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateWorkspaceBundle = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | `InvalidParameterValuesException _ ->
        "com.amazonaws.workspaces#InvalidParameterValuesException"
    | `OperationNotSupportedException _ -> "com.amazonaws.workspaces#OperationNotSupportedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workspaces#ResourceNotFoundException"
    | `ResourceUnavailableException _ -> "com.amazonaws.workspaces#ResourceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidParameterValuesException" ->
          `InvalidParameterValuesException
            (Json_deserializers.invalid_parameter_values_exception_of_yojson tree path)
      | _, "OperationNotSupportedException" ->
          `OperationNotSupportedException
            (Json_deserializers.operation_not_supported_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ResourceUnavailableException" ->
          `ResourceUnavailableException
            (Json_deserializers.resource_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_workspace_bundle_request) -> [])
      ~input_serializer:(fun (request : update_workspace_bundle_request) ->
        Json_serializers.update_workspace_bundle_request_to_yojson request)
      ~shape_name:"WorkspacesService.UpdateWorkspaceBundle" ~service
      ~output_deserializer:Json_deserializers.update_workspace_bundle_result_of_yojson
      ~error_deserializer

  let request context (request : update_workspace_bundle_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_workspace_bundle_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateWorkspaceImagePermission = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | `InvalidParameterValuesException _ ->
        "com.amazonaws.workspaces#InvalidParameterValuesException"
    | `OperationNotSupportedException _ -> "com.amazonaws.workspaces#OperationNotSupportedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workspaces#ResourceNotFoundException"
    | `ResourceUnavailableException _ -> "com.amazonaws.workspaces#ResourceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidParameterValuesException" ->
          `InvalidParameterValuesException
            (Json_deserializers.invalid_parameter_values_exception_of_yojson tree path)
      | _, "OperationNotSupportedException" ->
          `OperationNotSupportedException
            (Json_deserializers.operation_not_supported_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ResourceUnavailableException" ->
          `ResourceUnavailableException
            (Json_deserializers.resource_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_workspace_image_permission_request) -> [])
      ~input_serializer:(fun (request : update_workspace_image_permission_request) ->
        Json_serializers.update_workspace_image_permission_request_to_yojson request)
      ~shape_name:"WorkspacesService.UpdateWorkspaceImagePermission" ~service
      ~output_deserializer:Json_deserializers.update_workspace_image_permission_result_of_yojson
      ~error_deserializer

  let request context (request : update_workspace_image_permission_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_workspace_image_permission_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateWorkspacesPool = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.workspaces#AccessDeniedException"
    | `InvalidParameterValuesException _ ->
        "com.amazonaws.workspaces#InvalidParameterValuesException"
    | `InvalidResourceStateException _ -> "com.amazonaws.workspaces#InvalidResourceStateException"
    | `OperationInProgressException _ -> "com.amazonaws.workspaces#OperationInProgressException"
    | `OperationNotSupportedException _ -> "com.amazonaws.workspaces#OperationNotSupportedException"
    | `ResourceLimitExceededException _ -> "com.amazonaws.workspaces#ResourceLimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.workspaces#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidParameterValuesException" ->
          `InvalidParameterValuesException
            (Json_deserializers.invalid_parameter_values_exception_of_yojson tree path)
      | _, "InvalidResourceStateException" ->
          `InvalidResourceStateException
            (Json_deserializers.invalid_resource_state_exception_of_yojson tree path)
      | _, "OperationInProgressException" ->
          `OperationInProgressException
            (Json_deserializers.operation_in_progress_exception_of_yojson tree path)
      | _, "OperationNotSupportedException" ->
          `OperationNotSupportedException
            (Json_deserializers.operation_not_supported_exception_of_yojson tree path)
      | _, "ResourceLimitExceededException" ->
          `ResourceLimitExceededException
            (Json_deserializers.resource_limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_workspaces_pool_request) -> [])
      ~input_serializer:(fun (request : update_workspaces_pool_request) ->
        Json_serializers.update_workspaces_pool_request_to_yojson request)
      ~shape_name:"WorkspacesService.UpdateWorkspacesPool" ~service
      ~output_deserializer:Json_deserializers.update_workspaces_pool_result_of_yojson
      ~error_deserializer

  let request context (request : update_workspaces_pool_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_workspaces_pool_request) =
    Smaws_Lib.Direct.call context operation request
end
