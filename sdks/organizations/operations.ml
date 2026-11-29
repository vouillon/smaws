open Types
open Service_metadata

module AcceptHandshake = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.organizations#AccessDeniedException"
    | `AccessDeniedForDependencyException _ ->
        "com.amazonaws.organizations#AccessDeniedForDependencyException"
    | `AWSOrganizationsNotInUseException _ ->
        "com.amazonaws.organizations#AWSOrganizationsNotInUseException"
    | `ConcurrentModificationException _ ->
        "com.amazonaws.organizations#ConcurrentModificationException"
    | `ConstraintViolationException _ -> "com.amazonaws.organizations#ConstraintViolationException"
    | `HandshakeAlreadyInStateException _ ->
        "com.amazonaws.organizations#HandshakeAlreadyInStateException"
    | `HandshakeConstraintViolationException _ ->
        "com.amazonaws.organizations#HandshakeConstraintViolationException"
    | `HandshakeNotFoundException _ -> "com.amazonaws.organizations#HandshakeNotFoundException"
    | `InvalidHandshakeTransitionException _ ->
        "com.amazonaws.organizations#InvalidHandshakeTransitionException"
    | `InvalidInputException _ -> "com.amazonaws.organizations#InvalidInputException"
    | `MasterCannotLeaveOrganizationException _ ->
        "com.amazonaws.organizations#MasterCannotLeaveOrganizationException"
    | `ServiceException _ -> "com.amazonaws.organizations#ServiceException"
    | `TooManyRequestsException _ -> "com.amazonaws.organizations#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccessDeniedForDependencyException" ->
          `AccessDeniedForDependencyException
            (Json_deserializers.access_denied_for_dependency_exception_of_yojson tree path)
      | _, "AWSOrganizationsNotInUseException" ->
          `AWSOrganizationsNotInUseException
            (Json_deserializers.aws_organizations_not_in_use_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "ConstraintViolationException" ->
          `ConstraintViolationException
            (Json_deserializers.constraint_violation_exception_of_yojson tree path)
      | _, "HandshakeAlreadyInStateException" ->
          `HandshakeAlreadyInStateException
            (Json_deserializers.handshake_already_in_state_exception_of_yojson tree path)
      | _, "HandshakeConstraintViolationException" ->
          `HandshakeConstraintViolationException
            (Json_deserializers.handshake_constraint_violation_exception_of_yojson tree path)
      | _, "HandshakeNotFoundException" ->
          `HandshakeNotFoundException
            (Json_deserializers.handshake_not_found_exception_of_yojson tree path)
      | _, "InvalidHandshakeTransitionException" ->
          `InvalidHandshakeTransitionException
            (Json_deserializers.invalid_handshake_transition_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "MasterCannotLeaveOrganizationException" ->
          `MasterCannotLeaveOrganizationException
            (Json_deserializers.master_cannot_leave_organization_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : accept_handshake_request) -> [])
      ~input_serializer:(fun (request : accept_handshake_request) ->
        Json_serializers.accept_handshake_request_to_yojson request)
      ~shape_name:"AWSOrganizationsV20161128.AcceptHandshake" ~service
      ~output_deserializer:Json_deserializers.accept_handshake_response_of_yojson
      ~error_deserializer

  let request context (request : accept_handshake_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : accept_handshake_request) =
    Smaws_Lib.Direct.call context operation request
end

module AttachPolicy = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.organizations#AccessDeniedException"
    | `AWSOrganizationsNotInUseException _ ->
        "com.amazonaws.organizations#AWSOrganizationsNotInUseException"
    | `ConcurrentModificationException _ ->
        "com.amazonaws.organizations#ConcurrentModificationException"
    | `ConstraintViolationException _ -> "com.amazonaws.organizations#ConstraintViolationException"
    | `DuplicatePolicyAttachmentException _ ->
        "com.amazonaws.organizations#DuplicatePolicyAttachmentException"
    | `InvalidInputException _ -> "com.amazonaws.organizations#InvalidInputException"
    | `PolicyChangesInProgressException _ ->
        "com.amazonaws.organizations#PolicyChangesInProgressException"
    | `PolicyNotFoundException _ -> "com.amazonaws.organizations#PolicyNotFoundException"
    | `PolicyTypeNotEnabledException _ ->
        "com.amazonaws.organizations#PolicyTypeNotEnabledException"
    | `ServiceException _ -> "com.amazonaws.organizations#ServiceException"
    | `TargetNotFoundException _ -> "com.amazonaws.organizations#TargetNotFoundException"
    | `TooManyRequestsException _ -> "com.amazonaws.organizations#TooManyRequestsException"
    | `UnsupportedAPIEndpointException _ ->
        "com.amazonaws.organizations#UnsupportedAPIEndpointException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AWSOrganizationsNotInUseException" ->
          `AWSOrganizationsNotInUseException
            (Json_deserializers.aws_organizations_not_in_use_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "ConstraintViolationException" ->
          `ConstraintViolationException
            (Json_deserializers.constraint_violation_exception_of_yojson tree path)
      | _, "DuplicatePolicyAttachmentException" ->
          `DuplicatePolicyAttachmentException
            (Json_deserializers.duplicate_policy_attachment_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "PolicyChangesInProgressException" ->
          `PolicyChangesInProgressException
            (Json_deserializers.policy_changes_in_progress_exception_of_yojson tree path)
      | _, "PolicyNotFoundException" ->
          `PolicyNotFoundException
            (Json_deserializers.policy_not_found_exception_of_yojson tree path)
      | _, "PolicyTypeNotEnabledException" ->
          `PolicyTypeNotEnabledException
            (Json_deserializers.policy_type_not_enabled_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "TargetNotFoundException" ->
          `TargetNotFoundException
            (Json_deserializers.target_not_found_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _, "UnsupportedAPIEndpointException" ->
          `UnsupportedAPIEndpointException
            (Json_deserializers.unsupported_api_endpoint_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : attach_policy_request) -> [])
      ~input_serializer:(fun (request : attach_policy_request) ->
        Json_serializers.attach_policy_request_to_yojson request)
      ~shape_name:"AWSOrganizationsV20161128.AttachPolicy" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : attach_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : attach_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module CancelHandshake = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.organizations#AccessDeniedException"
    | `ConcurrentModificationException _ ->
        "com.amazonaws.organizations#ConcurrentModificationException"
    | `HandshakeAlreadyInStateException _ ->
        "com.amazonaws.organizations#HandshakeAlreadyInStateException"
    | `HandshakeNotFoundException _ -> "com.amazonaws.organizations#HandshakeNotFoundException"
    | `InvalidHandshakeTransitionException _ ->
        "com.amazonaws.organizations#InvalidHandshakeTransitionException"
    | `InvalidInputException _ -> "com.amazonaws.organizations#InvalidInputException"
    | `ServiceException _ -> "com.amazonaws.organizations#ServiceException"
    | `TooManyRequestsException _ -> "com.amazonaws.organizations#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "HandshakeAlreadyInStateException" ->
          `HandshakeAlreadyInStateException
            (Json_deserializers.handshake_already_in_state_exception_of_yojson tree path)
      | _, "HandshakeNotFoundException" ->
          `HandshakeNotFoundException
            (Json_deserializers.handshake_not_found_exception_of_yojson tree path)
      | _, "InvalidHandshakeTransitionException" ->
          `InvalidHandshakeTransitionException
            (Json_deserializers.invalid_handshake_transition_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : cancel_handshake_request) -> [])
      ~input_serializer:(fun (request : cancel_handshake_request) ->
        Json_serializers.cancel_handshake_request_to_yojson request)
      ~shape_name:"AWSOrganizationsV20161128.CancelHandshake" ~service
      ~output_deserializer:Json_deserializers.cancel_handshake_response_of_yojson
      ~error_deserializer

  let request context (request : cancel_handshake_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : cancel_handshake_request) =
    Smaws_Lib.Direct.call context operation request
end

