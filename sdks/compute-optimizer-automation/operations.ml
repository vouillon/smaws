open Types
open Service_metadata

module AssociateAccounts = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.computeoptimizerautomation#AccessDeniedException"
    | `ForbiddenException _ -> "com.amazonaws.computeoptimizerautomation#ForbiddenException"
    | `IdempotencyTokenInUseException _ ->
        "com.amazonaws.computeoptimizerautomation#IdempotencyTokenInUseException"
    | `IdempotentParameterMismatchException _ ->
        "com.amazonaws.computeoptimizerautomation#IdempotentParameterMismatchException"
    | `InternalServerException _ ->
        "com.amazonaws.computeoptimizerautomation#InternalServerException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.computeoptimizerautomation#InvalidParameterValueException"
    | `NotManagementAccountException _ ->
        "com.amazonaws.computeoptimizerautomation#NotManagementAccountException"
    | `OptInRequiredException _ -> "com.amazonaws.computeoptimizerautomation#OptInRequiredException"
    | `ServiceUnavailableException _ ->
        "com.amazonaws.computeoptimizerautomation#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.computeoptimizerautomation#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ForbiddenException" ->
          `ForbiddenException (Json_deserializers.forbidden_exception_of_yojson tree path)
      | _, "IdempotencyTokenInUseException" ->
          `IdempotencyTokenInUseException
            (Json_deserializers.idempotency_token_in_use_exception_of_yojson tree path)
      | _, "IdempotentParameterMismatchException" ->
          `IdempotentParameterMismatchException
            (Json_deserializers.idempotent_parameter_mismatch_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "NotManagementAccountException" ->
          `NotManagementAccountException
            (Json_deserializers.not_management_account_exception_of_yojson tree path)
      | _, "OptInRequiredException" ->
          `OptInRequiredException (Json_deserializers.opt_in_required_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : associate_accounts_request) -> [])
      ~input_serializer:(fun (request : associate_accounts_request) ->
        Json_serializers.associate_accounts_request_to_yojson request)
      ~shape_name:"ComputeOptimizerAutomationService.AssociateAccounts" ~service
      ~output_deserializer:Json_deserializers.associate_accounts_response_of_yojson
      ~error_deserializer

  let request context (request : associate_accounts_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : associate_accounts_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateAutomationRule = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.computeoptimizerautomation#AccessDeniedException"
    | `ForbiddenException _ -> "com.amazonaws.computeoptimizerautomation#ForbiddenException"
    | `IdempotencyTokenInUseException _ ->
        "com.amazonaws.computeoptimizerautomation#IdempotencyTokenInUseException"
    | `IdempotentParameterMismatchException _ ->
        "com.amazonaws.computeoptimizerautomation#IdempotentParameterMismatchException"
    | `InternalServerException _ ->
        "com.amazonaws.computeoptimizerautomation#InternalServerException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.computeoptimizerautomation#InvalidParameterValueException"
    | `OptInRequiredException _ -> "com.amazonaws.computeoptimizerautomation#OptInRequiredException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.computeoptimizerautomation#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.computeoptimizerautomation#ServiceQuotaExceededException"
    | `ServiceUnavailableException _ ->
        "com.amazonaws.computeoptimizerautomation#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.computeoptimizerautomation#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ForbiddenException" ->
          `ForbiddenException (Json_deserializers.forbidden_exception_of_yojson tree path)
      | _, "IdempotencyTokenInUseException" ->
          `IdempotencyTokenInUseException
            (Json_deserializers.idempotency_token_in_use_exception_of_yojson tree path)
      | _, "IdempotentParameterMismatchException" ->
          `IdempotentParameterMismatchException
            (Json_deserializers.idempotent_parameter_mismatch_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "OptInRequiredException" ->
          `OptInRequiredException (Json_deserializers.opt_in_required_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_automation_rule_request) -> [])
      ~input_serializer:(fun (request : create_automation_rule_request) ->
        Json_serializers.create_automation_rule_request_to_yojson request)
      ~shape_name:"ComputeOptimizerAutomationService.CreateAutomationRule" ~service
      ~output_deserializer:Json_deserializers.create_automation_rule_response_of_yojson
      ~error_deserializer

  let request context (request : create_automation_rule_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_automation_rule_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteAutomationRule = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.computeoptimizerautomation#AccessDeniedException"
    | `ForbiddenException _ -> "com.amazonaws.computeoptimizerautomation#ForbiddenException"
    | `IdempotencyTokenInUseException _ ->
        "com.amazonaws.computeoptimizerautomation#IdempotencyTokenInUseException"
    | `IdempotentParameterMismatchException _ ->
        "com.amazonaws.computeoptimizerautomation#IdempotentParameterMismatchException"
    | `InternalServerException _ ->
        "com.amazonaws.computeoptimizerautomation#InternalServerException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.computeoptimizerautomation#InvalidParameterValueException"
    | `OptInRequiredException _ -> "com.amazonaws.computeoptimizerautomation#OptInRequiredException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.computeoptimizerautomation#ResourceNotFoundException"
    | `ServiceUnavailableException _ ->
        "com.amazonaws.computeoptimizerautomation#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.computeoptimizerautomation#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ForbiddenException" ->
          `ForbiddenException (Json_deserializers.forbidden_exception_of_yojson tree path)
      | _, "IdempotencyTokenInUseException" ->
          `IdempotencyTokenInUseException
            (Json_deserializers.idempotency_token_in_use_exception_of_yojson tree path)
      | _, "IdempotentParameterMismatchException" ->
          `IdempotentParameterMismatchException
            (Json_deserializers.idempotent_parameter_mismatch_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "OptInRequiredException" ->
          `OptInRequiredException (Json_deserializers.opt_in_required_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_automation_rule_request) -> [])
      ~input_serializer:(fun (request : delete_automation_rule_request) ->
        Json_serializers.delete_automation_rule_request_to_yojson request)
      ~shape_name:"ComputeOptimizerAutomationService.DeleteAutomationRule" ~service
      ~output_deserializer:Json_deserializers.delete_automation_rule_response_of_yojson
      ~error_deserializer

  let request context (request : delete_automation_rule_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_automation_rule_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisassociateAccounts = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.computeoptimizerautomation#AccessDeniedException"
    | `ForbiddenException _ -> "com.amazonaws.computeoptimizerautomation#ForbiddenException"
    | `IdempotencyTokenInUseException _ ->
        "com.amazonaws.computeoptimizerautomation#IdempotencyTokenInUseException"
    | `IdempotentParameterMismatchException _ ->
        "com.amazonaws.computeoptimizerautomation#IdempotentParameterMismatchException"
    | `InternalServerException _ ->
        "com.amazonaws.computeoptimizerautomation#InternalServerException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.computeoptimizerautomation#InvalidParameterValueException"
    | `NotManagementAccountException _ ->
        "com.amazonaws.computeoptimizerautomation#NotManagementAccountException"
    | `OptInRequiredException _ -> "com.amazonaws.computeoptimizerautomation#OptInRequiredException"
    | `ServiceUnavailableException _ ->
        "com.amazonaws.computeoptimizerautomation#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.computeoptimizerautomation#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ForbiddenException" ->
          `ForbiddenException (Json_deserializers.forbidden_exception_of_yojson tree path)
      | _, "IdempotencyTokenInUseException" ->
          `IdempotencyTokenInUseException
            (Json_deserializers.idempotency_token_in_use_exception_of_yojson tree path)
      | _, "IdempotentParameterMismatchException" ->
          `IdempotentParameterMismatchException
            (Json_deserializers.idempotent_parameter_mismatch_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "NotManagementAccountException" ->
          `NotManagementAccountException
            (Json_deserializers.not_management_account_exception_of_yojson tree path)
      | _, "OptInRequiredException" ->
          `OptInRequiredException (Json_deserializers.opt_in_required_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : disassociate_accounts_request) -> [])
      ~input_serializer:(fun (request : disassociate_accounts_request) ->
        Json_serializers.disassociate_accounts_request_to_yojson request)
      ~shape_name:"ComputeOptimizerAutomationService.DisassociateAccounts" ~service
      ~output_deserializer:Json_deserializers.disassociate_accounts_response_of_yojson
      ~error_deserializer

  let request context (request : disassociate_accounts_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disassociate_accounts_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetAutomationEvent = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.computeoptimizerautomation#AccessDeniedException"
    | `ForbiddenException _ -> "com.amazonaws.computeoptimizerautomation#ForbiddenException"
    | `InternalServerException _ ->
        "com.amazonaws.computeoptimizerautomation#InternalServerException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.computeoptimizerautomation#InvalidParameterValueException"
    | `OptInRequiredException _ -> "com.amazonaws.computeoptimizerautomation#OptInRequiredException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.computeoptimizerautomation#ResourceNotFoundException"
    | `ServiceUnavailableException _ ->
        "com.amazonaws.computeoptimizerautomation#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.computeoptimizerautomation#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ForbiddenException" ->
          `ForbiddenException (Json_deserializers.forbidden_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "OptInRequiredException" ->
          `OptInRequiredException (Json_deserializers.opt_in_required_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_automation_event_request) -> [])
      ~input_serializer:(fun (request : get_automation_event_request) ->
        Json_serializers.get_automation_event_request_to_yojson request)
      ~shape_name:"ComputeOptimizerAutomationService.GetAutomationEvent" ~service
      ~output_deserializer:Json_deserializers.get_automation_event_response_of_yojson
      ~error_deserializer

  let request context (request : get_automation_event_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_automation_event_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetAutomationRule = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.computeoptimizerautomation#AccessDeniedException"
    | `ForbiddenException _ -> "com.amazonaws.computeoptimizerautomation#ForbiddenException"
    | `InternalServerException _ ->
        "com.amazonaws.computeoptimizerautomation#InternalServerException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.computeoptimizerautomation#InvalidParameterValueException"
    | `OptInRequiredException _ -> "com.amazonaws.computeoptimizerautomation#OptInRequiredException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.computeoptimizerautomation#ResourceNotFoundException"
    | `ServiceUnavailableException _ ->
        "com.amazonaws.computeoptimizerautomation#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.computeoptimizerautomation#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ForbiddenException" ->
          `ForbiddenException (Json_deserializers.forbidden_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "OptInRequiredException" ->
          `OptInRequiredException (Json_deserializers.opt_in_required_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_automation_rule_request) -> [])
      ~input_serializer:(fun (request : get_automation_rule_request) ->
        Json_serializers.get_automation_rule_request_to_yojson request)
      ~shape_name:"ComputeOptimizerAutomationService.GetAutomationRule" ~service
      ~output_deserializer:Json_deserializers.get_automation_rule_response_of_yojson
      ~error_deserializer

  let request context (request : get_automation_rule_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_automation_rule_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetEnrollmentConfiguration = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.computeoptimizerautomation#AccessDeniedException"
    | `ForbiddenException _ -> "com.amazonaws.computeoptimizerautomation#ForbiddenException"
    | `InternalServerException _ ->
        "com.amazonaws.computeoptimizerautomation#InternalServerException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.computeoptimizerautomation#InvalidParameterValueException"
    | `OptInRequiredException _ -> "com.amazonaws.computeoptimizerautomation#OptInRequiredException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.computeoptimizerautomation#ResourceNotFoundException"
    | `ServiceUnavailableException _ ->
        "com.amazonaws.computeoptimizerautomation#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.computeoptimizerautomation#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ForbiddenException" ->
          `ForbiddenException (Json_deserializers.forbidden_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "OptInRequiredException" ->
          `OptInRequiredException (Json_deserializers.opt_in_required_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_enrollment_configuration_request) -> [])
      ~input_serializer:(fun (request : get_enrollment_configuration_request) ->
        Json_serializers.get_enrollment_configuration_request_to_yojson request)
      ~shape_name:"ComputeOptimizerAutomationService.GetEnrollmentConfiguration" ~service
      ~output_deserializer:Json_deserializers.get_enrollment_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : get_enrollment_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_enrollment_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListAccounts = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.computeoptimizerautomation#AccessDeniedException"
    | `ForbiddenException _ -> "com.amazonaws.computeoptimizerautomation#ForbiddenException"
    | `InternalServerException _ ->
        "com.amazonaws.computeoptimizerautomation#InternalServerException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.computeoptimizerautomation#InvalidParameterValueException"
    | `NotManagementAccountException _ ->
        "com.amazonaws.computeoptimizerautomation#NotManagementAccountException"
    | `OptInRequiredException _ -> "com.amazonaws.computeoptimizerautomation#OptInRequiredException"
    | `ServiceUnavailableException _ ->
        "com.amazonaws.computeoptimizerautomation#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.computeoptimizerautomation#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ForbiddenException" ->
          `ForbiddenException (Json_deserializers.forbidden_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "NotManagementAccountException" ->
          `NotManagementAccountException
            (Json_deserializers.not_management_account_exception_of_yojson tree path)
      | _, "OptInRequiredException" ->
          `OptInRequiredException (Json_deserializers.opt_in_required_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_accounts_request) -> [])
      ~input_serializer:(fun (request : list_accounts_request) ->
        Json_serializers.list_accounts_request_to_yojson request)
      ~shape_name:"ComputeOptimizerAutomationService.ListAccounts" ~service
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

  let items (output : list_accounts_response) =
    match Some output.accounts with Some items -> items | None -> []
end

module ListAutomationEventSteps = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.computeoptimizerautomation#AccessDeniedException"
    | `ForbiddenException _ -> "com.amazonaws.computeoptimizerautomation#ForbiddenException"
    | `InternalServerException _ ->
        "com.amazonaws.computeoptimizerautomation#InternalServerException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.computeoptimizerautomation#InvalidParameterValueException"
    | `OptInRequiredException _ -> "com.amazonaws.computeoptimizerautomation#OptInRequiredException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.computeoptimizerautomation#ResourceNotFoundException"
    | `ServiceUnavailableException _ ->
        "com.amazonaws.computeoptimizerautomation#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.computeoptimizerautomation#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ForbiddenException" ->
          `ForbiddenException (Json_deserializers.forbidden_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "OptInRequiredException" ->
          `OptInRequiredException (Json_deserializers.opt_in_required_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_automation_event_steps_request) -> [])
      ~input_serializer:(fun (request : list_automation_event_steps_request) ->
        Json_serializers.list_automation_event_steps_request_to_yojson request)
      ~shape_name:"ComputeOptimizerAutomationService.ListAutomationEventSteps" ~service
      ~output_deserializer:Json_deserializers.list_automation_event_steps_response_of_yojson
      ~error_deserializer

  let request context (request : list_automation_event_steps_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_automation_event_steps_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_automation_event_steps_request)
          (output : list_automation_event_steps_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_automation_event_steps_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_automation_event_steps_response) =
    match output.automation_event_steps with Some items -> items | None -> []
