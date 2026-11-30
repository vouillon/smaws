open Types
open Service_metadata

module Errors = struct
  type t =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception
    | `ResourceNotFoundException of resource_not_found_exception ]

  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ssoadmin#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.ssoadmin#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.ssoadmin#InternalServerException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.ssoadmin#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.ssoadmin#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.ssoadmin#ValidationException"
    | `ResourceNotFoundException _ -> "com.amazonaws.ssoadmin#ResourceNotFoundException"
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
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)
end

module AddRegion = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : add_region_request) -> [])
      ~input_serializer:(fun (request : add_region_request) ->
        Json_serializers.add_region_request_to_yojson request)
      ~shape_name:"SWBExternalService.AddRegion" ~service
      ~output_deserializer:Json_deserializers.add_region_response_of_yojson ~error_deserializer

  let request context (request : add_region_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : add_region_request) =
    Smaws_Lib.Direct.call context operation request
end

module AttachCustomerManagedPolicyReferenceToPermissionSet = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun
          (_ : attach_customer_managed_policy_reference_to_permission_set_request) -> [])
      ~input_serializer:(fun
          (request : attach_customer_managed_policy_reference_to_permission_set_request) ->
        Json_serializers
        .attach_customer_managed_policy_reference_to_permission_set_request_to_yojson request)
      ~shape_name:"SWBExternalService.AttachCustomerManagedPolicyReferenceToPermissionSet" ~service
      ~output_deserializer:
        Json_deserializers
        .attach_customer_managed_policy_reference_to_permission_set_response_of_yojson
      ~error_deserializer

  let request context (request : attach_customer_managed_policy_reference_to_permission_set_request)
      =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : attach_customer_managed_policy_reference_to_permission_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module AttachManagedPolicyToPermissionSet = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : attach_managed_policy_to_permission_set_request) -> [])
      ~input_serializer:(fun (request : attach_managed_policy_to_permission_set_request) ->
        Json_serializers.attach_managed_policy_to_permission_set_request_to_yojson request)
      ~shape_name:"SWBExternalService.AttachManagedPolicyToPermissionSet" ~service
      ~output_deserializer:
        Json_deserializers.attach_managed_policy_to_permission_set_response_of_yojson
      ~error_deserializer

  let request context (request : attach_managed_policy_to_permission_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : attach_managed_policy_to_permission_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateAccountAssignment = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_account_assignment_request) -> [])
      ~input_serializer:(fun (request : create_account_assignment_request) ->
        Json_serializers.create_account_assignment_request_to_yojson request)
      ~shape_name:"SWBExternalService.CreateAccountAssignment" ~service
      ~output_deserializer:Json_deserializers.create_account_assignment_response_of_yojson
      ~error_deserializer

  let request context (request : create_account_assignment_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_account_assignment_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateApplication = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_application_request) -> [])
      ~input_serializer:(fun (request : create_application_request) ->
        Json_serializers.create_application_request_to_yojson request)
      ~shape_name:"SWBExternalService.CreateApplication" ~service
      ~output_deserializer:Json_deserializers.create_application_response_of_yojson
      ~error_deserializer

  let request context (request : create_application_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_application_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateApplicationAssignment = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_application_assignment_request) -> [])
      ~input_serializer:(fun (request : create_application_assignment_request) ->
        Json_serializers.create_application_assignment_request_to_yojson request)
      ~shape_name:"SWBExternalService.CreateApplicationAssignment" ~service
      ~output_deserializer:Json_deserializers.create_application_assignment_response_of_yojson
      ~error_deserializer

  let request context (request : create_application_assignment_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_application_assignment_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateInstance = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_instance_request) -> [])
      ~input_serializer:(fun (request : create_instance_request) ->
        Json_serializers.create_instance_request_to_yojson request)
      ~shape_name:"SWBExternalService.CreateInstance" ~service
      ~output_deserializer:Json_deserializers.create_instance_response_of_yojson ~error_deserializer

  let request context (request : create_instance_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_instance_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateInstanceAccessControlAttributeConfiguration = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_instance_access_control_attribute_configuration_request) ->
        [])
      ~input_serializer:(fun
          (request : create_instance_access_control_attribute_configuration_request) ->
        Json_serializers.create_instance_access_control_attribute_configuration_request_to_yojson
          request)
      ~shape_name:"SWBExternalService.CreateInstanceAccessControlAttributeConfiguration" ~service
      ~output_deserializer:
        Json_deserializers.create_instance_access_control_attribute_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : create_instance_access_control_attribute_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : create_instance_access_control_attribute_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreatePermissionSet = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_permission_set_request) -> [])
      ~input_serializer:(fun (request : create_permission_set_request) ->
        Json_serializers.create_permission_set_request_to_yojson request)
      ~shape_name:"SWBExternalService.CreatePermissionSet" ~service
      ~output_deserializer:Json_deserializers.create_permission_set_response_of_yojson
      ~error_deserializer

  let request context (request : create_permission_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_permission_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateTrustedTokenIssuer = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_trusted_token_issuer_request) -> [])
      ~input_serializer:(fun (request : create_trusted_token_issuer_request) ->
        Json_serializers.create_trusted_token_issuer_request_to_yojson request)
      ~shape_name:"SWBExternalService.CreateTrustedTokenIssuer" ~service
      ~output_deserializer:Json_deserializers.create_trusted_token_issuer_response_of_yojson
      ~error_deserializer

  let request context (request : create_trusted_token_issuer_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_trusted_token_issuer_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteAccountAssignment = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_account_assignment_request) -> [])
      ~input_serializer:(fun (request : delete_account_assignment_request) ->
        Json_serializers.delete_account_assignment_request_to_yojson request)
      ~shape_name:"SWBExternalService.DeleteAccountAssignment" ~service
      ~output_deserializer:Json_deserializers.delete_account_assignment_response_of_yojson
      ~error_deserializer

  let request context (request : delete_account_assignment_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_account_assignment_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteApplication = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_application_request) -> [])
      ~input_serializer:(fun (request : delete_application_request) ->
        Json_serializers.delete_application_request_to_yojson request)
      ~shape_name:"SWBExternalService.DeleteApplication" ~service
      ~output_deserializer:Json_deserializers.delete_application_response_of_yojson
      ~error_deserializer

  let request context (request : delete_application_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_application_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteApplicationAssignment = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_application_assignment_request) -> [])
      ~input_serializer:(fun (request : delete_application_assignment_request) ->
        Json_serializers.delete_application_assignment_request_to_yojson request)
      ~shape_name:"SWBExternalService.DeleteApplicationAssignment" ~service
      ~output_deserializer:Json_deserializers.delete_application_assignment_response_of_yojson
      ~error_deserializer

  let request context (request : delete_application_assignment_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_application_assignment_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteInlinePolicyFromPermissionSet = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_inline_policy_from_permission_set_request) -> [])
      ~input_serializer:(fun (request : delete_inline_policy_from_permission_set_request) ->
        Json_serializers.delete_inline_policy_from_permission_set_request_to_yojson request)
      ~shape_name:"SWBExternalService.DeleteInlinePolicyFromPermissionSet" ~service
      ~output_deserializer:
        Json_deserializers.delete_inline_policy_from_permission_set_response_of_yojson
      ~error_deserializer

  let request context (request : delete_inline_policy_from_permission_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_inline_policy_from_permission_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteInstance = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_instance_request) -> [])
      ~input_serializer:(fun (request : delete_instance_request) ->
        Json_serializers.delete_instance_request_to_yojson request)
      ~shape_name:"SWBExternalService.DeleteInstance" ~service
      ~output_deserializer:Json_deserializers.delete_instance_response_of_yojson ~error_deserializer

  let request context (request : delete_instance_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_instance_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteInstanceAccessControlAttributeConfiguration = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_instance_access_control_attribute_configuration_request) ->
        [])
      ~input_serializer:(fun
          (request : delete_instance_access_control_attribute_configuration_request) ->
        Json_serializers.delete_instance_access_control_attribute_configuration_request_to_yojson
          request)
      ~shape_name:"SWBExternalService.DeleteInstanceAccessControlAttributeConfiguration" ~service
      ~output_deserializer:
        Json_deserializers.delete_instance_access_control_attribute_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : delete_instance_access_control_attribute_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : delete_instance_access_control_attribute_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeletePermissionsBoundaryFromPermissionSet = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_permissions_boundary_from_permission_set_request) -> [])
      ~input_serializer:(fun (request : delete_permissions_boundary_from_permission_set_request) ->
        Json_serializers.delete_permissions_boundary_from_permission_set_request_to_yojson request)
      ~shape_name:"SWBExternalService.DeletePermissionsBoundaryFromPermissionSet" ~service
      ~output_deserializer:
        Json_deserializers.delete_permissions_boundary_from_permission_set_response_of_yojson
      ~error_deserializer

  let request context (request : delete_permissions_boundary_from_permission_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : delete_permissions_boundary_from_permission_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeletePermissionSet = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_permission_set_request) -> [])
      ~input_serializer:(fun (request : delete_permission_set_request) ->
        Json_serializers.delete_permission_set_request_to_yojson request)
      ~shape_name:"SWBExternalService.DeletePermissionSet" ~service
      ~output_deserializer:Json_deserializers.delete_permission_set_response_of_yojson
      ~error_deserializer

  let request context (request : delete_permission_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_permission_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteTrustedTokenIssuer = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_trusted_token_issuer_request) -> [])
      ~input_serializer:(fun (request : delete_trusted_token_issuer_request) ->
        Json_serializers.delete_trusted_token_issuer_request_to_yojson request)
      ~shape_name:"SWBExternalService.DeleteTrustedTokenIssuer" ~service
      ~output_deserializer:Json_deserializers.delete_trusted_token_issuer_response_of_yojson
      ~error_deserializer

  let request context (request : delete_trusted_token_issuer_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_trusted_token_issuer_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeAccountAssignmentCreationStatus = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_account_assignment_creation_status_request) -> [])
      ~input_serializer:(fun (request : describe_account_assignment_creation_status_request) ->
        Json_serializers.describe_account_assignment_creation_status_request_to_yojson request)
      ~shape_name:"SWBExternalService.DescribeAccountAssignmentCreationStatus" ~service
      ~output_deserializer:
        Json_deserializers.describe_account_assignment_creation_status_response_of_yojson
      ~error_deserializer

  let request context (request : describe_account_assignment_creation_status_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_account_assignment_creation_status_request)
      =
    Smaws_Lib.Direct.call context operation request
