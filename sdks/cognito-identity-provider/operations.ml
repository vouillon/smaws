open Types
open Service_metadata

module Errors = struct
  type t =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UserImportInProgressException of user_import_in_progress_exception
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `LimitExceededException of limit_exceeded_exception
    | `UserNotFoundException of user_not_found_exception
    | `InvalidLambdaResponseException of invalid_lambda_response_exception
    | `TooManyFailedAttemptsException of too_many_failed_attempts_exception
    | `UnexpectedLambdaException of unexpected_lambda_exception
    | `UserLambdaValidationException of user_lambda_validation_exception
    | `CodeDeliveryFailureException of code_delivery_failure_exception
    | `InvalidPasswordException of invalid_password_exception
    | `InvalidSmsRoleAccessPolicyException of invalid_sms_role_access_policy_exception
    | `InvalidSmsRoleTrustRelationshipException of invalid_sms_role_trust_relationship_exception
    | `PreconditionNotMetException of precondition_not_met_exception
    | `UnsupportedUserStateException of unsupported_user_state_exception
    | `UsernameExistsException of username_exists_exception
    | `AliasExistsException of alias_exists_exception
    | `InvalidUserPoolConfigurationException of invalid_user_pool_configuration_exception
    | `InvalidEmailRoleAccessPolicyException of invalid_email_role_access_policy_exception
    | `MFAMethodNotFoundException of mfa_method_not_found_exception
    | `PasswordResetRequiredException of password_reset_required_exception
    | `UnsupportedOperationException of unsupported_operation_exception
    | `UserNotConfirmedException of user_not_confirmed_exception
    | `UserPoolAddOnNotEnabledException of user_pool_add_on_not_enabled_exception
    | `CodeMismatchException of code_mismatch_exception
    | `ExpiredCodeException of expired_code_exception
    | `PasswordHistoryPolicyViolationException of password_history_policy_violation_exception
    | `SoftwareTokenMFANotFoundException of software_token_mfa_not_found_exception
    | `ConcurrentModificationException of concurrent_modification_exception
    | `ForbiddenException of forbidden_exception
    | `WebAuthnChallengeNotFoundException of web_authn_challenge_not_found_exception
    | `WebAuthnClientMismatchException of web_authn_client_mismatch_exception
    | `WebAuthnCredentialNotSupportedException of web_authn_credential_not_supported_exception
    | `WebAuthnNotEnabledException of web_authn_not_enabled_exception
    | `WebAuthnOriginNotAllowedException of web_authn_origin_not_allowed_exception
    | `WebAuthnRelyingPartyMismatchException of web_authn_relying_party_mismatch_exception
    | `DeviceKeyExistsException of device_key_exists_exception
    | `GroupExistsException of group_exists_exception
    | `DuplicateProviderException of duplicate_provider_exception
    | `ManagedLoginBrandingExistsException of managed_login_branding_exists_exception
    | `TermsExistsException of terms_exists_exception
    | `FeatureUnavailableInTierException of feature_unavailable_in_tier_exception
    | `TierChangeNotAllowedException of tier_change_not_allowed_exception
    | `UserPoolTaggingException of user_pool_tagging_exception
    | `InvalidOAuthFlowException of invalid_o_auth_flow_exception
    | `ScopeDoesNotExistException of scope_does_not_exist_exception
    | `UnsupportedIdentityProviderException of unsupported_identity_provider_exception
    | `RefreshTokenReuseException of refresh_token_reuse_exception
    | `UnauthorizedException of unauthorized_exception
    | `UnsupportedTokenTypeException of unsupported_token_type_exception
    | `WebAuthnConfigurationMissingException of web_authn_configuration_missing_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception
    | `EnableSoftwareTokenMFAException of enable_software_token_mfa_exception ]

  let error_to_string = function
    | `InternalErrorException _ -> "com.amazonaws.cognitoidentityprovider#InternalErrorException"
    | `InvalidParameterException _ ->
        "com.amazonaws.cognitoidentityprovider#InvalidParameterException"
    | `NotAuthorizedException _ -> "com.amazonaws.cognitoidentityprovider#NotAuthorizedException"
    | `OperationNotEnabledException _ ->
        "com.amazonaws.cognitoidentityprovider#OperationNotEnabledException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.cognitoidentityprovider#ResourceNotFoundException"
    | `TooManyRequestsException _ ->
        "com.amazonaws.cognitoidentityprovider#TooManyRequestsException"
    | `UserImportInProgressException _ ->
        "com.amazonaws.cognitoidentityprovider#UserImportInProgressException"
    | `AccessDeniedException _ -> "com.amazonaws.cognitoidentityprovider#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.cognitoidentityprovider#InternalServerException"
    | `LimitExceededException _ -> "com.amazonaws.cognitoidentityprovider#LimitExceededException"
    | `UserNotFoundException _ -> "com.amazonaws.cognitoidentityprovider#UserNotFoundException"
    | `InvalidLambdaResponseException _ ->
        "com.amazonaws.cognitoidentityprovider#InvalidLambdaResponseException"
    | `TooManyFailedAttemptsException _ ->
        "com.amazonaws.cognitoidentityprovider#TooManyFailedAttemptsException"
    | `UnexpectedLambdaException _ ->
        "com.amazonaws.cognitoidentityprovider#UnexpectedLambdaException"
    | `UserLambdaValidationException _ ->
        "com.amazonaws.cognitoidentityprovider#UserLambdaValidationException"
    | `CodeDeliveryFailureException _ ->
        "com.amazonaws.cognitoidentityprovider#CodeDeliveryFailureException"
    | `InvalidPasswordException _ ->
        "com.amazonaws.cognitoidentityprovider#InvalidPasswordException"
    | `InvalidSmsRoleAccessPolicyException _ ->
        "com.amazonaws.cognitoidentityprovider#InvalidSmsRoleAccessPolicyException"
    | `InvalidSmsRoleTrustRelationshipException _ ->
        "com.amazonaws.cognitoidentityprovider#InvalidSmsRoleTrustRelationshipException"
    | `PreconditionNotMetException _ ->
        "com.amazonaws.cognitoidentityprovider#PreconditionNotMetException"
    | `UnsupportedUserStateException _ ->
        "com.amazonaws.cognitoidentityprovider#UnsupportedUserStateException"
    | `UsernameExistsException _ -> "com.amazonaws.cognitoidentityprovider#UsernameExistsException"
    | `AliasExistsException _ -> "com.amazonaws.cognitoidentityprovider#AliasExistsException"
    | `InvalidUserPoolConfigurationException _ ->
        "com.amazonaws.cognitoidentityprovider#InvalidUserPoolConfigurationException"
    | `InvalidEmailRoleAccessPolicyException _ ->
        "com.amazonaws.cognitoidentityprovider#InvalidEmailRoleAccessPolicyException"
    | `MFAMethodNotFoundException _ ->
        "com.amazonaws.cognitoidentityprovider#MFAMethodNotFoundException"
    | `PasswordResetRequiredException _ ->
        "com.amazonaws.cognitoidentityprovider#PasswordResetRequiredException"
    | `UnsupportedOperationException _ ->
        "com.amazonaws.cognitoidentityprovider#UnsupportedOperationException"
    | `UserNotConfirmedException _ ->
        "com.amazonaws.cognitoidentityprovider#UserNotConfirmedException"
    | `UserPoolAddOnNotEnabledException _ ->
        "com.amazonaws.cognitoidentityprovider#UserPoolAddOnNotEnabledException"
    | `CodeMismatchException _ -> "com.amazonaws.cognitoidentityprovider#CodeMismatchException"
    | `ExpiredCodeException _ -> "com.amazonaws.cognitoidentityprovider#ExpiredCodeException"
    | `PasswordHistoryPolicyViolationException _ ->
        "com.amazonaws.cognitoidentityprovider#PasswordHistoryPolicyViolationException"
    | `SoftwareTokenMFANotFoundException _ ->
        "com.amazonaws.cognitoidentityprovider#SoftwareTokenMFANotFoundException"
    | `ConcurrentModificationException _ ->
        "com.amazonaws.cognitoidentityprovider#ConcurrentModificationException"
    | `ForbiddenException _ -> "com.amazonaws.cognitoidentityprovider#ForbiddenException"
    | `WebAuthnChallengeNotFoundException _ ->
        "com.amazonaws.cognitoidentityprovider#WebAuthnChallengeNotFoundException"
    | `WebAuthnClientMismatchException _ ->
        "com.amazonaws.cognitoidentityprovider#WebAuthnClientMismatchException"
    | `WebAuthnCredentialNotSupportedException _ ->
        "com.amazonaws.cognitoidentityprovider#WebAuthnCredentialNotSupportedException"
    | `WebAuthnNotEnabledException _ ->
        "com.amazonaws.cognitoidentityprovider#WebAuthnNotEnabledException"
    | `WebAuthnOriginNotAllowedException _ ->
        "com.amazonaws.cognitoidentityprovider#WebAuthnOriginNotAllowedException"
    | `WebAuthnRelyingPartyMismatchException _ ->
        "com.amazonaws.cognitoidentityprovider#WebAuthnRelyingPartyMismatchException"
    | `DeviceKeyExistsException _ ->
        "com.amazonaws.cognitoidentityprovider#DeviceKeyExistsException"
    | `GroupExistsException _ -> "com.amazonaws.cognitoidentityprovider#GroupExistsException"
    | `DuplicateProviderException _ ->
        "com.amazonaws.cognitoidentityprovider#DuplicateProviderException"
    | `ManagedLoginBrandingExistsException _ ->
        "com.amazonaws.cognitoidentityprovider#ManagedLoginBrandingExistsException"
    | `TermsExistsException _ -> "com.amazonaws.cognitoidentityprovider#TermsExistsException"
    | `FeatureUnavailableInTierException _ ->
        "com.amazonaws.cognitoidentityprovider#FeatureUnavailableInTierException"
    | `TierChangeNotAllowedException _ ->
        "com.amazonaws.cognitoidentityprovider#TierChangeNotAllowedException"
    | `UserPoolTaggingException _ ->
        "com.amazonaws.cognitoidentityprovider#UserPoolTaggingException"
    | `InvalidOAuthFlowException _ ->
        "com.amazonaws.cognitoidentityprovider#InvalidOAuthFlowException"
    | `ScopeDoesNotExistException _ ->
        "com.amazonaws.cognitoidentityprovider#ScopeDoesNotExistException"
    | `UnsupportedIdentityProviderException _ ->
        "com.amazonaws.cognitoidentityprovider#UnsupportedIdentityProviderException"
    | `RefreshTokenReuseException _ ->
        "com.amazonaws.cognitoidentityprovider#RefreshTokenReuseException"
    | `UnauthorizedException _ -> "com.amazonaws.cognitoidentityprovider#UnauthorizedException"
    | `UnsupportedTokenTypeException _ ->
        "com.amazonaws.cognitoidentityprovider#UnsupportedTokenTypeException"
    | `WebAuthnConfigurationMissingException _ ->
        "com.amazonaws.cognitoidentityprovider#WebAuthnConfigurationMissingException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.cognitoidentityprovider#ServiceQuotaExceededException"
    | `EnableSoftwareTokenMFAException _ ->
        "com.amazonaws.cognitoidentityprovider#EnableSoftwareTokenMFAException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalErrorException" ->
          `InternalErrorException (Json_deserializers.internal_error_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "NotAuthorizedException" ->
          `NotAuthorizedException (Json_deserializers.not_authorized_exception_of_yojson tree path)
      | _, "OperationNotEnabledException" ->
          `OperationNotEnabledException
            (Json_deserializers.operation_not_enabled_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _, "UserImportInProgressException" ->
          `UserImportInProgressException
            (Json_deserializers.user_import_in_progress_exception_of_yojson tree path)
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "UserNotFoundException" ->
          `UserNotFoundException (Json_deserializers.user_not_found_exception_of_yojson tree path)
      | _, "InvalidLambdaResponseException" ->
          `InvalidLambdaResponseException
            (Json_deserializers.invalid_lambda_response_exception_of_yojson tree path)
      | _, "TooManyFailedAttemptsException" ->
          `TooManyFailedAttemptsException
            (Json_deserializers.too_many_failed_attempts_exception_of_yojson tree path)
      | _, "UnexpectedLambdaException" ->
          `UnexpectedLambdaException
            (Json_deserializers.unexpected_lambda_exception_of_yojson tree path)
      | _, "UserLambdaValidationException" ->
          `UserLambdaValidationException
            (Json_deserializers.user_lambda_validation_exception_of_yojson tree path)
      | _, "CodeDeliveryFailureException" ->
          `CodeDeliveryFailureException
            (Json_deserializers.code_delivery_failure_exception_of_yojson tree path)
      | _, "InvalidPasswordException" ->
          `InvalidPasswordException
            (Json_deserializers.invalid_password_exception_of_yojson tree path)
      | _, "InvalidSmsRoleAccessPolicyException" ->
          `InvalidSmsRoleAccessPolicyException
            (Json_deserializers.invalid_sms_role_access_policy_exception_of_yojson tree path)
      | _, "InvalidSmsRoleTrustRelationshipException" ->
          `InvalidSmsRoleTrustRelationshipException
            (Json_deserializers.invalid_sms_role_trust_relationship_exception_of_yojson tree path)
      | _, "PreconditionNotMetException" ->
          `PreconditionNotMetException
            (Json_deserializers.precondition_not_met_exception_of_yojson tree path)
      | _, "UnsupportedUserStateException" ->
          `UnsupportedUserStateException
            (Json_deserializers.unsupported_user_state_exception_of_yojson tree path)
      | _, "UsernameExistsException" ->
          `UsernameExistsException
            (Json_deserializers.username_exists_exception_of_yojson tree path)
      | _, "AliasExistsException" ->
          `AliasExistsException (Json_deserializers.alias_exists_exception_of_yojson tree path)
      | _, "InvalidUserPoolConfigurationException" ->
          `InvalidUserPoolConfigurationException
            (Json_deserializers.invalid_user_pool_configuration_exception_of_yojson tree path)
      | _, "InvalidEmailRoleAccessPolicyException" ->
          `InvalidEmailRoleAccessPolicyException
            (Json_deserializers.invalid_email_role_access_policy_exception_of_yojson tree path)
      | _, "MFAMethodNotFoundException" ->
          `MFAMethodNotFoundException
            (Json_deserializers.mfa_method_not_found_exception_of_yojson tree path)
      | _, "PasswordResetRequiredException" ->
          `PasswordResetRequiredException
            (Json_deserializers.password_reset_required_exception_of_yojson tree path)
      | _, "UnsupportedOperationException" ->
          `UnsupportedOperationException
            (Json_deserializers.unsupported_operation_exception_of_yojson tree path)
      | _, "UserNotConfirmedException" ->
          `UserNotConfirmedException
            (Json_deserializers.user_not_confirmed_exception_of_yojson tree path)
      | _, "UserPoolAddOnNotEnabledException" ->
          `UserPoolAddOnNotEnabledException
            (Json_deserializers.user_pool_add_on_not_enabled_exception_of_yojson tree path)
      | _, "CodeMismatchException" ->
          `CodeMismatchException (Json_deserializers.code_mismatch_exception_of_yojson tree path)
      | _, "ExpiredCodeException" ->
          `ExpiredCodeException (Json_deserializers.expired_code_exception_of_yojson tree path)
      | _, "PasswordHistoryPolicyViolationException" ->
          `PasswordHistoryPolicyViolationException
            (Json_deserializers.password_history_policy_violation_exception_of_yojson tree path)
      | _, "SoftwareTokenMFANotFoundException" ->
          `SoftwareTokenMFANotFoundException
            (Json_deserializers.software_token_mfa_not_found_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "ForbiddenException" ->
          `ForbiddenException (Json_deserializers.forbidden_exception_of_yojson tree path)
      | _, "WebAuthnChallengeNotFoundException" ->
          `WebAuthnChallengeNotFoundException
            (Json_deserializers.web_authn_challenge_not_found_exception_of_yojson tree path)
      | _, "WebAuthnClientMismatchException" ->
          `WebAuthnClientMismatchException
            (Json_deserializers.web_authn_client_mismatch_exception_of_yojson tree path)
      | _, "WebAuthnCredentialNotSupportedException" ->
          `WebAuthnCredentialNotSupportedException
            (Json_deserializers.web_authn_credential_not_supported_exception_of_yojson tree path)
      | _, "WebAuthnNotEnabledException" ->
          `WebAuthnNotEnabledException
            (Json_deserializers.web_authn_not_enabled_exception_of_yojson tree path)
      | _, "WebAuthnOriginNotAllowedException" ->
          `WebAuthnOriginNotAllowedException
            (Json_deserializers.web_authn_origin_not_allowed_exception_of_yojson tree path)
      | _, "WebAuthnRelyingPartyMismatchException" ->
          `WebAuthnRelyingPartyMismatchException
            (Json_deserializers.web_authn_relying_party_mismatch_exception_of_yojson tree path)
      | _, "DeviceKeyExistsException" ->
          `DeviceKeyExistsException
            (Json_deserializers.device_key_exists_exception_of_yojson tree path)
      | _, "GroupExistsException" ->
          `GroupExistsException (Json_deserializers.group_exists_exception_of_yojson tree path)
      | _, "DuplicateProviderException" ->
          `DuplicateProviderException
            (Json_deserializers.duplicate_provider_exception_of_yojson tree path)
      | _, "ManagedLoginBrandingExistsException" ->
          `ManagedLoginBrandingExistsException
            (Json_deserializers.managed_login_branding_exists_exception_of_yojson tree path)
      | _, "TermsExistsException" ->
          `TermsExistsException (Json_deserializers.terms_exists_exception_of_yojson tree path)
      | _, "FeatureUnavailableInTierException" ->
          `FeatureUnavailableInTierException
            (Json_deserializers.feature_unavailable_in_tier_exception_of_yojson tree path)
      | _, "TierChangeNotAllowedException" ->
          `TierChangeNotAllowedException
            (Json_deserializers.tier_change_not_allowed_exception_of_yojson tree path)
      | _, "UserPoolTaggingException" ->
          `UserPoolTaggingException
            (Json_deserializers.user_pool_tagging_exception_of_yojson tree path)
      | _, "InvalidOAuthFlowException" ->
          `InvalidOAuthFlowException
            (Json_deserializers.invalid_o_auth_flow_exception_of_yojson tree path)
      | _, "ScopeDoesNotExistException" ->
          `ScopeDoesNotExistException
            (Json_deserializers.scope_does_not_exist_exception_of_yojson tree path)
      | _, "UnsupportedIdentityProviderException" ->
          `UnsupportedIdentityProviderException
            (Json_deserializers.unsupported_identity_provider_exception_of_yojson tree path)
      | _, "RefreshTokenReuseException" ->
          `RefreshTokenReuseException
            (Json_deserializers.refresh_token_reuse_exception_of_yojson tree path)
      | _, "UnauthorizedException" ->
          `UnauthorizedException (Json_deserializers.unauthorized_exception_of_yojson tree path)
      | _, "UnsupportedTokenTypeException" ->
          `UnsupportedTokenTypeException
            (Json_deserializers.unsupported_token_type_exception_of_yojson tree path)
      | _, "WebAuthnConfigurationMissingException" ->
          `WebAuthnConfigurationMissingException
            (Json_deserializers.web_authn_configuration_missing_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "EnableSoftwareTokenMFAException" ->
          `EnableSoftwareTokenMFAException
            (Json_deserializers.enable_software_token_mfa_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)
end

module AddCustomAttributes = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UserImportInProgressException of user_import_in_progress_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : add_custom_attributes_request) -> [])
      ~input_serializer:(fun (request : add_custom_attributes_request) ->
        Json_serializers.add_custom_attributes_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.AddCustomAttributes" ~service
      ~output_deserializer:Json_deserializers.add_custom_attributes_response_of_yojson
      ~error_deserializer

  let request context (request : add_custom_attributes_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : add_custom_attributes_request) =
    Smaws_Lib.Direct.call context operation request
end

module AddUserPoolClientSecret = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : add_user_pool_client_secret_request) -> [])
      ~input_serializer:(fun (request : add_user_pool_client_secret_request) ->
        Json_serializers.add_user_pool_client_secret_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.AddUserPoolClientSecret" ~service
      ~output_deserializer:Json_deserializers.add_user_pool_client_secret_response_of_yojson
      ~error_deserializer

  let request context (request : add_user_pool_client_secret_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : add_user_pool_client_secret_request) =
    Smaws_Lib.Direct.call context operation request
end

module AdminAddUserToGroup = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UserNotFoundException of user_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : admin_add_user_to_group_request) -> [])
      ~input_serializer:(fun (request : admin_add_user_to_group_request) ->
        Json_serializers.admin_add_user_to_group_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.AdminAddUserToGroup" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : admin_add_user_to_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : admin_add_user_to_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module AdminConfirmSignUp = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidLambdaResponseException of invalid_lambda_response_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `LimitExceededException of limit_exceeded_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyFailedAttemptsException of too_many_failed_attempts_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UnexpectedLambdaException of unexpected_lambda_exception
    | `UserLambdaValidationException of user_lambda_validation_exception
    | `UserNotFoundException of user_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : admin_confirm_sign_up_request) -> [])
      ~input_serializer:(fun (request : admin_confirm_sign_up_request) ->
        Json_serializers.admin_confirm_sign_up_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.AdminConfirmSignUp" ~service
      ~output_deserializer:Json_deserializers.admin_confirm_sign_up_response_of_yojson
      ~error_deserializer

  let request context (request : admin_confirm_sign_up_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : admin_confirm_sign_up_request) =
    Smaws_Lib.Direct.call context operation request
end

module AdminCreateUser = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `CodeDeliveryFailureException of code_delivery_failure_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidLambdaResponseException of invalid_lambda_response_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidPasswordException of invalid_password_exception
    | `InvalidSmsRoleAccessPolicyException of invalid_sms_role_access_policy_exception
    | `InvalidSmsRoleTrustRelationshipException of invalid_sms_role_trust_relationship_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `PreconditionNotMetException of precondition_not_met_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UnexpectedLambdaException of unexpected_lambda_exception
    | `UnsupportedUserStateException of unsupported_user_state_exception
    | `UserLambdaValidationException of user_lambda_validation_exception
    | `UsernameExistsException of username_exists_exception
    | `UserNotFoundException of user_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : admin_create_user_request) -> [])
      ~input_serializer:(fun (request : admin_create_user_request) ->
        Json_serializers.admin_create_user_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.AdminCreateUser" ~service
      ~output_deserializer:Json_deserializers.admin_create_user_response_of_yojson
      ~error_deserializer

  let request context (request : admin_create_user_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : admin_create_user_request) =
    Smaws_Lib.Direct.call context operation request
end

module AdminDeleteUser = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UserNotFoundException of user_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : admin_delete_user_request) -> [])
      ~input_serializer:(fun (request : admin_delete_user_request) ->
        Json_serializers.admin_delete_user_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.AdminDeleteUser" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : admin_delete_user_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : admin_delete_user_request) =
    Smaws_Lib.Direct.call context operation request
end

module AdminDeleteUserAttributes = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UserNotFoundException of user_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : admin_delete_user_attributes_request) -> [])
      ~input_serializer:(fun (request : admin_delete_user_attributes_request) ->
        Json_serializers.admin_delete_user_attributes_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.AdminDeleteUserAttributes" ~service
      ~output_deserializer:Json_deserializers.admin_delete_user_attributes_response_of_yojson
      ~error_deserializer

  let request context (request : admin_delete_user_attributes_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : admin_delete_user_attributes_request) =
    Smaws_Lib.Direct.call context operation request
end

module AdminDisableProviderForUser = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AliasExistsException of alias_exists_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UserNotFoundException of user_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : admin_disable_provider_for_user_request) -> [])
      ~input_serializer:(fun (request : admin_disable_provider_for_user_request) ->
        Json_serializers.admin_disable_provider_for_user_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.AdminDisableProviderForUser" ~service
      ~output_deserializer:Json_deserializers.admin_disable_provider_for_user_response_of_yojson
      ~error_deserializer

  let request context (request : admin_disable_provider_for_user_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : admin_disable_provider_for_user_request) =
    Smaws_Lib.Direct.call context operation request
end

module AdminDisableUser = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UserNotFoundException of user_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : admin_disable_user_request) -> [])
      ~input_serializer:(fun (request : admin_disable_user_request) ->
        Json_serializers.admin_disable_user_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.AdminDisableUser" ~service
      ~output_deserializer:Json_deserializers.admin_disable_user_response_of_yojson
      ~error_deserializer

  let request context (request : admin_disable_user_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : admin_disable_user_request) =
    Smaws_Lib.Direct.call context operation request
end

module AdminEnableUser = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UserNotFoundException of user_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : admin_enable_user_request) -> [])
      ~input_serializer:(fun (request : admin_enable_user_request) ->
        Json_serializers.admin_enable_user_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.AdminEnableUser" ~service
      ~output_deserializer:Json_deserializers.admin_enable_user_response_of_yojson
      ~error_deserializer

  let request context (request : admin_enable_user_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : admin_enable_user_request) =
    Smaws_Lib.Direct.call context operation request
end

module AdminForgetDevice = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidUserPoolConfigurationException of invalid_user_pool_configuration_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UserNotFoundException of user_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : admin_forget_device_request) -> [])
      ~input_serializer:(fun (request : admin_forget_device_request) ->
        Json_serializers.admin_forget_device_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.AdminForgetDevice" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : admin_forget_device_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : admin_forget_device_request) =
    Smaws_Lib.Direct.call context operation request
end

module AdminGetDevice = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidUserPoolConfigurationException of invalid_user_pool_configuration_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : admin_get_device_request) -> [])
      ~input_serializer:(fun (request : admin_get_device_request) ->
        Json_serializers.admin_get_device_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.AdminGetDevice" ~service
      ~output_deserializer:Json_deserializers.admin_get_device_response_of_yojson
      ~error_deserializer

  let request context (request : admin_get_device_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : admin_get_device_request) =
    Smaws_Lib.Direct.call context operation request
end

module AdminGetUser = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UserNotFoundException of user_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : admin_get_user_request) -> [])
      ~input_serializer:(fun (request : admin_get_user_request) ->
        Json_serializers.admin_get_user_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.AdminGetUser" ~service
      ~output_deserializer:Json_deserializers.admin_get_user_response_of_yojson ~error_deserializer

  let request context (request : admin_get_user_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : admin_get_user_request) =
    Smaws_Lib.Direct.call context operation request
end

module AdminInitiateAuth = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidEmailRoleAccessPolicyException of invalid_email_role_access_policy_exception
    | `InvalidLambdaResponseException of invalid_lambda_response_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidSmsRoleAccessPolicyException of invalid_sms_role_access_policy_exception
    | `InvalidSmsRoleTrustRelationshipException of invalid_sms_role_trust_relationship_exception
    | `InvalidUserPoolConfigurationException of invalid_user_pool_configuration_exception
    | `MFAMethodNotFoundException of mfa_method_not_found_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `PasswordResetRequiredException of password_reset_required_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UnexpectedLambdaException of unexpected_lambda_exception
    | `UnsupportedOperationException of unsupported_operation_exception
    | `UserLambdaValidationException of user_lambda_validation_exception
    | `UserNotConfirmedException of user_not_confirmed_exception
    | `UserNotFoundException of user_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : admin_initiate_auth_request) -> [])
      ~input_serializer:(fun (request : admin_initiate_auth_request) ->
        Json_serializers.admin_initiate_auth_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.AdminInitiateAuth" ~service
      ~output_deserializer:Json_deserializers.admin_initiate_auth_response_of_yojson
      ~error_deserializer

  let request context (request : admin_initiate_auth_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : admin_initiate_auth_request) =
    Smaws_Lib.Direct.call context operation request
end

module AdminLinkProviderForUser = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AliasExistsException of alias_exists_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `LimitExceededException of limit_exceeded_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UserNotFoundException of user_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : admin_link_provider_for_user_request) -> [])
      ~input_serializer:(fun (request : admin_link_provider_for_user_request) ->
        Json_serializers.admin_link_provider_for_user_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.AdminLinkProviderForUser" ~service
      ~output_deserializer:Json_deserializers.admin_link_provider_for_user_response_of_yojson
      ~error_deserializer

  let request context (request : admin_link_provider_for_user_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : admin_link_provider_for_user_request) =
    Smaws_Lib.Direct.call context operation request
end

module AdminListDevices = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidUserPoolConfigurationException of invalid_user_pool_configuration_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : admin_list_devices_request) -> [])
      ~input_serializer:(fun (request : admin_list_devices_request) ->
        Json_serializers.admin_list_devices_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.AdminListDevices" ~service
      ~output_deserializer:Json_deserializers.admin_list_devices_response_of_yojson
      ~error_deserializer

  let request context (request : admin_list_devices_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : admin_list_devices_request) =
    Smaws_Lib.Direct.call context operation request
end

module AdminListGroupsForUser = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UserNotFoundException of user_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : admin_list_groups_for_user_request) -> [])
      ~input_serializer:(fun (request : admin_list_groups_for_user_request) ->
        Json_serializers.admin_list_groups_for_user_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.AdminListGroupsForUser" ~service
      ~output_deserializer:Json_deserializers.admin_list_groups_for_user_response_of_yojson
      ~error_deserializer

  let request context (request : admin_list_groups_for_user_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : admin_list_groups_for_user_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : admin_list_groups_for_user_request)
          (output : admin_list_groups_for_user_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : admin_list_groups_for_user_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : admin_list_groups_for_user_response) =
    match output.groups with Some items -> items | None -> []
end

module AdminListUserAuthEvents = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UserNotFoundException of user_not_found_exception
    | `UserPoolAddOnNotEnabledException of user_pool_add_on_not_enabled_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : admin_list_user_auth_events_request) -> [])
      ~input_serializer:(fun (request : admin_list_user_auth_events_request) ->
        Json_serializers.admin_list_user_auth_events_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.AdminListUserAuthEvents" ~service
      ~output_deserializer:Json_deserializers.admin_list_user_auth_events_response_of_yojson
      ~error_deserializer

  let request context (request : admin_list_user_auth_events_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : admin_list_user_auth_events_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : admin_list_user_auth_events_request)
          (output : admin_list_user_auth_events_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : admin_list_user_auth_events_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : admin_list_user_auth_events_response) =
    match output.auth_events with Some items -> items | None -> []
end

module AdminRemoveUserFromGroup = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UserNotFoundException of user_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : admin_remove_user_from_group_request) -> [])
      ~input_serializer:(fun (request : admin_remove_user_from_group_request) ->
        Json_serializers.admin_remove_user_from_group_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.AdminRemoveUserFromGroup" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : admin_remove_user_from_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : admin_remove_user_from_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module AdminResetUserPassword = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidEmailRoleAccessPolicyException of invalid_email_role_access_policy_exception
    | `InvalidLambdaResponseException of invalid_lambda_response_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidSmsRoleAccessPolicyException of invalid_sms_role_access_policy_exception
    | `InvalidSmsRoleTrustRelationshipException of invalid_sms_role_trust_relationship_exception
    | `LimitExceededException of limit_exceeded_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UnexpectedLambdaException of unexpected_lambda_exception
    | `UserLambdaValidationException of user_lambda_validation_exception
    | `UserNotFoundException of user_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : admin_reset_user_password_request) -> [])
      ~input_serializer:(fun (request : admin_reset_user_password_request) ->
        Json_serializers.admin_reset_user_password_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.AdminResetUserPassword" ~service
      ~output_deserializer:Json_deserializers.admin_reset_user_password_response_of_yojson
      ~error_deserializer

  let request context (request : admin_reset_user_password_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : admin_reset_user_password_request) =
    Smaws_Lib.Direct.call context operation request
end

module AdminRespondToAuthChallenge = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AliasExistsException of alias_exists_exception
    | `CodeMismatchException of code_mismatch_exception
    | `ExpiredCodeException of expired_code_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidEmailRoleAccessPolicyException of invalid_email_role_access_policy_exception
    | `InvalidLambdaResponseException of invalid_lambda_response_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidPasswordException of invalid_password_exception
    | `InvalidSmsRoleAccessPolicyException of invalid_sms_role_access_policy_exception
    | `InvalidSmsRoleTrustRelationshipException of invalid_sms_role_trust_relationship_exception
    | `InvalidUserPoolConfigurationException of invalid_user_pool_configuration_exception
    | `MFAMethodNotFoundException of mfa_method_not_found_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `PasswordHistoryPolicyViolationException of password_history_policy_violation_exception
    | `PasswordResetRequiredException of password_reset_required_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `SoftwareTokenMFANotFoundException of software_token_mfa_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UnexpectedLambdaException of unexpected_lambda_exception
    | `UserLambdaValidationException of user_lambda_validation_exception
    | `UserNotConfirmedException of user_not_confirmed_exception
    | `UserNotFoundException of user_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : admin_respond_to_auth_challenge_request) -> [])
      ~input_serializer:(fun (request : admin_respond_to_auth_challenge_request) ->
        Json_serializers.admin_respond_to_auth_challenge_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.AdminRespondToAuthChallenge" ~service
      ~output_deserializer:Json_deserializers.admin_respond_to_auth_challenge_response_of_yojson
      ~error_deserializer

  let request context (request : admin_respond_to_auth_challenge_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : admin_respond_to_auth_challenge_request) =
    Smaws_Lib.Direct.call context operation request
end

module AdminSetUserMFAPreference = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `PasswordResetRequiredException of password_reset_required_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `UserNotConfirmedException of user_not_confirmed_exception
    | `UserNotFoundException of user_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : admin_set_user_mfa_preference_request) -> [])
      ~input_serializer:(fun (request : admin_set_user_mfa_preference_request) ->
        Json_serializers.admin_set_user_mfa_preference_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.AdminSetUserMFAPreference" ~service
      ~output_deserializer:Json_deserializers.admin_set_user_mfa_preference_response_of_yojson
      ~error_deserializer

  let request context (request : admin_set_user_mfa_preference_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : admin_set_user_mfa_preference_request) =
    Smaws_Lib.Direct.call context operation request
end

module AdminSetUserPassword = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidPasswordException of invalid_password_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `PasswordHistoryPolicyViolationException of password_history_policy_violation_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UserNotFoundException of user_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : admin_set_user_password_request) -> [])
      ~input_serializer:(fun (request : admin_set_user_password_request) ->
        Json_serializers.admin_set_user_password_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.AdminSetUserPassword" ~service
      ~output_deserializer:Json_deserializers.admin_set_user_password_response_of_yojson
      ~error_deserializer

  let request context (request : admin_set_user_password_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : admin_set_user_password_request) =
    Smaws_Lib.Direct.call context operation request
end

module AdminSetUserSettings = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `UserNotFoundException of user_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : admin_set_user_settings_request) -> [])
      ~input_serializer:(fun (request : admin_set_user_settings_request) ->
        Json_serializers.admin_set_user_settings_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.AdminSetUserSettings" ~service
      ~output_deserializer:Json_deserializers.admin_set_user_settings_response_of_yojson
      ~error_deserializer

  let request context (request : admin_set_user_settings_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : admin_set_user_settings_request) =
    Smaws_Lib.Direct.call context operation request
end

module AdminUpdateAuthEventFeedback = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UserNotFoundException of user_not_found_exception
    | `UserPoolAddOnNotEnabledException of user_pool_add_on_not_enabled_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : admin_update_auth_event_feedback_request) -> [])
      ~input_serializer:(fun (request : admin_update_auth_event_feedback_request) ->
        Json_serializers.admin_update_auth_event_feedback_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.AdminUpdateAuthEventFeedback" ~service
      ~output_deserializer:Json_deserializers.admin_update_auth_event_feedback_response_of_yojson
      ~error_deserializer

  let request context (request : admin_update_auth_event_feedback_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : admin_update_auth_event_feedback_request) =
    Smaws_Lib.Direct.call context operation request
end

module AdminUpdateDeviceStatus = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidUserPoolConfigurationException of invalid_user_pool_configuration_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UserNotFoundException of user_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : admin_update_device_status_request) -> [])
      ~input_serializer:(fun (request : admin_update_device_status_request) ->
        Json_serializers.admin_update_device_status_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.AdminUpdateDeviceStatus" ~service
      ~output_deserializer:Json_deserializers.admin_update_device_status_response_of_yojson
      ~error_deserializer

  let request context (request : admin_update_device_status_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : admin_update_device_status_request) =
    Smaws_Lib.Direct.call context operation request
end

module AdminUpdateUserAttributes = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AliasExistsException of alias_exists_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidEmailRoleAccessPolicyException of invalid_email_role_access_policy_exception
    | `InvalidLambdaResponseException of invalid_lambda_response_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidSmsRoleAccessPolicyException of invalid_sms_role_access_policy_exception
    | `InvalidSmsRoleTrustRelationshipException of invalid_sms_role_trust_relationship_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UnexpectedLambdaException of unexpected_lambda_exception
    | `UserLambdaValidationException of user_lambda_validation_exception
    | `UserNotFoundException of user_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : admin_update_user_attributes_request) -> [])
      ~input_serializer:(fun (request : admin_update_user_attributes_request) ->
        Json_serializers.admin_update_user_attributes_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.AdminUpdateUserAttributes" ~service
      ~output_deserializer:Json_deserializers.admin_update_user_attributes_response_of_yojson
      ~error_deserializer

  let request context (request : admin_update_user_attributes_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : admin_update_user_attributes_request) =
    Smaws_Lib.Direct.call context operation request
end

module AdminUserGlobalSignOut = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UserNotFoundException of user_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : admin_user_global_sign_out_request) -> [])
      ~input_serializer:(fun (request : admin_user_global_sign_out_request) ->
        Json_serializers.admin_user_global_sign_out_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.AdminUserGlobalSignOut" ~service
      ~output_deserializer:Json_deserializers.admin_user_global_sign_out_response_of_yojson
      ~error_deserializer

  let request context (request : admin_user_global_sign_out_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : admin_user_global_sign_out_request) =
    Smaws_Lib.Direct.call context operation request
end

module AssociateSoftwareToken = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConcurrentModificationException of concurrent_modification_exception
    | `ForbiddenException of forbidden_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `SoftwareTokenMFANotFoundException of software_token_mfa_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : associate_software_token_request) -> [])
      ~input_serializer:(fun (request : associate_software_token_request) ->
        Json_serializers.associate_software_token_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.AssociateSoftwareToken" ~service
      ~output_deserializer:Json_deserializers.associate_software_token_response_of_yojson
      ~error_deserializer

  let request context (request : associate_software_token_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : associate_software_token_request) =
    Smaws_Lib.Direct.call context operation request
end

module ChangePassword = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ForbiddenException of forbidden_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidPasswordException of invalid_password_exception
    | `LimitExceededException of limit_exceeded_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `PasswordHistoryPolicyViolationException of password_history_policy_violation_exception
    | `PasswordResetRequiredException of password_reset_required_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UserNotConfirmedException of user_not_confirmed_exception
    | `UserNotFoundException of user_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : change_password_request) -> [])
      ~input_serializer:(fun (request : change_password_request) ->
        Json_serializers.change_password_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.ChangePassword" ~service
      ~output_deserializer:Json_deserializers.change_password_response_of_yojson ~error_deserializer

  let request context (request : change_password_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : change_password_request) =
    Smaws_Lib.Direct.call context operation request
end

module CompleteWebAuthnRegistration = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ForbiddenException of forbidden_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `LimitExceededException of limit_exceeded_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `PasswordResetRequiredException of password_reset_required_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `WebAuthnChallengeNotFoundException of web_authn_challenge_not_found_exception
    | `WebAuthnClientMismatchException of web_authn_client_mismatch_exception
    | `WebAuthnCredentialNotSupportedException of web_authn_credential_not_supported_exception
    | `WebAuthnNotEnabledException of web_authn_not_enabled_exception
    | `WebAuthnOriginNotAllowedException of web_authn_origin_not_allowed_exception
    | `WebAuthnRelyingPartyMismatchException of web_authn_relying_party_mismatch_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : complete_web_authn_registration_request) -> [])
      ~input_serializer:(fun (request : complete_web_authn_registration_request) ->
        Json_serializers.complete_web_authn_registration_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.CompleteWebAuthnRegistration" ~service
      ~output_deserializer:Json_deserializers.complete_web_authn_registration_response_of_yojson
      ~error_deserializer

  let request context (request : complete_web_authn_registration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : complete_web_authn_registration_request) =
    Smaws_Lib.Direct.call context operation request
end

module ConfirmDevice = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DeviceKeyExistsException of device_key_exists_exception
    | `ForbiddenException of forbidden_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidLambdaResponseException of invalid_lambda_response_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidPasswordException of invalid_password_exception
    | `InvalidUserPoolConfigurationException of invalid_user_pool_configuration_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `PasswordResetRequiredException of password_reset_required_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UsernameExistsException of username_exists_exception
    | `UserNotConfirmedException of user_not_confirmed_exception
    | `UserNotFoundException of user_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : confirm_device_request) -> [])
      ~input_serializer:(fun (request : confirm_device_request) ->
        Json_serializers.confirm_device_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.ConfirmDevice" ~service
      ~output_deserializer:Json_deserializers.confirm_device_response_of_yojson ~error_deserializer

  let request context (request : confirm_device_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : confirm_device_request) =
    Smaws_Lib.Direct.call context operation request
end

module ConfirmForgotPassword = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `CodeMismatchException of code_mismatch_exception
    | `ExpiredCodeException of expired_code_exception
    | `ForbiddenException of forbidden_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidLambdaResponseException of invalid_lambda_response_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidPasswordException of invalid_password_exception
    | `LimitExceededException of limit_exceeded_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `PasswordHistoryPolicyViolationException of password_history_policy_violation_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyFailedAttemptsException of too_many_failed_attempts_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UnexpectedLambdaException of unexpected_lambda_exception
    | `UserLambdaValidationException of user_lambda_validation_exception
    | `UserNotConfirmedException of user_not_confirmed_exception
    | `UserNotFoundException of user_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : confirm_forgot_password_request) -> [])
      ~input_serializer:(fun (request : confirm_forgot_password_request) ->
        Json_serializers.confirm_forgot_password_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.ConfirmForgotPassword" ~service
      ~output_deserializer:Json_deserializers.confirm_forgot_password_response_of_yojson
      ~error_deserializer

  let request context (request : confirm_forgot_password_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : confirm_forgot_password_request) =
    Smaws_Lib.Direct.call context operation request
end

module ConfirmSignUp = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AliasExistsException of alias_exists_exception
    | `CodeMismatchException of code_mismatch_exception
    | `ExpiredCodeException of expired_code_exception
    | `ForbiddenException of forbidden_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidLambdaResponseException of invalid_lambda_response_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `LimitExceededException of limit_exceeded_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyFailedAttemptsException of too_many_failed_attempts_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UnexpectedLambdaException of unexpected_lambda_exception
    | `UserLambdaValidationException of user_lambda_validation_exception
    | `UserNotFoundException of user_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : confirm_sign_up_request) -> [])
      ~input_serializer:(fun (request : confirm_sign_up_request) ->
        Json_serializers.confirm_sign_up_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.ConfirmSignUp" ~service
      ~output_deserializer:Json_deserializers.confirm_sign_up_response_of_yojson ~error_deserializer

  let request context (request : confirm_sign_up_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : confirm_sign_up_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateGroup = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `GroupExistsException of group_exists_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `LimitExceededException of limit_exceeded_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_group_request) -> [])
      ~input_serializer:(fun (request : create_group_request) ->
        Json_serializers.create_group_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.CreateGroup" ~service
      ~output_deserializer:Json_deserializers.create_group_response_of_yojson ~error_deserializer

  let request context (request : create_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateIdentityProvider = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DuplicateProviderException of duplicate_provider_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `LimitExceededException of limit_exceeded_exception
    | `NotAuthorizedException of not_authorized_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_identity_provider_request) -> [])
      ~input_serializer:(fun (request : create_identity_provider_request) ->
        Json_serializers.create_identity_provider_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.CreateIdentityProvider" ~service
      ~output_deserializer:Json_deserializers.create_identity_provider_response_of_yojson
      ~error_deserializer

  let request context (request : create_identity_provider_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_identity_provider_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateManagedLoginBranding = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConcurrentModificationException of concurrent_modification_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ManagedLoginBrandingExistsException of managed_login_branding_exists_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_managed_login_branding_request) -> [])
      ~input_serializer:(fun (request : create_managed_login_branding_request) ->
        Json_serializers.create_managed_login_branding_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.CreateManagedLoginBranding" ~service
      ~output_deserializer:Json_deserializers.create_managed_login_branding_response_of_yojson
      ~error_deserializer

  let request context (request : create_managed_login_branding_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_managed_login_branding_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateResourceServer = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `LimitExceededException of limit_exceeded_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_resource_server_request) -> [])
      ~input_serializer:(fun (request : create_resource_server_request) ->
        Json_serializers.create_resource_server_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.CreateResourceServer" ~service
      ~output_deserializer:Json_deserializers.create_resource_server_response_of_yojson
      ~error_deserializer

  let request context (request : create_resource_server_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_resource_server_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateTerms = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConcurrentModificationException of concurrent_modification_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `LimitExceededException of limit_exceeded_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TermsExistsException of terms_exists_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_terms_request) -> [])
      ~input_serializer:(fun (request : create_terms_request) ->
        Json_serializers.create_terms_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.CreateTerms" ~service
      ~output_deserializer:Json_deserializers.create_terms_response_of_yojson ~error_deserializer

  let request context (request : create_terms_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_terms_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateUserImportJob = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `LimitExceededException of limit_exceeded_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `PreconditionNotMetException of precondition_not_met_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_user_import_job_request) -> [])
      ~input_serializer:(fun (request : create_user_import_job_request) ->
        Json_serializers.create_user_import_job_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.CreateUserImportJob" ~service
      ~output_deserializer:Json_deserializers.create_user_import_job_response_of_yojson
      ~error_deserializer

  let request context (request : create_user_import_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_user_import_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateUserPool = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `FeatureUnavailableInTierException of feature_unavailable_in_tier_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidEmailRoleAccessPolicyException of invalid_email_role_access_policy_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidSmsRoleAccessPolicyException of invalid_sms_role_access_policy_exception
    | `InvalidSmsRoleTrustRelationshipException of invalid_sms_role_trust_relationship_exception
    | `LimitExceededException of limit_exceeded_exception
    | `NotAuthorizedException of not_authorized_exception
    | `TierChangeNotAllowedException of tier_change_not_allowed_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UserPoolTaggingException of user_pool_tagging_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_user_pool_request) -> [])
      ~input_serializer:(fun (request : create_user_pool_request) ->
        Json_serializers.create_user_pool_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.CreateUserPool" ~service
      ~output_deserializer:Json_deserializers.create_user_pool_response_of_yojson
      ~error_deserializer

  let request context (request : create_user_pool_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_user_pool_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateUserPoolClient = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `FeatureUnavailableInTierException of feature_unavailable_in_tier_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidOAuthFlowException of invalid_o_auth_flow_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `LimitExceededException of limit_exceeded_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ScopeDoesNotExistException of scope_does_not_exist_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_user_pool_client_request) -> [])
      ~input_serializer:(fun (request : create_user_pool_client_request) ->
        Json_serializers.create_user_pool_client_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.CreateUserPoolClient" ~service
      ~output_deserializer:Json_deserializers.create_user_pool_client_response_of_yojson
      ~error_deserializer

  let request context (request : create_user_pool_client_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_user_pool_client_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateUserPoolDomain = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConcurrentModificationException of concurrent_modification_exception
    | `FeatureUnavailableInTierException of feature_unavailable_in_tier_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `LimitExceededException of limit_exceeded_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_user_pool_domain_request) -> [])
      ~input_serializer:(fun (request : create_user_pool_domain_request) ->
        Json_serializers.create_user_pool_domain_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.CreateUserPoolDomain" ~service
      ~output_deserializer:Json_deserializers.create_user_pool_domain_response_of_yojson
      ~error_deserializer

  let request context (request : create_user_pool_domain_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_user_pool_domain_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateUserPoolReplica = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `FeatureUnavailableInTierException of feature_unavailable_in_tier_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `LimitExceededException of limit_exceeded_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UserPoolTaggingException of user_pool_tagging_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_user_pool_replica_request) -> [])
      ~input_serializer:(fun (request : create_user_pool_replica_request) ->
        Json_serializers.create_user_pool_replica_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.CreateUserPoolReplica" ~service
      ~output_deserializer:Json_deserializers.create_user_pool_replica_response_of_yojson
      ~error_deserializer

  let request context (request : create_user_pool_replica_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_user_pool_replica_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteGroup = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_group_request) -> [])
      ~input_serializer:(fun (request : delete_group_request) ->
        Json_serializers.delete_group_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.DeleteGroup" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteIdentityProvider = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConcurrentModificationException of concurrent_modification_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UnsupportedIdentityProviderException of unsupported_identity_provider_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_identity_provider_request) -> [])
      ~input_serializer:(fun (request : delete_identity_provider_request) ->
        Json_serializers.delete_identity_provider_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.DeleteIdentityProvider" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_identity_provider_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_identity_provider_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteManagedLoginBranding = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConcurrentModificationException of concurrent_modification_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_managed_login_branding_request) -> [])
      ~input_serializer:(fun (request : delete_managed_login_branding_request) ->
        Json_serializers.delete_managed_login_branding_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.DeleteManagedLoginBranding" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_managed_login_branding_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_managed_login_branding_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteResourceServer = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_resource_server_request) -> [])
      ~input_serializer:(fun (request : delete_resource_server_request) ->
        Json_serializers.delete_resource_server_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.DeleteResourceServer" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_resource_server_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_resource_server_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteTerms = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConcurrentModificationException of concurrent_modification_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_terms_request) -> [])
      ~input_serializer:(fun (request : delete_terms_request) ->
        Json_serializers.delete_terms_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.DeleteTerms" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_terms_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_terms_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteUser = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ForbiddenException of forbidden_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `PasswordResetRequiredException of password_reset_required_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UserNotConfirmedException of user_not_confirmed_exception
    | `UserNotFoundException of user_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_user_request) -> [])
      ~input_serializer:(fun (request : delete_user_request) ->
        Json_serializers.delete_user_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.DeleteUser" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_user_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_user_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteUserAttributes = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ForbiddenException of forbidden_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `PasswordResetRequiredException of password_reset_required_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UserNotConfirmedException of user_not_confirmed_exception
    | `UserNotFoundException of user_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_user_attributes_request) -> [])
      ~input_serializer:(fun (request : delete_user_attributes_request) ->
        Json_serializers.delete_user_attributes_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.DeleteUserAttributes" ~service
      ~output_deserializer:Json_deserializers.delete_user_attributes_response_of_yojson
      ~error_deserializer

  let request context (request : delete_user_attributes_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_user_attributes_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteUserPool = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UserImportInProgressException of user_import_in_progress_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_user_pool_request) -> [])
      ~input_serializer:(fun (request : delete_user_pool_request) ->
        Json_serializers.delete_user_pool_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.DeleteUserPool" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_user_pool_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_user_pool_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteUserPoolClient = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConcurrentModificationException of concurrent_modification_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_user_pool_client_request) -> [])
      ~input_serializer:(fun (request : delete_user_pool_client_request) ->
        Json_serializers.delete_user_pool_client_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.DeleteUserPoolClient" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_user_pool_client_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_user_pool_client_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteUserPoolClientSecret = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_user_pool_client_secret_request) -> [])
      ~input_serializer:(fun (request : delete_user_pool_client_secret_request) ->
        Json_serializers.delete_user_pool_client_secret_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.DeleteUserPoolClientSecret" ~service
      ~output_deserializer:Json_deserializers.delete_user_pool_client_secret_response_of_yojson
      ~error_deserializer

  let request context (request : delete_user_pool_client_secret_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_user_pool_client_secret_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteUserPoolDomain = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConcurrentModificationException of concurrent_modification_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_user_pool_domain_request) -> [])
      ~input_serializer:(fun (request : delete_user_pool_domain_request) ->
        Json_serializers.delete_user_pool_domain_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.DeleteUserPoolDomain" ~service
      ~output_deserializer:Json_deserializers.delete_user_pool_domain_response_of_yojson
      ~error_deserializer

  let request context (request : delete_user_pool_domain_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_user_pool_domain_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteUserPoolReplica = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_user_pool_replica_request) -> [])
      ~input_serializer:(fun (request : delete_user_pool_replica_request) ->
        Json_serializers.delete_user_pool_replica_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.DeleteUserPoolReplica" ~service
      ~output_deserializer:Json_deserializers.delete_user_pool_replica_response_of_yojson
      ~error_deserializer

  let request context (request : delete_user_pool_replica_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_user_pool_replica_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteWebAuthnCredential = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ForbiddenException of forbidden_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `LimitExceededException of limit_exceeded_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `PasswordResetRequiredException of password_reset_required_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_web_authn_credential_request) -> [])
      ~input_serializer:(fun (request : delete_web_authn_credential_request) ->
        Json_serializers.delete_web_authn_credential_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.DeleteWebAuthnCredential" ~service
      ~output_deserializer:Json_deserializers.delete_web_authn_credential_response_of_yojson
      ~error_deserializer

  let request context (request : delete_web_authn_credential_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_web_authn_credential_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeIdentityProvider = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_identity_provider_request) -> [])
      ~input_serializer:(fun (request : describe_identity_provider_request) ->
        Json_serializers.describe_identity_provider_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.DescribeIdentityProvider" ~service
      ~output_deserializer:Json_deserializers.describe_identity_provider_response_of_yojson
      ~error_deserializer

  let request context (request : describe_identity_provider_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_identity_provider_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeManagedLoginBranding = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_managed_login_branding_request) -> [])
      ~input_serializer:(fun (request : describe_managed_login_branding_request) ->
        Json_serializers.describe_managed_login_branding_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.DescribeManagedLoginBranding" ~service
      ~output_deserializer:Json_deserializers.describe_managed_login_branding_response_of_yojson
      ~error_deserializer

  let request context (request : describe_managed_login_branding_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_managed_login_branding_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeManagedLoginBrandingByClient = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_managed_login_branding_by_client_request) -> [])
      ~input_serializer:(fun (request : describe_managed_login_branding_by_client_request) ->
        Json_serializers.describe_managed_login_branding_by_client_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.DescribeManagedLoginBrandingByClient" ~service
      ~output_deserializer:
        Json_deserializers.describe_managed_login_branding_by_client_response_of_yojson
      ~error_deserializer

  let request context (request : describe_managed_login_branding_by_client_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_managed_login_branding_by_client_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeResourceServer = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_resource_server_request) -> [])
      ~input_serializer:(fun (request : describe_resource_server_request) ->
        Json_serializers.describe_resource_server_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.DescribeResourceServer" ~service
      ~output_deserializer:Json_deserializers.describe_resource_server_response_of_yojson
      ~error_deserializer

  let request context (request : describe_resource_server_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_resource_server_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeRiskConfiguration = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UserPoolAddOnNotEnabledException of user_pool_add_on_not_enabled_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_risk_configuration_request) -> [])
      ~input_serializer:(fun (request : describe_risk_configuration_request) ->
        Json_serializers.describe_risk_configuration_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.DescribeRiskConfiguration" ~service
      ~output_deserializer:Json_deserializers.describe_risk_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : describe_risk_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_risk_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeTerms = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_terms_request) -> [])
      ~input_serializer:(fun (request : describe_terms_request) ->
        Json_serializers.describe_terms_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.DescribeTerms" ~service
      ~output_deserializer:Json_deserializers.describe_terms_response_of_yojson ~error_deserializer

  let request context (request : describe_terms_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_terms_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeUserImportJob = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_user_import_job_request) -> [])
      ~input_serializer:(fun (request : describe_user_import_job_request) ->
        Json_serializers.describe_user_import_job_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.DescribeUserImportJob" ~service
      ~output_deserializer:Json_deserializers.describe_user_import_job_response_of_yojson
      ~error_deserializer

  let request context (request : describe_user_import_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_user_import_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeUserPool = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UserPoolTaggingException of user_pool_tagging_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_user_pool_request) -> [])
      ~input_serializer:(fun (request : describe_user_pool_request) ->
        Json_serializers.describe_user_pool_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.DescribeUserPool" ~service
      ~output_deserializer:Json_deserializers.describe_user_pool_response_of_yojson
      ~error_deserializer

  let request context (request : describe_user_pool_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_user_pool_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeUserPoolClient = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_user_pool_client_request) -> [])
      ~input_serializer:(fun (request : describe_user_pool_client_request) ->
        Json_serializers.describe_user_pool_client_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.DescribeUserPoolClient" ~service
      ~output_deserializer:Json_deserializers.describe_user_pool_client_response_of_yojson
      ~error_deserializer

  let request context (request : describe_user_pool_client_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_user_pool_client_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeUserPoolDomain = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_user_pool_domain_request) -> [])
      ~input_serializer:(fun (request : describe_user_pool_domain_request) ->
        Json_serializers.describe_user_pool_domain_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.DescribeUserPoolDomain" ~service
      ~output_deserializer:Json_deserializers.describe_user_pool_domain_response_of_yojson
      ~error_deserializer

  let request context (request : describe_user_pool_domain_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_user_pool_domain_request) =
    Smaws_Lib.Direct.call context operation request
end

module ForgetDevice = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ForbiddenException of forbidden_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidUserPoolConfigurationException of invalid_user_pool_configuration_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `PasswordResetRequiredException of password_reset_required_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UserNotConfirmedException of user_not_confirmed_exception
    | `UserNotFoundException of user_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : forget_device_request) -> [])
      ~input_serializer:(fun (request : forget_device_request) ->
        Json_serializers.forget_device_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.ForgetDevice" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : forget_device_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : forget_device_request) =
    Smaws_Lib.Direct.call context operation request
end

module ForgotPassword = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `CodeDeliveryFailureException of code_delivery_failure_exception
    | `ForbiddenException of forbidden_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidEmailRoleAccessPolicyException of invalid_email_role_access_policy_exception
    | `InvalidLambdaResponseException of invalid_lambda_response_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidSmsRoleAccessPolicyException of invalid_sms_role_access_policy_exception
    | `InvalidSmsRoleTrustRelationshipException of invalid_sms_role_trust_relationship_exception
    | `LimitExceededException of limit_exceeded_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UnexpectedLambdaException of unexpected_lambda_exception
    | `UserLambdaValidationException of user_lambda_validation_exception
    | `UserNotFoundException of user_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : forgot_password_request) -> [])
      ~input_serializer:(fun (request : forgot_password_request) ->
        Json_serializers.forgot_password_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.ForgotPassword" ~service
      ~output_deserializer:Json_deserializers.forgot_password_response_of_yojson ~error_deserializer

  let request context (request : forgot_password_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : forgot_password_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetCSVHeader = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_csv_header_request) -> [])
      ~input_serializer:(fun (request : get_csv_header_request) ->
        Json_serializers.get_csv_header_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.GetCSVHeader" ~service
      ~output_deserializer:Json_deserializers.get_csv_header_response_of_yojson ~error_deserializer

  let request context (request : get_csv_header_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_csv_header_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetDevice = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ForbiddenException of forbidden_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidUserPoolConfigurationException of invalid_user_pool_configuration_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `PasswordResetRequiredException of password_reset_required_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UserNotConfirmedException of user_not_confirmed_exception
    | `UserNotFoundException of user_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_device_request) -> [])
      ~input_serializer:(fun (request : get_device_request) ->
        Json_serializers.get_device_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.GetDevice" ~service
      ~output_deserializer:Json_deserializers.get_device_response_of_yojson ~error_deserializer

  let request context (request : get_device_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_device_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetGroup = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_group_request) -> [])
      ~input_serializer:(fun (request : get_group_request) ->
        Json_serializers.get_group_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.GetGroup" ~service
      ~output_deserializer:Json_deserializers.get_group_response_of_yojson ~error_deserializer

  let request context (request : get_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetIdentityProviderByIdentifier = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_identity_provider_by_identifier_request) -> [])
      ~input_serializer:(fun (request : get_identity_provider_by_identifier_request) ->
        Json_serializers.get_identity_provider_by_identifier_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.GetIdentityProviderByIdentifier" ~service
      ~output_deserializer:Json_deserializers.get_identity_provider_by_identifier_response_of_yojson
      ~error_deserializer

  let request context (request : get_identity_provider_by_identifier_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_identity_provider_by_identifier_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetLogDeliveryConfiguration = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_log_delivery_configuration_request) -> [])
      ~input_serializer:(fun (request : get_log_delivery_configuration_request) ->
        Json_serializers.get_log_delivery_configuration_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.GetLogDeliveryConfiguration" ~service
      ~output_deserializer:Json_deserializers.get_log_delivery_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : get_log_delivery_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_log_delivery_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetProvisionedLimit = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_provisioned_limit_request) -> [])
      ~input_serializer:(fun (request : get_provisioned_limit_request) ->
        Json_serializers.get_provisioned_limit_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.GetProvisionedLimit" ~service
      ~output_deserializer:Json_deserializers.get_provisioned_limit_response_of_yojson
      ~error_deserializer

  let request context (request : get_provisioned_limit_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_provisioned_limit_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetSigningCertificate = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_signing_certificate_request) -> [])
      ~input_serializer:(fun (request : get_signing_certificate_request) ->
        Json_serializers.get_signing_certificate_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.GetSigningCertificate" ~service
      ~output_deserializer:Json_deserializers.get_signing_certificate_response_of_yojson
      ~error_deserializer

  let request context (request : get_signing_certificate_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_signing_certificate_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetTokensFromRefreshToken = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ForbiddenException of forbidden_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidLambdaResponseException of invalid_lambda_response_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `RefreshTokenReuseException of refresh_token_reuse_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UnexpectedLambdaException of unexpected_lambda_exception
    | `UserLambdaValidationException of user_lambda_validation_exception
    | `UserNotFoundException of user_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_tokens_from_refresh_token_request) -> [])
      ~input_serializer:(fun (request : get_tokens_from_refresh_token_request) ->
        Json_serializers.get_tokens_from_refresh_token_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.GetTokensFromRefreshToken" ~service
      ~output_deserializer:Json_deserializers.get_tokens_from_refresh_token_response_of_yojson
      ~error_deserializer

  let request context (request : get_tokens_from_refresh_token_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_tokens_from_refresh_token_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetUICustomization = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_ui_customization_request) -> [])
      ~input_serializer:(fun (request : get_ui_customization_request) ->
        Json_serializers.get_ui_customization_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.GetUICustomization" ~service
      ~output_deserializer:Json_deserializers.get_ui_customization_response_of_yojson
      ~error_deserializer

  let request context (request : get_ui_customization_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_ui_customization_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetUser = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ForbiddenException of forbidden_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `PasswordResetRequiredException of password_reset_required_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UserNotConfirmedException of user_not_confirmed_exception
    | `UserNotFoundException of user_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_user_request) -> [])
      ~input_serializer:(fun (request : get_user_request) ->
        Json_serializers.get_user_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.GetUser" ~service
      ~output_deserializer:Json_deserializers.get_user_response_of_yojson ~error_deserializer

  let request context (request : get_user_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_user_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetUserAttributeVerificationCode = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `CodeDeliveryFailureException of code_delivery_failure_exception
    | `ForbiddenException of forbidden_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidEmailRoleAccessPolicyException of invalid_email_role_access_policy_exception
    | `InvalidLambdaResponseException of invalid_lambda_response_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidSmsRoleAccessPolicyException of invalid_sms_role_access_policy_exception
    | `InvalidSmsRoleTrustRelationshipException of invalid_sms_role_trust_relationship_exception
    | `LimitExceededException of limit_exceeded_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `PasswordResetRequiredException of password_reset_required_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UnexpectedLambdaException of unexpected_lambda_exception
    | `UserLambdaValidationException of user_lambda_validation_exception
    | `UserNotConfirmedException of user_not_confirmed_exception
    | `UserNotFoundException of user_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_user_attribute_verification_code_request) -> [])
      ~input_serializer:(fun (request : get_user_attribute_verification_code_request) ->
        Json_serializers.get_user_attribute_verification_code_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.GetUserAttributeVerificationCode" ~service
      ~output_deserializer:
        Json_deserializers.get_user_attribute_verification_code_response_of_yojson
      ~error_deserializer

  let request context (request : get_user_attribute_verification_code_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_user_attribute_verification_code_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetUserAuthFactors = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ForbiddenException of forbidden_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `PasswordResetRequiredException of password_reset_required_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UserNotConfirmedException of user_not_confirmed_exception
    | `UserNotFoundException of user_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_user_auth_factors_request) -> [])
      ~input_serializer:(fun (request : get_user_auth_factors_request) ->
        Json_serializers.get_user_auth_factors_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.GetUserAuthFactors" ~service
      ~output_deserializer:Json_deserializers.get_user_auth_factors_response_of_yojson
      ~error_deserializer

  let request context (request : get_user_auth_factors_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_user_auth_factors_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetUserPoolMfaConfig = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_user_pool_mfa_config_request) -> [])
      ~input_serializer:(fun (request : get_user_pool_mfa_config_request) ->
        Json_serializers.get_user_pool_mfa_config_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.GetUserPoolMfaConfig" ~service
      ~output_deserializer:Json_deserializers.get_user_pool_mfa_config_response_of_yojson
      ~error_deserializer

  let request context (request : get_user_pool_mfa_config_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_user_pool_mfa_config_request) =
    Smaws_Lib.Direct.call context operation request
end

module GlobalSignOut = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ForbiddenException of forbidden_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `PasswordResetRequiredException of password_reset_required_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UserNotConfirmedException of user_not_confirmed_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : global_sign_out_request) -> [])
      ~input_serializer:(fun (request : global_sign_out_request) ->
        Json_serializers.global_sign_out_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.GlobalSignOut" ~service
      ~output_deserializer:Json_deserializers.global_sign_out_response_of_yojson ~error_deserializer

  let request context (request : global_sign_out_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : global_sign_out_request) =
    Smaws_Lib.Direct.call context operation request
end

module InitiateAuth = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ForbiddenException of forbidden_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidEmailRoleAccessPolicyException of invalid_email_role_access_policy_exception
    | `InvalidLambdaResponseException of invalid_lambda_response_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidSmsRoleAccessPolicyException of invalid_sms_role_access_policy_exception
    | `InvalidSmsRoleTrustRelationshipException of invalid_sms_role_trust_relationship_exception
    | `InvalidUserPoolConfigurationException of invalid_user_pool_configuration_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `PasswordResetRequiredException of password_reset_required_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UnexpectedLambdaException of unexpected_lambda_exception
    | `UnsupportedOperationException of unsupported_operation_exception
    | `UserLambdaValidationException of user_lambda_validation_exception
    | `UserNotConfirmedException of user_not_confirmed_exception
    | `UserNotFoundException of user_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : initiate_auth_request) -> [])
      ~input_serializer:(fun (request : initiate_auth_request) ->
        Json_serializers.initiate_auth_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.InitiateAuth" ~service
      ~output_deserializer:Json_deserializers.initiate_auth_response_of_yojson ~error_deserializer

  let request context (request : initiate_auth_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : initiate_auth_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListDevices = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ForbiddenException of forbidden_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidUserPoolConfigurationException of invalid_user_pool_configuration_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `PasswordResetRequiredException of password_reset_required_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UserNotConfirmedException of user_not_confirmed_exception
    | `UserNotFoundException of user_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_devices_request) -> [])
      ~input_serializer:(fun (request : list_devices_request) ->
        Json_serializers.list_devices_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.ListDevices" ~service
      ~output_deserializer:Json_deserializers.list_devices_response_of_yojson ~error_deserializer

  let request context (request : list_devices_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_devices_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListGroups = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_groups_request) -> [])
      ~input_serializer:(fun (request : list_groups_request) ->
        Json_serializers.list_groups_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.ListGroups" ~service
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

  let items (output : list_groups_response) =
    match output.groups with Some items -> items | None -> []
end

module ListIdentityProviders = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_identity_providers_request) -> [])
      ~input_serializer:(fun (request : list_identity_providers_request) ->
        Json_serializers.list_identity_providers_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.ListIdentityProviders" ~service
      ~output_deserializer:Json_deserializers.list_identity_providers_response_of_yojson
      ~error_deserializer

  let request context (request : list_identity_providers_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_identity_providers_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_identity_providers_request)
          (output : list_identity_providers_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_identity_providers_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_identity_providers_response) =
    match Some output.providers with Some items -> items | None -> []
end

module ListResourceServers = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_resource_servers_request) -> [])
      ~input_serializer:(fun (request : list_resource_servers_request) ->
        Json_serializers.list_resource_servers_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.ListResourceServers" ~service
      ~output_deserializer:Json_deserializers.list_resource_servers_response_of_yojson
      ~error_deserializer

  let request context (request : list_resource_servers_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_resource_servers_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_resource_servers_request) (output : list_resource_servers_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_resource_servers_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_resource_servers_response) =
    match Some output.resource_servers with Some items -> items | None -> []
end

module ListTagsForResource = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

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
      ~shape_name:"AWSCognitoIdentityProviderService.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_response_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListTerms = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_terms_request) -> [])
      ~input_serializer:(fun (request : list_terms_request) ->
        Json_serializers.list_terms_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.ListTerms" ~service
      ~output_deserializer:Json_deserializers.list_terms_response_of_yojson ~error_deserializer

  let request context (request : list_terms_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_terms_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListUserImportJobs = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_user_import_jobs_request) -> [])
      ~input_serializer:(fun (request : list_user_import_jobs_request) ->
        Json_serializers.list_user_import_jobs_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.ListUserImportJobs" ~service
      ~output_deserializer:Json_deserializers.list_user_import_jobs_response_of_yojson
      ~error_deserializer

  let request context (request : list_user_import_jobs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_user_import_jobs_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListUserPoolClientSecrets = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_user_pool_client_secrets_request) -> [])
      ~input_serializer:(fun (request : list_user_pool_client_secrets_request) ->
        Json_serializers.list_user_pool_client_secrets_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.ListUserPoolClientSecrets" ~service
      ~output_deserializer:Json_deserializers.list_user_pool_client_secrets_response_of_yojson
      ~error_deserializer

  let request context (request : list_user_pool_client_secrets_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_user_pool_client_secrets_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListUserPoolClients = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_user_pool_clients_request) -> [])
      ~input_serializer:(fun (request : list_user_pool_clients_request) ->
        Json_serializers.list_user_pool_clients_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.ListUserPoolClients" ~service
      ~output_deserializer:Json_deserializers.list_user_pool_clients_response_of_yojson
      ~error_deserializer

  let request context (request : list_user_pool_clients_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_user_pool_clients_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_user_pool_clients_request) (output : list_user_pool_clients_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_user_pool_clients_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_user_pool_clients_response) =
    match output.user_pool_clients with Some items -> items | None -> []
end

module ListUserPoolReplicas = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_user_pool_replicas_request) -> [])
      ~input_serializer:(fun (request : list_user_pool_replicas_request) ->
        Json_serializers.list_user_pool_replicas_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.ListUserPoolReplicas" ~service
      ~output_deserializer:Json_deserializers.list_user_pool_replicas_response_of_yojson
      ~error_deserializer

  let request context (request : list_user_pool_replicas_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_user_pool_replicas_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListUserPools = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_user_pools_request) -> [])
      ~input_serializer:(fun (request : list_user_pools_request) ->
        Json_serializers.list_user_pools_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.ListUserPools" ~service
      ~output_deserializer:Json_deserializers.list_user_pools_response_of_yojson ~error_deserializer

  let request context (request : list_user_pools_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_user_pools_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_user_pools_request) (output : list_user_pools_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_user_pools_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_user_pools_response) =
    match output.user_pools with Some items -> items | None -> []
end

module ListUsers = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_users_request) -> [])
      ~input_serializer:(fun (request : list_users_request) ->
        Json_serializers.list_users_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.ListUsers" ~service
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
          match output.pagination_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.pagination_token = Some token -> None
          | Some token -> Some { input with pagination_token = Some token });
    }

  let pages context (input : list_users_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_users_response) =
    match output.users with Some items -> items | None -> []
end

module ListUsersInGroup = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_users_in_group_request) -> [])
      ~input_serializer:(fun (request : list_users_in_group_request) ->
        Json_serializers.list_users_in_group_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.ListUsersInGroup" ~service
      ~output_deserializer:Json_deserializers.list_users_in_group_response_of_yojson
      ~error_deserializer

  let request context (request : list_users_in_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_users_in_group_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_users_in_group_request) (output : list_users_in_group_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_users_in_group_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_users_in_group_response) =
    match output.users with Some items -> items | None -> []
end

module ListWebAuthnCredentials = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ForbiddenException of forbidden_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `LimitExceededException of limit_exceeded_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `PasswordResetRequiredException of password_reset_required_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_web_authn_credentials_request) -> [])
      ~input_serializer:(fun (request : list_web_authn_credentials_request) ->
        Json_serializers.list_web_authn_credentials_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.ListWebAuthnCredentials" ~service
      ~output_deserializer:Json_deserializers.list_web_authn_credentials_response_of_yojson
      ~error_deserializer

  let request context (request : list_web_authn_credentials_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_web_authn_credentials_request) =
    Smaws_Lib.Direct.call context operation request
end

module ResendConfirmationCode = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `CodeDeliveryFailureException of code_delivery_failure_exception
    | `ForbiddenException of forbidden_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidEmailRoleAccessPolicyException of invalid_email_role_access_policy_exception
    | `InvalidLambdaResponseException of invalid_lambda_response_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidSmsRoleAccessPolicyException of invalid_sms_role_access_policy_exception
    | `InvalidSmsRoleTrustRelationshipException of invalid_sms_role_trust_relationship_exception
    | `LimitExceededException of limit_exceeded_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UnexpectedLambdaException of unexpected_lambda_exception
    | `UserLambdaValidationException of user_lambda_validation_exception
    | `UserNotFoundException of user_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : resend_confirmation_code_request) -> [])
      ~input_serializer:(fun (request : resend_confirmation_code_request) ->
        Json_serializers.resend_confirmation_code_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.ResendConfirmationCode" ~service
      ~output_deserializer:Json_deserializers.resend_confirmation_code_response_of_yojson
      ~error_deserializer

  let request context (request : resend_confirmation_code_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : resend_confirmation_code_request) =
    Smaws_Lib.Direct.call context operation request
end

module RespondToAuthChallenge = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AliasExistsException of alias_exists_exception
    | `CodeMismatchException of code_mismatch_exception
    | `ExpiredCodeException of expired_code_exception
    | `ForbiddenException of forbidden_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidEmailRoleAccessPolicyException of invalid_email_role_access_policy_exception
    | `InvalidLambdaResponseException of invalid_lambda_response_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidPasswordException of invalid_password_exception
    | `InvalidSmsRoleAccessPolicyException of invalid_sms_role_access_policy_exception
    | `InvalidSmsRoleTrustRelationshipException of invalid_sms_role_trust_relationship_exception
    | `InvalidUserPoolConfigurationException of invalid_user_pool_configuration_exception
    | `MFAMethodNotFoundException of mfa_method_not_found_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `PasswordHistoryPolicyViolationException of password_history_policy_violation_exception
    | `PasswordResetRequiredException of password_reset_required_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `SoftwareTokenMFANotFoundException of software_token_mfa_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UnexpectedLambdaException of unexpected_lambda_exception
    | `UserLambdaValidationException of user_lambda_validation_exception
    | `UserNotConfirmedException of user_not_confirmed_exception
    | `UserNotFoundException of user_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : respond_to_auth_challenge_request) -> [])
      ~input_serializer:(fun (request : respond_to_auth_challenge_request) ->
        Json_serializers.respond_to_auth_challenge_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.RespondToAuthChallenge" ~service
      ~output_deserializer:Json_deserializers.respond_to_auth_challenge_response_of_yojson
      ~error_deserializer

  let request context (request : respond_to_auth_challenge_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : respond_to_auth_challenge_request) =
    Smaws_Lib.Direct.call context operation request
end

module RevokeToken = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ForbiddenException of forbidden_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UnauthorizedException of unauthorized_exception
    | `UnsupportedOperationException of unsupported_operation_exception
    | `UnsupportedTokenTypeException of unsupported_token_type_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : revoke_token_request) -> [])
      ~input_serializer:(fun (request : revoke_token_request) ->
        Json_serializers.revoke_token_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.RevokeToken" ~service
      ~output_deserializer:Json_deserializers.revoke_token_response_of_yojson ~error_deserializer

  let request context (request : revoke_token_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : revoke_token_request) =
    Smaws_Lib.Direct.call context operation request
end

module SetLogDeliveryConfiguration = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `FeatureUnavailableInTierException of feature_unavailable_in_tier_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : set_log_delivery_configuration_request) -> [])
      ~input_serializer:(fun (request : set_log_delivery_configuration_request) ->
        Json_serializers.set_log_delivery_configuration_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.SetLogDeliveryConfiguration" ~service
      ~output_deserializer:Json_deserializers.set_log_delivery_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : set_log_delivery_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : set_log_delivery_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module SetRiskConfiguration = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `CodeDeliveryFailureException of code_delivery_failure_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidEmailRoleAccessPolicyException of invalid_email_role_access_policy_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UserPoolAddOnNotEnabledException of user_pool_add_on_not_enabled_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : set_risk_configuration_request) -> [])
      ~input_serializer:(fun (request : set_risk_configuration_request) ->
        Json_serializers.set_risk_configuration_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.SetRiskConfiguration" ~service
      ~output_deserializer:Json_deserializers.set_risk_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : set_risk_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : set_risk_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module SetUICustomization = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : set_ui_customization_request) -> [])
      ~input_serializer:(fun (request : set_ui_customization_request) ->
        Json_serializers.set_ui_customization_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.SetUICustomization" ~service
      ~output_deserializer:Json_deserializers.set_ui_customization_response_of_yojson
      ~error_deserializer

  let request context (request : set_ui_customization_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : set_ui_customization_request) =
    Smaws_Lib.Direct.call context operation request
end

module SetUserMFAPreference = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ForbiddenException of forbidden_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `PasswordResetRequiredException of password_reset_required_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `UserNotConfirmedException of user_not_confirmed_exception
    | `UserNotFoundException of user_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : set_user_mfa_preference_request) -> [])
      ~input_serializer:(fun (request : set_user_mfa_preference_request) ->
        Json_serializers.set_user_mfa_preference_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.SetUserMFAPreference" ~service
      ~output_deserializer:Json_deserializers.set_user_mfa_preference_response_of_yojson
      ~error_deserializer

  let request context (request : set_user_mfa_preference_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : set_user_mfa_preference_request) =
    Smaws_Lib.Direct.call context operation request
end

module SetUserPoolMfaConfig = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConcurrentModificationException of concurrent_modification_exception
    | `FeatureUnavailableInTierException of feature_unavailable_in_tier_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidSmsRoleAccessPolicyException of invalid_sms_role_access_policy_exception
    | `InvalidSmsRoleTrustRelationshipException of invalid_sms_role_trust_relationship_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : set_user_pool_mfa_config_request) -> [])
      ~input_serializer:(fun (request : set_user_pool_mfa_config_request) ->
        Json_serializers.set_user_pool_mfa_config_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.SetUserPoolMfaConfig" ~service
      ~output_deserializer:Json_deserializers.set_user_pool_mfa_config_response_of_yojson
      ~error_deserializer

  let request context (request : set_user_pool_mfa_config_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : set_user_pool_mfa_config_request) =
    Smaws_Lib.Direct.call context operation request
end

module SetUserSettings = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ForbiddenException of forbidden_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `PasswordResetRequiredException of password_reset_required_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `UserNotConfirmedException of user_not_confirmed_exception
    | `UserNotFoundException of user_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : set_user_settings_request) -> [])
      ~input_serializer:(fun (request : set_user_settings_request) ->
        Json_serializers.set_user_settings_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.SetUserSettings" ~service
      ~output_deserializer:Json_deserializers.set_user_settings_response_of_yojson
      ~error_deserializer

  let request context (request : set_user_settings_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : set_user_settings_request) =
    Smaws_Lib.Direct.call context operation request
end

module SignUp = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `CodeDeliveryFailureException of code_delivery_failure_exception
    | `ForbiddenException of forbidden_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidEmailRoleAccessPolicyException of invalid_email_role_access_policy_exception
    | `InvalidLambdaResponseException of invalid_lambda_response_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidPasswordException of invalid_password_exception
    | `InvalidSmsRoleAccessPolicyException of invalid_sms_role_access_policy_exception
    | `InvalidSmsRoleTrustRelationshipException of invalid_sms_role_trust_relationship_exception
    | `LimitExceededException of limit_exceeded_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UnexpectedLambdaException of unexpected_lambda_exception
    | `UserLambdaValidationException of user_lambda_validation_exception
    | `UsernameExistsException of username_exists_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : sign_up_request) -> [])
      ~input_serializer:(fun (request : sign_up_request) ->
        Json_serializers.sign_up_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.SignUp" ~service
      ~output_deserializer:Json_deserializers.sign_up_response_of_yojson ~error_deserializer

  let request context (request : sign_up_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : sign_up_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartUserImportJob = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `PreconditionNotMetException of precondition_not_met_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_user_import_job_request) -> [])
      ~input_serializer:(fun (request : start_user_import_job_request) ->
        Json_serializers.start_user_import_job_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.StartUserImportJob" ~service
      ~output_deserializer:Json_deserializers.start_user_import_job_response_of_yojson
      ~error_deserializer

  let request context (request : start_user_import_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_user_import_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartWebAuthnRegistration = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ForbiddenException of forbidden_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `LimitExceededException of limit_exceeded_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `PasswordResetRequiredException of password_reset_required_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `WebAuthnConfigurationMissingException of web_authn_configuration_missing_exception
    | `WebAuthnNotEnabledException of web_authn_not_enabled_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_web_authn_registration_request) -> [])
      ~input_serializer:(fun (request : start_web_authn_registration_request) ->
        Json_serializers.start_web_authn_registration_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.StartWebAuthnRegistration" ~service
      ~output_deserializer:Json_deserializers.start_web_authn_registration_response_of_yojson
      ~error_deserializer

  let request context (request : start_web_authn_registration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_web_authn_registration_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopUserImportJob = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `PreconditionNotMetException of precondition_not_met_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_user_import_job_request) -> [])
      ~input_serializer:(fun (request : stop_user_import_job_request) ->
        Json_serializers.stop_user_import_job_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.StopUserImportJob" ~service
      ~output_deserializer:Json_deserializers.stop_user_import_job_response_of_yojson
      ~error_deserializer

  let request context (request : stop_user_import_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_user_import_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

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
      ~shape_name:"AWSCognitoIdentityProviderService.TagResource" ~service
      ~output_deserializer:Json_deserializers.tag_resource_response_of_yojson ~error_deserializer

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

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
      ~shape_name:"AWSCognitoIdentityProviderService.UntagResource" ~service
      ~output_deserializer:Json_deserializers.untag_resource_response_of_yojson ~error_deserializer

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateAuthEventFeedback = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UserNotFoundException of user_not_found_exception
    | `UserPoolAddOnNotEnabledException of user_pool_add_on_not_enabled_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_auth_event_feedback_request) -> [])
      ~input_serializer:(fun (request : update_auth_event_feedback_request) ->
        Json_serializers.update_auth_event_feedback_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.UpdateAuthEventFeedback" ~service
      ~output_deserializer:Json_deserializers.update_auth_event_feedback_response_of_yojson
      ~error_deserializer

  let request context (request : update_auth_event_feedback_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_auth_event_feedback_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateDeviceStatus = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ForbiddenException of forbidden_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidUserPoolConfigurationException of invalid_user_pool_configuration_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `PasswordResetRequiredException of password_reset_required_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UserNotConfirmedException of user_not_confirmed_exception
    | `UserNotFoundException of user_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_device_status_request) -> [])
      ~input_serializer:(fun (request : update_device_status_request) ->
        Json_serializers.update_device_status_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.UpdateDeviceStatus" ~service
      ~output_deserializer:Json_deserializers.update_device_status_response_of_yojson
      ~error_deserializer

  let request context (request : update_device_status_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_device_status_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateGroup = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_group_request) -> [])
      ~input_serializer:(fun (request : update_group_request) ->
        Json_serializers.update_group_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.UpdateGroup" ~service
      ~output_deserializer:Json_deserializers.update_group_response_of_yojson ~error_deserializer

  let request context (request : update_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateIdentityProvider = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConcurrentModificationException of concurrent_modification_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UnsupportedIdentityProviderException of unsupported_identity_provider_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_identity_provider_request) -> [])
      ~input_serializer:(fun (request : update_identity_provider_request) ->
        Json_serializers.update_identity_provider_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.UpdateIdentityProvider" ~service
      ~output_deserializer:Json_deserializers.update_identity_provider_response_of_yojson
      ~error_deserializer

  let request context (request : update_identity_provider_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_identity_provider_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateManagedLoginBranding = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConcurrentModificationException of concurrent_modification_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_managed_login_branding_request) -> [])
      ~input_serializer:(fun (request : update_managed_login_branding_request) ->
        Json_serializers.update_managed_login_branding_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.UpdateManagedLoginBranding" ~service
      ~output_deserializer:Json_deserializers.update_managed_login_branding_response_of_yojson
      ~error_deserializer

  let request context (request : update_managed_login_branding_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_managed_login_branding_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateProvisionedLimit = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_provisioned_limit_request) -> [])
      ~input_serializer:(fun (request : update_provisioned_limit_request) ->
        Json_serializers.update_provisioned_limit_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.UpdateProvisionedLimit" ~service
      ~output_deserializer:Json_deserializers.update_provisioned_limit_response_of_yojson
      ~error_deserializer

  let request context (request : update_provisioned_limit_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_provisioned_limit_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateResourceServer = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_resource_server_request) -> [])
      ~input_serializer:(fun (request : update_resource_server_request) ->
        Json_serializers.update_resource_server_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.UpdateResourceServer" ~service
      ~output_deserializer:Json_deserializers.update_resource_server_response_of_yojson
      ~error_deserializer

  let request context (request : update_resource_server_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_resource_server_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateTerms = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConcurrentModificationException of concurrent_modification_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TermsExistsException of terms_exists_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_terms_request) -> [])
      ~input_serializer:(fun (request : update_terms_request) ->
        Json_serializers.update_terms_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.UpdateTerms" ~service
      ~output_deserializer:Json_deserializers.update_terms_response_of_yojson ~error_deserializer

  let request context (request : update_terms_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_terms_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateUserAttributes = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AliasExistsException of alias_exists_exception
    | `CodeDeliveryFailureException of code_delivery_failure_exception
    | `CodeMismatchException of code_mismatch_exception
    | `ExpiredCodeException of expired_code_exception
    | `ForbiddenException of forbidden_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidEmailRoleAccessPolicyException of invalid_email_role_access_policy_exception
    | `InvalidLambdaResponseException of invalid_lambda_response_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidSmsRoleAccessPolicyException of invalid_sms_role_access_policy_exception
    | `InvalidSmsRoleTrustRelationshipException of invalid_sms_role_trust_relationship_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `PasswordResetRequiredException of password_reset_required_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UnexpectedLambdaException of unexpected_lambda_exception
    | `UserLambdaValidationException of user_lambda_validation_exception
    | `UserNotConfirmedException of user_not_confirmed_exception
    | `UserNotFoundException of user_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_user_attributes_request) -> [])
      ~input_serializer:(fun (request : update_user_attributes_request) ->
        Json_serializers.update_user_attributes_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.UpdateUserAttributes" ~service
      ~output_deserializer:Json_deserializers.update_user_attributes_response_of_yojson
      ~error_deserializer

  let request context (request : update_user_attributes_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_user_attributes_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateUserPool = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConcurrentModificationException of concurrent_modification_exception
    | `FeatureUnavailableInTierException of feature_unavailable_in_tier_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidEmailRoleAccessPolicyException of invalid_email_role_access_policy_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidSmsRoleAccessPolicyException of invalid_sms_role_access_policy_exception
    | `InvalidSmsRoleTrustRelationshipException of invalid_sms_role_trust_relationship_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TierChangeNotAllowedException of tier_change_not_allowed_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UserImportInProgressException of user_import_in_progress_exception
    | `UserPoolTaggingException of user_pool_tagging_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_user_pool_request) -> [])
      ~input_serializer:(fun (request : update_user_pool_request) ->
        Json_serializers.update_user_pool_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.UpdateUserPool" ~service
      ~output_deserializer:Json_deserializers.update_user_pool_response_of_yojson
      ~error_deserializer

  let request context (request : update_user_pool_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_user_pool_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateUserPoolClient = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConcurrentModificationException of concurrent_modification_exception
    | `FeatureUnavailableInTierException of feature_unavailable_in_tier_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidOAuthFlowException of invalid_o_auth_flow_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ScopeDoesNotExistException of scope_does_not_exist_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_user_pool_client_request) -> [])
      ~input_serializer:(fun (request : update_user_pool_client_request) ->
        Json_serializers.update_user_pool_client_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.UpdateUserPoolClient" ~service
      ~output_deserializer:Json_deserializers.update_user_pool_client_response_of_yojson
      ~error_deserializer

  let request context (request : update_user_pool_client_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_user_pool_client_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateUserPoolDomain = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConcurrentModificationException of concurrent_modification_exception
    | `FeatureUnavailableInTierException of feature_unavailable_in_tier_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_user_pool_domain_request) -> [])
      ~input_serializer:(fun (request : update_user_pool_domain_request) ->
        Json_serializers.update_user_pool_domain_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.UpdateUserPoolDomain" ~service
      ~output_deserializer:Json_deserializers.update_user_pool_domain_response_of_yojson
      ~error_deserializer

  let request context (request : update_user_pool_domain_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_user_pool_domain_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateUserPoolReplica = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_user_pool_replica_request) -> [])
      ~input_serializer:(fun (request : update_user_pool_replica_request) ->
        Json_serializers.update_user_pool_replica_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.UpdateUserPoolReplica" ~service
      ~output_deserializer:Json_deserializers.update_user_pool_replica_response_of_yojson
      ~error_deserializer

  let request context (request : update_user_pool_replica_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_user_pool_replica_request) =
    Smaws_Lib.Direct.call context operation request
end

module VerifySoftwareToken = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `CodeMismatchException of code_mismatch_exception
    | `EnableSoftwareTokenMFAException of enable_software_token_mfa_exception
    | `ForbiddenException of forbidden_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidUserPoolConfigurationException of invalid_user_pool_configuration_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `PasswordResetRequiredException of password_reset_required_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `SoftwareTokenMFANotFoundException of software_token_mfa_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UserNotConfirmedException of user_not_confirmed_exception
    | `UserNotFoundException of user_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : verify_software_token_request) -> [])
      ~input_serializer:(fun (request : verify_software_token_request) ->
        Json_serializers.verify_software_token_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.VerifySoftwareToken" ~service
      ~output_deserializer:Json_deserializers.verify_software_token_response_of_yojson
      ~error_deserializer

  let request context (request : verify_software_token_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : verify_software_token_request) =
    Smaws_Lib.Direct.call context operation request
end

module VerifyUserAttribute = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AliasExistsException of alias_exists_exception
    | `CodeMismatchException of code_mismatch_exception
    | `ExpiredCodeException of expired_code_exception
    | `ForbiddenException of forbidden_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `LimitExceededException of limit_exceeded_exception
    | `NotAuthorizedException of not_authorized_exception
    | `OperationNotEnabledException of operation_not_enabled_exception
    | `PasswordResetRequiredException of password_reset_required_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UserNotConfirmedException of user_not_confirmed_exception
    | `UserNotFoundException of user_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : verify_user_attribute_request) -> [])
      ~input_serializer:(fun (request : verify_user_attribute_request) ->
        Json_serializers.verify_user_attribute_request_to_yojson request)
      ~shape_name:"AWSCognitoIdentityProviderService.VerifyUserAttribute" ~service
      ~output_deserializer:Json_deserializers.verify_user_attribute_response_of_yojson
      ~error_deserializer

  let request context (request : verify_user_attribute_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : verify_user_attribute_request) =
    Smaws_Lib.Direct.call context operation request
end