end

module ListAutomationEventSummaries = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.computeoptimizerautomation#AccessDeniedException"
    | `ForbiddenException _ -> "com.amazonaws.computeoptimizerautomation#ForbiddenException"
    | `InternalServerException _ ->
        "com.amazonaws.computeoptimizerautomation#InternalServerException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.computeoptimizerautomation#InvalidParameterValueException"
    | `OptInRequiredException _ -> "com.amazonaws.computeoptimizerautomation#OptInRequiredException"
    | `ServiceUnavailableException _ ->
        "com.amazonaws.computeoptimizerautomation#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.computeoptimizerautomation#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ForbiddenException" ->
          `ForbiddenException (Json_deserializers.forbidden_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "OptInRequiredException" ->
          `OptInRequiredException (Json_deserializers.opt_in_required_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_automation_event_summaries_request) -> [])
      ~input_serializer:(fun (request : list_automation_event_summaries_request) ->
        Json_serializers.list_automation_event_summaries_request_to_yojson request)
      ~shape_name:"ComputeOptimizerAutomationService.ListAutomationEventSummaries" ~service
      ~output_deserializer:Json_deserializers.list_automation_event_summaries_response_of_yojson
      ~error_deserializer

  let request context (request : list_automation_event_summaries_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_automation_event_summaries_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_automation_event_summaries_request)
          (output : list_automation_event_summaries_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_automation_event_summaries_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_automation_event_summaries_response) =
    match output.automation_event_summaries with Some items -> items | None -> []