end

module DescribeAccountAssignmentDeletionStatus = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_account_assignment_deletion_status_request) -> [])
      ~input_serializer:(fun (request : describe_account_assignment_deletion_status_request) ->
        Json_serializers.describe_account_assignment_deletion_status_request_to_yojson request)
      ~shape_name:"SWBExternalService.DescribeAccountAssignmentDeletionStatus" ~service
      ~output_deserializer:
        Json_deserializers.describe_account_assignment_deletion_status_response_of_yojson
      ~error_deserializer

  let request context (request : describe_account_assignment_deletion_status_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_account_assignment_deletion_status_request)
      =
    Smaws_Lib.Direct.call context operation request
end

module DescribeApplication = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_application_request) -> [])
      ~input_serializer:(fun (request : describe_application_request) ->
        Json_serializers.describe_application_request_to_yojson request)
      ~shape_name:"SWBExternalService.DescribeApplication" ~service
      ~output_deserializer:Json_deserializers.describe_application_response_of_yojson
      ~error_deserializer

  let request context (request : describe_application_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_application_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeApplicationAssignment = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_application_assignment_request) -> [])
      ~input_serializer:(fun (request : describe_application_assignment_request) ->
        Json_serializers.describe_application_assignment_request_to_yojson request)
      ~shape_name:"SWBExternalService.DescribeApplicationAssignment" ~service
      ~output_deserializer:Json_deserializers.describe_application_assignment_response_of_yojson
      ~error_deserializer

  let request context (request : describe_application_assignment_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_application_assignment_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeApplicationProvider = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_application_provider_request) -> [])
      ~input_serializer:(fun (request : describe_application_provider_request) ->
        Json_serializers.describe_application_provider_request_to_yojson request)
      ~shape_name:"SWBExternalService.DescribeApplicationProvider" ~service
      ~output_deserializer:Json_deserializers.describe_application_provider_response_of_yojson
      ~error_deserializer

  let request context (request : describe_application_provider_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_application_provider_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeInstance = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_instance_request) -> [])
      ~input_serializer:(fun (request : describe_instance_request) ->
        Json_serializers.describe_instance_request_to_yojson request)
      ~shape_name:"SWBExternalService.DescribeInstance" ~service
      ~output_deserializer:Json_deserializers.describe_instance_response_of_yojson
      ~error_deserializer

  let request context (request : describe_instance_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_instance_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeInstanceAccessControlAttributeConfiguration = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun
          (_ : describe_instance_access_control_attribute_configuration_request) -> [])
      ~input_serializer:(fun
          (request : describe_instance_access_control_attribute_configuration_request) ->
        Json_serializers.describe_instance_access_control_attribute_configuration_request_to_yojson
          request)
      ~shape_name:"SWBExternalService.DescribeInstanceAccessControlAttributeConfiguration" ~service
      ~output_deserializer:
        Json_deserializers
        .describe_instance_access_control_attribute_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : describe_instance_access_control_attribute_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : describe_instance_access_control_attribute_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribePermissionSet = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_permission_set_request) -> [])
      ~input_serializer:(fun (request : describe_permission_set_request) ->
        Json_serializers.describe_permission_set_request_to_yojson request)
      ~shape_name:"SWBExternalService.DescribePermissionSet" ~service
      ~output_deserializer:Json_deserializers.describe_permission_set_response_of_yojson
      ~error_deserializer

  let request context (request : describe_permission_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_permission_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribePermissionSetProvisioningStatus = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_permission_set_provisioning_status_request) -> [])
      ~input_serializer:(fun (request : describe_permission_set_provisioning_status_request) ->
        Json_serializers.describe_permission_set_provisioning_status_request_to_yojson request)
      ~shape_name:"SWBExternalService.DescribePermissionSetProvisioningStatus" ~service
      ~output_deserializer:
        Json_deserializers.describe_permission_set_provisioning_status_response_of_yojson
      ~error_deserializer

  let request context (request : describe_permission_set_provisioning_status_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_permission_set_provisioning_status_request)
      =
    Smaws_Lib.Direct.call context operation request