module CloseAccount = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.organizations#AccessDeniedException"
    | `AccountAlreadyClosedException _ ->
        "com.amazonaws.organizations#AccountAlreadyClosedException"
    | `AccountNotFoundException _ -> "com.amazonaws.organizations#AccountNotFoundException"
    | `AWSOrganizationsNotInUseException _ ->
        "com.amazonaws.organizations#AWSOrganizationsNotInUseException"
    | `ConcurrentModificationException _ ->
        "com.amazonaws.organizations#ConcurrentModificationException"
    | `ConflictException _ -> "com.amazonaws.organizations#ConflictException"
    | `ConstraintViolationException _ -> "com.amazonaws.organizations#ConstraintViolationException"
    | `InvalidInputException _ -> "com.amazonaws.organizations#InvalidInputException"
    | `ServiceException _ -> "com.amazonaws.organizations#ServiceException"
    | `TooManyRequestsException _ -> "com.amazonaws.organizations#TooManyRequestsException"
    | `UnsupportedAPIEndpointException _ ->
        "com.amazonaws.organizations#UnsupportedAPIEndpointException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountAlreadyClosedException" ->
          `AccountAlreadyClosedException
            (Json_deserializers.account_already_closed_exception_of_yojson tree path)
      | _, "AccountNotFoundException" ->
          `AccountNotFoundException
            (Json_deserializers.account_not_found_exception_of_yojson tree path)
      | _, "AWSOrganizationsNotInUseException" ->
          `AWSOrganizationsNotInUseException
            (Json_deserializers.aws_organizations_not_in_use_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ConstraintViolationException" ->
          `ConstraintViolationException
            (Json_deserializers.constraint_violation_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _, "UnsupportedAPIEndpointException" ->
          `UnsupportedAPIEndpointException
            (Json_deserializers.unsupported_api_endpoint_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : close_account_request) -> [])
      ~input_serializer:(fun (request : close_account_request) ->
        Json_serializers.close_account_request_to_yojson request)
      ~shape_name:"AWSOrganizationsV20161128.CloseAccount" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : close_account_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : close_account_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateAccount = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.organizations#AccessDeniedException"
    | `AWSOrganizationsNotInUseException _ ->
        "com.amazonaws.organizations#AWSOrganizationsNotInUseException"
    | `ConcurrentModificationException _ ->
        "com.amazonaws.organizations#ConcurrentModificationException"
    | `ConstraintViolationException _ -> "com.amazonaws.organizations#ConstraintViolationException"
    | `FinalizingOrganizationException _ ->
        "com.amazonaws.organizations#FinalizingOrganizationException"
    | `InvalidInputException _ -> "com.amazonaws.organizations#InvalidInputException"
    | `ServiceException _ -> "com.amazonaws.organizations#ServiceException"
    | `TooManyRequestsException _ -> "com.amazonaws.organizations#TooManyRequestsException"
    | `UnsupportedAPIEndpointException _ ->
        "com.amazonaws.organizations#UnsupportedAPIEndpointException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AWSOrganizationsNotInUseException" ->
          `AWSOrganizationsNotInUseException
            (Json_deserializers.aws_organizations_not_in_use_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "ConstraintViolationException" ->
          `ConstraintViolationException
            (Json_deserializers.constraint_violation_exception_of_yojson tree path)
      | _, "FinalizingOrganizationException" ->
          `FinalizingOrganizationException
            (Json_deserializers.finalizing_organization_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _, "UnsupportedAPIEndpointException" ->
          `UnsupportedAPIEndpointException
            (Json_deserializers.unsupported_api_endpoint_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_account_request) -> [])
      ~input_serializer:(fun (request : create_account_request) ->
        Json_serializers.create_account_request_to_yojson request)
      ~shape_name:"AWSOrganizationsV20161128.CreateAccount" ~service
      ~output_deserializer:Json_deserializers.create_account_response_of_yojson ~error_deserializer

  let request context (request : create_account_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_account_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateGovCloudAccount = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.organizations#AccessDeniedException"
    | `AWSOrganizationsNotInUseException _ ->
        "com.amazonaws.organizations#AWSOrganizationsNotInUseException"
    | `ConcurrentModificationException _ ->
        "com.amazonaws.organizations#ConcurrentModificationException"
    | `ConstraintViolationException _ -> "com.amazonaws.organizations#ConstraintViolationException"
    | `FinalizingOrganizationException _ ->
        "com.amazonaws.organizations#FinalizingOrganizationException"
    | `InvalidInputException _ -> "com.amazonaws.organizations#InvalidInputException"
    | `ServiceException _ -> "com.amazonaws.organizations#ServiceException"
    | `TooManyRequestsException _ -> "com.amazonaws.organizations#TooManyRequestsException"
    | `UnsupportedAPIEndpointException _ ->
        "com.amazonaws.organizations#UnsupportedAPIEndpointException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AWSOrganizationsNotInUseException" ->
          `AWSOrganizationsNotInUseException
            (Json_deserializers.aws_organizations_not_in_use_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "ConstraintViolationException" ->
          `ConstraintViolationException
            (Json_deserializers.constraint_violation_exception_of_yojson tree path)
      | _, "FinalizingOrganizationException" ->
          `FinalizingOrganizationException
            (Json_deserializers.finalizing_organization_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _, "UnsupportedAPIEndpointException" ->
          `UnsupportedAPIEndpointException
            (Json_deserializers.unsupported_api_endpoint_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_gov_cloud_account_request) -> [])
      ~input_serializer:(fun (request : create_gov_cloud_account_request) ->
        Json_serializers.create_gov_cloud_account_request_to_yojson request)
      ~shape_name:"AWSOrganizationsV20161128.CreateGovCloudAccount" ~service
      ~output_deserializer:Json_deserializers.create_gov_cloud_account_response_of_yojson
      ~error_deserializer

  let request context (request : create_gov_cloud_account_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_gov_cloud_account_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateOrganization = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.organizations#AccessDeniedException"
    | `AccessDeniedForDependencyException _ ->
        "com.amazonaws.organizations#AccessDeniedForDependencyException"
    | `AlreadyInOrganizationException _ ->
        "com.amazonaws.organizations#AlreadyInOrganizationException"
    | `ConcurrentModificationException _ ->
        "com.amazonaws.organizations#ConcurrentModificationException"
    | `ConstraintViolationException _ -> "com.amazonaws.organizations#ConstraintViolationException"
    | `InvalidInputException _ -> "com.amazonaws.organizations#InvalidInputException"
    | `ServiceException _ -> "com.amazonaws.organizations#ServiceException"
    | `TooManyRequestsException _ -> "com.amazonaws.organizations#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccessDeniedForDependencyException" ->
          `AccessDeniedForDependencyException
            (Json_deserializers.access_denied_for_dependency_exception_of_yojson tree path)
      | _, "AlreadyInOrganizationException" ->
          `AlreadyInOrganizationException
            (Json_deserializers.already_in_organization_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "ConstraintViolationException" ->
          `ConstraintViolationException
            (Json_deserializers.constraint_violation_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_organization_request) -> [])
      ~input_serializer:(fun (request : create_organization_request) ->
        Json_serializers.create_organization_request_to_yojson request)
      ~shape_name:"AWSOrganizationsV20161128.CreateOrganization" ~service
      ~output_deserializer:Json_deserializers.create_organization_response_of_yojson
      ~error_deserializer

  let request context (request : create_organization_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_organization_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateOrganizationalUnit = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.organizations#AccessDeniedException"
    | `AWSOrganizationsNotInUseException _ ->
        "com.amazonaws.organizations#AWSOrganizationsNotInUseException"
    | `ConcurrentModificationException _ ->
        "com.amazonaws.organizations#ConcurrentModificationException"
    | `ConstraintViolationException _ -> "com.amazonaws.organizations#ConstraintViolationException"
    | `DuplicateOrganizationalUnitException _ ->
        "com.amazonaws.organizations#DuplicateOrganizationalUnitException"
    | `InvalidInputException _ -> "com.amazonaws.organizations#InvalidInputException"
    | `ParentNotFoundException _ -> "com.amazonaws.organizations#ParentNotFoundException"
    | `ServiceException _ -> "com.amazonaws.organizations#ServiceException"
    | `TooManyRequestsException _ -> "com.amazonaws.organizations#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AWSOrganizationsNotInUseException" ->
          `AWSOrganizationsNotInUseException
            (Json_deserializers.aws_organizations_not_in_use_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "ConstraintViolationException" ->
          `ConstraintViolationException
            (Json_deserializers.constraint_violation_exception_of_yojson tree path)
      | _, "DuplicateOrganizationalUnitException" ->
          `DuplicateOrganizationalUnitException
            (Json_deserializers.duplicate_organizational_unit_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ParentNotFoundException" ->
          `ParentNotFoundException
            (Json_deserializers.parent_not_found_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_organizational_unit_request) -> [])
      ~input_serializer:(fun (request : create_organizational_unit_request) ->
        Json_serializers.create_organizational_unit_request_to_yojson request)
      ~shape_name:"AWSOrganizationsV20161128.CreateOrganizationalUnit" ~service
      ~output_deserializer:Json_deserializers.create_organizational_unit_response_of_yojson
      ~error_deserializer

  let request context (request : create_organizational_unit_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_organizational_unit_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreatePolicy = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.organizations#AccessDeniedException"
    | `AWSOrganizationsNotInUseException _ ->
        "com.amazonaws.organizations#AWSOrganizationsNotInUseException"
    | `ConcurrentModificationException _ ->
        "com.amazonaws.organizations#ConcurrentModificationException"
    | `ConstraintViolationException _ -> "com.amazonaws.organizations#ConstraintViolationException"
    | `DuplicatePolicyException _ -> "com.amazonaws.organizations#DuplicatePolicyException"
    | `InvalidInputException _ -> "com.amazonaws.organizations#InvalidInputException"
    | `MalformedPolicyDocumentException _ ->
        "com.amazonaws.organizations#MalformedPolicyDocumentException"
    | `PolicyTypeNotAvailableForOrganizationException _ ->
        "com.amazonaws.organizations#PolicyTypeNotAvailableForOrganizationException"
    | `ServiceException _ -> "com.amazonaws.organizations#ServiceException"
    | `TooManyRequestsException _ -> "com.amazonaws.organizations#TooManyRequestsException"
    | `UnsupportedAPIEndpointException _ ->
        "com.amazonaws.organizations#UnsupportedAPIEndpointException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AWSOrganizationsNotInUseException" ->
          `AWSOrganizationsNotInUseException
            (Json_deserializers.aws_organizations_not_in_use_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "ConstraintViolationException" ->
          `ConstraintViolationException
            (Json_deserializers.constraint_violation_exception_of_yojson tree path)
      | _, "DuplicatePolicyException" ->
          `DuplicatePolicyException
            (Json_deserializers.duplicate_policy_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "MalformedPolicyDocumentException" ->
          `MalformedPolicyDocumentException
            (Json_deserializers.malformed_policy_document_exception_of_yojson tree path)
      | _, "PolicyTypeNotAvailableForOrganizationException" ->
          `PolicyTypeNotAvailableForOrganizationException
            (Json_deserializers.policy_type_not_available_for_organization_exception_of_yojson tree
               path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _, "UnsupportedAPIEndpointException" ->
          `UnsupportedAPIEndpointException
            (Json_deserializers.unsupported_api_endpoint_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_policy_request) -> [])
      ~input_serializer:(fun (request : create_policy_request) ->
        Json_serializers.create_policy_request_to_yojson request)
      ~shape_name:"AWSOrganizationsV20161128.CreatePolicy" ~service
      ~output_deserializer:Json_deserializers.create_policy_response_of_yojson ~error_deserializer

  let request context (request : create_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeclineHandshake = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.organizations#AccessDeniedException"
    | `ConcurrentModificationException _ ->
        "com.amazonaws.organizations#ConcurrentModificationException"
    | `HandshakeAlreadyInStateException _ ->
        "com.amazonaws.organizations#HandshakeAlreadyInStateException"
    | `HandshakeNotFoundException _ -> "com.amazonaws.organizations#HandshakeNotFoundException"
    | `InvalidHandshakeTransitionException _ ->
        "com.amazonaws.organizations#InvalidHandshakeTransitionException"
    | `InvalidInputException _ -> "com.amazonaws.organizations#InvalidInputException"
    | `ServiceException _ -> "com.amazonaws.organizations#ServiceException"
    | `TooManyRequestsException _ -> "com.amazonaws.organizations#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "HandshakeAlreadyInStateException" ->
          `HandshakeAlreadyInStateException
            (Json_deserializers.handshake_already_in_state_exception_of_yojson tree path)
      | _, "HandshakeNotFoundException" ->
          `HandshakeNotFoundException
            (Json_deserializers.handshake_not_found_exception_of_yojson tree path)
      | _, "InvalidHandshakeTransitionException" ->
          `InvalidHandshakeTransitionException
            (Json_deserializers.invalid_handshake_transition_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : decline_handshake_request) -> [])
      ~input_serializer:(fun (request : decline_handshake_request) ->
        Json_serializers.decline_handshake_request_to_yojson request)
      ~shape_name:"AWSOrganizationsV20161128.DeclineHandshake" ~service
      ~output_deserializer:Json_deserializers.decline_handshake_response_of_yojson
      ~error_deserializer

  let request context (request : decline_handshake_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : decline_handshake_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteOrganization = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.organizations#AccessDeniedException"
    | `AWSOrganizationsNotInUseException _ ->
        "com.amazonaws.organizations#AWSOrganizationsNotInUseException"
    | `ConcurrentModificationException _ ->
        "com.amazonaws.organizations#ConcurrentModificationException"
    | `ConstraintViolationException _ -> "com.amazonaws.organizations#ConstraintViolationException"
    | `InvalidInputException _ -> "com.amazonaws.organizations#InvalidInputException"
    | `OrganizationNotEmptyException _ ->
        "com.amazonaws.organizations#OrganizationNotEmptyException"
    | `ServiceException _ -> "com.amazonaws.organizations#ServiceException"
    | `TooManyRequestsException _ -> "com.amazonaws.organizations#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AWSOrganizationsNotInUseException" ->
          `AWSOrganizationsNotInUseException
            (Json_deserializers.aws_organizations_not_in_use_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "ConstraintViolationException" ->
          `ConstraintViolationException
            (Json_deserializers.constraint_violation_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OrganizationNotEmptyException" ->
          `OrganizationNotEmptyException
            (Json_deserializers.organization_not_empty_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : Smaws_Lib.Smithy_api.Types.unit_) -> [])
      ~input_serializer:(fun (request : Smaws_Lib.Smithy_api.Types.unit_) ->
        Smaws_Lib.Smithy_api.Json_serializers.unit__to_yojson request)
      ~shape_name:"AWSOrganizationsV20161128.DeleteOrganization" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteOrganizationalUnit = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.organizations#AccessDeniedException"
    | `AWSOrganizationsNotInUseException _ ->
        "com.amazonaws.organizations#AWSOrganizationsNotInUseException"
    | `ConcurrentModificationException _ ->
        "com.amazonaws.organizations#ConcurrentModificationException"
    | `InvalidInputException _ -> "com.amazonaws.organizations#InvalidInputException"
    | `OrganizationalUnitNotEmptyException _ ->
        "com.amazonaws.organizations#OrganizationalUnitNotEmptyException"
    | `OrganizationalUnitNotFoundException _ ->
        "com.amazonaws.organizations#OrganizationalUnitNotFoundException"
    | `ServiceException _ -> "com.amazonaws.organizations#ServiceException"
    | `TooManyRequestsException _ -> "com.amazonaws.organizations#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AWSOrganizationsNotInUseException" ->
          `AWSOrganizationsNotInUseException
            (Json_deserializers.aws_organizations_not_in_use_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OrganizationalUnitNotEmptyException" ->
          `OrganizationalUnitNotEmptyException
            (Json_deserializers.organizational_unit_not_empty_exception_of_yojson tree path)
      | _, "OrganizationalUnitNotFoundException" ->
          `OrganizationalUnitNotFoundException
            (Json_deserializers.organizational_unit_not_found_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_organizational_unit_request) -> [])
      ~input_serializer:(fun (request : delete_organizational_unit_request) ->
        Json_serializers.delete_organizational_unit_request_to_yojson request)
      ~shape_name:"AWSOrganizationsV20161128.DeleteOrganizationalUnit" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_organizational_unit_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_organizational_unit_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeletePolicy = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.organizations#AccessDeniedException"
    | `AWSOrganizationsNotInUseException _ ->
        "com.amazonaws.organizations#AWSOrganizationsNotInUseException"
    | `ConcurrentModificationException _ ->
        "com.amazonaws.organizations#ConcurrentModificationException"
    | `InvalidInputException _ -> "com.amazonaws.organizations#InvalidInputException"
    | `PolicyInUseException _ -> "com.amazonaws.organizations#PolicyInUseException"
    | `PolicyNotFoundException _ -> "com.amazonaws.organizations#PolicyNotFoundException"
    | `ServiceException _ -> "com.amazonaws.organizations#ServiceException"
    | `TooManyRequestsException _ -> "com.amazonaws.organizations#TooManyRequestsException"
    | `UnsupportedAPIEndpointException _ ->
        "com.amazonaws.organizations#UnsupportedAPIEndpointException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AWSOrganizationsNotInUseException" ->
          `AWSOrganizationsNotInUseException
            (Json_deserializers.aws_organizations_not_in_use_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "PolicyInUseException" ->
          `PolicyInUseException (Json_deserializers.policy_in_use_exception_of_yojson tree path)
      | _, "PolicyNotFoundException" ->
          `PolicyNotFoundException
            (Json_deserializers.policy_not_found_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _, "UnsupportedAPIEndpointException" ->
          `UnsupportedAPIEndpointException
            (Json_deserializers.unsupported_api_endpoint_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_policy_request) -> [])
      ~input_serializer:(fun (request : delete_policy_request) ->
        Json_serializers.delete_policy_request_to_yojson request)
      ~shape_name:"AWSOrganizationsV20161128.DeletePolicy" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteResourcePolicy = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.organizations#AccessDeniedException"
    | `AWSOrganizationsNotInUseException _ ->
        "com.amazonaws.organizations#AWSOrganizationsNotInUseException"
    | `ConcurrentModificationException _ ->
        "com.amazonaws.organizations#ConcurrentModificationException"
    | `ConstraintViolationException _ -> "com.amazonaws.organizations#ConstraintViolationException"
    | `ResourcePolicyNotFoundException _ ->
        "com.amazonaws.organizations#ResourcePolicyNotFoundException"
    | `ServiceException _ -> "com.amazonaws.organizations#ServiceException"
    | `TooManyRequestsException _ -> "com.amazonaws.organizations#TooManyRequestsException"
    | `UnsupportedAPIEndpointException _ ->
        "com.amazonaws.organizations#UnsupportedAPIEndpointException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AWSOrganizationsNotInUseException" ->
          `AWSOrganizationsNotInUseException
            (Json_deserializers.aws_organizations_not_in_use_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "ConstraintViolationException" ->
          `ConstraintViolationException
            (Json_deserializers.constraint_violation_exception_of_yojson tree path)
      | _, "ResourcePolicyNotFoundException" ->
          `ResourcePolicyNotFoundException
            (Json_deserializers.resource_policy_not_found_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _, "UnsupportedAPIEndpointException" ->
          `UnsupportedAPIEndpointException
            (Json_deserializers.unsupported_api_endpoint_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : Smaws_Lib.Smithy_api.Types.unit_) -> [])
      ~input_serializer:(fun (request : Smaws_Lib.Smithy_api.Types.unit_) ->
        Smaws_Lib.Smithy_api.Json_serializers.unit__to_yojson request)
      ~shape_name:"AWSOrganizationsV20161128.DeleteResourcePolicy" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.call context operation request
end

module DeregisterDelegatedAdministrator = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.organizations#AccessDeniedException"
    | `AccountNotFoundException _ -> "com.amazonaws.organizations#AccountNotFoundException"
    | `AccountNotRegisteredException _ ->
        "com.amazonaws.organizations#AccountNotRegisteredException"
    | `AWSOrganizationsNotInUseException _ ->
        "com.amazonaws.organizations#AWSOrganizationsNotInUseException"
    | `ConcurrentModificationException _ ->
        "com.amazonaws.organizations#ConcurrentModificationException"
    | `ConstraintViolationException _ -> "com.amazonaws.organizations#ConstraintViolationException"
    | `InvalidInputException _ -> "com.amazonaws.organizations#InvalidInputException"
    | `ServiceException _ -> "com.amazonaws.organizations#ServiceException"
    | `TooManyRequestsException _ -> "com.amazonaws.organizations#TooManyRequestsException"
    | `UnsupportedAPIEndpointException _ ->
        "com.amazonaws.organizations#UnsupportedAPIEndpointException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountNotFoundException" ->
          `AccountNotFoundException
            (Json_deserializers.account_not_found_exception_of_yojson tree path)
      | _, "AccountNotRegisteredException" ->
          `AccountNotRegisteredException
            (Json_deserializers.account_not_registered_exception_of_yojson tree path)
      | _, "AWSOrganizationsNotInUseException" ->
          `AWSOrganizationsNotInUseException
            (Json_deserializers.aws_organizations_not_in_use_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "ConstraintViolationException" ->
          `ConstraintViolationException
            (Json_deserializers.constraint_violation_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _, "UnsupportedAPIEndpointException" ->
          `UnsupportedAPIEndpointException
            (Json_deserializers.unsupported_api_endpoint_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : deregister_delegated_administrator_request) -> [])
      ~input_serializer:(fun (request : deregister_delegated_administrator_request) ->
        Json_serializers.deregister_delegated_administrator_request_to_yojson request)
      ~shape_name:"AWSOrganizationsV20161128.DeregisterDelegatedAdministrator" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : deregister_delegated_administrator_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : deregister_delegated_administrator_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeAccount = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.organizations#AccessDeniedException"
    | `AccountNotFoundException _ -> "com.amazonaws.organizations#AccountNotFoundException"
    | `AWSOrganizationsNotInUseException _ ->
        "com.amazonaws.organizations#AWSOrganizationsNotInUseException"
    | `InvalidInputException _ -> "com.amazonaws.organizations#InvalidInputException"
    | `ServiceException _ -> "com.amazonaws.organizations#ServiceException"
    | `TooManyRequestsException _ -> "com.amazonaws.organizations#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountNotFoundException" ->
          `AccountNotFoundException
            (Json_deserializers.account_not_found_exception_of_yojson tree path)
      | _, "AWSOrganizationsNotInUseException" ->
          `AWSOrganizationsNotInUseException
            (Json_deserializers.aws_organizations_not_in_use_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_account_request) -> [])
      ~input_serializer:(fun (request : describe_account_request) ->
        Json_serializers.describe_account_request_to_yojson request)
      ~shape_name:"AWSOrganizationsV20161128.DescribeAccount" ~service
      ~output_deserializer:Json_deserializers.describe_account_response_of_yojson
      ~error_deserializer

  let request context (request : describe_account_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_account_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeCreateAccountStatus = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.organizations#AccessDeniedException"
    | `AWSOrganizationsNotInUseException _ ->
        "com.amazonaws.organizations#AWSOrganizationsNotInUseException"
    | `CreateAccountStatusNotFoundException _ ->
        "com.amazonaws.organizations#CreateAccountStatusNotFoundException"
    | `InvalidInputException _ -> "com.amazonaws.organizations#InvalidInputException"
    | `ServiceException _ -> "com.amazonaws.organizations#ServiceException"
    | `TooManyRequestsException _ -> "com.amazonaws.organizations#TooManyRequestsException"
    | `UnsupportedAPIEndpointException _ ->
        "com.amazonaws.organizations#UnsupportedAPIEndpointException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AWSOrganizationsNotInUseException" ->
          `AWSOrganizationsNotInUseException
            (Json_deserializers.aws_organizations_not_in_use_exception_of_yojson tree path)
      | _, "CreateAccountStatusNotFoundException" ->
          `CreateAccountStatusNotFoundException
            (Json_deserializers.create_account_status_not_found_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _, "UnsupportedAPIEndpointException" ->
          `UnsupportedAPIEndpointException
            (Json_deserializers.unsupported_api_endpoint_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_create_account_status_request) -> [])
      ~input_serializer:(fun (request : describe_create_account_status_request) ->
        Json_serializers.describe_create_account_status_request_to_yojson request)
      ~shape_name:"AWSOrganizationsV20161128.DescribeCreateAccountStatus" ~service
      ~output_deserializer:Json_deserializers.describe_create_account_status_response_of_yojson
      ~error_deserializer

  let request context (request : describe_create_account_status_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_create_account_status_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeEffectivePolicy = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.organizations#AccessDeniedException"
    | `AWSOrganizationsNotInUseException _ ->
        "com.amazonaws.organizations#AWSOrganizationsNotInUseException"
    | `ConstraintViolationException _ -> "com.amazonaws.organizations#ConstraintViolationException"
    | `EffectivePolicyNotFoundException _ ->
        "com.amazonaws.organizations#EffectivePolicyNotFoundException"
    | `InvalidInputException _ -> "com.amazonaws.organizations#InvalidInputException"
    | `ServiceException _ -> "com.amazonaws.organizations#ServiceException"
    | `TargetNotFoundException _ -> "com.amazonaws.organizations#TargetNotFoundException"
    | `TooManyRequestsException _ -> "com.amazonaws.organizations#TooManyRequestsException"
    | `UnsupportedAPIEndpointException _ ->
        "com.amazonaws.organizations#UnsupportedAPIEndpointException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AWSOrganizationsNotInUseException" ->
          `AWSOrganizationsNotInUseException
            (Json_deserializers.aws_organizations_not_in_use_exception_of_yojson tree path)
      | _, "ConstraintViolationException" ->
          `ConstraintViolationException
            (Json_deserializers.constraint_violation_exception_of_yojson tree path)
      | _, "EffectivePolicyNotFoundException" ->
          `EffectivePolicyNotFoundException
            (Json_deserializers.effective_policy_not_found_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "TargetNotFoundException" ->
          `TargetNotFoundException
            (Json_deserializers.target_not_found_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _, "UnsupportedAPIEndpointException" ->
          `UnsupportedAPIEndpointException
            (Json_deserializers.unsupported_api_endpoint_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_effective_policy_request) -> [])
      ~input_serializer:(fun (request : describe_effective_policy_request) ->
        Json_serializers.describe_effective_policy_request_to_yojson request)
      ~shape_name:"AWSOrganizationsV20161128.DescribeEffectivePolicy" ~service
      ~output_deserializer:Json_deserializers.describe_effective_policy_response_of_yojson
      ~error_deserializer

  let request context (request : describe_effective_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_effective_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeHandshake = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.organizations#AccessDeniedException"
    | `ConcurrentModificationException _ ->
        "com.amazonaws.organizations#ConcurrentModificationException"
    | `HandshakeNotFoundException _ -> "com.amazonaws.organizations#HandshakeNotFoundException"
    | `InvalidInputException _ -> "com.amazonaws.organizations#InvalidInputException"
    | `ServiceException _ -> "com.amazonaws.organizations#ServiceException"
    | `TooManyRequestsException _ -> "com.amazonaws.organizations#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "HandshakeNotFoundException" ->
          `HandshakeNotFoundException
            (Json_deserializers.handshake_not_found_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_handshake_request) -> [])
      ~input_serializer:(fun (request : describe_handshake_request) ->
        Json_serializers.describe_handshake_request_to_yojson request)
      ~shape_name:"AWSOrganizationsV20161128.DescribeHandshake" ~service
      ~output_deserializer:Json_deserializers.describe_handshake_response_of_yojson
      ~error_deserializer

  let request context (request : describe_handshake_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_handshake_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeOrganization = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.organizations#AccessDeniedException"
    | `AWSOrganizationsNotInUseException _ ->
        "com.amazonaws.organizations#AWSOrganizationsNotInUseException"
    | `ConcurrentModificationException _ ->
        "com.amazonaws.organizations#ConcurrentModificationException"
    | `ServiceException _ -> "com.amazonaws.organizations#ServiceException"
    | `TooManyRequestsException _ -> "com.amazonaws.organizations#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AWSOrganizationsNotInUseException" ->
          `AWSOrganizationsNotInUseException
            (Json_deserializers.aws_organizations_not_in_use_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : Smaws_Lib.Smithy_api.Types.unit_) -> [])
      ~input_serializer:(fun (request : Smaws_Lib.Smithy_api.Types.unit_) ->
        Smaws_Lib.Smithy_api.Json_serializers.unit__to_yojson request)
      ~shape_name:"AWSOrganizationsV20161128.DescribeOrganization" ~service
      ~output_deserializer:Json_deserializers.describe_organization_response_of_yojson
      ~error_deserializer

  let request context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeOrganizationalUnit = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.organizations#AccessDeniedException"
    | `AWSOrganizationsNotInUseException _ ->
        "com.amazonaws.organizations#AWSOrganizationsNotInUseException"
    | `InvalidInputException _ -> "com.amazonaws.organizations#InvalidInputException"
    | `OrganizationalUnitNotFoundException _ ->
        "com.amazonaws.organizations#OrganizationalUnitNotFoundException"
    | `ServiceException _ -> "com.amazonaws.organizations#ServiceException"
    | `TooManyRequestsException _ -> "com.amazonaws.organizations#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AWSOrganizationsNotInUseException" ->
          `AWSOrganizationsNotInUseException
            (Json_deserializers.aws_organizations_not_in_use_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OrganizationalUnitNotFoundException" ->
          `OrganizationalUnitNotFoundException
            (Json_deserializers.organizational_unit_not_found_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_organizational_unit_request) -> [])
      ~input_serializer:(fun (request : describe_organizational_unit_request) ->
        Json_serializers.describe_organizational_unit_request_to_yojson request)
      ~shape_name:"AWSOrganizationsV20161128.DescribeOrganizationalUnit" ~service
      ~output_deserializer:Json_deserializers.describe_organizational_unit_response_of_yojson
      ~error_deserializer

  let request context (request : describe_organizational_unit_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_organizational_unit_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribePolicy = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.organizations#AccessDeniedException"
    | `AWSOrganizationsNotInUseException _ ->
        "com.amazonaws.organizations#AWSOrganizationsNotInUseException"
    | `InvalidInputException _ -> "com.amazonaws.organizations#InvalidInputException"
    | `PolicyNotFoundException _ -> "com.amazonaws.organizations#PolicyNotFoundException"
    | `ServiceException _ -> "com.amazonaws.organizations#ServiceException"
    | `TooManyRequestsException _ -> "com.amazonaws.organizations#TooManyRequestsException"
    | `UnsupportedAPIEndpointException _ ->
        "com.amazonaws.organizations#UnsupportedAPIEndpointException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AWSOrganizationsNotInUseException" ->
          `AWSOrganizationsNotInUseException
            (Json_deserializers.aws_organizations_not_in_use_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "PolicyNotFoundException" ->
          `PolicyNotFoundException
            (Json_deserializers.policy_not_found_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _, "UnsupportedAPIEndpointException" ->
          `UnsupportedAPIEndpointException
            (Json_deserializers.unsupported_api_endpoint_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_policy_request) -> [])
      ~input_serializer:(fun (request : describe_policy_request) ->
        Json_serializers.describe_policy_request_to_yojson request)
      ~shape_name:"AWSOrganizationsV20161128.DescribePolicy" ~service
      ~output_deserializer:Json_deserializers.describe_policy_response_of_yojson ~error_deserializer

  let request context (request : describe_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeResourcePolicy = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.organizations#AccessDeniedException"
    | `AWSOrganizationsNotInUseException _ ->
        "com.amazonaws.organizations#AWSOrganizationsNotInUseException"
    | `ConstraintViolationException _ -> "com.amazonaws.organizations#ConstraintViolationException"
    | `ResourcePolicyNotFoundException _ ->
        "com.amazonaws.organizations#ResourcePolicyNotFoundException"
    | `ServiceException _ -> "com.amazonaws.organizations#ServiceException"
    | `TooManyRequestsException _ -> "com.amazonaws.organizations#TooManyRequestsException"
    | `UnsupportedAPIEndpointException _ ->
        "com.amazonaws.organizations#UnsupportedAPIEndpointException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AWSOrganizationsNotInUseException" ->
          `AWSOrganizationsNotInUseException
            (Json_deserializers.aws_organizations_not_in_use_exception_of_yojson tree path)
      | _, "ConstraintViolationException" ->
          `ConstraintViolationException
            (Json_deserializers.constraint_violation_exception_of_yojson tree path)
      | _, "ResourcePolicyNotFoundException" ->
          `ResourcePolicyNotFoundException
            (Json_deserializers.resource_policy_not_found_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _, "UnsupportedAPIEndpointException" ->
          `UnsupportedAPIEndpointException
            (Json_deserializers.unsupported_api_endpoint_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : Smaws_Lib.Smithy_api.Types.unit_) -> [])
      ~input_serializer:(fun (request : Smaws_Lib.Smithy_api.Types.unit_) ->
        Smaws_Lib.Smithy_api.Json_serializers.unit__to_yojson request)
      ~shape_name:"AWSOrganizationsV20161128.DescribeResourcePolicy" ~service
      ~output_deserializer:Json_deserializers.describe_resource_policy_response_of_yojson
      ~error_deserializer

  let request context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeResponsibilityTransfer = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.organizations#AccessDeniedException"
    | `AWSOrganizationsNotInUseException _ ->
        "com.amazonaws.organizations#AWSOrganizationsNotInUseException"
    | `InvalidInputException _ -> "com.amazonaws.organizations#InvalidInputException"
    | `ResponsibilityTransferNotFoundException _ ->
        "com.amazonaws.organizations#ResponsibilityTransferNotFoundException"
    | `ServiceException _ -> "com.amazonaws.organizations#ServiceException"
    | `TooManyRequestsException _ -> "com.amazonaws.organizations#TooManyRequestsException"
    | `UnsupportedAPIEndpointException _ ->
        "com.amazonaws.organizations#UnsupportedAPIEndpointException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AWSOrganizationsNotInUseException" ->
          `AWSOrganizationsNotInUseException
            (Json_deserializers.aws_organizations_not_in_use_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResponsibilityTransferNotFoundException" ->
          `ResponsibilityTransferNotFoundException
            (Json_deserializers.responsibility_transfer_not_found_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _, "UnsupportedAPIEndpointException" ->
          `UnsupportedAPIEndpointException
            (Json_deserializers.unsupported_api_endpoint_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_responsibility_transfer_request) -> [])
      ~input_serializer:(fun (request : describe_responsibility_transfer_request) ->
        Json_serializers.describe_responsibility_transfer_request_to_yojson request)
      ~shape_name:"AWSOrganizationsV20161128.DescribeResponsibilityTransfer" ~service
      ~output_deserializer:Json_deserializers.describe_responsibility_transfer_response_of_yojson
      ~error_deserializer

  let request context (request : describe_responsibility_transfer_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_responsibility_transfer_request) =
    Smaws_Lib.Direct.call context operation request
end

module DetachPolicy = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.organizations#AccessDeniedException"
    | `AWSOrganizationsNotInUseException _ ->
        "com.amazonaws.organizations#AWSOrganizationsNotInUseException"
    | `ConcurrentModificationException _ ->
        "com.amazonaws.organizations#ConcurrentModificationException"
    | `ConstraintViolationException _ -> "com.amazonaws.organizations#ConstraintViolationException"
    | `InvalidInputException _ -> "com.amazonaws.organizations#InvalidInputException"
    | `PolicyChangesInProgressException _ ->
        "com.amazonaws.organizations#PolicyChangesInProgressException"
    | `PolicyNotAttachedException _ -> "com.amazonaws.organizations#PolicyNotAttachedException"
    | `PolicyNotFoundException _ -> "com.amazonaws.organizations#PolicyNotFoundException"
    | `ServiceException _ -> "com.amazonaws.organizations#ServiceException"
    | `TargetNotFoundException _ -> "com.amazonaws.organizations#TargetNotFoundException"
    | `TooManyRequestsException _ -> "com.amazonaws.organizations#TooManyRequestsException"
    | `UnsupportedAPIEndpointException _ ->
        "com.amazonaws.organizations#UnsupportedAPIEndpointException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AWSOrganizationsNotInUseException" ->
          `AWSOrganizationsNotInUseException
            (Json_deserializers.aws_organizations_not_in_use_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "ConstraintViolationException" ->
          `ConstraintViolationException
            (Json_deserializers.constraint_violation_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "PolicyChangesInProgressException" ->
          `PolicyChangesInProgressException
            (Json_deserializers.policy_changes_in_progress_exception_of_yojson tree path)
      | _, "PolicyNotAttachedException" ->
          `PolicyNotAttachedException
            (Json_deserializers.policy_not_attached_exception_of_yojson tree path)
      | _, "PolicyNotFoundException" ->
          `PolicyNotFoundException
            (Json_deserializers.policy_not_found_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "TargetNotFoundException" ->
          `TargetNotFoundException
            (Json_deserializers.target_not_found_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _, "UnsupportedAPIEndpointException" ->
          `UnsupportedAPIEndpointException
            (Json_deserializers.unsupported_api_endpoint_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : detach_policy_request) -> [])
      ~input_serializer:(fun (request : detach_policy_request) ->
        Json_serializers.detach_policy_request_to_yojson request)
      ~shape_name:"AWSOrganizationsV20161128.DetachPolicy" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : detach_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : detach_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisableAWSServiceAccess = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.organizations#AccessDeniedException"
    | `AWSOrganizationsNotInUseException _ ->
        "com.amazonaws.organizations#AWSOrganizationsNotInUseException"
    | `ConcurrentModificationException _ ->
        "com.amazonaws.organizations#ConcurrentModificationException"
    | `ConstraintViolationException _ -> "com.amazonaws.organizations#ConstraintViolationException"
    | `InvalidInputException _ -> "com.amazonaws.organizations#InvalidInputException"
    | `ServiceException _ -> "com.amazonaws.organizations#ServiceException"
    | `TooManyRequestsException _ -> "com.amazonaws.organizations#TooManyRequestsException"
    | `UnsupportedAPIEndpointException _ ->
        "com.amazonaws.organizations#UnsupportedAPIEndpointException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AWSOrganizationsNotInUseException" ->
          `AWSOrganizationsNotInUseException
            (Json_deserializers.aws_organizations_not_in_use_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "ConstraintViolationException" ->
          `ConstraintViolationException
            (Json_deserializers.constraint_violation_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _, "UnsupportedAPIEndpointException" ->
          `UnsupportedAPIEndpointException
            (Json_deserializers.unsupported_api_endpoint_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : disable_aws_service_access_request) -> [])
      ~input_serializer:(fun (request : disable_aws_service_access_request) ->
        Json_serializers.disable_aws_service_access_request_to_yojson request)
      ~shape_name:"AWSOrganizationsV20161128.DisableAWSServiceAccess" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : disable_aws_service_access_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disable_aws_service_access_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisablePolicyType = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.organizations#AccessDeniedException"
    | `AWSOrganizationsNotInUseException _ ->
        "com.amazonaws.organizations#AWSOrganizationsNotInUseException"
    | `ConcurrentModificationException _ ->
        "com.amazonaws.organizations#ConcurrentModificationException"
    | `ConstraintViolationException _ -> "com.amazonaws.organizations#ConstraintViolationException"
    | `InvalidInputException _ -> "com.amazonaws.organizations#InvalidInputException"
    | `PolicyChangesInProgressException _ ->
        "com.amazonaws.organizations#PolicyChangesInProgressException"
    | `PolicyTypeNotEnabledException _ ->
        "com.amazonaws.organizations#PolicyTypeNotEnabledException"
    | `RootNotFoundException _ -> "com.amazonaws.organizations#RootNotFoundException"
    | `ServiceException _ -> "com.amazonaws.organizations#ServiceException"
    | `TooManyRequestsException _ -> "com.amazonaws.organizations#TooManyRequestsException"
    | `UnsupportedAPIEndpointException _ ->
        "com.amazonaws.organizations#UnsupportedAPIEndpointException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AWSOrganizationsNotInUseException" ->
          `AWSOrganizationsNotInUseException
            (Json_deserializers.aws_organizations_not_in_use_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "ConstraintViolationException" ->
          `ConstraintViolationException
            (Json_deserializers.constraint_violation_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "PolicyChangesInProgressException" ->
          `PolicyChangesInProgressException
            (Json_deserializers.policy_changes_in_progress_exception_of_yojson tree path)
      | _, "PolicyTypeNotEnabledException" ->
          `PolicyTypeNotEnabledException
            (Json_deserializers.policy_type_not_enabled_exception_of_yojson tree path)
      | _, "RootNotFoundException" ->
          `RootNotFoundException (Json_deserializers.root_not_found_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _, "UnsupportedAPIEndpointException" ->
          `UnsupportedAPIEndpointException
            (Json_deserializers.unsupported_api_endpoint_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : disable_policy_type_request) -> [])
      ~input_serializer:(fun (request : disable_policy_type_request) ->
        Json_serializers.disable_policy_type_request_to_yojson request)
      ~shape_name:"AWSOrganizationsV20161128.DisablePolicyType" ~service
      ~output_deserializer:Json_deserializers.disable_policy_type_response_of_yojson
      ~error_deserializer

  let request context (request : disable_policy_type_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disable_policy_type_request) =
    Smaws_Lib.Direct.call context operation request
end

module EnableAWSServiceAccess = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.organizations#AccessDeniedException"
    | `AWSOrganizationsNotInUseException _ ->
        "com.amazonaws.organizations#AWSOrganizationsNotInUseException"
    | `ConcurrentModificationException _ ->
        "com.amazonaws.organizations#ConcurrentModificationException"
    | `ConstraintViolationException _ -> "com.amazonaws.organizations#ConstraintViolationException"
    | `InvalidInputException _ -> "com.amazonaws.organizations#InvalidInputException"
    | `ServiceException _ -> "com.amazonaws.organizations#ServiceException"
    | `TooManyRequestsException _ -> "com.amazonaws.organizations#TooManyRequestsException"
    | `UnsupportedAPIEndpointException _ ->
        "com.amazonaws.organizations#UnsupportedAPIEndpointException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AWSOrganizationsNotInUseException" ->
          `AWSOrganizationsNotInUseException
            (Json_deserializers.aws_organizations_not_in_use_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "ConstraintViolationException" ->
          `ConstraintViolationException
            (Json_deserializers.constraint_violation_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _, "UnsupportedAPIEndpointException" ->
          `UnsupportedAPIEndpointException
            (Json_deserializers.unsupported_api_endpoint_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : enable_aws_service_access_request) -> [])
      ~input_serializer:(fun (request : enable_aws_service_access_request) ->
        Json_serializers.enable_aws_service_access_request_to_yojson request)
      ~shape_name:"AWSOrganizationsV20161128.EnableAWSServiceAccess" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : enable_aws_service_access_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : enable_aws_service_access_request) =
    Smaws_Lib.Direct.call context operation request
end

module EnableAllFeatures = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.organizations#AccessDeniedException"
    | `AWSOrganizationsNotInUseException _ ->
        "com.amazonaws.organizations#AWSOrganizationsNotInUseException"
    | `ConcurrentModificationException _ ->
        "com.amazonaws.organizations#ConcurrentModificationException"
    | `ConstraintViolationException _ -> "com.amazonaws.organizations#ConstraintViolationException"
    | `HandshakeConstraintViolationException _ ->
        "com.amazonaws.organizations#HandshakeConstraintViolationException"
    | `InvalidInputException _ -> "com.amazonaws.organizations#InvalidInputException"
    | `ServiceException _ -> "com.amazonaws.organizations#ServiceException"
    | `TooManyRequestsException _ -> "com.amazonaws.organizations#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AWSOrganizationsNotInUseException" ->
          `AWSOrganizationsNotInUseException
            (Json_deserializers.aws_organizations_not_in_use_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "ConstraintViolationException" ->
          `ConstraintViolationException
            (Json_deserializers.constraint_violation_exception_of_yojson tree path)
      | _, "HandshakeConstraintViolationException" ->
          `HandshakeConstraintViolationException
            (Json_deserializers.handshake_constraint_violation_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : enable_all_features_request) -> [])
      ~input_serializer:(fun (request : enable_all_features_request) ->
        Json_serializers.enable_all_features_request_to_yojson request)
      ~shape_name:"AWSOrganizationsV20161128.EnableAllFeatures" ~service
      ~output_deserializer:Json_deserializers.enable_all_features_response_of_yojson
      ~error_deserializer

  let request context (request : enable_all_features_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : enable_all_features_request) =
    Smaws_Lib.Direct.call context operation request
end

module EnablePolicyType = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.organizations#AccessDeniedException"
    | `AWSOrganizationsNotInUseException _ ->
        "com.amazonaws.organizations#AWSOrganizationsNotInUseException"
    | `ConcurrentModificationException _ ->
        "com.amazonaws.organizations#ConcurrentModificationException"
    | `ConstraintViolationException _ -> "com.amazonaws.organizations#ConstraintViolationException"
    | `InvalidInputException _ -> "com.amazonaws.organizations#InvalidInputException"
    | `PolicyChangesInProgressException _ ->
        "com.amazonaws.organizations#PolicyChangesInProgressException"
    | `PolicyTypeAlreadyEnabledException _ ->
        "com.amazonaws.organizations#PolicyTypeAlreadyEnabledException"
    | `PolicyTypeNotAvailableForOrganizationException _ ->
        "com.amazonaws.organizations#PolicyTypeNotAvailableForOrganizationException"
    | `RootNotFoundException _ -> "com.amazonaws.organizations#RootNotFoundException"
    | `ServiceException _ -> "com.amazonaws.organizations#ServiceException"
    | `TooManyRequestsException _ -> "com.amazonaws.organizations#TooManyRequestsException"
    | `UnsupportedAPIEndpointException _ ->
        "com.amazonaws.organizations#UnsupportedAPIEndpointException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AWSOrganizationsNotInUseException" ->
          `AWSOrganizationsNotInUseException
            (Json_deserializers.aws_organizations_not_in_use_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "ConstraintViolationException" ->
          `ConstraintViolationException
            (Json_deserializers.constraint_violation_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "PolicyChangesInProgressException" ->
          `PolicyChangesInProgressException
            (Json_deserializers.policy_changes_in_progress_exception_of_yojson tree path)
      | _, "PolicyTypeAlreadyEnabledException" ->
          `PolicyTypeAlreadyEnabledException
            (Json_deserializers.policy_type_already_enabled_exception_of_yojson tree path)
      | _, "PolicyTypeNotAvailableForOrganizationException" ->
          `PolicyTypeNotAvailableForOrganizationException
            (Json_deserializers.policy_type_not_available_for_organization_exception_of_yojson tree
               path)
      | _, "RootNotFoundException" ->
          `RootNotFoundException (Json_deserializers.root_not_found_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _, "UnsupportedAPIEndpointException" ->
          `UnsupportedAPIEndpointException
            (Json_deserializers.unsupported_api_endpoint_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : enable_policy_type_request) -> [])
      ~input_serializer:(fun (request : enable_policy_type_request) ->
        Json_serializers.enable_policy_type_request_to_yojson request)
      ~shape_name:"AWSOrganizationsV20161128.EnablePolicyType" ~service
      ~output_deserializer:Json_deserializers.enable_policy_type_response_of_yojson
      ~error_deserializer

  let request context (request : enable_policy_type_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : enable_policy_type_request) =
    Smaws_Lib.Direct.call context operation request
end

module InviteAccountToOrganization = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.organizations#AccessDeniedException"
    | `AccountOwnerNotVerifiedException _ ->
        "com.amazonaws.organizations#AccountOwnerNotVerifiedException"
    | `AWSOrganizationsNotInUseException _ ->
        "com.amazonaws.organizations#AWSOrganizationsNotInUseException"
    | `ConcurrentModificationException _ ->
        "com.amazonaws.organizations#ConcurrentModificationException"
    | `ConstraintViolationException _ -> "com.amazonaws.organizations#ConstraintViolationException"
    | `DuplicateHandshakeException _ -> "com.amazonaws.organizations#DuplicateHandshakeException"
    | `FinalizingOrganizationException _ ->
        "com.amazonaws.organizations#FinalizingOrganizationException"
    | `HandshakeConstraintViolationException _ ->
        "com.amazonaws.organizations#HandshakeConstraintViolationException"
    | `InvalidInputException _ -> "com.amazonaws.organizations#InvalidInputException"
    | `ServiceException _ -> "com.amazonaws.organizations#ServiceException"
    | `TooManyRequestsException _ -> "com.amazonaws.organizations#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountOwnerNotVerifiedException" ->
          `AccountOwnerNotVerifiedException
            (Json_deserializers.account_owner_not_verified_exception_of_yojson tree path)
      | _, "AWSOrganizationsNotInUseException" ->
          `AWSOrganizationsNotInUseException
            (Json_deserializers.aws_organizations_not_in_use_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "ConstraintViolationException" ->
          `ConstraintViolationException
            (Json_deserializers.constraint_violation_exception_of_yojson tree path)
      | _, "DuplicateHandshakeException" ->
          `DuplicateHandshakeException
            (Json_deserializers.duplicate_handshake_exception_of_yojson tree path)
      | _, "FinalizingOrganizationException" ->
          `FinalizingOrganizationException
            (Json_deserializers.finalizing_organization_exception_of_yojson tree path)
      | _, "HandshakeConstraintViolationException" ->
          `HandshakeConstraintViolationException
            (Json_deserializers.handshake_constraint_violation_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : invite_account_to_organization_request) -> [])
      ~input_serializer:(fun (request : invite_account_to_organization_request) ->
        Json_serializers.invite_account_to_organization_request_to_yojson request)
      ~shape_name:"AWSOrganizationsV20161128.InviteAccountToOrganization" ~service
      ~output_deserializer:Json_deserializers.invite_account_to_organization_response_of_yojson
      ~error_deserializer

  let request context (request : invite_account_to_organization_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : invite_account_to_organization_request) =
    Smaws_Lib.Direct.call context operation request
end

module InviteOrganizationToTransferResponsibility = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.organizations#AccessDeniedException"
    | `AWSOrganizationsNotInUseException _ ->
        "com.amazonaws.organizations#AWSOrganizationsNotInUseException"
    | `ConcurrentModificationException _ ->
        "com.amazonaws.organizations#ConcurrentModificationException"
    | `ConstraintViolationException _ -> "com.amazonaws.organizations#ConstraintViolationException"
    | `DuplicateHandshakeException _ -> "com.amazonaws.organizations#DuplicateHandshakeException"
    | `HandshakeConstraintViolationException _ ->
        "com.amazonaws.organizations#HandshakeConstraintViolationException"
    | `InvalidInputException _ -> "com.amazonaws.organizations#InvalidInputException"
    | `ServiceException _ -> "com.amazonaws.organizations#ServiceException"
    | `TooManyRequestsException _ -> "com.amazonaws.organizations#TooManyRequestsException"
    | `UnsupportedAPIEndpointException _ ->
        "com.amazonaws.organizations#UnsupportedAPIEndpointException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AWSOrganizationsNotInUseException" ->
          `AWSOrganizationsNotInUseException
            (Json_deserializers.aws_organizations_not_in_use_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "ConstraintViolationException" ->
          `ConstraintViolationException
            (Json_deserializers.constraint_violation_exception_of_yojson tree path)
      | _, "DuplicateHandshakeException" ->
          `DuplicateHandshakeException
            (Json_deserializers.duplicate_handshake_exception_of_yojson tree path)
      | _, "HandshakeConstraintViolationException" ->
          `HandshakeConstraintViolationException
            (Json_deserializers.handshake_constraint_violation_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _, "UnsupportedAPIEndpointException" ->
          `UnsupportedAPIEndpointException
            (Json_deserializers.unsupported_api_endpoint_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : invite_organization_to_transfer_responsibility_request) -> [])
      ~input_serializer:(fun (request : invite_organization_to_transfer_responsibility_request) ->
        Json_serializers.invite_organization_to_transfer_responsibility_request_to_yojson request)
      ~shape_name:"AWSOrganizationsV20161128.InviteOrganizationToTransferResponsibility" ~service
      ~output_deserializer:
        Json_deserializers.invite_organization_to_transfer_responsibility_response_of_yojson
      ~error_deserializer

  let request context (request : invite_organization_to_transfer_responsibility_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : invite_organization_to_transfer_responsibility_request) =
    Smaws_Lib.Direct.call context operation request
end

module LeaveOrganization = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.organizations#AccessDeniedException"
    | `AccountNotFoundException _ -> "com.amazonaws.organizations#AccountNotFoundException"
    | `AWSOrganizationsNotInUseException _ ->
        "com.amazonaws.organizations#AWSOrganizationsNotInUseException"
    | `ConcurrentModificationException _ ->
        "com.amazonaws.organizations#ConcurrentModificationException"
    | `ConstraintViolationException _ -> "com.amazonaws.organizations#ConstraintViolationException"
    | `InvalidInputException _ -> "com.amazonaws.organizations#InvalidInputException"
    | `MasterCannotLeaveOrganizationException _ ->
        "com.amazonaws.organizations#MasterCannotLeaveOrganizationException"
    | `ServiceException _ -> "com.amazonaws.organizations#ServiceException"
    | `TooManyRequestsException _ -> "com.amazonaws.organizations#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountNotFoundException" ->
          `AccountNotFoundException
            (Json_deserializers.account_not_found_exception_of_yojson tree path)
      | _, "AWSOrganizationsNotInUseException" ->
          `AWSOrganizationsNotInUseException
            (Json_deserializers.aws_organizations_not_in_use_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "ConstraintViolationException" ->
          `ConstraintViolationException
            (Json_deserializers.constraint_violation_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "MasterCannotLeaveOrganizationException" ->
          `MasterCannotLeaveOrganizationException
            (Json_deserializers.master_cannot_leave_organization_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : Smaws_Lib.Smithy_api.Types.unit_) -> [])
      ~input_serializer:(fun (request : Smaws_Lib.Smithy_api.Types.unit_) ->
        Smaws_Lib.Smithy_api.Json_serializers.unit__to_yojson request)
      ~shape_name:"AWSOrganizationsV20161128.LeaveOrganization" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.call context operation request
end

module ListAWSServiceAccessForOrganization = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.organizations#AccessDeniedException"
    | `AWSOrganizationsNotInUseException _ ->
        "com.amazonaws.organizations#AWSOrganizationsNotInUseException"
    | `ConstraintViolationException _ -> "com.amazonaws.organizations#ConstraintViolationException"
    | `InvalidInputException _ -> "com.amazonaws.organizations#InvalidInputException"
    | `ServiceException _ -> "com.amazonaws.organizations#ServiceException"
    | `TooManyRequestsException _ -> "com.amazonaws.organizations#TooManyRequestsException"
    | `UnsupportedAPIEndpointException _ ->
        "com.amazonaws.organizations#UnsupportedAPIEndpointException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AWSOrganizationsNotInUseException" ->
          `AWSOrganizationsNotInUseException
            (Json_deserializers.aws_organizations_not_in_use_exception_of_yojson tree path)
      | _, "ConstraintViolationException" ->
          `ConstraintViolationException
            (Json_deserializers.constraint_violation_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _, "UnsupportedAPIEndpointException" ->
          `UnsupportedAPIEndpointException
            (Json_deserializers.unsupported_api_endpoint_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_aws_service_access_for_organization_request) -> [])
      ~input_serializer:(fun (request : list_aws_service_access_for_organization_request) ->
        Json_serializers.list_aws_service_access_for_organization_request_to_yojson request)
      ~shape_name:"AWSOrganizationsV20161128.ListAWSServiceAccessForOrganization" ~service
      ~output_deserializer:
        Json_deserializers.list_aws_service_access_for_organization_response_of_yojson
      ~error_deserializer

  let request context (request : list_aws_service_access_for_organization_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_aws_service_access_for_organization_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_aws_service_access_for_organization_request)
          (output : list_aws_service_access_for_organization_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_aws_service_access_for_organization_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListAccounts = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.organizations#AccessDeniedException"
    | `AWSOrganizationsNotInUseException _ ->
        "com.amazonaws.organizations#AWSOrganizationsNotInUseException"
    | `InvalidInputException _ -> "com.amazonaws.organizations#InvalidInputException"
    | `ServiceException _ -> "com.amazonaws.organizations#ServiceException"
    | `TooManyRequestsException _ -> "com.amazonaws.organizations#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AWSOrganizationsNotInUseException" ->
          `AWSOrganizationsNotInUseException
            (Json_deserializers.aws_organizations_not_in_use_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_accounts_request) -> [])
      ~input_serializer:(fun (request : list_accounts_request) ->
        Json_serializers.list_accounts_request_to_yojson request)
      ~shape_name:"AWSOrganizationsV20161128.ListAccounts" ~service
      ~output_deserializer:Json_deserializers.list_accounts_response_of_yojson ~error_deserializer

  let request context (request : list_accounts_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_accounts_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_accounts_request) (output : list_accounts_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_accounts_request) = Smaws_Lib.Direct.pages context paginator input
end

module ListAccountsForParent = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.organizations#AccessDeniedException"
    | `AWSOrganizationsNotInUseException _ ->
        "com.amazonaws.organizations#AWSOrganizationsNotInUseException"
    | `InvalidInputException _ -> "com.amazonaws.organizations#InvalidInputException"
    | `ParentNotFoundException _ -> "com.amazonaws.organizations#ParentNotFoundException"
    | `ServiceException _ -> "com.amazonaws.organizations#ServiceException"
    | `TooManyRequestsException _ -> "com.amazonaws.organizations#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AWSOrganizationsNotInUseException" ->
          `AWSOrganizationsNotInUseException
            (Json_deserializers.aws_organizations_not_in_use_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ParentNotFoundException" ->
          `ParentNotFoundException
            (Json_deserializers.parent_not_found_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_accounts_for_parent_request) -> [])
      ~input_serializer:(fun (request : list_accounts_for_parent_request) ->
        Json_serializers.list_accounts_for_parent_request_to_yojson request)
      ~shape_name:"AWSOrganizationsV20161128.ListAccountsForParent" ~service
      ~output_deserializer:Json_deserializers.list_accounts_for_parent_response_of_yojson
      ~error_deserializer

  let request context (request : list_accounts_for_parent_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_accounts_for_parent_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_accounts_for_parent_request)
          (output : list_accounts_for_parent_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_accounts_for_parent_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListAccountsWithInvalidEffectivePolicy = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.organizations#AccessDeniedException"
    | `AWSOrganizationsNotInUseException _ ->
        "com.amazonaws.organizations#AWSOrganizationsNotInUseException"
    | `ConstraintViolationException _ -> "com.amazonaws.organizations#ConstraintViolationException"
    | `EffectivePolicyNotFoundException _ ->
        "com.amazonaws.organizations#EffectivePolicyNotFoundException"
    | `InvalidInputException _ -> "com.amazonaws.organizations#InvalidInputException"
    | `ServiceException _ -> "com.amazonaws.organizations#ServiceException"
    | `TooManyRequestsException _ -> "com.amazonaws.organizations#TooManyRequestsException"
    | `UnsupportedAPIEndpointException _ ->
        "com.amazonaws.organizations#UnsupportedAPIEndpointException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AWSOrganizationsNotInUseException" ->
          `AWSOrganizationsNotInUseException
            (Json_deserializers.aws_organizations_not_in_use_exception_of_yojson tree path)
      | _, "ConstraintViolationException" ->
          `ConstraintViolationException
            (Json_deserializers.constraint_violation_exception_of_yojson tree path)
      | _, "EffectivePolicyNotFoundException" ->
          `EffectivePolicyNotFoundException
            (Json_deserializers.effective_policy_not_found_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _, "UnsupportedAPIEndpointException" ->
          `UnsupportedAPIEndpointException
            (Json_deserializers.unsupported_api_endpoint_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_accounts_with_invalid_effective_policy_request) -> [])
      ~input_serializer:(fun (request : list_accounts_with_invalid_effective_policy_request) ->
        Json_serializers.list_accounts_with_invalid_effective_policy_request_to_yojson request)
      ~shape_name:"AWSOrganizationsV20161128.ListAccountsWithInvalidEffectivePolicy" ~service
      ~output_deserializer:
        Json_deserializers.list_accounts_with_invalid_effective_policy_response_of_yojson
      ~error_deserializer

  let request context (request : list_accounts_with_invalid_effective_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_accounts_with_invalid_effective_policy_request)
      =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_accounts_with_invalid_effective_policy_request)
          (output : list_accounts_with_invalid_effective_policy_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_accounts_with_invalid_effective_policy_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_accounts_with_invalid_effective_policy_response) =
    match output.accounts with Some items -> items | None -> []
end

module ListChildren = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.organizations#AccessDeniedException"
    | `AWSOrganizationsNotInUseException _ ->
        "com.amazonaws.organizations#AWSOrganizationsNotInUseException"
    | `InvalidInputException _ -> "com.amazonaws.organizations#InvalidInputException"
    | `ParentNotFoundException _ -> "com.amazonaws.organizations#ParentNotFoundException"
    | `ServiceException _ -> "com.amazonaws.organizations#ServiceException"
    | `TooManyRequestsException _ -> "com.amazonaws.organizations#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AWSOrganizationsNotInUseException" ->
          `AWSOrganizationsNotInUseException
            (Json_deserializers.aws_organizations_not_in_use_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ParentNotFoundException" ->
          `ParentNotFoundException
            (Json_deserializers.parent_not_found_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_children_request) -> [])
      ~input_serializer:(fun (request : list_children_request) ->
        Json_serializers.list_children_request_to_yojson request)
      ~shape_name:"AWSOrganizationsV20161128.ListChildren" ~service
      ~output_deserializer:Json_deserializers.list_children_response_of_yojson ~error_deserializer

  let request context (request : list_children_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_children_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_children_request) (output : list_children_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_children_request) = Smaws_Lib.Direct.pages context paginator input
end

module ListCreateAccountStatus = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.organizations#AccessDeniedException"
    | `AWSOrganizationsNotInUseException _ ->
        "com.amazonaws.organizations#AWSOrganizationsNotInUseException"
    | `InvalidInputException _ -> "com.amazonaws.organizations#InvalidInputException"
    | `ServiceException _ -> "com.amazonaws.organizations#ServiceException"
    | `TooManyRequestsException _ -> "com.amazonaws.organizations#TooManyRequestsException"
    | `UnsupportedAPIEndpointException _ ->
        "com.amazonaws.organizations#UnsupportedAPIEndpointException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AWSOrganizationsNotInUseException" ->
          `AWSOrganizationsNotInUseException
            (Json_deserializers.aws_organizations_not_in_use_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _, "UnsupportedAPIEndpointException" ->
          `UnsupportedAPIEndpointException
            (Json_deserializers.unsupported_api_endpoint_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_create_account_status_request) -> [])
      ~input_serializer:(fun (request : list_create_account_status_request) ->
        Json_serializers.list_create_account_status_request_to_yojson request)
      ~shape_name:"AWSOrganizationsV20161128.ListCreateAccountStatus" ~service
      ~output_deserializer:Json_deserializers.list_create_account_status_response_of_yojson
      ~error_deserializer

  let request context (request : list_create_account_status_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_create_account_status_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_create_account_status_request)
          (output : list_create_account_status_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_create_account_status_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListDelegatedAdministrators = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.organizations#AccessDeniedException"
    | `AWSOrganizationsNotInUseException _ ->
        "com.amazonaws.organizations#AWSOrganizationsNotInUseException"
    | `ConstraintViolationException _ -> "com.amazonaws.organizations#ConstraintViolationException"
    | `InvalidInputException _ -> "com.amazonaws.organizations#InvalidInputException"
    | `ServiceException _ -> "com.amazonaws.organizations#ServiceException"
    | `TooManyRequestsException _ -> "com.amazonaws.organizations#TooManyRequestsException"
    | `UnsupportedAPIEndpointException _ ->
        "com.amazonaws.organizations#UnsupportedAPIEndpointException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AWSOrganizationsNotInUseException" ->
          `AWSOrganizationsNotInUseException
            (Json_deserializers.aws_organizations_not_in_use_exception_of_yojson tree path)
      | _, "ConstraintViolationException" ->
          `ConstraintViolationException
            (Json_deserializers.constraint_violation_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _, "UnsupportedAPIEndpointException" ->
          `UnsupportedAPIEndpointException
            (Json_deserializers.unsupported_api_endpoint_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_delegated_administrators_request) -> [])
      ~input_serializer:(fun (request : list_delegated_administrators_request) ->
        Json_serializers.list_delegated_administrators_request_to_yojson request)
      ~shape_name:"AWSOrganizationsV20161128.ListDelegatedAdministrators" ~service
      ~output_deserializer:Json_deserializers.list_delegated_administrators_response_of_yojson
      ~error_deserializer

  let request context (request : list_delegated_administrators_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_delegated_administrators_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_delegated_administrators_request)
          (output : list_delegated_administrators_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_delegated_administrators_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_delegated_administrators_response) =
    match output.delegated_administrators with Some items -> items | None -> []
end

module ListDelegatedServicesForAccount = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.organizations#AccessDeniedException"
    | `AccountNotFoundException _ -> "com.amazonaws.organizations#AccountNotFoundException"
    | `AccountNotRegisteredException _ ->
        "com.amazonaws.organizations#AccountNotRegisteredException"
    | `AWSOrganizationsNotInUseException _ ->
        "com.amazonaws.organizations#AWSOrganizationsNotInUseException"
    | `ConstraintViolationException _ -> "com.amazonaws.organizations#ConstraintViolationException"
    | `InvalidInputException _ -> "com.amazonaws.organizations#InvalidInputException"
    | `ServiceException _ -> "com.amazonaws.organizations#ServiceException"
    | `TooManyRequestsException _ -> "com.amazonaws.organizations#TooManyRequestsException"
    | `UnsupportedAPIEndpointException _ ->
        "com.amazonaws.organizations#UnsupportedAPIEndpointException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountNotFoundException" ->
          `AccountNotFoundException
            (Json_deserializers.account_not_found_exception_of_yojson tree path)
      | _, "AccountNotRegisteredException" ->
          `AccountNotRegisteredException
            (Json_deserializers.account_not_registered_exception_of_yojson tree path)
      | _, "AWSOrganizationsNotInUseException" ->
          `AWSOrganizationsNotInUseException
            (Json_deserializers.aws_organizations_not_in_use_exception_of_yojson tree path)
      | _, "ConstraintViolationException" ->
          `ConstraintViolationException
            (Json_deserializers.constraint_violation_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _, "UnsupportedAPIEndpointException" ->
          `UnsupportedAPIEndpointException
            (Json_deserializers.unsupported_api_endpoint_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_delegated_services_for_account_request) -> [])
      ~input_serializer:(fun (request : list_delegated_services_for_account_request) ->
        Json_serializers.list_delegated_services_for_account_request_to_yojson request)
      ~shape_name:"AWSOrganizationsV20161128.ListDelegatedServicesForAccount" ~service
      ~output_deserializer:Json_deserializers.list_delegated_services_for_account_response_of_yojson
      ~error_deserializer

  let request context (request : list_delegated_services_for_account_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_delegated_services_for_account_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_delegated_services_for_account_request)
          (output : list_delegated_services_for_account_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_delegated_services_for_account_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_delegated_services_for_account_response) =
    match output.delegated_services with Some items -> items | None -> []
end

module ListEffectivePolicyValidationErrors = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.organizations#AccessDeniedException"
    | `AccountNotFoundException _ -> "com.amazonaws.organizations#AccountNotFoundException"
    | `AWSOrganizationsNotInUseException _ ->
        "com.amazonaws.organizations#AWSOrganizationsNotInUseException"
    | `ConstraintViolationException _ -> "com.amazonaws.organizations#ConstraintViolationException"
    | `EffectivePolicyNotFoundException _ ->
        "com.amazonaws.organizations#EffectivePolicyNotFoundException"
    | `InvalidInputException _ -> "com.amazonaws.organizations#InvalidInputException"
    | `ServiceException _ -> "com.amazonaws.organizations#ServiceException"
    | `TooManyRequestsException _ -> "com.amazonaws.organizations#TooManyRequestsException"
    | `UnsupportedAPIEndpointException _ ->
        "com.amazonaws.organizations#UnsupportedAPIEndpointException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountNotFoundException" ->
          `AccountNotFoundException
            (Json_deserializers.account_not_found_exception_of_yojson tree path)
      | _, "AWSOrganizationsNotInUseException" ->
          `AWSOrganizationsNotInUseException
            (Json_deserializers.aws_organizations_not_in_use_exception_of_yojson tree path)
      | _, "ConstraintViolationException" ->
          `ConstraintViolationException
            (Json_deserializers.constraint_violation_exception_of_yojson tree path)
      | _, "EffectivePolicyNotFoundException" ->
          `EffectivePolicyNotFoundException
            (Json_deserializers.effective_policy_not_found_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _, "UnsupportedAPIEndpointException" ->
          `UnsupportedAPIEndpointException
            (Json_deserializers.unsupported_api_endpoint_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_effective_policy_validation_errors_request) -> [])
      ~input_serializer:(fun (request : list_effective_policy_validation_errors_request) ->
        Json_serializers.list_effective_policy_validation_errors_request_to_yojson request)
      ~shape_name:"AWSOrganizationsV20161128.ListEffectivePolicyValidationErrors" ~service
      ~output_deserializer:
        Json_deserializers.list_effective_policy_validation_errors_response_of_yojson
      ~error_deserializer

  let request context (request : list_effective_policy_validation_errors_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_effective_policy_validation_errors_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_effective_policy_validation_errors_request)
          (output : list_effective_policy_validation_errors_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_effective_policy_validation_errors_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_effective_policy_validation_errors_response) =
    match output.effective_policy_validation_errors with Some items -> items | None -> []
end

module ListHandshakesForAccount = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.organizations#AccessDeniedException"
    | `ConcurrentModificationException _ ->
        "com.amazonaws.organizations#ConcurrentModificationException"
    | `InvalidInputException _ -> "com.amazonaws.organizations#InvalidInputException"
    | `ServiceException _ -> "com.amazonaws.organizations#ServiceException"
    | `TooManyRequestsException _ -> "com.amazonaws.organizations#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_handshakes_for_account_request) -> [])
      ~input_serializer:(fun (request : list_handshakes_for_account_request) ->
        Json_serializers.list_handshakes_for_account_request_to_yojson request)
      ~shape_name:"AWSOrganizationsV20161128.ListHandshakesForAccount" ~service
      ~output_deserializer:Json_deserializers.list_handshakes_for_account_response_of_yojson
      ~error_deserializer

  let request context (request : list_handshakes_for_account_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_handshakes_for_account_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_handshakes_for_account_request)
          (output : list_handshakes_for_account_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_handshakes_for_account_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListHandshakesForOrganization = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.organizations#AccessDeniedException"
    | `AWSOrganizationsNotInUseException _ ->
        "com.amazonaws.organizations#AWSOrganizationsNotInUseException"
    | `ConcurrentModificationException _ ->
        "com.amazonaws.organizations#ConcurrentModificationException"
    | `InvalidInputException _ -> "com.amazonaws.organizations#InvalidInputException"
    | `ServiceException _ -> "com.amazonaws.organizations#ServiceException"
    | `TooManyRequestsException _ -> "com.amazonaws.organizations#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AWSOrganizationsNotInUseException" ->
          `AWSOrganizationsNotInUseException
            (Json_deserializers.aws_organizations_not_in_use_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_handshakes_for_organization_request) -> [])
      ~input_serializer:(fun (request : list_handshakes_for_organization_request) ->
        Json_serializers.list_handshakes_for_organization_request_to_yojson request)
      ~shape_name:"AWSOrganizationsV20161128.ListHandshakesForOrganization" ~service
      ~output_deserializer:Json_deserializers.list_handshakes_for_organization_response_of_yojson
      ~error_deserializer

  let request context (request : list_handshakes_for_organization_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_handshakes_for_organization_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_handshakes_for_organization_request)
          (output : list_handshakes_for_organization_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_handshakes_for_organization_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListInboundResponsibilityTransfers = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.organizations#AccessDeniedException"
    | `AWSOrganizationsNotInUseException _ ->
        "com.amazonaws.organizations#AWSOrganizationsNotInUseException"
    | `ConstraintViolationException _ -> "com.amazonaws.organizations#ConstraintViolationException"
    | `InvalidInputException _ -> "com.amazonaws.organizations#InvalidInputException"
    | `ResponsibilityTransferNotFoundException _ ->
        "com.amazonaws.organizations#ResponsibilityTransferNotFoundException"
    | `ServiceException _ -> "com.amazonaws.organizations#ServiceException"
    | `TooManyRequestsException _ -> "com.amazonaws.organizations#TooManyRequestsException"
    | `UnsupportedAPIEndpointException _ ->
        "com.amazonaws.organizations#UnsupportedAPIEndpointException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AWSOrganizationsNotInUseException" ->
          `AWSOrganizationsNotInUseException
            (Json_deserializers.aws_organizations_not_in_use_exception_of_yojson tree path)
      | _, "ConstraintViolationException" ->
          `ConstraintViolationException
            (Json_deserializers.constraint_violation_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResponsibilityTransferNotFoundException" ->
          `ResponsibilityTransferNotFoundException
            (Json_deserializers.responsibility_transfer_not_found_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _, "UnsupportedAPIEndpointException" ->
          `UnsupportedAPIEndpointException
            (Json_deserializers.unsupported_api_endpoint_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_inbound_responsibility_transfers_request) -> [])
      ~input_serializer:(fun (request : list_inbound_responsibility_transfers_request) ->
        Json_serializers.list_inbound_responsibility_transfers_request_to_yojson request)
      ~shape_name:"AWSOrganizationsV20161128.ListInboundResponsibilityTransfers" ~service
      ~output_deserializer:
        Json_deserializers.list_inbound_responsibility_transfers_response_of_yojson
      ~error_deserializer

  let request context (request : list_inbound_responsibility_transfers_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_inbound_responsibility_transfers_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListOrganizationalUnitsForParent = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.organizations#AccessDeniedException"
    | `AWSOrganizationsNotInUseException _ ->
        "com.amazonaws.organizations#AWSOrganizationsNotInUseException"
    | `InvalidInputException _ -> "com.amazonaws.organizations#InvalidInputException"
    | `ParentNotFoundException _ -> "com.amazonaws.organizations#ParentNotFoundException"
    | `ServiceException _ -> "com.amazonaws.organizations#ServiceException"
    | `TooManyRequestsException _ -> "com.amazonaws.organizations#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AWSOrganizationsNotInUseException" ->
          `AWSOrganizationsNotInUseException
            (Json_deserializers.aws_organizations_not_in_use_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ParentNotFoundException" ->
          `ParentNotFoundException
            (Json_deserializers.parent_not_found_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_organizational_units_for_parent_request) -> [])
      ~input_serializer:(fun (request : list_organizational_units_for_parent_request) ->
        Json_serializers.list_organizational_units_for_parent_request_to_yojson request)
      ~shape_name:"AWSOrganizationsV20161128.ListOrganizationalUnitsForParent" ~service
      ~output_deserializer:
        Json_deserializers.list_organizational_units_for_parent_response_of_yojson
      ~error_deserializer

  let request context (request : list_organizational_units_for_parent_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_organizational_units_for_parent_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_organizational_units_for_parent_request)
          (output : list_organizational_units_for_parent_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_organizational_units_for_parent_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListOutboundResponsibilityTransfers = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.organizations#AccessDeniedException"
    | `AWSOrganizationsNotInUseException _ ->
        "com.amazonaws.organizations#AWSOrganizationsNotInUseException"
    | `ConstraintViolationException _ -> "com.amazonaws.organizations#ConstraintViolationException"
    | `InvalidInputException _ -> "com.amazonaws.organizations#InvalidInputException"
    | `ServiceException _ -> "com.amazonaws.organizations#ServiceException"
    | `TooManyRequestsException _ -> "com.amazonaws.organizations#TooManyRequestsException"
    | `UnsupportedAPIEndpointException _ ->
        "com.amazonaws.organizations#UnsupportedAPIEndpointException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AWSOrganizationsNotInUseException" ->
          `AWSOrganizationsNotInUseException
            (Json_deserializers.aws_organizations_not_in_use_exception_of_yojson tree path)
      | _, "ConstraintViolationException" ->
          `ConstraintViolationException
            (Json_deserializers.constraint_violation_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _, "UnsupportedAPIEndpointException" ->
          `UnsupportedAPIEndpointException
            (Json_deserializers.unsupported_api_endpoint_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_outbound_responsibility_transfers_request) -> [])
      ~input_serializer:(fun (request : list_outbound_responsibility_transfers_request) ->
        Json_serializers.list_outbound_responsibility_transfers_request_to_yojson request)
      ~shape_name:"AWSOrganizationsV20161128.ListOutboundResponsibilityTransfers" ~service
      ~output_deserializer:
        Json_deserializers.list_outbound_responsibility_transfers_response_of_yojson
      ~error_deserializer

  let request context (request : list_outbound_responsibility_transfers_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_outbound_responsibility_transfers_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListParents = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.organizations#AccessDeniedException"
    | `AWSOrganizationsNotInUseException _ ->
        "com.amazonaws.organizations#AWSOrganizationsNotInUseException"
    | `ChildNotFoundException _ -> "com.amazonaws.organizations#ChildNotFoundException"
    | `InvalidInputException _ -> "com.amazonaws.organizations#InvalidInputException"
    | `ServiceException _ -> "com.amazonaws.organizations#ServiceException"
    | `TooManyRequestsException _ -> "com.amazonaws.organizations#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AWSOrganizationsNotInUseException" ->
          `AWSOrganizationsNotInUseException
            (Json_deserializers.aws_organizations_not_in_use_exception_of_yojson tree path)
      | _, "ChildNotFoundException" ->
          `ChildNotFoundException (Json_deserializers.child_not_found_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_parents_request) -> [])
      ~input_serializer:(fun (request : list_parents_request) ->
        Json_serializers.list_parents_request_to_yojson request)
      ~shape_name:"AWSOrganizationsV20161128.ListParents" ~service
      ~output_deserializer:Json_deserializers.list_parents_response_of_yojson ~error_deserializer

  let request context (request : list_parents_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_parents_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_parents_request) (output : list_parents_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_parents_request) = Smaws_Lib.Direct.pages context paginator input
end

module ListPolicies = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.organizations#AccessDeniedException"
    | `AWSOrganizationsNotInUseException _ ->
        "com.amazonaws.organizations#AWSOrganizationsNotInUseException"
    | `InvalidInputException _ -> "com.amazonaws.organizations#InvalidInputException"
    | `ServiceException _ -> "com.amazonaws.organizations#ServiceException"
    | `TooManyRequestsException _ -> "com.amazonaws.organizations#TooManyRequestsException"
    | `UnsupportedAPIEndpointException _ ->
        "com.amazonaws.organizations#UnsupportedAPIEndpointException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AWSOrganizationsNotInUseException" ->
          `AWSOrganizationsNotInUseException
            (Json_deserializers.aws_organizations_not_in_use_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _, "UnsupportedAPIEndpointException" ->
          `UnsupportedAPIEndpointException
            (Json_deserializers.unsupported_api_endpoint_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_policies_request) -> [])
      ~input_serializer:(fun (request : list_policies_request) ->
        Json_serializers.list_policies_request_to_yojson request)
      ~shape_name:"AWSOrganizationsV20161128.ListPolicies" ~service
      ~output_deserializer:Json_deserializers.list_policies_response_of_yojson ~error_deserializer

  let request context (request : list_policies_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_policies_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_policies_request) (output : list_policies_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_policies_request) = Smaws_Lib.Direct.pages context paginator input
end

module ListPoliciesForTarget = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.organizations#AccessDeniedException"
    | `AWSOrganizationsNotInUseException _ ->
        "com.amazonaws.organizations#AWSOrganizationsNotInUseException"
    | `InvalidInputException _ -> "com.amazonaws.organizations#InvalidInputException"
    | `ServiceException _ -> "com.amazonaws.organizations#ServiceException"
    | `TargetNotFoundException _ -> "com.amazonaws.organizations#TargetNotFoundException"
    | `TooManyRequestsException _ -> "com.amazonaws.organizations#TooManyRequestsException"
    | `UnsupportedAPIEndpointException _ ->
        "com.amazonaws.organizations#UnsupportedAPIEndpointException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AWSOrganizationsNotInUseException" ->
          `AWSOrganizationsNotInUseException
            (Json_deserializers.aws_organizations_not_in_use_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "TargetNotFoundException" ->
          `TargetNotFoundException
            (Json_deserializers.target_not_found_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _, "UnsupportedAPIEndpointException" ->
          `UnsupportedAPIEndpointException
            (Json_deserializers.unsupported_api_endpoint_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_policies_for_target_request) -> [])
      ~input_serializer:(fun (request : list_policies_for_target_request) ->
        Json_serializers.list_policies_for_target_request_to_yojson request)
      ~shape_name:"AWSOrganizationsV20161128.ListPoliciesForTarget" ~service
      ~output_deserializer:Json_deserializers.list_policies_for_target_response_of_yojson
      ~error_deserializer

  let request context (request : list_policies_for_target_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_policies_for_target_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_policies_for_target_request)
          (output : list_policies_for_target_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_policies_for_target_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListRoots = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.organizations#AccessDeniedException"
    | `AWSOrganizationsNotInUseException _ ->
        "com.amazonaws.organizations#AWSOrganizationsNotInUseException"
    | `InvalidInputException _ -> "com.amazonaws.organizations#InvalidInputException"
    | `ServiceException _ -> "com.amazonaws.organizations#ServiceException"
    | `TooManyRequestsException _ -> "com.amazonaws.organizations#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AWSOrganizationsNotInUseException" ->
          `AWSOrganizationsNotInUseException
            (Json_deserializers.aws_organizations_not_in_use_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_roots_request) -> [])
      ~input_serializer:(fun (request : list_roots_request) ->
        Json_serializers.list_roots_request_to_yojson request)
      ~shape_name:"AWSOrganizationsV20161128.ListRoots" ~service
      ~output_deserializer:Json_deserializers.list_roots_response_of_yojson ~error_deserializer

  let request context (request : list_roots_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_roots_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_roots_request) (output : list_roots_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_roots_request) = Smaws_Lib.Direct.pages context paginator input
end

module ListTagsForResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.organizations#AccessDeniedException"
    | `AWSOrganizationsNotInUseException _ ->
        "com.amazonaws.organizations#AWSOrganizationsNotInUseException"
    | `InvalidInputException _ -> "com.amazonaws.organizations#InvalidInputException"
    | `ServiceException _ -> "com.amazonaws.organizations#ServiceException"
    | `TargetNotFoundException _ -> "com.amazonaws.organizations#TargetNotFoundException"
    | `TooManyRequestsException _ -> "com.amazonaws.organizations#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AWSOrganizationsNotInUseException" ->
          `AWSOrganizationsNotInUseException
            (Json_deserializers.aws_organizations_not_in_use_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "TargetNotFoundException" ->
          `TargetNotFoundException
            (Json_deserializers.target_not_found_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_tags_for_resource_request) -> [])
      ~input_serializer:(fun (request : list_tags_for_resource_request) ->
        Json_serializers.list_tags_for_resource_request_to_yojson request)
      ~shape_name:"AWSOrganizationsV20161128.ListTagsForResource" ~service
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

module ListTargetsForPolicy = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.organizations#AccessDeniedException"
    | `AWSOrganizationsNotInUseException _ ->
        "com.amazonaws.organizations#AWSOrganizationsNotInUseException"
    | `InvalidInputException _ -> "com.amazonaws.organizations#InvalidInputException"
    | `PolicyNotFoundException _ -> "com.amazonaws.organizations#PolicyNotFoundException"
    | `ServiceException _ -> "com.amazonaws.organizations#ServiceException"
    | `TooManyRequestsException _ -> "com.amazonaws.organizations#TooManyRequestsException"
    | `UnsupportedAPIEndpointException _ ->
        "com.amazonaws.organizations#UnsupportedAPIEndpointException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AWSOrganizationsNotInUseException" ->
          `AWSOrganizationsNotInUseException
            (Json_deserializers.aws_organizations_not_in_use_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "PolicyNotFoundException" ->
          `PolicyNotFoundException
            (Json_deserializers.policy_not_found_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _, "UnsupportedAPIEndpointException" ->
          `UnsupportedAPIEndpointException
            (Json_deserializers.unsupported_api_endpoint_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_targets_for_policy_request) -> [])
      ~input_serializer:(fun (request : list_targets_for_policy_request) ->
        Json_serializers.list_targets_for_policy_request_to_yojson request)
      ~shape_name:"AWSOrganizationsV20161128.ListTargetsForPolicy" ~service
      ~output_deserializer:Json_deserializers.list_targets_for_policy_response_of_yojson
      ~error_deserializer

  let request context (request : list_targets_for_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_targets_for_policy_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_targets_for_policy_request)
          (output : list_targets_for_policy_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_targets_for_policy_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module MoveAccount = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.organizations#AccessDeniedException"
    | `AccountNotFoundException _ -> "com.amazonaws.organizations#AccountNotFoundException"
    | `AWSOrganizationsNotInUseException _ ->
        "com.amazonaws.organizations#AWSOrganizationsNotInUseException"
    | `ConcurrentModificationException _ ->
        "com.amazonaws.organizations#ConcurrentModificationException"
    | `DestinationParentNotFoundException _ ->
        "com.amazonaws.organizations#DestinationParentNotFoundException"
    | `DuplicateAccountException _ -> "com.amazonaws.organizations#DuplicateAccountException"
    | `InvalidInputException _ -> "com.amazonaws.organizations#InvalidInputException"
    | `ServiceException _ -> "com.amazonaws.organizations#ServiceException"
    | `SourceParentNotFoundException _ ->
        "com.amazonaws.organizations#SourceParentNotFoundException"
    | `TooManyRequestsException _ -> "com.amazonaws.organizations#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountNotFoundException" ->
          `AccountNotFoundException
            (Json_deserializers.account_not_found_exception_of_yojson tree path)
      | _, "AWSOrganizationsNotInUseException" ->
          `AWSOrganizationsNotInUseException
            (Json_deserializers.aws_organizations_not_in_use_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "DestinationParentNotFoundException" ->
          `DestinationParentNotFoundException
            (Json_deserializers.destination_parent_not_found_exception_of_yojson tree path)
      | _, "DuplicateAccountException" ->
          `DuplicateAccountException
            (Json_deserializers.duplicate_account_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "SourceParentNotFoundException" ->
          `SourceParentNotFoundException
            (Json_deserializers.source_parent_not_found_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : move_account_request) -> [])
      ~input_serializer:(fun (request : move_account_request) ->
        Json_serializers.move_account_request_to_yojson request)
      ~shape_name:"AWSOrganizationsV20161128.MoveAccount" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : move_account_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : move_account_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutResourcePolicy = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.organizations#AccessDeniedException"
    | `AWSOrganizationsNotInUseException _ ->
        "com.amazonaws.organizations#AWSOrganizationsNotInUseException"
    | `ConcurrentModificationException _ ->
        "com.amazonaws.organizations#ConcurrentModificationException"
    | `ConstraintViolationException _ -> "com.amazonaws.organizations#ConstraintViolationException"
    | `InvalidInputException _ -> "com.amazonaws.organizations#InvalidInputException"
    | `ServiceException _ -> "com.amazonaws.organizations#ServiceException"
    | `TooManyRequestsException _ -> "com.amazonaws.organizations#TooManyRequestsException"
    | `UnsupportedAPIEndpointException _ ->
        "com.amazonaws.organizations#UnsupportedAPIEndpointException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AWSOrganizationsNotInUseException" ->
          `AWSOrganizationsNotInUseException
            (Json_deserializers.aws_organizations_not_in_use_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "ConstraintViolationException" ->
          `ConstraintViolationException
            (Json_deserializers.constraint_violation_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _, "UnsupportedAPIEndpointException" ->
          `UnsupportedAPIEndpointException
            (Json_deserializers.unsupported_api_endpoint_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_resource_policy_request) -> [])
      ~input_serializer:(fun (request : put_resource_policy_request) ->
        Json_serializers.put_resource_policy_request_to_yojson request)
      ~shape_name:"AWSOrganizationsV20161128.PutResourcePolicy" ~service
      ~output_deserializer:Json_deserializers.put_resource_policy_response_of_yojson
      ~error_deserializer

  let request context (request : put_resource_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_resource_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module RegisterDelegatedAdministrator = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.organizations#AccessDeniedException"
    | `AccountAlreadyRegisteredException _ ->
        "com.amazonaws.organizations#AccountAlreadyRegisteredException"
    | `AccountNotFoundException _ -> "com.amazonaws.organizations#AccountNotFoundException"
    | `AWSOrganizationsNotInUseException _ ->
        "com.amazonaws.organizations#AWSOrganizationsNotInUseException"
    | `ConcurrentModificationException _ ->
        "com.amazonaws.organizations#ConcurrentModificationException"
    | `ConstraintViolationException _ -> "com.amazonaws.organizations#ConstraintViolationException"
    | `InvalidInputException _ -> "com.amazonaws.organizations#InvalidInputException"
    | `ServiceException _ -> "com.amazonaws.organizations#ServiceException"
    | `TooManyRequestsException _ -> "com.amazonaws.organizations#TooManyRequestsException"
    | `UnsupportedAPIEndpointException _ ->
        "com.amazonaws.organizations#UnsupportedAPIEndpointException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountAlreadyRegisteredException" ->
          `AccountAlreadyRegisteredException
            (Json_deserializers.account_already_registered_exception_of_yojson tree path)
      | _, "AccountNotFoundException" ->
          `AccountNotFoundException
            (Json_deserializers.account_not_found_exception_of_yojson tree path)
      | _, "AWSOrganizationsNotInUseException" ->
          `AWSOrganizationsNotInUseException
            (Json_deserializers.aws_organizations_not_in_use_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "ConstraintViolationException" ->
          `ConstraintViolationException
            (Json_deserializers.constraint_violation_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _, "UnsupportedAPIEndpointException" ->
          `UnsupportedAPIEndpointException
            (Json_deserializers.unsupported_api_endpoint_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : register_delegated_administrator_request) -> [])
      ~input_serializer:(fun (request : register_delegated_administrator_request) ->
        Json_serializers.register_delegated_administrator_request_to_yojson request)
      ~shape_name:"AWSOrganizationsV20161128.RegisterDelegatedAdministrator" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : register_delegated_administrator_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : register_delegated_administrator_request) =
    Smaws_Lib.Direct.call context operation request
end

module RemoveAccountFromOrganization = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.organizations#AccessDeniedException"
    | `AccountNotFoundException _ -> "com.amazonaws.organizations#AccountNotFoundException"
    | `AWSOrganizationsNotInUseException _ ->
        "com.amazonaws.organizations#AWSOrganizationsNotInUseException"
    | `ConcurrentModificationException _ ->
        "com.amazonaws.organizations#ConcurrentModificationException"
    | `ConstraintViolationException _ -> "com.amazonaws.organizations#ConstraintViolationException"
    | `InvalidInputException _ -> "com.amazonaws.organizations#InvalidInputException"
    | `MasterCannotLeaveOrganizationException _ ->
        "com.amazonaws.organizations#MasterCannotLeaveOrganizationException"
    | `ServiceException _ -> "com.amazonaws.organizations#ServiceException"
    | `TooManyRequestsException _ -> "com.amazonaws.organizations#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountNotFoundException" ->
          `AccountNotFoundException
            (Json_deserializers.account_not_found_exception_of_yojson tree path)
      | _, "AWSOrganizationsNotInUseException" ->
          `AWSOrganizationsNotInUseException
            (Json_deserializers.aws_organizations_not_in_use_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "ConstraintViolationException" ->
          `ConstraintViolationException
            (Json_deserializers.constraint_violation_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "MasterCannotLeaveOrganizationException" ->
          `MasterCannotLeaveOrganizationException
            (Json_deserializers.master_cannot_leave_organization_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : remove_account_from_organization_request) -> [])
      ~input_serializer:(fun (request : remove_account_from_organization_request) ->
        Json_serializers.remove_account_from_organization_request_to_yojson request)
      ~shape_name:"AWSOrganizationsV20161128.RemoveAccountFromOrganization" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : remove_account_from_organization_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : remove_account_from_organization_request) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.organizations#AccessDeniedException"
    | `AWSOrganizationsNotInUseException _ ->
        "com.amazonaws.organizations#AWSOrganizationsNotInUseException"
    | `ConcurrentModificationException _ ->
        "com.amazonaws.organizations#ConcurrentModificationException"
    | `ConstraintViolationException _ -> "com.amazonaws.organizations#ConstraintViolationException"
    | `InvalidInputException _ -> "com.amazonaws.organizations#InvalidInputException"
    | `ServiceException _ -> "com.amazonaws.organizations#ServiceException"
    | `TargetNotFoundException _ -> "com.amazonaws.organizations#TargetNotFoundException"
    | `TooManyRequestsException _ -> "com.amazonaws.organizations#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AWSOrganizationsNotInUseException" ->
          `AWSOrganizationsNotInUseException
            (Json_deserializers.aws_organizations_not_in_use_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "ConstraintViolationException" ->
          `ConstraintViolationException
            (Json_deserializers.constraint_violation_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "TargetNotFoundException" ->
          `TargetNotFoundException
            (Json_deserializers.target_not_found_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : tag_resource_request) -> [])
      ~input_serializer:(fun (request : tag_resource_request) ->
        Json_serializers.tag_resource_request_to_yojson request)
      ~shape_name:"AWSOrganizationsV20161128.TagResource" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module TerminateResponsibilityTransfer = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.organizations#AccessDeniedException"
    | `AWSOrganizationsNotInUseException _ ->
        "com.amazonaws.organizations#AWSOrganizationsNotInUseException"
    | `ConcurrentModificationException _ ->
        "com.amazonaws.organizations#ConcurrentModificationException"
    | `ConstraintViolationException _ -> "com.amazonaws.organizations#ConstraintViolationException"
    | `InvalidInputException _ -> "com.amazonaws.organizations#InvalidInputException"
    | `InvalidResponsibilityTransferTransitionException _ ->
        "com.amazonaws.organizations#InvalidResponsibilityTransferTransitionException"
    | `ResponsibilityTransferAlreadyInStatusException _ ->
        "com.amazonaws.organizations#ResponsibilityTransferAlreadyInStatusException"
    | `ResponsibilityTransferNotFoundException _ ->
        "com.amazonaws.organizations#ResponsibilityTransferNotFoundException"
    | `ServiceException _ -> "com.amazonaws.organizations#ServiceException"
    | `TooManyRequestsException _ -> "com.amazonaws.organizations#TooManyRequestsException"
    | `UnsupportedAPIEndpointException _ ->
        "com.amazonaws.organizations#UnsupportedAPIEndpointException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AWSOrganizationsNotInUseException" ->
          `AWSOrganizationsNotInUseException
            (Json_deserializers.aws_organizations_not_in_use_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "ConstraintViolationException" ->
          `ConstraintViolationException
            (Json_deserializers.constraint_violation_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "InvalidResponsibilityTransferTransitionException" ->
          `InvalidResponsibilityTransferTransitionException
            (Json_deserializers.invalid_responsibility_transfer_transition_exception_of_yojson tree
               path)
      | _, "ResponsibilityTransferAlreadyInStatusException" ->
          `ResponsibilityTransferAlreadyInStatusException
            (Json_deserializers.responsibility_transfer_already_in_status_exception_of_yojson tree
               path)
      | _, "ResponsibilityTransferNotFoundException" ->
          `ResponsibilityTransferNotFoundException
            (Json_deserializers.responsibility_transfer_not_found_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _, "UnsupportedAPIEndpointException" ->
          `UnsupportedAPIEndpointException
            (Json_deserializers.unsupported_api_endpoint_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : terminate_responsibility_transfer_request) -> [])
      ~input_serializer:(fun (request : terminate_responsibility_transfer_request) ->
        Json_serializers.terminate_responsibility_transfer_request_to_yojson request)
      ~shape_name:"AWSOrganizationsV20161128.TerminateResponsibilityTransfer" ~service
      ~output_deserializer:Json_deserializers.terminate_responsibility_transfer_response_of_yojson
      ~error_deserializer

  let request context (request : terminate_responsibility_transfer_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : terminate_responsibility_transfer_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.organizations#AccessDeniedException"
    | `AWSOrganizationsNotInUseException _ ->
        "com.amazonaws.organizations#AWSOrganizationsNotInUseException"
    | `ConcurrentModificationException _ ->
        "com.amazonaws.organizations#ConcurrentModificationException"
    | `ConstraintViolationException _ -> "com.amazonaws.organizations#ConstraintViolationException"
    | `InvalidInputException _ -> "com.amazonaws.organizations#InvalidInputException"
    | `ServiceException _ -> "com.amazonaws.organizations#ServiceException"
    | `TargetNotFoundException _ -> "com.amazonaws.organizations#TargetNotFoundException"
    | `TooManyRequestsException _ -> "com.amazonaws.organizations#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AWSOrganizationsNotInUseException" ->
          `AWSOrganizationsNotInUseException
            (Json_deserializers.aws_organizations_not_in_use_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "ConstraintViolationException" ->
          `ConstraintViolationException
            (Json_deserializers.constraint_violation_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "TargetNotFoundException" ->
          `TargetNotFoundException
            (Json_deserializers.target_not_found_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : untag_resource_request) -> [])
      ~input_serializer:(fun (request : untag_resource_request) ->
        Json_serializers.untag_resource_request_to_yojson request)
      ~shape_name:"AWSOrganizationsV20161128.UntagResource" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateOrganizationalUnit = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.organizations#AccessDeniedException"
    | `AWSOrganizationsNotInUseException _ ->
        "com.amazonaws.organizations#AWSOrganizationsNotInUseException"
    | `ConcurrentModificationException _ ->
        "com.amazonaws.organizations#ConcurrentModificationException"
    | `DuplicateOrganizationalUnitException _ ->
        "com.amazonaws.organizations#DuplicateOrganizationalUnitException"
    | `InvalidInputException _ -> "com.amazonaws.organizations#InvalidInputException"
    | `OrganizationalUnitNotFoundException _ ->
        "com.amazonaws.organizations#OrganizationalUnitNotFoundException"
    | `ServiceException _ -> "com.amazonaws.organizations#ServiceException"
    | `TooManyRequestsException _ -> "com.amazonaws.organizations#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AWSOrganizationsNotInUseException" ->
          `AWSOrganizationsNotInUseException
            (Json_deserializers.aws_organizations_not_in_use_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "DuplicateOrganizationalUnitException" ->
          `DuplicateOrganizationalUnitException
            (Json_deserializers.duplicate_organizational_unit_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OrganizationalUnitNotFoundException" ->
          `OrganizationalUnitNotFoundException
            (Json_deserializers.organizational_unit_not_found_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_organizational_unit_request) -> [])
      ~input_serializer:(fun (request : update_organizational_unit_request) ->
        Json_serializers.update_organizational_unit_request_to_yojson request)
      ~shape_name:"AWSOrganizationsV20161128.UpdateOrganizationalUnit" ~service
      ~output_deserializer:Json_deserializers.update_organizational_unit_response_of_yojson
      ~error_deserializer

  let request context (request : update_organizational_unit_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_organizational_unit_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdatePolicy = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.organizations#AccessDeniedException"
    | `AWSOrganizationsNotInUseException _ ->
        "com.amazonaws.organizations#AWSOrganizationsNotInUseException"
    | `ConcurrentModificationException _ ->
        "com.amazonaws.organizations#ConcurrentModificationException"
    | `ConstraintViolationException _ -> "com.amazonaws.organizations#ConstraintViolationException"
    | `DuplicatePolicyException _ -> "com.amazonaws.organizations#DuplicatePolicyException"
    | `InvalidInputException _ -> "com.amazonaws.organizations#InvalidInputException"
    | `MalformedPolicyDocumentException _ ->
        "com.amazonaws.organizations#MalformedPolicyDocumentException"
    | `PolicyChangesInProgressException _ ->
        "com.amazonaws.organizations#PolicyChangesInProgressException"
    | `PolicyNotFoundException _ -> "com.amazonaws.organizations#PolicyNotFoundException"
    | `ServiceException _ -> "com.amazonaws.organizations#ServiceException"
    | `TooManyRequestsException _ -> "com.amazonaws.organizations#TooManyRequestsException"
    | `UnsupportedAPIEndpointException _ ->
        "com.amazonaws.organizations#UnsupportedAPIEndpointException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AWSOrganizationsNotInUseException" ->
          `AWSOrganizationsNotInUseException
            (Json_deserializers.aws_organizations_not_in_use_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "ConstraintViolationException" ->
          `ConstraintViolationException
            (Json_deserializers.constraint_violation_exception_of_yojson tree path)
      | _, "DuplicatePolicyException" ->
          `DuplicatePolicyException
            (Json_deserializers.duplicate_policy_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "MalformedPolicyDocumentException" ->
          `MalformedPolicyDocumentException
            (Json_deserializers.malformed_policy_document_exception_of_yojson tree path)
      | _, "PolicyChangesInProgressException" ->
          `PolicyChangesInProgressException
            (Json_deserializers.policy_changes_in_progress_exception_of_yojson tree path)
      | _, "PolicyNotFoundException" ->
          `PolicyNotFoundException
            (Json_deserializers.policy_not_found_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _, "UnsupportedAPIEndpointException" ->
          `UnsupportedAPIEndpointException
            (Json_deserializers.unsupported_api_endpoint_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_policy_request) -> [])
      ~input_serializer:(fun (request : update_policy_request) ->
        Json_serializers.update_policy_request_to_yojson request)
      ~shape_name:"AWSOrganizationsV20161128.UpdatePolicy" ~service
      ~output_deserializer:Json_deserializers.update_policy_response_of_yojson ~error_deserializer

  let request context (request : update_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateResponsibilityTransfer = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.organizations#AccessDeniedException"
    | `AWSOrganizationsNotInUseException _ ->
        "com.amazonaws.organizations#AWSOrganizationsNotInUseException"
    | `ConstraintViolationException _ -> "com.amazonaws.organizations#ConstraintViolationException"
    | `InvalidInputException _ -> "com.amazonaws.organizations#InvalidInputException"
    | `ResponsibilityTransferNotFoundException _ ->
        "com.amazonaws.organizations#ResponsibilityTransferNotFoundException"
    | `ServiceException _ -> "com.amazonaws.organizations#ServiceException"
    | `TooManyRequestsException _ -> "com.amazonaws.organizations#TooManyRequestsException"
    | `UnsupportedAPIEndpointException _ ->
        "com.amazonaws.organizations#UnsupportedAPIEndpointException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AWSOrganizationsNotInUseException" ->
          `AWSOrganizationsNotInUseException
            (Json_deserializers.aws_organizations_not_in_use_exception_of_yojson tree path)
      | _, "ConstraintViolationException" ->
          `ConstraintViolationException
            (Json_deserializers.constraint_violation_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResponsibilityTransferNotFoundException" ->
          `ResponsibilityTransferNotFoundException
            (Json_deserializers.responsibility_transfer_not_found_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _, "UnsupportedAPIEndpointException" ->
          `UnsupportedAPIEndpointException
            (Json_deserializers.unsupported_api_endpoint_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_responsibility_transfer_request) -> [])
      ~input_serializer:(fun (request : update_responsibility_transfer_request) ->
        Json_serializers.update_responsibility_transfer_request_to_yojson request)
      ~shape_name:"AWSOrganizationsV20161128.UpdateResponsibilityTransfer" ~service
      ~output_deserializer:Json_deserializers.update_responsibility_transfer_response_of_yojson
      ~error_deserializer

  let request context (request : update_responsibility_transfer_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_responsibility_transfer_request) =
    Smaws_Lib.Direct.call context operation request
end