end

module ListAutomationEvents = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.computeoptimizerautomation#AccessDeniedException"
    | `ForbiddenException _ -> "com.amazonaws.computeoptimizerautomation#ForbiddenException"
    | `InternalServerException _ ->
        "com.amazonaws.computeoptimizerautomation#InternalServerException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.computeoptimizerautomation#InvalidParameterValueException"
    | `OptInRequiredException _ -> "com.amazonaws.computeoptimizerautomation#OptInRequiredException"
    | `ServiceUnavailableException _ ->
        "com.amazonaws.computeoptimizerautomation#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.computeoptimizerautomation#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ForbiddenException" ->
          `ForbiddenException (Json_deserializers.forbidden_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "OptInRequiredException" ->
          `OptInRequiredException (Json_deserializers.opt_in_required_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_automation_events_request) -> [])
      ~input_serializer:(fun (request : list_automation_events_request) ->
        Json_serializers.list_automation_events_request_to_yojson request)
      ~shape_name:"ComputeOptimizerAutomationService.ListAutomationEvents" ~service
      ~output_deserializer:Json_deserializers.list_automation_events_response_of_yojson
      ~error_deserializer

  let request context (request : list_automation_events_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_automation_events_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_automation_events_request) (output : list_automation_events_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_automation_events_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_automation_events_response) =
    match output.automation_events with Some items -> items | None -> []