end

module DescribeRegion = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_region_request) -> [])
      ~input_serializer:(fun (request : describe_region_request) ->
        Json_serializers.describe_region_request_to_yojson request)
      ~shape_name:"SWBExternalService.DescribeRegion" ~service
      ~output_deserializer:Json_deserializers.describe_region_response_of_yojson ~error_deserializer

  let request context (request : describe_region_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_region_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeTrustedTokenIssuer = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_trusted_token_issuer_request) -> [])
      ~input_serializer:(fun (request : describe_trusted_token_issuer_request) ->
        Json_serializers.describe_trusted_token_issuer_request_to_yojson request)
      ~shape_name:"SWBExternalService.DescribeTrustedTokenIssuer" ~service
      ~output_deserializer:Json_deserializers.describe_trusted_token_issuer_response_of_yojson
      ~error_deserializer

  let request context (request : describe_trusted_token_issuer_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_trusted_token_issuer_request) =
    Smaws_Lib.Direct.call context operation request
end

module DetachCustomerManagedPolicyReferenceFromPermissionSet = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun
          (_ : detach_customer_managed_policy_reference_from_permission_set_request) -> [])
      ~input_serializer:(fun
          (request : detach_customer_managed_policy_reference_from_permission_set_request) ->
        Json_serializers
        .detach_customer_managed_policy_reference_from_permission_set_request_to_yojson request)
      ~shape_name:"SWBExternalService.DetachCustomerManagedPolicyReferenceFromPermissionSet"
      ~service
      ~output_deserializer:
        Json_deserializers
        .detach_customer_managed_policy_reference_from_permission_set_response_of_yojson
      ~error_deserializer

  let request context
      (request : detach_customer_managed_policy_reference_from_permission_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : detach_customer_managed_policy_reference_from_permission_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module DetachManagedPolicyFromPermissionSet = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : detach_managed_policy_from_permission_set_request) -> [])
      ~input_serializer:(fun (request : detach_managed_policy_from_permission_set_request) ->
        Json_serializers.detach_managed_policy_from_permission_set_request_to_yojson request)
      ~shape_name:"SWBExternalService.DetachManagedPolicyFromPermissionSet" ~service
      ~output_deserializer:
        Json_deserializers.detach_managed_policy_from_permission_set_response_of_yojson
      ~error_deserializer

  let request context (request : detach_managed_policy_from_permission_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : detach_managed_policy_from_permission_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetApplicationAssignmentConfiguration = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_application_assignment_configuration_request) -> [])
      ~input_serializer:(fun (request : get_application_assignment_configuration_request) ->
        Json_serializers.get_application_assignment_configuration_request_to_yojson request)
      ~shape_name:"SWBExternalService.GetApplicationAssignmentConfiguration" ~service
      ~output_deserializer:
        Json_deserializers.get_application_assignment_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : get_application_assignment_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_application_assignment_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetApplicationSessionConfiguration = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_application_session_configuration_request) -> [])
      ~input_serializer:(fun (request : get_application_session_configuration_request) ->
        Json_serializers.get_application_session_configuration_request_to_yojson request)
      ~shape_name:"SWBExternalService.GetApplicationSessionConfiguration" ~service
      ~output_deserializer:
        Json_deserializers.get_application_session_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : get_application_session_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_application_session_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetInlinePolicyForPermissionSet = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_inline_policy_for_permission_set_request) -> [])
      ~input_serializer:(fun (request : get_inline_policy_for_permission_set_request) ->
        Json_serializers.get_inline_policy_for_permission_set_request_to_yojson request)
      ~shape_name:"SWBExternalService.GetInlinePolicyForPermissionSet" ~service
      ~output_deserializer:
        Json_deserializers.get_inline_policy_for_permission_set_response_of_yojson
      ~error_deserializer

  let request context (request : get_inline_policy_for_permission_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_inline_policy_for_permission_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetPermissionsBoundaryForPermissionSet = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_permissions_boundary_for_permission_set_request) -> [])
      ~input_serializer:(fun (request : get_permissions_boundary_for_permission_set_request) ->
        Json_serializers.get_permissions_boundary_for_permission_set_request_to_yojson request)
      ~shape_name:"SWBExternalService.GetPermissionsBoundaryForPermissionSet" ~service
      ~output_deserializer:
        Json_deserializers.get_permissions_boundary_for_permission_set_response_of_yojson
      ~error_deserializer

  let request context (request : get_permissions_boundary_for_permission_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_permissions_boundary_for_permission_set_request)
      =
    Smaws_Lib.Direct.call context operation request