end

module ListAutomationRulePreview = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.computeoptimizerautomation#AccessDeniedException"
    | `ForbiddenException _ -> "com.amazonaws.computeoptimizerautomation#ForbiddenException"
    | `InternalServerException _ ->
        "com.amazonaws.computeoptimizerautomation#InternalServerException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.computeoptimizerautomation#InvalidParameterValueException"
    | `OptInRequiredException _ -> "com.amazonaws.computeoptimizerautomation#OptInRequiredException"
    | `ServiceUnavailableException _ ->
        "com.amazonaws.computeoptimizerautomation#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.computeoptimizerautomation#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ForbiddenException" ->
          `ForbiddenException (Json_deserializers.forbidden_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "OptInRequiredException" ->
          `OptInRequiredException (Json_deserializers.opt_in_required_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_automation_rule_preview_request) -> [])
      ~input_serializer:(fun (request : list_automation_rule_preview_request) ->
        Json_serializers.list_automation_rule_preview_request_to_yojson request)
      ~shape_name:"ComputeOptimizerAutomationService.ListAutomationRulePreview" ~service
      ~output_deserializer:Json_deserializers.list_automation_rule_preview_response_of_yojson
      ~error_deserializer

  let request context (request : list_automation_rule_preview_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_automation_rule_preview_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_automation_rule_preview_request)
          (output : list_automation_rule_preview_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_automation_rule_preview_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_automation_rule_preview_response) =
    match output.preview_results with Some items -> items | None -> []