end

module ListAccountAssignmentCreationStatus = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_account_assignment_creation_status_request) -> [])
      ~input_serializer:(fun (request : list_account_assignment_creation_status_request) ->
        Json_serializers.list_account_assignment_creation_status_request_to_yojson request)
      ~shape_name:"SWBExternalService.ListAccountAssignmentCreationStatus" ~service
      ~output_deserializer:
        Json_deserializers.list_account_assignment_creation_status_response_of_yojson
      ~error_deserializer

  let request context (request : list_account_assignment_creation_status_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_account_assignment_creation_status_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_account_assignment_creation_status_request)
          (output : list_account_assignment_creation_status_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_account_assignment_creation_status_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_account_assignment_creation_status_response) =
    match output.account_assignments_creation_status with Some items -> items | None -> []
end

module ListAccountAssignmentDeletionStatus = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_account_assignment_deletion_status_request) -> [])
      ~input_serializer:(fun (request : list_account_assignment_deletion_status_request) ->
        Json_serializers.list_account_assignment_deletion_status_request_to_yojson request)
      ~shape_name:"SWBExternalService.ListAccountAssignmentDeletionStatus" ~service
      ~output_deserializer:
        Json_deserializers.list_account_assignment_deletion_status_response_of_yojson
      ~error_deserializer

  let request context (request : list_account_assignment_deletion_status_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_account_assignment_deletion_status_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_account_assignment_deletion_status_request)
          (output : list_account_assignment_deletion_status_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_account_assignment_deletion_status_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_account_assignment_deletion_status_response) =
    match output.account_assignments_deletion_status with Some items -> items | None -> []
end

module ListAccountAssignments = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_account_assignments_request) -> [])
      ~input_serializer:(fun (request : list_account_assignments_request) ->
        Json_serializers.list_account_assignments_request_to_yojson request)
      ~shape_name:"SWBExternalService.ListAccountAssignments" ~service
      ~output_deserializer:Json_deserializers.list_account_assignments_response_of_yojson
      ~error_deserializer

  let request context (request : list_account_assignments_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_account_assignments_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_account_assignments_request)
          (output : list_account_assignments_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_account_assignments_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_account_assignments_response) =
    match output.account_assignments with Some items -> items | None -> []
end

module ListAccountAssignmentsForPrincipal = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_account_assignments_for_principal_request) -> [])
      ~input_serializer:(fun (request : list_account_assignments_for_principal_request) ->
        Json_serializers.list_account_assignments_for_principal_request_to_yojson request)
      ~shape_name:"SWBExternalService.ListAccountAssignmentsForPrincipal" ~service
      ~output_deserializer:
        Json_deserializers.list_account_assignments_for_principal_response_of_yojson
      ~error_deserializer

  let request context (request : list_account_assignments_for_principal_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_account_assignments_for_principal_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_account_assignments_for_principal_request)
          (output : list_account_assignments_for_principal_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_account_assignments_for_principal_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_account_assignments_for_principal_response) =
    match output.account_assignments with Some items -> items | None -> []
end

module ListAccountsForProvisionedPermissionSet = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_accounts_for_provisioned_permission_set_request) -> [])
      ~input_serializer:(fun (request : list_accounts_for_provisioned_permission_set_request) ->
        Json_serializers.list_accounts_for_provisioned_permission_set_request_to_yojson request)
      ~shape_name:"SWBExternalService.ListAccountsForProvisionedPermissionSet" ~service
      ~output_deserializer:
        Json_deserializers.list_accounts_for_provisioned_permission_set_response_of_yojson
      ~error_deserializer

  let request context (request : list_accounts_for_provisioned_permission_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_accounts_for_provisioned_permission_set_request)
      =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_accounts_for_provisioned_permission_set_request)
          (output : list_accounts_for_provisioned_permission_set_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_accounts_for_provisioned_permission_set_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_accounts_for_provisioned_permission_set_response) =
    match output.account_ids with Some items -> items | None -> []
end

module ListApplicationAssignments = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_application_assignments_request) -> [])
      ~input_serializer:(fun (request : list_application_assignments_request) ->
        Json_serializers.list_application_assignments_request_to_yojson request)
      ~shape_name:"SWBExternalService.ListApplicationAssignments" ~service
      ~output_deserializer:Json_deserializers.list_application_assignments_response_of_yojson
      ~error_deserializer

  let request context (request : list_application_assignments_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_application_assignments_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_application_assignments_request)
          (output : list_application_assignments_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_application_assignments_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_application_assignments_response) =
    match output.application_assignments with Some items -> items | None -> []
end

module ListApplicationAssignmentsForPrincipal = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_application_assignments_for_principal_request) -> [])
      ~input_serializer:(fun (request : list_application_assignments_for_principal_request) ->
        Json_serializers.list_application_assignments_for_principal_request_to_yojson request)
      ~shape_name:"SWBExternalService.ListApplicationAssignmentsForPrincipal" ~service
      ~output_deserializer:
        Json_deserializers.list_application_assignments_for_principal_response_of_yojson
      ~error_deserializer

  let request context (request : list_application_assignments_for_principal_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_application_assignments_for_principal_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_application_assignments_for_principal_request)
          (output : list_application_assignments_for_principal_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_application_assignments_for_principal_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_application_assignments_for_principal_response) =
    match output.application_assignments with Some items -> items | None -> []
end

module ListApplicationProviders = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_application_providers_request) -> [])
      ~input_serializer:(fun (request : list_application_providers_request) ->
        Json_serializers.list_application_providers_request_to_yojson request)
      ~shape_name:"SWBExternalService.ListApplicationProviders" ~service
      ~output_deserializer:Json_deserializers.list_application_providers_response_of_yojson
      ~error_deserializer

  let request context (request : list_application_providers_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_application_providers_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_application_providers_request)
          (output : list_application_providers_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_application_providers_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_application_providers_response) =
    match output.application_providers with Some items -> items | None -> []
end

module ListApplications = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_applications_request) -> [])
      ~input_serializer:(fun (request : list_applications_request) ->
        Json_serializers.list_applications_request_to_yojson request)
      ~shape_name:"SWBExternalService.ListApplications" ~service
      ~output_deserializer:Json_deserializers.list_applications_response_of_yojson
      ~error_deserializer

  let request context (request : list_applications_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_applications_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_applications_request) (output : list_applications_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_applications_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_applications_response) =
    match output.applications with Some items -> items | None -> []
end

module ListCustomerManagedPolicyReferencesInPermissionSet = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun
          (_ : list_customer_managed_policy_references_in_permission_set_request) -> [])
      ~input_serializer:(fun
          (request : list_customer_managed_policy_references_in_permission_set_request) ->
        Json_serializers.list_customer_managed_policy_references_in_permission_set_request_to_yojson
          request)
      ~shape_name:"SWBExternalService.ListCustomerManagedPolicyReferencesInPermissionSet" ~service
      ~output_deserializer:
        Json_deserializers
        .list_customer_managed_policy_references_in_permission_set_response_of_yojson
      ~error_deserializer

  let request context (request : list_customer_managed_policy_references_in_permission_set_request)
      =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : list_customer_managed_policy_references_in_permission_set_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_customer_managed_policy_references_in_permission_set_request)
          (output : list_customer_managed_policy_references_in_permission_set_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_customer_managed_policy_references_in_permission_set_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_customer_managed_policy_references_in_permission_set_response) =
    match output.customer_managed_policy_references with Some items -> items | None -> []
end