end

module ListAutomationRulePreviewSummaries = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.computeoptimizerautomation#AccessDeniedException"
    | `ForbiddenException _ -> "com.amazonaws.computeoptimizerautomation#ForbiddenException"
    | `InternalServerException _ ->
        "com.amazonaws.computeoptimizerautomation#InternalServerException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.computeoptimizerautomation#InvalidParameterValueException"
    | `OptInRequiredException _ -> "com.amazonaws.computeoptimizerautomation#OptInRequiredException"
    | `ServiceUnavailableException _ ->
        "com.amazonaws.computeoptimizerautomation#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.computeoptimizerautomation#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ForbiddenException" ->
          `ForbiddenException (Json_deserializers.forbidden_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "OptInRequiredException" ->
          `OptInRequiredException (Json_deserializers.opt_in_required_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_automation_rule_preview_summaries_request) -> [])
      ~input_serializer:(fun (request : list_automation_rule_preview_summaries_request) ->
        Json_serializers.list_automation_rule_preview_summaries_request_to_yojson request)
      ~shape_name:"ComputeOptimizerAutomationService.ListAutomationRulePreviewSummaries" ~service
      ~output_deserializer:
        Json_deserializers.list_automation_rule_preview_summaries_response_of_yojson
      ~error_deserializer

  let request context (request : list_automation_rule_preview_summaries_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_automation_rule_preview_summaries_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_automation_rule_preview_summaries_request)
          (output : list_automation_rule_preview_summaries_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_automation_rule_preview_summaries_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_automation_rule_preview_summaries_response) =
    match output.preview_result_summaries with Some items -> items | None -> []
end

module ListAutomationRules = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.computeoptimizerautomation#AccessDeniedException"
    | `ForbiddenException _ -> "com.amazonaws.computeoptimizerautomation#ForbiddenException"
    | `InternalServerException _ ->
        "com.amazonaws.computeoptimizerautomation#InternalServerException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.computeoptimizerautomation#InvalidParameterValueException"
    | `OptInRequiredException _ -> "com.amazonaws.computeoptimizerautomation#OptInRequiredException"
    | `ServiceUnavailableException _ ->
        "com.amazonaws.computeoptimizerautomation#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.computeoptimizerautomation#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ForbiddenException" ->
          `ForbiddenException (Json_deserializers.forbidden_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "OptInRequiredException" ->
          `OptInRequiredException (Json_deserializers.opt_in_required_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_automation_rules_request) -> [])
      ~input_serializer:(fun (request : list_automation_rules_request) ->
        Json_serializers.list_automation_rules_request_to_yojson request)
      ~shape_name:"ComputeOptimizerAutomationService.ListAutomationRules" ~service
      ~output_deserializer:Json_deserializers.list_automation_rules_response_of_yojson
      ~error_deserializer

  let request context (request : list_automation_rules_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_automation_rules_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_automation_rules_request) (output : list_automation_rules_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_automation_rules_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_automation_rules_response) =
    match output.automation_rules with Some items -> items | None -> []
end

module ListRecommendedActionSummaries = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.computeoptimizerautomation#AccessDeniedException"
    | `ForbiddenException _ -> "com.amazonaws.computeoptimizerautomation#ForbiddenException"
    | `InternalServerException _ ->
        "com.amazonaws.computeoptimizerautomation#InternalServerException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.computeoptimizerautomation#InvalidParameterValueException"
    | `OptInRequiredException _ -> "com.amazonaws.computeoptimizerautomation#OptInRequiredException"
    | `ServiceUnavailableException _ ->
        "com.amazonaws.computeoptimizerautomation#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.computeoptimizerautomation#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ForbiddenException" ->
          `ForbiddenException (Json_deserializers.forbidden_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "OptInRequiredException" ->
          `OptInRequiredException (Json_deserializers.opt_in_required_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_recommended_action_summaries_request) -> [])
      ~input_serializer:(fun (request : list_recommended_action_summaries_request) ->
        Json_serializers.list_recommended_action_summaries_request_to_yojson request)
      ~shape_name:"ComputeOptimizerAutomationService.ListRecommendedActionSummaries" ~service
      ~output_deserializer:Json_deserializers.list_recommended_action_summaries_response_of_yojson
      ~error_deserializer

  let request context (request : list_recommended_action_summaries_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_recommended_action_summaries_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_recommended_action_summaries_request)
          (output : list_recommended_action_summaries_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_recommended_action_summaries_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_recommended_action_summaries_response) =
    match output.recommended_action_summaries with Some items -> items | None -> []