module ListInstances = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_instances_request) -> [])
      ~input_serializer:(fun (request : list_instances_request) ->
        Json_serializers.list_instances_request_to_yojson request)
      ~shape_name:"SWBExternalService.ListInstances" ~service
      ~output_deserializer:Json_deserializers.list_instances_response_of_yojson ~error_deserializer

  let request context (request : list_instances_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_instances_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_instances_request) (output : list_instances_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_instances_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_instances_response) =
    match output.instances with Some items -> items | None -> []
end

module ListManagedPoliciesInPermissionSet = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_managed_policies_in_permission_set_request) -> [])
      ~input_serializer:(fun (request : list_managed_policies_in_permission_set_request) ->
        Json_serializers.list_managed_policies_in_permission_set_request_to_yojson request)
      ~shape_name:"SWBExternalService.ListManagedPoliciesInPermissionSet" ~service
      ~output_deserializer:
        Json_deserializers.list_managed_policies_in_permission_set_response_of_yojson
      ~error_deserializer

  let request context (request : list_managed_policies_in_permission_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_managed_policies_in_permission_set_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_managed_policies_in_permission_set_request)
          (output : list_managed_policies_in_permission_set_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_managed_policies_in_permission_set_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_managed_policies_in_permission_set_response) =
    match output.attached_managed_policies with Some items -> items | None -> []
end

module ListPermissionSetProvisioningStatus = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_permission_set_provisioning_status_request) -> [])
      ~input_serializer:(fun (request : list_permission_set_provisioning_status_request) ->
        Json_serializers.list_permission_set_provisioning_status_request_to_yojson request)
      ~shape_name:"SWBExternalService.ListPermissionSetProvisioningStatus" ~service
      ~output_deserializer:
        Json_deserializers.list_permission_set_provisioning_status_response_of_yojson
      ~error_deserializer

  let request context (request : list_permission_set_provisioning_status_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_permission_set_provisioning_status_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_permission_set_provisioning_status_request)
          (output : list_permission_set_provisioning_status_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_permission_set_provisioning_status_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_permission_set_provisioning_status_response) =
    match output.permission_sets_provisioning_status with Some items -> items | None -> []
end

module ListPermissionSets = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_permission_sets_request) -> [])
      ~input_serializer:(fun (request : list_permission_sets_request) ->
        Json_serializers.list_permission_sets_request_to_yojson request)
      ~shape_name:"SWBExternalService.ListPermissionSets" ~service
      ~output_deserializer:Json_deserializers.list_permission_sets_response_of_yojson
      ~error_deserializer

  let request context (request : list_permission_sets_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_permission_sets_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_permission_sets_request) (output : list_permission_sets_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_permission_sets_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_permission_sets_response) =
    match output.permission_sets with Some items -> items | None -> []
end

module ListPermissionSetsProvisionedToAccount = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_permission_sets_provisioned_to_account_request) -> [])
      ~input_serializer:(fun (request : list_permission_sets_provisioned_to_account_request) ->
        Json_serializers.list_permission_sets_provisioned_to_account_request_to_yojson request)
      ~shape_name:"SWBExternalService.ListPermissionSetsProvisionedToAccount" ~service
      ~output_deserializer:
        Json_deserializers.list_permission_sets_provisioned_to_account_response_of_yojson
      ~error_deserializer

  let request context (request : list_permission_sets_provisioned_to_account_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_permission_sets_provisioned_to_account_request)
      =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_permission_sets_provisioned_to_account_request)
          (output : list_permission_sets_provisioned_to_account_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_permission_sets_provisioned_to_account_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_permission_sets_provisioned_to_account_response) =
    match output.permission_sets with Some items -> items | None -> []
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_regions_request) -> [])
      ~input_serializer:(fun (request : list_regions_request) ->
        Json_serializers.list_regions_request_to_yojson request)
      ~shape_name:"SWBExternalService.ListRegions" ~service
      ~output_deserializer:Json_deserializers.list_regions_response_of_yojson ~error_deserializer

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
    match output.regions with Some items -> items | None -> []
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_tags_for_resource_request) -> [])
      ~input_serializer:(fun (request : list_tags_for_resource_request) ->
        Json_serializers.list_tags_for_resource_request_to_yojson request)
      ~shape_name:"SWBExternalService.ListTagsForResource" ~service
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

module ListTrustedTokenIssuers = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_trusted_token_issuers_request) -> [])
      ~input_serializer:(fun (request : list_trusted_token_issuers_request) ->
        Json_serializers.list_trusted_token_issuers_request_to_yojson request)
      ~shape_name:"SWBExternalService.ListTrustedTokenIssuers" ~service
      ~output_deserializer:Json_deserializers.list_trusted_token_issuers_response_of_yojson
      ~error_deserializer

  let request context (request : list_trusted_token_issuers_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_trusted_token_issuers_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_trusted_token_issuers_request)
          (output : list_trusted_token_issuers_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_trusted_token_issuers_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_trusted_token_issuers_response) =
    match output.trusted_token_issuers with Some items -> items | None -> []
end

module ProvisionPermissionSet = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : provision_permission_set_request) -> [])
      ~input_serializer:(fun (request : provision_permission_set_request) ->
        Json_serializers.provision_permission_set_request_to_yojson request)
      ~shape_name:"SWBExternalService.ProvisionPermissionSet" ~service
      ~output_deserializer:Json_deserializers.provision_permission_set_response_of_yojson
      ~error_deserializer

  let request context (request : provision_permission_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : provision_permission_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutApplicationAssignmentConfiguration = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_application_assignment_configuration_request) -> [])
      ~input_serializer:(fun (request : put_application_assignment_configuration_request) ->
        Json_serializers.put_application_assignment_configuration_request_to_yojson request)
      ~shape_name:"SWBExternalService.PutApplicationAssignmentConfiguration" ~service
      ~output_deserializer:
        Json_deserializers.put_application_assignment_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : put_application_assignment_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_application_assignment_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutApplicationSessionConfiguration = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_application_session_configuration_request) -> [])
      ~input_serializer:(fun (request : put_application_session_configuration_request) ->
        Json_serializers.put_application_session_configuration_request_to_yojson request)
      ~shape_name:"SWBExternalService.PutApplicationSessionConfiguration" ~service
      ~output_deserializer:
        Json_deserializers.put_application_session_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : put_application_session_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_application_session_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutInlinePolicyToPermissionSet = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_inline_policy_to_permission_set_request) -> [])
      ~input_serializer:(fun (request : put_inline_policy_to_permission_set_request) ->
        Json_serializers.put_inline_policy_to_permission_set_request_to_yojson request)
      ~shape_name:"SWBExternalService.PutInlinePolicyToPermissionSet" ~service
      ~output_deserializer:Json_deserializers.put_inline_policy_to_permission_set_response_of_yojson
      ~error_deserializer

  let request context (request : put_inline_policy_to_permission_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_inline_policy_to_permission_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutPermissionsBoundaryToPermissionSet = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_permissions_boundary_to_permission_set_request) -> [])
      ~input_serializer:(fun (request : put_permissions_boundary_to_permission_set_request) ->
        Json_serializers.put_permissions_boundary_to_permission_set_request_to_yojson request)
      ~shape_name:"SWBExternalService.PutPermissionsBoundaryToPermissionSet" ~service
      ~output_deserializer:
        Json_deserializers.put_permissions_boundary_to_permission_set_response_of_yojson
      ~error_deserializer

  let request context (request : put_permissions_boundary_to_permission_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_permissions_boundary_to_permission_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module RemoveRegion = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : remove_region_request) -> [])
      ~input_serializer:(fun (request : remove_region_request) ->
        Json_serializers.remove_region_request_to_yojson request)
      ~shape_name:"SWBExternalService.RemoveRegion" ~service
      ~output_deserializer:Json_deserializers.remove_region_response_of_yojson ~error_deserializer

  let request context (request : remove_region_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : remove_region_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutApplicationAccessScope = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_application_access_scope_request) -> [])
      ~input_serializer:(fun (request : put_application_access_scope_request) ->
        Json_serializers.put_application_access_scope_request_to_yojson request)
      ~shape_name:"SWBExternalService.PutApplicationAccessScope" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : put_application_access_scope_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_application_access_scope_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetApplicationAccessScope = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_application_access_scope_request) -> [])
      ~input_serializer:(fun (request : get_application_access_scope_request) ->
        Json_serializers.get_application_access_scope_request_to_yojson request)
      ~shape_name:"SWBExternalService.GetApplicationAccessScope" ~service
      ~output_deserializer:Json_deserializers.get_application_access_scope_response_of_yojson
      ~error_deserializer

  let request context (request : get_application_access_scope_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_application_access_scope_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteApplicationAccessScope = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_application_access_scope_request) -> [])
      ~input_serializer:(fun (request : delete_application_access_scope_request) ->
        Json_serializers.delete_application_access_scope_request_to_yojson request)
      ~shape_name:"SWBExternalService.DeleteApplicationAccessScope" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_application_access_scope_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_application_access_scope_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListApplicationAccessScopes = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_application_access_scopes_request) -> [])
      ~input_serializer:(fun (request : list_application_access_scopes_request) ->
        Json_serializers.list_application_access_scopes_request_to_yojson request)
      ~shape_name:"SWBExternalService.ListApplicationAccessScopes" ~service
      ~output_deserializer:Json_deserializers.list_application_access_scopes_response_of_yojson
      ~error_deserializer

  let request context (request : list_application_access_scopes_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_application_access_scopes_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_application_access_scopes_request)
          (output : list_application_access_scopes_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_application_access_scopes_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_application_access_scopes_response) =
    match Some output.scopes with Some items -> items | None -> []
end

module PutApplicationAuthenticationMethod = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_application_authentication_method_request) -> [])
      ~input_serializer:(fun (request : put_application_authentication_method_request) ->
        Json_serializers.put_application_authentication_method_request_to_yojson request)
      ~shape_name:"SWBExternalService.PutApplicationAuthenticationMethod" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : put_application_authentication_method_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_application_authentication_method_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetApplicationAuthenticationMethod = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_application_authentication_method_request) -> [])
      ~input_serializer:(fun (request : get_application_authentication_method_request) ->
        Json_serializers.get_application_authentication_method_request_to_yojson request)
      ~shape_name:"SWBExternalService.GetApplicationAuthenticationMethod" ~service
      ~output_deserializer:
        Json_deserializers.get_application_authentication_method_response_of_yojson
      ~error_deserializer

  let request context (request : get_application_authentication_method_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_application_authentication_method_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteApplicationAuthenticationMethod = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_application_authentication_method_request) -> [])
      ~input_serializer:(fun (request : delete_application_authentication_method_request) ->
        Json_serializers.delete_application_authentication_method_request_to_yojson request)
      ~shape_name:"SWBExternalService.DeleteApplicationAuthenticationMethod" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_application_authentication_method_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_application_authentication_method_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListApplicationAuthenticationMethods = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_application_authentication_methods_request) -> [])
      ~input_serializer:(fun (request : list_application_authentication_methods_request) ->
        Json_serializers.list_application_authentication_methods_request_to_yojson request)
      ~shape_name:"SWBExternalService.ListApplicationAuthenticationMethods" ~service
      ~output_deserializer:
        Json_deserializers.list_application_authentication_methods_response_of_yojson
      ~error_deserializer

  let request context (request : list_application_authentication_methods_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_application_authentication_methods_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_application_authentication_methods_request)
          (output : list_application_authentication_methods_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_application_authentication_methods_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_application_authentication_methods_response) =
    match output.authentication_methods with Some items -> items | None -> []