end

module ListRecommendedActions = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.computeoptimizerautomation#AccessDeniedException"
    | `ForbiddenException _ -> "com.amazonaws.computeoptimizerautomation#ForbiddenException"
    | `InternalServerException _ ->
        "com.amazonaws.computeoptimizerautomation#InternalServerException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.computeoptimizerautomation#InvalidParameterValueException"
    | `OptInRequiredException _ -> "com.amazonaws.computeoptimizerautomation#OptInRequiredException"
    | `ServiceUnavailableException _ ->
        "com.amazonaws.computeoptimizerautomation#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.computeoptimizerautomation#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ForbiddenException" ->
          `ForbiddenException (Json_deserializers.forbidden_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "OptInRequiredException" ->
          `OptInRequiredException (Json_deserializers.opt_in_required_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_recommended_actions_request) -> [])
      ~input_serializer:(fun (request : list_recommended_actions_request) ->
        Json_serializers.list_recommended_actions_request_to_yojson request)
      ~shape_name:"ComputeOptimizerAutomationService.ListRecommendedActions" ~service
      ~output_deserializer:Json_deserializers.list_recommended_actions_response_of_yojson
      ~error_deserializer

  let request context (request : list_recommended_actions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_recommended_actions_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_recommended_actions_request)
          (output : list_recommended_actions_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_recommended_actions_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_recommended_actions_response) =
    match output.recommended_actions with Some items -> items | None -> []
end

module ListTagsForResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.computeoptimizerautomation#AccessDeniedException"
    | `ForbiddenException _ -> "com.amazonaws.computeoptimizerautomation#ForbiddenException"
    | `InternalServerException _ ->
        "com.amazonaws.computeoptimizerautomation#InternalServerException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.computeoptimizerautomation#InvalidParameterValueException"
    | `OptInRequiredException _ -> "com.amazonaws.computeoptimizerautomation#OptInRequiredException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.computeoptimizerautomation#ResourceNotFoundException"
    | `ServiceUnavailableException _ ->
        "com.amazonaws.computeoptimizerautomation#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.computeoptimizerautomation#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ForbiddenException" ->
          `ForbiddenException (Json_deserializers.forbidden_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "OptInRequiredException" ->
          `OptInRequiredException (Json_deserializers.opt_in_required_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_tags_for_resource_request) -> [])
      ~input_serializer:(fun (request : list_tags_for_resource_request) ->
        Json_serializers.list_tags_for_resource_request_to_yojson request)
      ~shape_name:"ComputeOptimizerAutomationService.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_response_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module RollbackAutomationEvent = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.computeoptimizerautomation#AccessDeniedException"
    | `ForbiddenException _ -> "com.amazonaws.computeoptimizerautomation#ForbiddenException"
    | `IdempotencyTokenInUseException _ ->
        "com.amazonaws.computeoptimizerautomation#IdempotencyTokenInUseException"
    | `IdempotentParameterMismatchException _ ->
        "com.amazonaws.computeoptimizerautomation#IdempotentParameterMismatchException"
    | `InternalServerException _ ->
        "com.amazonaws.computeoptimizerautomation#InternalServerException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.computeoptimizerautomation#InvalidParameterValueException"
    | `OptInRequiredException _ -> "com.amazonaws.computeoptimizerautomation#OptInRequiredException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.computeoptimizerautomation#ResourceNotFoundException"
    | `ServiceUnavailableException _ ->
        "com.amazonaws.computeoptimizerautomation#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.computeoptimizerautomation#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ForbiddenException" ->
          `ForbiddenException (Json_deserializers.forbidden_exception_of_yojson tree path)
      | _, "IdempotencyTokenInUseException" ->
          `IdempotencyTokenInUseException
            (Json_deserializers.idempotency_token_in_use_exception_of_yojson tree path)
      | _, "IdempotentParameterMismatchException" ->
          `IdempotentParameterMismatchException
            (Json_deserializers.idempotent_parameter_mismatch_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "OptInRequiredException" ->
          `OptInRequiredException (Json_deserializers.opt_in_required_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : rollback_automation_event_request) -> [])
      ~input_serializer:(fun (request : rollback_automation_event_request) ->
        Json_serializers.rollback_automation_event_request_to_yojson request)
      ~shape_name:"ComputeOptimizerAutomationService.RollbackAutomationEvent" ~service
      ~output_deserializer:Json_deserializers.rollback_automation_event_response_of_yojson
      ~error_deserializer

  let request context (request : rollback_automation_event_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : rollback_automation_event_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartAutomationEvent = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.computeoptimizerautomation#AccessDeniedException"
    | `ForbiddenException _ -> "com.amazonaws.computeoptimizerautomation#ForbiddenException"
    | `IdempotencyTokenInUseException _ ->
        "com.amazonaws.computeoptimizerautomation#IdempotencyTokenInUseException"
    | `IdempotentParameterMismatchException _ ->
        "com.amazonaws.computeoptimizerautomation#IdempotentParameterMismatchException"
    | `InternalServerException _ ->
        "com.amazonaws.computeoptimizerautomation#InternalServerException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.computeoptimizerautomation#InvalidParameterValueException"
    | `OptInRequiredException _ -> "com.amazonaws.computeoptimizerautomation#OptInRequiredException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.computeoptimizerautomation#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.computeoptimizerautomation#ServiceQuotaExceededException"
    | `ServiceUnavailableException _ ->
        "com.amazonaws.computeoptimizerautomation#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.computeoptimizerautomation#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ForbiddenException" ->
          `ForbiddenException (Json_deserializers.forbidden_exception_of_yojson tree path)
      | _, "IdempotencyTokenInUseException" ->
          `IdempotencyTokenInUseException
            (Json_deserializers.idempotency_token_in_use_exception_of_yojson tree path)
      | _, "IdempotentParameterMismatchException" ->
          `IdempotentParameterMismatchException
            (Json_deserializers.idempotent_parameter_mismatch_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "OptInRequiredException" ->
          `OptInRequiredException (Json_deserializers.opt_in_required_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_automation_event_request) -> [])
      ~input_serializer:(fun (request : start_automation_event_request) ->
        Json_serializers.start_automation_event_request_to_yojson request)
      ~shape_name:"ComputeOptimizerAutomationService.StartAutomationEvent" ~service
      ~output_deserializer:Json_deserializers.start_automation_event_response_of_yojson
      ~error_deserializer

  let request context (request : start_automation_event_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_automation_event_request) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.computeoptimizerautomation#AccessDeniedException"
    | `ForbiddenException _ -> "com.amazonaws.computeoptimizerautomation#ForbiddenException"
    | `IdempotencyTokenInUseException _ ->
        "com.amazonaws.computeoptimizerautomation#IdempotencyTokenInUseException"
    | `IdempotentParameterMismatchException _ ->
        "com.amazonaws.computeoptimizerautomation#IdempotentParameterMismatchException"
    | `InternalServerException _ ->
        "com.amazonaws.computeoptimizerautomation#InternalServerException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.computeoptimizerautomation#InvalidParameterValueException"
    | `OptInRequiredException _ -> "com.amazonaws.computeoptimizerautomation#OptInRequiredException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.computeoptimizerautomation#ResourceNotFoundException"
    | `ServiceUnavailableException _ ->
        "com.amazonaws.computeoptimizerautomation#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.computeoptimizerautomation#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ForbiddenException" ->
          `ForbiddenException (Json_deserializers.forbidden_exception_of_yojson tree path)
      | _, "IdempotencyTokenInUseException" ->
          `IdempotencyTokenInUseException
            (Json_deserializers.idempotency_token_in_use_exception_of_yojson tree path)
      | _, "IdempotentParameterMismatchException" ->
          `IdempotentParameterMismatchException
            (Json_deserializers.idempotent_parameter_mismatch_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "OptInRequiredException" ->
          `OptInRequiredException (Json_deserializers.opt_in_required_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : tag_resource_request) -> [])
      ~input_serializer:(fun (request : tag_resource_request) ->
        Json_serializers.tag_resource_request_to_yojson request)
      ~shape_name:"ComputeOptimizerAutomationService.TagResource" ~service
      ~output_deserializer:Json_deserializers.tag_resource_response_of_yojson ~error_deserializer

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.computeoptimizerautomation#AccessDeniedException"
    | `ForbiddenException _ -> "com.amazonaws.computeoptimizerautomation#ForbiddenException"
    | `IdempotencyTokenInUseException _ ->
        "com.amazonaws.computeoptimizerautomation#IdempotencyTokenInUseException"
    | `IdempotentParameterMismatchException _ ->
        "com.amazonaws.computeoptimizerautomation#IdempotentParameterMismatchException"
    | `InternalServerException _ ->
        "com.amazonaws.computeoptimizerautomation#InternalServerException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.computeoptimizerautomation#InvalidParameterValueException"
    | `OptInRequiredException _ -> "com.amazonaws.computeoptimizerautomation#OptInRequiredException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.computeoptimizerautomation#ResourceNotFoundException"
    | `ServiceUnavailableException _ ->
        "com.amazonaws.computeoptimizerautomation#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.computeoptimizerautomation#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ForbiddenException" ->
          `ForbiddenException (Json_deserializers.forbidden_exception_of_yojson tree path)
      | _, "IdempotencyTokenInUseException" ->
          `IdempotencyTokenInUseException
            (Json_deserializers.idempotency_token_in_use_exception_of_yojson tree path)
      | _, "IdempotentParameterMismatchException" ->
          `IdempotentParameterMismatchException
            (Json_deserializers.idempotent_parameter_mismatch_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "OptInRequiredException" ->
          `OptInRequiredException (Json_deserializers.opt_in_required_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : untag_resource_request) -> [])
      ~input_serializer:(fun (request : untag_resource_request) ->
        Json_serializers.untag_resource_request_to_yojson request)
      ~shape_name:"ComputeOptimizerAutomationService.UntagResource" ~service
      ~output_deserializer:Json_deserializers.untag_resource_response_of_yojson ~error_deserializer

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateAutomationRule = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.computeoptimizerautomation#AccessDeniedException"
    | `ForbiddenException _ -> "com.amazonaws.computeoptimizerautomation#ForbiddenException"
    | `IdempotencyTokenInUseException _ ->
        "com.amazonaws.computeoptimizerautomation#IdempotencyTokenInUseException"
    | `IdempotentParameterMismatchException _ ->
        "com.amazonaws.computeoptimizerautomation#IdempotentParameterMismatchException"
    | `InternalServerException _ ->
        "com.amazonaws.computeoptimizerautomation#InternalServerException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.computeoptimizerautomation#InvalidParameterValueException"
    | `OptInRequiredException _ -> "com.amazonaws.computeoptimizerautomation#OptInRequiredException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.computeoptimizerautomation#ResourceNotFoundException"
    | `ServiceUnavailableException _ ->
        "com.amazonaws.computeoptimizerautomation#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.computeoptimizerautomation#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ForbiddenException" ->
          `ForbiddenException (Json_deserializers.forbidden_exception_of_yojson tree path)
      | _, "IdempotencyTokenInUseException" ->
          `IdempotencyTokenInUseException
            (Json_deserializers.idempotency_token_in_use_exception_of_yojson tree path)
      | _, "IdempotentParameterMismatchException" ->
          `IdempotentParameterMismatchException
            (Json_deserializers.idempotent_parameter_mismatch_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "OptInRequiredException" ->
          `OptInRequiredException (Json_deserializers.opt_in_required_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_automation_rule_request) -> [])
      ~input_serializer:(fun (request : update_automation_rule_request) ->
        Json_serializers.update_automation_rule_request_to_yojson request)
      ~shape_name:"ComputeOptimizerAutomationService.UpdateAutomationRule" ~service
      ~output_deserializer:Json_deserializers.update_automation_rule_response_of_yojson
      ~error_deserializer

  let request context (request : update_automation_rule_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_automation_rule_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateEnrollmentConfiguration = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.computeoptimizerautomation#AccessDeniedException"
    | `ForbiddenException _ -> "com.amazonaws.computeoptimizerautomation#ForbiddenException"
    | `IdempotencyTokenInUseException _ ->
        "com.amazonaws.computeoptimizerautomation#IdempotencyTokenInUseException"
    | `IdempotentParameterMismatchException _ ->
        "com.amazonaws.computeoptimizerautomation#IdempotentParameterMismatchException"
    | `InternalServerException _ ->
        "com.amazonaws.computeoptimizerautomation#InternalServerException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.computeoptimizerautomation#InvalidParameterValueException"
    | `NotManagementAccountException _ ->
        "com.amazonaws.computeoptimizerautomation#NotManagementAccountException"
    | `OptInRequiredException _ -> "com.amazonaws.computeoptimizerautomation#OptInRequiredException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.computeoptimizerautomation#ResourceNotFoundException"
    | `ServiceUnavailableException _ ->
        "com.amazonaws.computeoptimizerautomation#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.computeoptimizerautomation#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ForbiddenException" ->
          `ForbiddenException (Json_deserializers.forbidden_exception_of_yojson tree path)
      | _, "IdempotencyTokenInUseException" ->
          `IdempotencyTokenInUseException
            (Json_deserializers.idempotency_token_in_use_exception_of_yojson tree path)
      | _, "IdempotentParameterMismatchException" ->
          `IdempotentParameterMismatchException
            (Json_deserializers.idempotent_parameter_mismatch_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "NotManagementAccountException" ->
          `NotManagementAccountException
            (Json_deserializers.not_management_account_exception_of_yojson tree path)
      | _, "OptInRequiredException" ->
          `OptInRequiredException (Json_deserializers.opt_in_required_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_enrollment_configuration_request) -> [])
      ~input_serializer:(fun (request : update_enrollment_configuration_request) ->
        Json_serializers.update_enrollment_configuration_request_to_yojson request)
      ~shape_name:"ComputeOptimizerAutomationService.UpdateEnrollmentConfiguration" ~service
      ~output_deserializer:Json_deserializers.update_enrollment_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : update_enrollment_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_enrollment_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end