end

module PutApplicationGrant = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_application_grant_request) -> [])
      ~input_serializer:(fun (request : put_application_grant_request) ->
        Json_serializers.put_application_grant_request_to_yojson request)
      ~shape_name:"SWBExternalService.PutApplicationGrant" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : put_application_grant_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_application_grant_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetApplicationGrant = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_application_grant_request) -> [])
      ~input_serializer:(fun (request : get_application_grant_request) ->
        Json_serializers.get_application_grant_request_to_yojson request)
      ~shape_name:"SWBExternalService.GetApplicationGrant" ~service
      ~output_deserializer:Json_deserializers.get_application_grant_response_of_yojson
      ~error_deserializer

  let request context (request : get_application_grant_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_application_grant_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteApplicationGrant = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_application_grant_request) -> [])
      ~input_serializer:(fun (request : delete_application_grant_request) ->
        Json_serializers.delete_application_grant_request_to_yojson request)
      ~shape_name:"SWBExternalService.DeleteApplicationGrant" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_application_grant_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_application_grant_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListApplicationGrants = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_application_grants_request) -> [])
      ~input_serializer:(fun (request : list_application_grants_request) ->
        Json_serializers.list_application_grants_request_to_yojson request)
      ~shape_name:"SWBExternalService.ListApplicationGrants" ~service
      ~output_deserializer:Json_deserializers.list_application_grants_response_of_yojson
      ~error_deserializer

  let request context (request : list_application_grants_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_application_grants_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_application_grants_request)
          (output : list_application_grants_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_application_grants_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_application_grants_response) =
    match Some output.grants with Some items -> items | None -> []
end

module TagResource = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : tag_resource_request) -> [])
      ~input_serializer:(fun (request : tag_resource_request) ->
        Json_serializers.tag_resource_request_to_yojson request)
      ~shape_name:"SWBExternalService.TagResource" ~service
      ~output_deserializer:Json_deserializers.tag_resource_response_of_yojson ~error_deserializer

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : untag_resource_request) -> [])
      ~input_serializer:(fun (request : untag_resource_request) ->
        Json_serializers.untag_resource_request_to_yojson request)
      ~shape_name:"SWBExternalService.UntagResource" ~service
      ~output_deserializer:Json_deserializers.untag_resource_response_of_yojson ~error_deserializer

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateApplication = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_application_request) -> [])
      ~input_serializer:(fun (request : update_application_request) ->
        Json_serializers.update_application_request_to_yojson request)
      ~shape_name:"SWBExternalService.UpdateApplication" ~service
      ~output_deserializer:Json_deserializers.update_application_response_of_yojson
      ~error_deserializer

  let request context (request : update_application_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_application_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateInstance = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_instance_request) -> [])
      ~input_serializer:(fun (request : update_instance_request) ->
        Json_serializers.update_instance_request_to_yojson request)
      ~shape_name:"SWBExternalService.UpdateInstance" ~service
      ~output_deserializer:Json_deserializers.update_instance_response_of_yojson ~error_deserializer

  let request context (request : update_instance_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_instance_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateInstanceAccessControlAttributeConfiguration = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_instance_access_control_attribute_configuration_request) ->
        [])
      ~input_serializer:(fun
          (request : update_instance_access_control_attribute_configuration_request) ->
        Json_serializers.update_instance_access_control_attribute_configuration_request_to_yojson
          request)
      ~shape_name:"SWBExternalService.UpdateInstanceAccessControlAttributeConfiguration" ~service
      ~output_deserializer:
        Json_deserializers.update_instance_access_control_attribute_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : update_instance_access_control_attribute_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : update_instance_access_control_attribute_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdatePermissionSet = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_permission_set_request) -> [])
      ~input_serializer:(fun (request : update_permission_set_request) ->
        Json_serializers.update_permission_set_request_to_yojson request)
      ~shape_name:"SWBExternalService.UpdatePermissionSet" ~service
      ~output_deserializer:Json_deserializers.update_permission_set_response_of_yojson
      ~error_deserializer

  let request context (request : update_permission_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_permission_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateTrustedTokenIssuer = struct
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_trusted_token_issuer_request) -> [])
      ~input_serializer:(fun (request : update_trusted_token_issuer_request) ->
        Json_serializers.update_trusted_token_issuer_request_to_yojson request)
      ~shape_name:"SWBExternalService.UpdateTrustedTokenIssuer" ~service
      ~output_deserializer:Json_deserializers.update_trusted_token_issuer_response_of_yojson
      ~error_deserializer

  let request context (request : update_trusted_token_issuer_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_trusted_token_issuer_request) =
    Smaws_Lib.Direct.call context operation request
end
