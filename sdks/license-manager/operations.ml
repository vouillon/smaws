open Types
open Service_metadata

module AcceptGrant = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.licensemanager#AccessDeniedException"
    | `AuthorizationException _ -> "com.amazonaws.licensemanager#AuthorizationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.licensemanager#InvalidParameterValueException"
    | `RateLimitExceededException _ -> "com.amazonaws.licensemanager#RateLimitExceededException"
    | `ResourceLimitExceededException _ ->
        "com.amazonaws.licensemanager#ResourceLimitExceededException"
    | `ServerInternalException _ -> "com.amazonaws.licensemanager#ServerInternalException"
    | `ValidationException _ -> "com.amazonaws.licensemanager#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AuthorizationException" ->
          `AuthorizationException (Json_deserializers.authorization_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "RateLimitExceededException" ->
          `RateLimitExceededException
            (Json_deserializers.rate_limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceLimitExceededException" ->
          `ResourceLimitExceededException
            (Json_deserializers.resource_limit_exceeded_exception_of_yojson tree path)
      | _, "ServerInternalException" ->
          `ServerInternalException
            (Json_deserializers.server_internal_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : accept_grant_request) -> [])
      ~input_serializer:(fun (request : accept_grant_request) ->
        Json_serializers.accept_grant_request_to_yojson request)
      ~shape_name:"AWSLicenseManager.AcceptGrant" ~service
      ~output_deserializer:Json_deserializers.accept_grant_response_of_yojson ~error_deserializer

  let request context (request : accept_grant_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : accept_grant_request) =
    Smaws_Lib.Direct.call context operation request
end

module CheckInLicense = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.licensemanager#AccessDeniedException"
    | `AuthorizationException _ -> "com.amazonaws.licensemanager#AuthorizationException"
    | `ConflictException _ -> "com.amazonaws.licensemanager#ConflictException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.licensemanager#InvalidParameterValueException"
    | `RateLimitExceededException _ -> "com.amazonaws.licensemanager#RateLimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.licensemanager#ResourceNotFoundException"
    | `ServerInternalException _ -> "com.amazonaws.licensemanager#ServerInternalException"
    | `ValidationException _ -> "com.amazonaws.licensemanager#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AuthorizationException" ->
          `AuthorizationException (Json_deserializers.authorization_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "RateLimitExceededException" ->
          `RateLimitExceededException
            (Json_deserializers.rate_limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServerInternalException" ->
          `ServerInternalException
            (Json_deserializers.server_internal_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : check_in_license_request) -> [])
      ~input_serializer:(fun (request : check_in_license_request) ->
        Json_serializers.check_in_license_request_to_yojson request)
      ~shape_name:"AWSLicenseManager.CheckInLicense" ~service
      ~output_deserializer:Json_deserializers.check_in_license_response_of_yojson
      ~error_deserializer

  let request context (request : check_in_license_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : check_in_license_request) =
    Smaws_Lib.Direct.call context operation request
end

module CheckoutBorrowLicense = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.licensemanager#AccessDeniedException"
    | `AuthorizationException _ -> "com.amazonaws.licensemanager#AuthorizationException"
    | `EntitlementNotAllowedException _ ->
        "com.amazonaws.licensemanager#EntitlementNotAllowedException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.licensemanager#InvalidParameterValueException"
    | `NoEntitlementsAllowedException _ ->
        "com.amazonaws.licensemanager#NoEntitlementsAllowedException"
    | `RateLimitExceededException _ -> "com.amazonaws.licensemanager#RateLimitExceededException"
    | `RedirectException _ -> "com.amazonaws.licensemanager#RedirectException"
    | `ResourceNotFoundException _ -> "com.amazonaws.licensemanager#ResourceNotFoundException"
    | `ServerInternalException _ -> "com.amazonaws.licensemanager#ServerInternalException"
    | `UnsupportedDigitalSignatureMethodException _ ->
        "com.amazonaws.licensemanager#UnsupportedDigitalSignatureMethodException"
    | `ValidationException _ -> "com.amazonaws.licensemanager#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AuthorizationException" ->
          `AuthorizationException (Json_deserializers.authorization_exception_of_yojson tree path)
      | _, "EntitlementNotAllowedException" ->
          `EntitlementNotAllowedException
            (Json_deserializers.entitlement_not_allowed_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "NoEntitlementsAllowedException" ->
          `NoEntitlementsAllowedException
            (Json_deserializers.no_entitlements_allowed_exception_of_yojson tree path)
      | _, "RateLimitExceededException" ->
          `RateLimitExceededException
            (Json_deserializers.rate_limit_exceeded_exception_of_yojson tree path)
      | _, "RedirectException" ->
          `RedirectException (Json_deserializers.redirect_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServerInternalException" ->
          `ServerInternalException
            (Json_deserializers.server_internal_exception_of_yojson tree path)
      | _, "UnsupportedDigitalSignatureMethodException" ->
          `UnsupportedDigitalSignatureMethodException
            (Json_deserializers.unsupported_digital_signature_method_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : checkout_borrow_license_request) -> [])
      ~input_serializer:(fun (request : checkout_borrow_license_request) ->
        Json_serializers.checkout_borrow_license_request_to_yojson request)
      ~shape_name:"AWSLicenseManager.CheckoutBorrowLicense" ~service
      ~output_deserializer:Json_deserializers.checkout_borrow_license_response_of_yojson
      ~error_deserializer

  let request context (request : checkout_borrow_license_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : checkout_borrow_license_request) =
    Smaws_Lib.Direct.call context operation request
end

module CheckoutLicense = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.licensemanager#AccessDeniedException"
    | `AuthorizationException _ -> "com.amazonaws.licensemanager#AuthorizationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.licensemanager#InvalidParameterValueException"
    | `NoEntitlementsAllowedException _ ->
        "com.amazonaws.licensemanager#NoEntitlementsAllowedException"
    | `RateLimitExceededException _ -> "com.amazonaws.licensemanager#RateLimitExceededException"
    | `RedirectException _ -> "com.amazonaws.licensemanager#RedirectException"
    | `ResourceNotFoundException _ -> "com.amazonaws.licensemanager#ResourceNotFoundException"
    | `ServerInternalException _ -> "com.amazonaws.licensemanager#ServerInternalException"
    | `UnsupportedDigitalSignatureMethodException _ ->
        "com.amazonaws.licensemanager#UnsupportedDigitalSignatureMethodException"
    | `ValidationException _ -> "com.amazonaws.licensemanager#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AuthorizationException" ->
          `AuthorizationException (Json_deserializers.authorization_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "NoEntitlementsAllowedException" ->
          `NoEntitlementsAllowedException
            (Json_deserializers.no_entitlements_allowed_exception_of_yojson tree path)
      | _, "RateLimitExceededException" ->
          `RateLimitExceededException
            (Json_deserializers.rate_limit_exceeded_exception_of_yojson tree path)
      | _, "RedirectException" ->
          `RedirectException (Json_deserializers.redirect_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServerInternalException" ->
          `ServerInternalException
            (Json_deserializers.server_internal_exception_of_yojson tree path)
      | _, "UnsupportedDigitalSignatureMethodException" ->
          `UnsupportedDigitalSignatureMethodException
            (Json_deserializers.unsupported_digital_signature_method_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : checkout_license_request) -> [])
      ~input_serializer:(fun (request : checkout_license_request) ->
        Json_serializers.checkout_license_request_to_yojson request)
      ~shape_name:"AWSLicenseManager.CheckoutLicense" ~service
      ~output_deserializer:Json_deserializers.checkout_license_response_of_yojson
      ~error_deserializer

  let request context (request : checkout_license_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : checkout_license_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateGrant = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.licensemanager#AccessDeniedException"
    | `AuthorizationException _ -> "com.amazonaws.licensemanager#AuthorizationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.licensemanager#InvalidParameterValueException"
    | `RateLimitExceededException _ -> "com.amazonaws.licensemanager#RateLimitExceededException"
    | `ResourceLimitExceededException _ ->
        "com.amazonaws.licensemanager#ResourceLimitExceededException"
    | `ServerInternalException _ -> "com.amazonaws.licensemanager#ServerInternalException"
    | `ValidationException _ -> "com.amazonaws.licensemanager#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AuthorizationException" ->
          `AuthorizationException (Json_deserializers.authorization_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "RateLimitExceededException" ->
          `RateLimitExceededException
            (Json_deserializers.rate_limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceLimitExceededException" ->
          `ResourceLimitExceededException
            (Json_deserializers.resource_limit_exceeded_exception_of_yojson tree path)
      | _, "ServerInternalException" ->
          `ServerInternalException
            (Json_deserializers.server_internal_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_grant_request) -> [])
      ~input_serializer:(fun (request : create_grant_request) ->
        Json_serializers.create_grant_request_to_yojson request)
      ~shape_name:"AWSLicenseManager.CreateGrant" ~service
      ~output_deserializer:Json_deserializers.create_grant_response_of_yojson ~error_deserializer

  let request context (request : create_grant_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_grant_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateGrantVersion = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.licensemanager#AccessDeniedException"
    | `AuthorizationException _ -> "com.amazonaws.licensemanager#AuthorizationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.licensemanager#InvalidParameterValueException"
    | `RateLimitExceededException _ -> "com.amazonaws.licensemanager#RateLimitExceededException"
    | `ResourceLimitExceededException _ ->
        "com.amazonaws.licensemanager#ResourceLimitExceededException"
    | `ServerInternalException _ -> "com.amazonaws.licensemanager#ServerInternalException"
    | `ValidationException _ -> "com.amazonaws.licensemanager#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AuthorizationException" ->
          `AuthorizationException (Json_deserializers.authorization_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "RateLimitExceededException" ->
          `RateLimitExceededException
            (Json_deserializers.rate_limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceLimitExceededException" ->
          `ResourceLimitExceededException
            (Json_deserializers.resource_limit_exceeded_exception_of_yojson tree path)
      | _, "ServerInternalException" ->
          `ServerInternalException
            (Json_deserializers.server_internal_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_grant_version_request) -> [])
      ~input_serializer:(fun (request : create_grant_version_request) ->
        Json_serializers.create_grant_version_request_to_yojson request)
      ~shape_name:"AWSLicenseManager.CreateGrantVersion" ~service
      ~output_deserializer:Json_deserializers.create_grant_version_response_of_yojson
      ~error_deserializer

  let request context (request : create_grant_version_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_grant_version_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateLicense = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.licensemanager#AccessDeniedException"
    | `AuthorizationException _ -> "com.amazonaws.licensemanager#AuthorizationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.licensemanager#InvalidParameterValueException"
    | `RateLimitExceededException _ -> "com.amazonaws.licensemanager#RateLimitExceededException"
    | `RedirectException _ -> "com.amazonaws.licensemanager#RedirectException"
    | `ServerInternalException _ -> "com.amazonaws.licensemanager#ServerInternalException"
    | `ValidationException _ -> "com.amazonaws.licensemanager#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AuthorizationException" ->
          `AuthorizationException (Json_deserializers.authorization_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "RateLimitExceededException" ->
          `RateLimitExceededException
            (Json_deserializers.rate_limit_exceeded_exception_of_yojson tree path)
      | _, "RedirectException" ->
          `RedirectException (Json_deserializers.redirect_exception_of_yojson tree path)
      | _, "ServerInternalException" ->
          `ServerInternalException
            (Json_deserializers.server_internal_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_license_request) -> [])
      ~input_serializer:(fun (request : create_license_request) ->
        Json_serializers.create_license_request_to_yojson request)
      ~shape_name:"AWSLicenseManager.CreateLicense" ~service
      ~output_deserializer:Json_deserializers.create_license_response_of_yojson ~error_deserializer

  let request context (request : create_license_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_license_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateLicenseAssetGroup = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.licensemanager#AccessDeniedException"
    | `AuthorizationException _ -> "com.amazonaws.licensemanager#AuthorizationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.licensemanager#InvalidParameterValueException"
    | `RateLimitExceededException _ -> "com.amazonaws.licensemanager#RateLimitExceededException"
    | `ServerInternalException _ -> "com.amazonaws.licensemanager#ServerInternalException"
    | `ValidationException _ -> "com.amazonaws.licensemanager#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AuthorizationException" ->
          `AuthorizationException (Json_deserializers.authorization_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "RateLimitExceededException" ->
          `RateLimitExceededException
            (Json_deserializers.rate_limit_exceeded_exception_of_yojson tree path)
      | _, "ServerInternalException" ->
          `ServerInternalException
            (Json_deserializers.server_internal_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_license_asset_group_request) -> [])
      ~input_serializer:(fun (request : create_license_asset_group_request) ->
        Json_serializers.create_license_asset_group_request_to_yojson request)
      ~shape_name:"AWSLicenseManager.CreateLicenseAssetGroup" ~service
      ~output_deserializer:Json_deserializers.create_license_asset_group_response_of_yojson
      ~error_deserializer

  let request context (request : create_license_asset_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_license_asset_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateLicenseAssetRuleset = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.licensemanager#AccessDeniedException"
    | `AuthorizationException _ -> "com.amazonaws.licensemanager#AuthorizationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.licensemanager#InvalidParameterValueException"
    | `RateLimitExceededException _ -> "com.amazonaws.licensemanager#RateLimitExceededException"
    | `ServerInternalException _ -> "com.amazonaws.licensemanager#ServerInternalException"
    | `ValidationException _ -> "com.amazonaws.licensemanager#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AuthorizationException" ->
          `AuthorizationException (Json_deserializers.authorization_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "RateLimitExceededException" ->
          `RateLimitExceededException
            (Json_deserializers.rate_limit_exceeded_exception_of_yojson tree path)
      | _, "ServerInternalException" ->
          `ServerInternalException
            (Json_deserializers.server_internal_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_license_asset_ruleset_request) -> [])
      ~input_serializer:(fun (request : create_license_asset_ruleset_request) ->
        Json_serializers.create_license_asset_ruleset_request_to_yojson request)
      ~shape_name:"AWSLicenseManager.CreateLicenseAssetRuleset" ~service
      ~output_deserializer:Json_deserializers.create_license_asset_ruleset_response_of_yojson
      ~error_deserializer

  let request context (request : create_license_asset_ruleset_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_license_asset_ruleset_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateLicenseConfiguration = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.licensemanager#AccessDeniedException"
    | `AuthorizationException _ -> "com.amazonaws.licensemanager#AuthorizationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.licensemanager#InvalidParameterValueException"
    | `RateLimitExceededException _ -> "com.amazonaws.licensemanager#RateLimitExceededException"
    | `ResourceLimitExceededException _ ->
        "com.amazonaws.licensemanager#ResourceLimitExceededException"
    | `ServerInternalException _ -> "com.amazonaws.licensemanager#ServerInternalException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AuthorizationException" ->
          `AuthorizationException (Json_deserializers.authorization_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "RateLimitExceededException" ->
          `RateLimitExceededException
            (Json_deserializers.rate_limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceLimitExceededException" ->
          `ResourceLimitExceededException
            (Json_deserializers.resource_limit_exceeded_exception_of_yojson tree path)
      | _, "ServerInternalException" ->
          `ServerInternalException
            (Json_deserializers.server_internal_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_license_configuration_request) -> [])
      ~input_serializer:(fun (request : create_license_configuration_request) ->
        Json_serializers.create_license_configuration_request_to_yojson request)
      ~shape_name:"AWSLicenseManager.CreateLicenseConfiguration" ~service
      ~output_deserializer:Json_deserializers.create_license_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : create_license_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_license_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateLicenseConversionTaskForResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.licensemanager#AccessDeniedException"
    | `AuthorizationException _ -> "com.amazonaws.licensemanager#AuthorizationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.licensemanager#InvalidParameterValueException"
    | `RateLimitExceededException _ -> "com.amazonaws.licensemanager#RateLimitExceededException"
    | `ServerInternalException _ -> "com.amazonaws.licensemanager#ServerInternalException"
    | `ValidationException _ -> "com.amazonaws.licensemanager#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AuthorizationException" ->
          `AuthorizationException (Json_deserializers.authorization_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "RateLimitExceededException" ->
          `RateLimitExceededException
            (Json_deserializers.rate_limit_exceeded_exception_of_yojson tree path)
      | _, "ServerInternalException" ->
          `ServerInternalException
            (Json_deserializers.server_internal_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_license_conversion_task_for_resource_request) -> [])
      ~input_serializer:(fun (request : create_license_conversion_task_for_resource_request) ->
        Json_serializers.create_license_conversion_task_for_resource_request_to_yojson request)
      ~shape_name:"AWSLicenseManager.CreateLicenseConversionTaskForResource" ~service
      ~output_deserializer:
        Json_deserializers.create_license_conversion_task_for_resource_response_of_yojson
      ~error_deserializer

  let request context (request : create_license_conversion_task_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_license_conversion_task_for_resource_request)
      =
    Smaws_Lib.Direct.call context operation request
end

module CreateLicenseManagerReportGenerator = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.licensemanager#AccessDeniedException"
    | `AuthorizationException _ -> "com.amazonaws.licensemanager#AuthorizationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.licensemanager#InvalidParameterValueException"
    | `RateLimitExceededException _ -> "com.amazonaws.licensemanager#RateLimitExceededException"
    | `ResourceLimitExceededException _ ->
        "com.amazonaws.licensemanager#ResourceLimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.licensemanager#ResourceNotFoundException"
    | `ServerInternalException _ -> "com.amazonaws.licensemanager#ServerInternalException"
    | `ValidationException _ -> "com.amazonaws.licensemanager#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AuthorizationException" ->
          `AuthorizationException (Json_deserializers.authorization_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "RateLimitExceededException" ->
          `RateLimitExceededException
            (Json_deserializers.rate_limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceLimitExceededException" ->
          `ResourceLimitExceededException
            (Json_deserializers.resource_limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServerInternalException" ->
          `ServerInternalException
            (Json_deserializers.server_internal_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_license_manager_report_generator_request) -> [])
      ~input_serializer:(fun (request : create_license_manager_report_generator_request) ->
        Json_serializers.create_license_manager_report_generator_request_to_yojson request)
      ~shape_name:"AWSLicenseManager.CreateLicenseManagerReportGenerator" ~service
      ~output_deserializer:
        Json_deserializers.create_license_manager_report_generator_response_of_yojson
      ~error_deserializer

  let request context (request : create_license_manager_report_generator_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_license_manager_report_generator_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateLicenseVersion = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.licensemanager#AccessDeniedException"
    | `AuthorizationException _ -> "com.amazonaws.licensemanager#AuthorizationException"
    | `ConflictException _ -> "com.amazonaws.licensemanager#ConflictException"
    | `RateLimitExceededException _ -> "com.amazonaws.licensemanager#RateLimitExceededException"
    | `RedirectException _ -> "com.amazonaws.licensemanager#RedirectException"
    | `ResourceNotFoundException _ -> "com.amazonaws.licensemanager#ResourceNotFoundException"
    | `ServerInternalException _ -> "com.amazonaws.licensemanager#ServerInternalException"
    | `ValidationException _ -> "com.amazonaws.licensemanager#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AuthorizationException" ->
          `AuthorizationException (Json_deserializers.authorization_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "RateLimitExceededException" ->
          `RateLimitExceededException
            (Json_deserializers.rate_limit_exceeded_exception_of_yojson tree path)
      | _, "RedirectException" ->
          `RedirectException (Json_deserializers.redirect_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServerInternalException" ->
          `ServerInternalException
            (Json_deserializers.server_internal_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_license_version_request) -> [])
      ~input_serializer:(fun (request : create_license_version_request) ->
        Json_serializers.create_license_version_request_to_yojson request)
      ~shape_name:"AWSLicenseManager.CreateLicenseVersion" ~service
      ~output_deserializer:Json_deserializers.create_license_version_response_of_yojson
      ~error_deserializer

  let request context (request : create_license_version_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_license_version_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateToken = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.licensemanager#AccessDeniedException"
    | `AuthorizationException _ -> "com.amazonaws.licensemanager#AuthorizationException"
    | `RateLimitExceededException _ -> "com.amazonaws.licensemanager#RateLimitExceededException"
    | `RedirectException _ -> "com.amazonaws.licensemanager#RedirectException"
    | `ResourceLimitExceededException _ ->
        "com.amazonaws.licensemanager#ResourceLimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.licensemanager#ResourceNotFoundException"
    | `ServerInternalException _ -> "com.amazonaws.licensemanager#ServerInternalException"
    | `ValidationException _ -> "com.amazonaws.licensemanager#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AuthorizationException" ->
          `AuthorizationException (Json_deserializers.authorization_exception_of_yojson tree path)
      | _, "RateLimitExceededException" ->
          `RateLimitExceededException
            (Json_deserializers.rate_limit_exceeded_exception_of_yojson tree path)
      | _, "RedirectException" ->
          `RedirectException (Json_deserializers.redirect_exception_of_yojson tree path)
      | _, "ResourceLimitExceededException" ->
          `ResourceLimitExceededException
            (Json_deserializers.resource_limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServerInternalException" ->
          `ServerInternalException
            (Json_deserializers.server_internal_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_token_request) -> [])
      ~input_serializer:(fun (request : create_token_request) ->
        Json_serializers.create_token_request_to_yojson request)
      ~shape_name:"AWSLicenseManager.CreateToken" ~service
      ~output_deserializer:Json_deserializers.create_token_response_of_yojson ~error_deserializer

  let request context (request : create_token_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_token_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteGrant = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.licensemanager#AccessDeniedException"
    | `AuthorizationException _ -> "com.amazonaws.licensemanager#AuthorizationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.licensemanager#InvalidParameterValueException"
    | `RateLimitExceededException _ -> "com.amazonaws.licensemanager#RateLimitExceededException"
    | `ResourceLimitExceededException _ ->
        "com.amazonaws.licensemanager#ResourceLimitExceededException"
    | `ServerInternalException _ -> "com.amazonaws.licensemanager#ServerInternalException"
    | `ValidationException _ -> "com.amazonaws.licensemanager#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AuthorizationException" ->
          `AuthorizationException (Json_deserializers.authorization_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "RateLimitExceededException" ->
          `RateLimitExceededException
            (Json_deserializers.rate_limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceLimitExceededException" ->
          `ResourceLimitExceededException
            (Json_deserializers.resource_limit_exceeded_exception_of_yojson tree path)
      | _, "ServerInternalException" ->
          `ServerInternalException
            (Json_deserializers.server_internal_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_grant_request) -> [])
      ~input_serializer:(fun (request : delete_grant_request) ->
        Json_serializers.delete_grant_request_to_yojson request)
      ~shape_name:"AWSLicenseManager.DeleteGrant" ~service
      ~output_deserializer:Json_deserializers.delete_grant_response_of_yojson ~error_deserializer

  let request context (request : delete_grant_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_grant_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteLicense = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.licensemanager#AccessDeniedException"
    | `AuthorizationException _ -> "com.amazonaws.licensemanager#AuthorizationException"
    | `ConflictException _ -> "com.amazonaws.licensemanager#ConflictException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.licensemanager#InvalidParameterValueException"
    | `RateLimitExceededException _ -> "com.amazonaws.licensemanager#RateLimitExceededException"
    | `RedirectException _ -> "com.amazonaws.licensemanager#RedirectException"
    | `ServerInternalException _ -> "com.amazonaws.licensemanager#ServerInternalException"
    | `ValidationException _ -> "com.amazonaws.licensemanager#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AuthorizationException" ->
          `AuthorizationException (Json_deserializers.authorization_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "RateLimitExceededException" ->
          `RateLimitExceededException
            (Json_deserializers.rate_limit_exceeded_exception_of_yojson tree path)
      | _, "RedirectException" ->
          `RedirectException (Json_deserializers.redirect_exception_of_yojson tree path)
      | _, "ServerInternalException" ->
          `ServerInternalException
            (Json_deserializers.server_internal_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_license_request) -> [])
      ~input_serializer:(fun (request : delete_license_request) ->
        Json_serializers.delete_license_request_to_yojson request)
      ~shape_name:"AWSLicenseManager.DeleteLicense" ~service
      ~output_deserializer:Json_deserializers.delete_license_response_of_yojson ~error_deserializer

  let request context (request : delete_license_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_license_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteLicenseAssetGroup = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.licensemanager#AccessDeniedException"
    | `AuthorizationException _ -> "com.amazonaws.licensemanager#AuthorizationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.licensemanager#InvalidParameterValueException"
    | `RateLimitExceededException _ -> "com.amazonaws.licensemanager#RateLimitExceededException"
    | `ServerInternalException _ -> "com.amazonaws.licensemanager#ServerInternalException"
    | `ValidationException _ -> "com.amazonaws.licensemanager#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AuthorizationException" ->
          `AuthorizationException (Json_deserializers.authorization_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "RateLimitExceededException" ->
          `RateLimitExceededException
            (Json_deserializers.rate_limit_exceeded_exception_of_yojson tree path)
      | _, "ServerInternalException" ->
          `ServerInternalException
            (Json_deserializers.server_internal_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_license_asset_group_request) -> [])
      ~input_serializer:(fun (request : delete_license_asset_group_request) ->
        Json_serializers.delete_license_asset_group_request_to_yojson request)
      ~shape_name:"AWSLicenseManager.DeleteLicenseAssetGroup" ~service
      ~output_deserializer:Json_deserializers.delete_license_asset_group_response_of_yojson
      ~error_deserializer

  let request context (request : delete_license_asset_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_license_asset_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteLicenseAssetRuleset = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.licensemanager#AccessDeniedException"
    | `AuthorizationException _ -> "com.amazonaws.licensemanager#AuthorizationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.licensemanager#InvalidParameterValueException"
    | `RateLimitExceededException _ -> "com.amazonaws.licensemanager#RateLimitExceededException"
    | `ServerInternalException _ -> "com.amazonaws.licensemanager#ServerInternalException"
    | `ValidationException _ -> "com.amazonaws.licensemanager#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AuthorizationException" ->
          `AuthorizationException (Json_deserializers.authorization_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "RateLimitExceededException" ->
          `RateLimitExceededException
            (Json_deserializers.rate_limit_exceeded_exception_of_yojson tree path)
      | _, "ServerInternalException" ->
          `ServerInternalException
            (Json_deserializers.server_internal_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_license_asset_ruleset_request) -> [])
      ~input_serializer:(fun (request : delete_license_asset_ruleset_request) ->
        Json_serializers.delete_license_asset_ruleset_request_to_yojson request)
      ~shape_name:"AWSLicenseManager.DeleteLicenseAssetRuleset" ~service
      ~output_deserializer:Json_deserializers.delete_license_asset_ruleset_response_of_yojson
      ~error_deserializer

  let request context (request : delete_license_asset_ruleset_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_license_asset_ruleset_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteLicenseConfiguration = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.licensemanager#AccessDeniedException"
    | `AuthorizationException _ -> "com.amazonaws.licensemanager#AuthorizationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.licensemanager#InvalidParameterValueException"
    | `RateLimitExceededException _ -> "com.amazonaws.licensemanager#RateLimitExceededException"
    | `ServerInternalException _ -> "com.amazonaws.licensemanager#ServerInternalException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AuthorizationException" ->
          `AuthorizationException (Json_deserializers.authorization_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "RateLimitExceededException" ->
          `RateLimitExceededException
            (Json_deserializers.rate_limit_exceeded_exception_of_yojson tree path)
      | _, "ServerInternalException" ->
          `ServerInternalException
            (Json_deserializers.server_internal_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_license_configuration_request) -> [])
      ~input_serializer:(fun (request : delete_license_configuration_request) ->
        Json_serializers.delete_license_configuration_request_to_yojson request)
      ~shape_name:"AWSLicenseManager.DeleteLicenseConfiguration" ~service
      ~output_deserializer:Json_deserializers.delete_license_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : delete_license_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_license_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteLicenseManagerReportGenerator = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.licensemanager#AccessDeniedException"
    | `AuthorizationException _ -> "com.amazonaws.licensemanager#AuthorizationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.licensemanager#InvalidParameterValueException"
    | `RateLimitExceededException _ -> "com.amazonaws.licensemanager#RateLimitExceededException"
    | `ResourceLimitExceededException _ ->
        "com.amazonaws.licensemanager#ResourceLimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.licensemanager#ResourceNotFoundException"
    | `ServerInternalException _ -> "com.amazonaws.licensemanager#ServerInternalException"
    | `ValidationException _ -> "com.amazonaws.licensemanager#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AuthorizationException" ->
          `AuthorizationException (Json_deserializers.authorization_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "RateLimitExceededException" ->
          `RateLimitExceededException
            (Json_deserializers.rate_limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceLimitExceededException" ->
          `ResourceLimitExceededException
            (Json_deserializers.resource_limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServerInternalException" ->
          `ServerInternalException
            (Json_deserializers.server_internal_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_license_manager_report_generator_request) -> [])
      ~input_serializer:(fun (request : delete_license_manager_report_generator_request) ->
        Json_serializers.delete_license_manager_report_generator_request_to_yojson request)
      ~shape_name:"AWSLicenseManager.DeleteLicenseManagerReportGenerator" ~service
      ~output_deserializer:
        Json_deserializers.delete_license_manager_report_generator_response_of_yojson
      ~error_deserializer

  let request context (request : delete_license_manager_report_generator_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_license_manager_report_generator_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteToken = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.licensemanager#AccessDeniedException"
    | `AuthorizationException _ -> "com.amazonaws.licensemanager#AuthorizationException"
    | `RateLimitExceededException _ -> "com.amazonaws.licensemanager#RateLimitExceededException"
    | `RedirectException _ -> "com.amazonaws.licensemanager#RedirectException"
    | `ResourceNotFoundException _ -> "com.amazonaws.licensemanager#ResourceNotFoundException"
    | `ServerInternalException _ -> "com.amazonaws.licensemanager#ServerInternalException"
    | `ValidationException _ -> "com.amazonaws.licensemanager#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AuthorizationException" ->
          `AuthorizationException (Json_deserializers.authorization_exception_of_yojson tree path)
      | _, "RateLimitExceededException" ->
          `RateLimitExceededException
            (Json_deserializers.rate_limit_exceeded_exception_of_yojson tree path)
      | _, "RedirectException" ->
          `RedirectException (Json_deserializers.redirect_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServerInternalException" ->
          `ServerInternalException
            (Json_deserializers.server_internal_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_token_request) -> [])
      ~input_serializer:(fun (request : delete_token_request) ->
        Json_serializers.delete_token_request_to_yojson request)
      ~shape_name:"AWSLicenseManager.DeleteToken" ~service
      ~output_deserializer:Json_deserializers.delete_token_response_of_yojson ~error_deserializer

  let request context (request : delete_token_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_token_request) =
    Smaws_Lib.Direct.call context operation request
end

module ExtendLicenseConsumption = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.licensemanager#AccessDeniedException"
    | `AuthorizationException _ -> "com.amazonaws.licensemanager#AuthorizationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.licensemanager#InvalidParameterValueException"
    | `RateLimitExceededException _ -> "com.amazonaws.licensemanager#RateLimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.licensemanager#ResourceNotFoundException"
    | `ServerInternalException _ -> "com.amazonaws.licensemanager#ServerInternalException"
    | `ValidationException _ -> "com.amazonaws.licensemanager#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AuthorizationException" ->
          `AuthorizationException (Json_deserializers.authorization_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "RateLimitExceededException" ->
          `RateLimitExceededException
            (Json_deserializers.rate_limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServerInternalException" ->
          `ServerInternalException
            (Json_deserializers.server_internal_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : extend_license_consumption_request) -> [])
      ~input_serializer:(fun (request : extend_license_consumption_request) ->
        Json_serializers.extend_license_consumption_request_to_yojson request)
      ~shape_name:"AWSLicenseManager.ExtendLicenseConsumption" ~service
      ~output_deserializer:Json_deserializers.extend_license_consumption_response_of_yojson
      ~error_deserializer

  let request context (request : extend_license_consumption_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : extend_license_consumption_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetAccessToken = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.licensemanager#AccessDeniedException"
    | `AuthorizationException _ -> "com.amazonaws.licensemanager#AuthorizationException"
    | `RateLimitExceededException _ -> "com.amazonaws.licensemanager#RateLimitExceededException"
    | `ServerInternalException _ -> "com.amazonaws.licensemanager#ServerInternalException"
    | `ValidationException _ -> "com.amazonaws.licensemanager#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AuthorizationException" ->
          `AuthorizationException (Json_deserializers.authorization_exception_of_yojson tree path)
      | _, "RateLimitExceededException" ->
          `RateLimitExceededException
            (Json_deserializers.rate_limit_exceeded_exception_of_yojson tree path)
      | _, "ServerInternalException" ->
          `ServerInternalException
            (Json_deserializers.server_internal_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_access_token_request) -> [])
      ~input_serializer:(fun (request : get_access_token_request) ->
        Json_serializers.get_access_token_request_to_yojson request)
      ~shape_name:"AWSLicenseManager.GetAccessToken" ~service
      ~output_deserializer:Json_deserializers.get_access_token_response_of_yojson
      ~error_deserializer

  let request context (request : get_access_token_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_access_token_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetGrant = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.licensemanager#AccessDeniedException"
    | `AuthorizationException _ -> "com.amazonaws.licensemanager#AuthorizationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.licensemanager#InvalidParameterValueException"
    | `RateLimitExceededException _ -> "com.amazonaws.licensemanager#RateLimitExceededException"
    | `ResourceLimitExceededException _ ->
        "com.amazonaws.licensemanager#ResourceLimitExceededException"
    | `ServerInternalException _ -> "com.amazonaws.licensemanager#ServerInternalException"
    | `ValidationException _ -> "com.amazonaws.licensemanager#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AuthorizationException" ->
          `AuthorizationException (Json_deserializers.authorization_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "RateLimitExceededException" ->
          `RateLimitExceededException
            (Json_deserializers.rate_limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceLimitExceededException" ->
          `ResourceLimitExceededException
            (Json_deserializers.resource_limit_exceeded_exception_of_yojson tree path)
      | _, "ServerInternalException" ->
          `ServerInternalException
            (Json_deserializers.server_internal_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_grant_request) -> [])
      ~input_serializer:(fun (request : get_grant_request) ->
        Json_serializers.get_grant_request_to_yojson request)
      ~shape_name:"AWSLicenseManager.GetGrant" ~service
      ~output_deserializer:Json_deserializers.get_grant_response_of_yojson ~error_deserializer

  let request context (request : get_grant_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_grant_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetLicense = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.licensemanager#AccessDeniedException"
    | `AuthorizationException _ -> "com.amazonaws.licensemanager#AuthorizationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.licensemanager#InvalidParameterValueException"
    | `RateLimitExceededException _ -> "com.amazonaws.licensemanager#RateLimitExceededException"
    | `ServerInternalException _ -> "com.amazonaws.licensemanager#ServerInternalException"
    | `ValidationException _ -> "com.amazonaws.licensemanager#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AuthorizationException" ->
          `AuthorizationException (Json_deserializers.authorization_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "RateLimitExceededException" ->
          `RateLimitExceededException
            (Json_deserializers.rate_limit_exceeded_exception_of_yojson tree path)
      | _, "ServerInternalException" ->
          `ServerInternalException
            (Json_deserializers.server_internal_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_license_request) -> [])
      ~input_serializer:(fun (request : get_license_request) ->
        Json_serializers.get_license_request_to_yojson request)
      ~shape_name:"AWSLicenseManager.GetLicense" ~service
      ~output_deserializer:Json_deserializers.get_license_response_of_yojson ~error_deserializer

  let request context (request : get_license_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_license_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetLicenseAssetGroup = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.licensemanager#AccessDeniedException"
    | `AuthorizationException _ -> "com.amazonaws.licensemanager#AuthorizationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.licensemanager#InvalidParameterValueException"
    | `RateLimitExceededException _ -> "com.amazonaws.licensemanager#RateLimitExceededException"
    | `ServerInternalException _ -> "com.amazonaws.licensemanager#ServerInternalException"
    | `ValidationException _ -> "com.amazonaws.licensemanager#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AuthorizationException" ->
          `AuthorizationException (Json_deserializers.authorization_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "RateLimitExceededException" ->
          `RateLimitExceededException
            (Json_deserializers.rate_limit_exceeded_exception_of_yojson tree path)
      | _, "ServerInternalException" ->
          `ServerInternalException
            (Json_deserializers.server_internal_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_license_asset_group_request) -> [])
      ~input_serializer:(fun (request : get_license_asset_group_request) ->
        Json_serializers.get_license_asset_group_request_to_yojson request)
      ~shape_name:"AWSLicenseManager.GetLicenseAssetGroup" ~service
      ~output_deserializer:Json_deserializers.get_license_asset_group_response_of_yojson
      ~error_deserializer

  let request context (request : get_license_asset_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_license_asset_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetLicenseAssetRuleset = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.licensemanager#AccessDeniedException"
    | `AuthorizationException _ -> "com.amazonaws.licensemanager#AuthorizationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.licensemanager#InvalidParameterValueException"
    | `RateLimitExceededException _ -> "com.amazonaws.licensemanager#RateLimitExceededException"
    | `ServerInternalException _ -> "com.amazonaws.licensemanager#ServerInternalException"
    | `ValidationException _ -> "com.amazonaws.licensemanager#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AuthorizationException" ->
          `AuthorizationException (Json_deserializers.authorization_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "RateLimitExceededException" ->
          `RateLimitExceededException
            (Json_deserializers.rate_limit_exceeded_exception_of_yojson tree path)
      | _, "ServerInternalException" ->
          `ServerInternalException
            (Json_deserializers.server_internal_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_license_asset_ruleset_request) -> [])
      ~input_serializer:(fun (request : get_license_asset_ruleset_request) ->
        Json_serializers.get_license_asset_ruleset_request_to_yojson request)
      ~shape_name:"AWSLicenseManager.GetLicenseAssetRuleset" ~service
      ~output_deserializer:Json_deserializers.get_license_asset_ruleset_response_of_yojson
      ~error_deserializer

  let request context (request : get_license_asset_ruleset_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_license_asset_ruleset_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetLicenseConfiguration = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.licensemanager#AccessDeniedException"
    | `AuthorizationException _ -> "com.amazonaws.licensemanager#AuthorizationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.licensemanager#InvalidParameterValueException"
    | `RateLimitExceededException _ -> "com.amazonaws.licensemanager#RateLimitExceededException"
    | `ServerInternalException _ -> "com.amazonaws.licensemanager#ServerInternalException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AuthorizationException" ->
          `AuthorizationException (Json_deserializers.authorization_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "RateLimitExceededException" ->
          `RateLimitExceededException
            (Json_deserializers.rate_limit_exceeded_exception_of_yojson tree path)
      | _, "ServerInternalException" ->
          `ServerInternalException
            (Json_deserializers.server_internal_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_license_configuration_request) -> [])
      ~input_serializer:(fun (request : get_license_configuration_request) ->
        Json_serializers.get_license_configuration_request_to_yojson request)
      ~shape_name:"AWSLicenseManager.GetLicenseConfiguration" ~service
      ~output_deserializer:Json_deserializers.get_license_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : get_license_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_license_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetLicenseConversionTask = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.licensemanager#AccessDeniedException"
    | `AuthorizationException _ -> "com.amazonaws.licensemanager#AuthorizationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.licensemanager#InvalidParameterValueException"
    | `RateLimitExceededException _ -> "com.amazonaws.licensemanager#RateLimitExceededException"
    | `ServerInternalException _ -> "com.amazonaws.licensemanager#ServerInternalException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AuthorizationException" ->
          `AuthorizationException (Json_deserializers.authorization_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "RateLimitExceededException" ->
          `RateLimitExceededException
            (Json_deserializers.rate_limit_exceeded_exception_of_yojson tree path)
      | _, "ServerInternalException" ->
          `ServerInternalException
            (Json_deserializers.server_internal_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_license_conversion_task_request) -> [])
      ~input_serializer:(fun (request : get_license_conversion_task_request) ->
        Json_serializers.get_license_conversion_task_request_to_yojson request)
      ~shape_name:"AWSLicenseManager.GetLicenseConversionTask" ~service
      ~output_deserializer:Json_deserializers.get_license_conversion_task_response_of_yojson
      ~error_deserializer

  let request context (request : get_license_conversion_task_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_license_conversion_task_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetLicenseManagerReportGenerator = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.licensemanager#AccessDeniedException"
    | `AuthorizationException _ -> "com.amazonaws.licensemanager#AuthorizationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.licensemanager#InvalidParameterValueException"
    | `RateLimitExceededException _ -> "com.amazonaws.licensemanager#RateLimitExceededException"
    | `ResourceLimitExceededException _ ->
        "com.amazonaws.licensemanager#ResourceLimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.licensemanager#ResourceNotFoundException"
    | `ServerInternalException _ -> "com.amazonaws.licensemanager#ServerInternalException"
    | `ValidationException _ -> "com.amazonaws.licensemanager#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AuthorizationException" ->
          `AuthorizationException (Json_deserializers.authorization_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "RateLimitExceededException" ->
          `RateLimitExceededException
            (Json_deserializers.rate_limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceLimitExceededException" ->
          `ResourceLimitExceededException
            (Json_deserializers.resource_limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServerInternalException" ->
          `ServerInternalException
            (Json_deserializers.server_internal_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_license_manager_report_generator_request) -> [])
      ~input_serializer:(fun (request : get_license_manager_report_generator_request) ->
        Json_serializers.get_license_manager_report_generator_request_to_yojson request)
      ~shape_name:"AWSLicenseManager.GetLicenseManagerReportGenerator" ~service
      ~output_deserializer:
        Json_deserializers.get_license_manager_report_generator_response_of_yojson
      ~error_deserializer

  let request context (request : get_license_manager_report_generator_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_license_manager_report_generator_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetLicenseUsage = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.licensemanager#AccessDeniedException"
    | `AuthorizationException _ -> "com.amazonaws.licensemanager#AuthorizationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.licensemanager#InvalidParameterValueException"
    | `RateLimitExceededException _ -> "com.amazonaws.licensemanager#RateLimitExceededException"
    | `ServerInternalException _ -> "com.amazonaws.licensemanager#ServerInternalException"
    | `ValidationException _ -> "com.amazonaws.licensemanager#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AuthorizationException" ->
          `AuthorizationException (Json_deserializers.authorization_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "RateLimitExceededException" ->
          `RateLimitExceededException
            (Json_deserializers.rate_limit_exceeded_exception_of_yojson tree path)
      | _, "ServerInternalException" ->
          `ServerInternalException
            (Json_deserializers.server_internal_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_license_usage_request) -> [])
      ~input_serializer:(fun (request : get_license_usage_request) ->
        Json_serializers.get_license_usage_request_to_yojson request)
      ~shape_name:"AWSLicenseManager.GetLicenseUsage" ~service
      ~output_deserializer:Json_deserializers.get_license_usage_response_of_yojson
      ~error_deserializer

  let request context (request : get_license_usage_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_license_usage_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetServiceSettings = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.licensemanager#AccessDeniedException"
    | `AuthorizationException _ -> "com.amazonaws.licensemanager#AuthorizationException"
    | `RateLimitExceededException _ -> "com.amazonaws.licensemanager#RateLimitExceededException"
    | `ServerInternalException _ -> "com.amazonaws.licensemanager#ServerInternalException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AuthorizationException" ->
          `AuthorizationException (Json_deserializers.authorization_exception_of_yojson tree path)
      | _, "RateLimitExceededException" ->
          `RateLimitExceededException
            (Json_deserializers.rate_limit_exceeded_exception_of_yojson tree path)
      | _, "ServerInternalException" ->
          `ServerInternalException
            (Json_deserializers.server_internal_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_service_settings_request) -> [])
      ~input_serializer:(fun (request : get_service_settings_request) ->
        Json_serializers.get_service_settings_request_to_yojson request)
      ~shape_name:"AWSLicenseManager.GetServiceSettings" ~service
      ~output_deserializer:Json_deserializers.get_service_settings_response_of_yojson
      ~error_deserializer

  let request context (request : get_service_settings_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_service_settings_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListAssetsForLicenseAssetGroup = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.licensemanager#AccessDeniedException"
    | `AuthorizationException _ -> "com.amazonaws.licensemanager#AuthorizationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.licensemanager#InvalidParameterValueException"
    | `RateLimitExceededException _ -> "com.amazonaws.licensemanager#RateLimitExceededException"
    | `ServerInternalException _ -> "com.amazonaws.licensemanager#ServerInternalException"
    | `ValidationException _ -> "com.amazonaws.licensemanager#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AuthorizationException" ->
          `AuthorizationException (Json_deserializers.authorization_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "RateLimitExceededException" ->
          `RateLimitExceededException
            (Json_deserializers.rate_limit_exceeded_exception_of_yojson tree path)
      | _, "ServerInternalException" ->
          `ServerInternalException
            (Json_deserializers.server_internal_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_assets_for_license_asset_group_request) -> [])
      ~input_serializer:(fun (request : list_assets_for_license_asset_group_request) ->
        Json_serializers.list_assets_for_license_asset_group_request_to_yojson request)
      ~shape_name:"AWSLicenseManager.ListAssetsForLicenseAssetGroup" ~service
      ~output_deserializer:Json_deserializers.list_assets_for_license_asset_group_response_of_yojson
      ~error_deserializer

  let request context (request : list_assets_for_license_asset_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_assets_for_license_asset_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListAssociationsForLicenseConfiguration = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.licensemanager#AccessDeniedException"
    | `AuthorizationException _ -> "com.amazonaws.licensemanager#AuthorizationException"
    | `FilterLimitExceededException _ -> "com.amazonaws.licensemanager#FilterLimitExceededException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.licensemanager#InvalidParameterValueException"
    | `RateLimitExceededException _ -> "com.amazonaws.licensemanager#RateLimitExceededException"
    | `ServerInternalException _ -> "com.amazonaws.licensemanager#ServerInternalException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AuthorizationException" ->
          `AuthorizationException (Json_deserializers.authorization_exception_of_yojson tree path)
      | _, "FilterLimitExceededException" ->
          `FilterLimitExceededException
            (Json_deserializers.filter_limit_exceeded_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "RateLimitExceededException" ->
          `RateLimitExceededException
            (Json_deserializers.rate_limit_exceeded_exception_of_yojson tree path)
      | _, "ServerInternalException" ->
          `ServerInternalException
            (Json_deserializers.server_internal_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_associations_for_license_configuration_request) -> [])
      ~input_serializer:(fun (request : list_associations_for_license_configuration_request) ->
        Json_serializers.list_associations_for_license_configuration_request_to_yojson request)
      ~shape_name:"AWSLicenseManager.ListAssociationsForLicenseConfiguration" ~service
      ~output_deserializer:
        Json_deserializers.list_associations_for_license_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : list_associations_for_license_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_associations_for_license_configuration_request)
      =
    Smaws_Lib.Direct.call context operation request
end

module ListDistributedGrants = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.licensemanager#AccessDeniedException"
    | `AuthorizationException _ -> "com.amazonaws.licensemanager#AuthorizationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.licensemanager#InvalidParameterValueException"
    | `RateLimitExceededException _ -> "com.amazonaws.licensemanager#RateLimitExceededException"
    | `ResourceLimitExceededException _ ->
        "com.amazonaws.licensemanager#ResourceLimitExceededException"
    | `ServerInternalException _ -> "com.amazonaws.licensemanager#ServerInternalException"
    | `ValidationException _ -> "com.amazonaws.licensemanager#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AuthorizationException" ->
          `AuthorizationException (Json_deserializers.authorization_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "RateLimitExceededException" ->
          `RateLimitExceededException
            (Json_deserializers.rate_limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceLimitExceededException" ->
          `ResourceLimitExceededException
            (Json_deserializers.resource_limit_exceeded_exception_of_yojson tree path)
      | _, "ServerInternalException" ->
          `ServerInternalException
            (Json_deserializers.server_internal_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_distributed_grants_request) -> [])
      ~input_serializer:(fun (request : list_distributed_grants_request) ->
        Json_serializers.list_distributed_grants_request_to_yojson request)
      ~shape_name:"AWSLicenseManager.ListDistributedGrants" ~service
      ~output_deserializer:Json_deserializers.list_distributed_grants_response_of_yojson
      ~error_deserializer

  let request context (request : list_distributed_grants_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_distributed_grants_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListFailuresForLicenseConfigurationOperations = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.licensemanager#AccessDeniedException"
    | `AuthorizationException _ -> "com.amazonaws.licensemanager#AuthorizationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.licensemanager#InvalidParameterValueException"
    | `RateLimitExceededException _ -> "com.amazonaws.licensemanager#RateLimitExceededException"
    | `ServerInternalException _ -> "com.amazonaws.licensemanager#ServerInternalException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AuthorizationException" ->
          `AuthorizationException (Json_deserializers.authorization_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "RateLimitExceededException" ->
          `RateLimitExceededException
            (Json_deserializers.rate_limit_exceeded_exception_of_yojson tree path)
      | _, "ServerInternalException" ->
          `ServerInternalException
            (Json_deserializers.server_internal_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_failures_for_license_configuration_operations_request) -> [])
      ~input_serializer:(fun
          (request : list_failures_for_license_configuration_operations_request) ->
        Json_serializers.list_failures_for_license_configuration_operations_request_to_yojson
          request)
      ~shape_name:"AWSLicenseManager.ListFailuresForLicenseConfigurationOperations" ~service
      ~output_deserializer:
        Json_deserializers.list_failures_for_license_configuration_operations_response_of_yojson
      ~error_deserializer

  let request context (request : list_failures_for_license_configuration_operations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : list_failures_for_license_configuration_operations_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListLicenseAssetGroups = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.licensemanager#AccessDeniedException"
    | `AuthorizationException _ -> "com.amazonaws.licensemanager#AuthorizationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.licensemanager#InvalidParameterValueException"
    | `RateLimitExceededException _ -> "com.amazonaws.licensemanager#RateLimitExceededException"
    | `ServerInternalException _ -> "com.amazonaws.licensemanager#ServerInternalException"
    | `ValidationException _ -> "com.amazonaws.licensemanager#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AuthorizationException" ->
          `AuthorizationException (Json_deserializers.authorization_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "RateLimitExceededException" ->
          `RateLimitExceededException
            (Json_deserializers.rate_limit_exceeded_exception_of_yojson tree path)
      | _, "ServerInternalException" ->
          `ServerInternalException
            (Json_deserializers.server_internal_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_license_asset_groups_request) -> [])
      ~input_serializer:(fun (request : list_license_asset_groups_request) ->
        Json_serializers.list_license_asset_groups_request_to_yojson request)
      ~shape_name:"AWSLicenseManager.ListLicenseAssetGroups" ~service
      ~output_deserializer:Json_deserializers.list_license_asset_groups_response_of_yojson
      ~error_deserializer

  let request context (request : list_license_asset_groups_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_license_asset_groups_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListLicenseAssetRulesets = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.licensemanager#AccessDeniedException"
    | `AuthorizationException _ -> "com.amazonaws.licensemanager#AuthorizationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.licensemanager#InvalidParameterValueException"
    | `RateLimitExceededException _ -> "com.amazonaws.licensemanager#RateLimitExceededException"
    | `ServerInternalException _ -> "com.amazonaws.licensemanager#ServerInternalException"
    | `ValidationException _ -> "com.amazonaws.licensemanager#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AuthorizationException" ->
          `AuthorizationException (Json_deserializers.authorization_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "RateLimitExceededException" ->
          `RateLimitExceededException
            (Json_deserializers.rate_limit_exceeded_exception_of_yojson tree path)
      | _, "ServerInternalException" ->
          `ServerInternalException
            (Json_deserializers.server_internal_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_license_asset_rulesets_request) -> [])
      ~input_serializer:(fun (request : list_license_asset_rulesets_request) ->
        Json_serializers.list_license_asset_rulesets_request_to_yojson request)
      ~shape_name:"AWSLicenseManager.ListLicenseAssetRulesets" ~service
      ~output_deserializer:Json_deserializers.list_license_asset_rulesets_response_of_yojson
      ~error_deserializer

  let request context (request : list_license_asset_rulesets_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_license_asset_rulesets_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListLicenseConfigurations = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.licensemanager#AccessDeniedException"
    | `AuthorizationException _ -> "com.amazonaws.licensemanager#AuthorizationException"
    | `FilterLimitExceededException _ -> "com.amazonaws.licensemanager#FilterLimitExceededException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.licensemanager#InvalidParameterValueException"
    | `RateLimitExceededException _ -> "com.amazonaws.licensemanager#RateLimitExceededException"
    | `ServerInternalException _ -> "com.amazonaws.licensemanager#ServerInternalException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AuthorizationException" ->
          `AuthorizationException (Json_deserializers.authorization_exception_of_yojson tree path)
      | _, "FilterLimitExceededException" ->
          `FilterLimitExceededException
            (Json_deserializers.filter_limit_exceeded_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "RateLimitExceededException" ->
          `RateLimitExceededException
            (Json_deserializers.rate_limit_exceeded_exception_of_yojson tree path)
      | _, "ServerInternalException" ->
          `ServerInternalException
            (Json_deserializers.server_internal_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_license_configurations_request) -> [])
      ~input_serializer:(fun (request : list_license_configurations_request) ->
        Json_serializers.list_license_configurations_request_to_yojson request)
      ~shape_name:"AWSLicenseManager.ListLicenseConfigurations" ~service
      ~output_deserializer:Json_deserializers.list_license_configurations_response_of_yojson
      ~error_deserializer

  let request context (request : list_license_configurations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_license_configurations_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListLicenseConfigurationsForOrganization = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.licensemanager#AccessDeniedException"
    | `AuthorizationException _ -> "com.amazonaws.licensemanager#AuthorizationException"
    | `FilterLimitExceededException _ -> "com.amazonaws.licensemanager#FilterLimitExceededException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.licensemanager#InvalidParameterValueException"
    | `RateLimitExceededException _ -> "com.amazonaws.licensemanager#RateLimitExceededException"
    | `ServerInternalException _ -> "com.amazonaws.licensemanager#ServerInternalException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AuthorizationException" ->
          `AuthorizationException (Json_deserializers.authorization_exception_of_yojson tree path)
      | _, "FilterLimitExceededException" ->
          `FilterLimitExceededException
            (Json_deserializers.filter_limit_exceeded_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "RateLimitExceededException" ->
          `RateLimitExceededException
            (Json_deserializers.rate_limit_exceeded_exception_of_yojson tree path)
      | _, "ServerInternalException" ->
          `ServerInternalException
            (Json_deserializers.server_internal_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_license_configurations_for_organization_request) -> [])
      ~input_serializer:(fun (request : list_license_configurations_for_organization_request) ->
        Json_serializers.list_license_configurations_for_organization_request_to_yojson request)
      ~shape_name:"AWSLicenseManager.ListLicenseConfigurationsForOrganization" ~service
      ~output_deserializer:
        Json_deserializers.list_license_configurations_for_organization_response_of_yojson
      ~error_deserializer

  let request context (request : list_license_configurations_for_organization_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_license_configurations_for_organization_request)
      =
    Smaws_Lib.Direct.call context operation request
end

module ListLicenseConversionTasks = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.licensemanager#AccessDeniedException"
    | `AuthorizationException _ -> "com.amazonaws.licensemanager#AuthorizationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.licensemanager#InvalidParameterValueException"
    | `RateLimitExceededException _ -> "com.amazonaws.licensemanager#RateLimitExceededException"
    | `ServerInternalException _ -> "com.amazonaws.licensemanager#ServerInternalException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AuthorizationException" ->
          `AuthorizationException (Json_deserializers.authorization_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "RateLimitExceededException" ->
          `RateLimitExceededException
            (Json_deserializers.rate_limit_exceeded_exception_of_yojson tree path)
      | _, "ServerInternalException" ->
          `ServerInternalException
            (Json_deserializers.server_internal_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_license_conversion_tasks_request) -> [])
      ~input_serializer:(fun (request : list_license_conversion_tasks_request) ->
        Json_serializers.list_license_conversion_tasks_request_to_yojson request)
      ~shape_name:"AWSLicenseManager.ListLicenseConversionTasks" ~service
      ~output_deserializer:Json_deserializers.list_license_conversion_tasks_response_of_yojson
      ~error_deserializer

  let request context (request : list_license_conversion_tasks_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_license_conversion_tasks_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListLicenseManagerReportGenerators = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.licensemanager#AccessDeniedException"
    | `AuthorizationException _ -> "com.amazonaws.licensemanager#AuthorizationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.licensemanager#InvalidParameterValueException"
    | `RateLimitExceededException _ -> "com.amazonaws.licensemanager#RateLimitExceededException"
    | `ResourceLimitExceededException _ ->
        "com.amazonaws.licensemanager#ResourceLimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.licensemanager#ResourceNotFoundException"
    | `ServerInternalException _ -> "com.amazonaws.licensemanager#ServerInternalException"
    | `ValidationException _ -> "com.amazonaws.licensemanager#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AuthorizationException" ->
          `AuthorizationException (Json_deserializers.authorization_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "RateLimitExceededException" ->
          `RateLimitExceededException
            (Json_deserializers.rate_limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceLimitExceededException" ->
          `ResourceLimitExceededException
            (Json_deserializers.resource_limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServerInternalException" ->
          `ServerInternalException
            (Json_deserializers.server_internal_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_license_manager_report_generators_request) -> [])
      ~input_serializer:(fun (request : list_license_manager_report_generators_request) ->
        Json_serializers.list_license_manager_report_generators_request_to_yojson request)
      ~shape_name:"AWSLicenseManager.ListLicenseManagerReportGenerators" ~service
      ~output_deserializer:
        Json_deserializers.list_license_manager_report_generators_response_of_yojson
      ~error_deserializer

  let request context (request : list_license_manager_report_generators_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_license_manager_report_generators_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListLicenseSpecificationsForResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.licensemanager#AccessDeniedException"
    | `AuthorizationException _ -> "com.amazonaws.licensemanager#AuthorizationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.licensemanager#InvalidParameterValueException"
    | `RateLimitExceededException _ -> "com.amazonaws.licensemanager#RateLimitExceededException"
    | `ServerInternalException _ -> "com.amazonaws.licensemanager#ServerInternalException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AuthorizationException" ->
          `AuthorizationException (Json_deserializers.authorization_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "RateLimitExceededException" ->
          `RateLimitExceededException
            (Json_deserializers.rate_limit_exceeded_exception_of_yojson tree path)
      | _, "ServerInternalException" ->
          `ServerInternalException
            (Json_deserializers.server_internal_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_license_specifications_for_resource_request) -> [])
      ~input_serializer:(fun (request : list_license_specifications_for_resource_request) ->
        Json_serializers.list_license_specifications_for_resource_request_to_yojson request)
      ~shape_name:"AWSLicenseManager.ListLicenseSpecificationsForResource" ~service
      ~output_deserializer:
        Json_deserializers.list_license_specifications_for_resource_response_of_yojson
      ~error_deserializer

  let request context (request : list_license_specifications_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_license_specifications_for_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListLicenseVersions = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.licensemanager#AccessDeniedException"
    | `AuthorizationException _ -> "com.amazonaws.licensemanager#AuthorizationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.licensemanager#InvalidParameterValueException"
    | `RateLimitExceededException _ -> "com.amazonaws.licensemanager#RateLimitExceededException"
    | `ServerInternalException _ -> "com.amazonaws.licensemanager#ServerInternalException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AuthorizationException" ->
          `AuthorizationException (Json_deserializers.authorization_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "RateLimitExceededException" ->
          `RateLimitExceededException
            (Json_deserializers.rate_limit_exceeded_exception_of_yojson tree path)
      | _, "ServerInternalException" ->
          `ServerInternalException
            (Json_deserializers.server_internal_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_license_versions_request) -> [])
      ~input_serializer:(fun (request : list_license_versions_request) ->
        Json_serializers.list_license_versions_request_to_yojson request)
      ~shape_name:"AWSLicenseManager.ListLicenseVersions" ~service
      ~output_deserializer:Json_deserializers.list_license_versions_response_of_yojson
      ~error_deserializer

  let request context (request : list_license_versions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_license_versions_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListLicenses = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.licensemanager#AccessDeniedException"
    | `AuthorizationException _ -> "com.amazonaws.licensemanager#AuthorizationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.licensemanager#InvalidParameterValueException"
    | `RateLimitExceededException _ -> "com.amazonaws.licensemanager#RateLimitExceededException"
    | `ServerInternalException _ -> "com.amazonaws.licensemanager#ServerInternalException"
    | `ValidationException _ -> "com.amazonaws.licensemanager#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AuthorizationException" ->
          `AuthorizationException (Json_deserializers.authorization_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "RateLimitExceededException" ->
          `RateLimitExceededException
            (Json_deserializers.rate_limit_exceeded_exception_of_yojson tree path)
      | _, "ServerInternalException" ->
          `ServerInternalException
            (Json_deserializers.server_internal_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_licenses_request) -> [])
      ~input_serializer:(fun (request : list_licenses_request) ->
        Json_serializers.list_licenses_request_to_yojson request)
      ~shape_name:"AWSLicenseManager.ListLicenses" ~service
      ~output_deserializer:Json_deserializers.list_licenses_response_of_yojson ~error_deserializer

  let request context (request : list_licenses_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_licenses_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListReceivedGrants = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.licensemanager#AccessDeniedException"
    | `AuthorizationException _ -> "com.amazonaws.licensemanager#AuthorizationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.licensemanager#InvalidParameterValueException"
    | `RateLimitExceededException _ -> "com.amazonaws.licensemanager#RateLimitExceededException"
    | `ResourceLimitExceededException _ ->
        "com.amazonaws.licensemanager#ResourceLimitExceededException"
    | `ServerInternalException _ -> "com.amazonaws.licensemanager#ServerInternalException"
    | `ValidationException _ -> "com.amazonaws.licensemanager#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AuthorizationException" ->
          `AuthorizationException (Json_deserializers.authorization_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "RateLimitExceededException" ->
          `RateLimitExceededException
            (Json_deserializers.rate_limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceLimitExceededException" ->
          `ResourceLimitExceededException
            (Json_deserializers.resource_limit_exceeded_exception_of_yojson tree path)
      | _, "ServerInternalException" ->
          `ServerInternalException
            (Json_deserializers.server_internal_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_received_grants_request) -> [])
      ~input_serializer:(fun (request : list_received_grants_request) ->
        Json_serializers.list_received_grants_request_to_yojson request)
      ~shape_name:"AWSLicenseManager.ListReceivedGrants" ~service
      ~output_deserializer:Json_deserializers.list_received_grants_response_of_yojson
      ~error_deserializer

  let request context (request : list_received_grants_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_received_grants_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListReceivedGrantsForOrganization = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.licensemanager#AccessDeniedException"
    | `AuthorizationException _ -> "com.amazonaws.licensemanager#AuthorizationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.licensemanager#InvalidParameterValueException"
    | `RateLimitExceededException _ -> "com.amazonaws.licensemanager#RateLimitExceededException"
    | `ResourceLimitExceededException _ ->
        "com.amazonaws.licensemanager#ResourceLimitExceededException"
    | `ServerInternalException _ -> "com.amazonaws.licensemanager#ServerInternalException"
    | `ValidationException _ -> "com.amazonaws.licensemanager#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AuthorizationException" ->
          `AuthorizationException (Json_deserializers.authorization_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "RateLimitExceededException" ->
          `RateLimitExceededException
            (Json_deserializers.rate_limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceLimitExceededException" ->
          `ResourceLimitExceededException
            (Json_deserializers.resource_limit_exceeded_exception_of_yojson tree path)
      | _, "ServerInternalException" ->
          `ServerInternalException
            (Json_deserializers.server_internal_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_received_grants_for_organization_request) -> [])
      ~input_serializer:(fun (request : list_received_grants_for_organization_request) ->
        Json_serializers.list_received_grants_for_organization_request_to_yojson request)
      ~shape_name:"AWSLicenseManager.ListReceivedGrantsForOrganization" ~service
      ~output_deserializer:
        Json_deserializers.list_received_grants_for_organization_response_of_yojson
      ~error_deserializer

  let request context (request : list_received_grants_for_organization_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_received_grants_for_organization_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListReceivedLicenses = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.licensemanager#AccessDeniedException"
    | `AuthorizationException _ -> "com.amazonaws.licensemanager#AuthorizationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.licensemanager#InvalidParameterValueException"
    | `RateLimitExceededException _ -> "com.amazonaws.licensemanager#RateLimitExceededException"
    | `ResourceLimitExceededException _ ->
        "com.amazonaws.licensemanager#ResourceLimitExceededException"
    | `ServerInternalException _ -> "com.amazonaws.licensemanager#ServerInternalException"
    | `ValidationException _ -> "com.amazonaws.licensemanager#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AuthorizationException" ->
          `AuthorizationException (Json_deserializers.authorization_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "RateLimitExceededException" ->
          `RateLimitExceededException
            (Json_deserializers.rate_limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceLimitExceededException" ->
          `ResourceLimitExceededException
            (Json_deserializers.resource_limit_exceeded_exception_of_yojson tree path)
      | _, "ServerInternalException" ->
          `ServerInternalException
            (Json_deserializers.server_internal_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_received_licenses_request) -> [])
      ~input_serializer:(fun (request : list_received_licenses_request) ->
        Json_serializers.list_received_licenses_request_to_yojson request)
      ~shape_name:"AWSLicenseManager.ListReceivedLicenses" ~service
      ~output_deserializer:Json_deserializers.list_received_licenses_response_of_yojson
      ~error_deserializer

  let request context (request : list_received_licenses_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_received_licenses_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListReceivedLicensesForOrganization = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.licensemanager#AccessDeniedException"
    | `AuthorizationException _ -> "com.amazonaws.licensemanager#AuthorizationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.licensemanager#InvalidParameterValueException"
    | `RateLimitExceededException _ -> "com.amazonaws.licensemanager#RateLimitExceededException"
    | `ResourceLimitExceededException _ ->
        "com.amazonaws.licensemanager#ResourceLimitExceededException"
    | `ServerInternalException _ -> "com.amazonaws.licensemanager#ServerInternalException"
    | `ValidationException _ -> "com.amazonaws.licensemanager#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AuthorizationException" ->
          `AuthorizationException (Json_deserializers.authorization_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "RateLimitExceededException" ->
          `RateLimitExceededException
            (Json_deserializers.rate_limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceLimitExceededException" ->
          `ResourceLimitExceededException
            (Json_deserializers.resource_limit_exceeded_exception_of_yojson tree path)
      | _, "ServerInternalException" ->
          `ServerInternalException
            (Json_deserializers.server_internal_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_received_licenses_for_organization_request) -> [])
      ~input_serializer:(fun (request : list_received_licenses_for_organization_request) ->
        Json_serializers.list_received_licenses_for_organization_request_to_yojson request)
      ~shape_name:"AWSLicenseManager.ListReceivedLicensesForOrganization" ~service
      ~output_deserializer:
        Json_deserializers.list_received_licenses_for_organization_response_of_yojson
      ~error_deserializer

  let request context (request : list_received_licenses_for_organization_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_received_licenses_for_organization_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListResourceInventory = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.licensemanager#AccessDeniedException"
    | `AuthorizationException _ -> "com.amazonaws.licensemanager#AuthorizationException"
    | `FailedDependencyException _ -> "com.amazonaws.licensemanager#FailedDependencyException"
    | `FilterLimitExceededException _ -> "com.amazonaws.licensemanager#FilterLimitExceededException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.licensemanager#InvalidParameterValueException"
    | `RateLimitExceededException _ -> "com.amazonaws.licensemanager#RateLimitExceededException"
    | `ServerInternalException _ -> "com.amazonaws.licensemanager#ServerInternalException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AuthorizationException" ->
          `AuthorizationException (Json_deserializers.authorization_exception_of_yojson tree path)
      | _, "FailedDependencyException" ->
          `FailedDependencyException
            (Json_deserializers.failed_dependency_exception_of_yojson tree path)
      | _, "FilterLimitExceededException" ->
          `FilterLimitExceededException
            (Json_deserializers.filter_limit_exceeded_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "RateLimitExceededException" ->
          `RateLimitExceededException
            (Json_deserializers.rate_limit_exceeded_exception_of_yojson tree path)
      | _, "ServerInternalException" ->
          `ServerInternalException
            (Json_deserializers.server_internal_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_resource_inventory_request) -> [])
      ~input_serializer:(fun (request : list_resource_inventory_request) ->
        Json_serializers.list_resource_inventory_request_to_yojson request)
      ~shape_name:"AWSLicenseManager.ListResourceInventory" ~service
      ~output_deserializer:Json_deserializers.list_resource_inventory_response_of_yojson
      ~error_deserializer

  let request context (request : list_resource_inventory_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_resource_inventory_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListTagsForResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.licensemanager#AccessDeniedException"
    | `AuthorizationException _ -> "com.amazonaws.licensemanager#AuthorizationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.licensemanager#InvalidParameterValueException"
    | `RateLimitExceededException _ -> "com.amazonaws.licensemanager#RateLimitExceededException"
    | `ServerInternalException _ -> "com.amazonaws.licensemanager#ServerInternalException"
    | `ValidationException _ -> "com.amazonaws.licensemanager#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AuthorizationException" ->
          `AuthorizationException (Json_deserializers.authorization_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "RateLimitExceededException" ->
          `RateLimitExceededException
            (Json_deserializers.rate_limit_exceeded_exception_of_yojson tree path)
      | _, "ServerInternalException" ->
          `ServerInternalException
            (Json_deserializers.server_internal_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_tags_for_resource_request) -> [])
      ~input_serializer:(fun (request : list_tags_for_resource_request) ->
        Json_serializers.list_tags_for_resource_request_to_yojson request)
      ~shape_name:"AWSLicenseManager.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_response_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListTokens = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.licensemanager#AccessDeniedException"
    | `AuthorizationException _ -> "com.amazonaws.licensemanager#AuthorizationException"
    | `RateLimitExceededException _ -> "com.amazonaws.licensemanager#RateLimitExceededException"
    | `ServerInternalException _ -> "com.amazonaws.licensemanager#ServerInternalException"
    | `ValidationException _ -> "com.amazonaws.licensemanager#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AuthorizationException" ->
          `AuthorizationException (Json_deserializers.authorization_exception_of_yojson tree path)
      | _, "RateLimitExceededException" ->
          `RateLimitExceededException
            (Json_deserializers.rate_limit_exceeded_exception_of_yojson tree path)
      | _, "ServerInternalException" ->
          `ServerInternalException
            (Json_deserializers.server_internal_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_tokens_request) -> [])
      ~input_serializer:(fun (request : list_tokens_request) ->
        Json_serializers.list_tokens_request_to_yojson request)
      ~shape_name:"AWSLicenseManager.ListTokens" ~service
      ~output_deserializer:Json_deserializers.list_tokens_response_of_yojson ~error_deserializer

  let request context (request : list_tokens_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tokens_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListUsageForLicenseConfiguration = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.licensemanager#AccessDeniedException"
    | `AuthorizationException _ -> "com.amazonaws.licensemanager#AuthorizationException"
    | `FilterLimitExceededException _ -> "com.amazonaws.licensemanager#FilterLimitExceededException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.licensemanager#InvalidParameterValueException"
    | `RateLimitExceededException _ -> "com.amazonaws.licensemanager#RateLimitExceededException"
    | `ServerInternalException _ -> "com.amazonaws.licensemanager#ServerInternalException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AuthorizationException" ->
          `AuthorizationException (Json_deserializers.authorization_exception_of_yojson tree path)
      | _, "FilterLimitExceededException" ->
          `FilterLimitExceededException
            (Json_deserializers.filter_limit_exceeded_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "RateLimitExceededException" ->
          `RateLimitExceededException
            (Json_deserializers.rate_limit_exceeded_exception_of_yojson tree path)
      | _, "ServerInternalException" ->
          `ServerInternalException
            (Json_deserializers.server_internal_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_usage_for_license_configuration_request) -> [])
      ~input_serializer:(fun (request : list_usage_for_license_configuration_request) ->
        Json_serializers.list_usage_for_license_configuration_request_to_yojson request)
      ~shape_name:"AWSLicenseManager.ListUsageForLicenseConfiguration" ~service
      ~output_deserializer:
        Json_deserializers.list_usage_for_license_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : list_usage_for_license_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_usage_for_license_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module RejectGrant = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.licensemanager#AccessDeniedException"
    | `AuthorizationException _ -> "com.amazonaws.licensemanager#AuthorizationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.licensemanager#InvalidParameterValueException"
    | `RateLimitExceededException _ -> "com.amazonaws.licensemanager#RateLimitExceededException"
    | `ResourceLimitExceededException _ ->
        "com.amazonaws.licensemanager#ResourceLimitExceededException"
    | `ServerInternalException _ -> "com.amazonaws.licensemanager#ServerInternalException"
    | `ValidationException _ -> "com.amazonaws.licensemanager#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AuthorizationException" ->
          `AuthorizationException (Json_deserializers.authorization_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "RateLimitExceededException" ->
          `RateLimitExceededException
            (Json_deserializers.rate_limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceLimitExceededException" ->
          `ResourceLimitExceededException
            (Json_deserializers.resource_limit_exceeded_exception_of_yojson tree path)
      | _, "ServerInternalException" ->
          `ServerInternalException
            (Json_deserializers.server_internal_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : reject_grant_request) -> [])
      ~input_serializer:(fun (request : reject_grant_request) ->
        Json_serializers.reject_grant_request_to_yojson request)
      ~shape_name:"AWSLicenseManager.RejectGrant" ~service
      ~output_deserializer:Json_deserializers.reject_grant_response_of_yojson ~error_deserializer

  let request context (request : reject_grant_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : reject_grant_request) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.licensemanager#AccessDeniedException"
    | `AuthorizationException _ -> "com.amazonaws.licensemanager#AuthorizationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.licensemanager#InvalidParameterValueException"
    | `RateLimitExceededException _ -> "com.amazonaws.licensemanager#RateLimitExceededException"
    | `ServerInternalException _ -> "com.amazonaws.licensemanager#ServerInternalException"
    | `ValidationException _ -> "com.amazonaws.licensemanager#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AuthorizationException" ->
          `AuthorizationException (Json_deserializers.authorization_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "RateLimitExceededException" ->
          `RateLimitExceededException
            (Json_deserializers.rate_limit_exceeded_exception_of_yojson tree path)
      | _, "ServerInternalException" ->
          `ServerInternalException
            (Json_deserializers.server_internal_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : tag_resource_request) -> [])
      ~input_serializer:(fun (request : tag_resource_request) ->
        Json_serializers.tag_resource_request_to_yojson request)
      ~shape_name:"AWSLicenseManager.TagResource" ~service
      ~output_deserializer:Json_deserializers.tag_resource_response_of_yojson ~error_deserializer

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.licensemanager#AccessDeniedException"
    | `AuthorizationException _ -> "com.amazonaws.licensemanager#AuthorizationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.licensemanager#InvalidParameterValueException"
    | `RateLimitExceededException _ -> "com.amazonaws.licensemanager#RateLimitExceededException"
    | `ServerInternalException _ -> "com.amazonaws.licensemanager#ServerInternalException"
    | `ValidationException _ -> "com.amazonaws.licensemanager#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AuthorizationException" ->
          `AuthorizationException (Json_deserializers.authorization_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "RateLimitExceededException" ->
          `RateLimitExceededException
            (Json_deserializers.rate_limit_exceeded_exception_of_yojson tree path)
      | _, "ServerInternalException" ->
          `ServerInternalException
            (Json_deserializers.server_internal_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : untag_resource_request) -> [])
      ~input_serializer:(fun (request : untag_resource_request) ->
        Json_serializers.untag_resource_request_to_yojson request)
      ~shape_name:"AWSLicenseManager.UntagResource" ~service
      ~output_deserializer:Json_deserializers.untag_resource_response_of_yojson ~error_deserializer

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateLicenseAssetGroup = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.licensemanager#AccessDeniedException"
    | `AuthorizationException _ -> "com.amazonaws.licensemanager#AuthorizationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.licensemanager#InvalidParameterValueException"
    | `RateLimitExceededException _ -> "com.amazonaws.licensemanager#RateLimitExceededException"
    | `ServerInternalException _ -> "com.amazonaws.licensemanager#ServerInternalException"
    | `ValidationException _ -> "com.amazonaws.licensemanager#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AuthorizationException" ->
          `AuthorizationException (Json_deserializers.authorization_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "RateLimitExceededException" ->
          `RateLimitExceededException
            (Json_deserializers.rate_limit_exceeded_exception_of_yojson tree path)
      | _, "ServerInternalException" ->
          `ServerInternalException
            (Json_deserializers.server_internal_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_license_asset_group_request) -> [])
      ~input_serializer:(fun (request : update_license_asset_group_request) ->
        Json_serializers.update_license_asset_group_request_to_yojson request)
      ~shape_name:"AWSLicenseManager.UpdateLicenseAssetGroup" ~service
      ~output_deserializer:Json_deserializers.update_license_asset_group_response_of_yojson
      ~error_deserializer

  let request context (request : update_license_asset_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_license_asset_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateLicenseAssetRuleset = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.licensemanager#AccessDeniedException"
    | `AuthorizationException _ -> "com.amazonaws.licensemanager#AuthorizationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.licensemanager#InvalidParameterValueException"
    | `RateLimitExceededException _ -> "com.amazonaws.licensemanager#RateLimitExceededException"
    | `ServerInternalException _ -> "com.amazonaws.licensemanager#ServerInternalException"
    | `ValidationException _ -> "com.amazonaws.licensemanager#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AuthorizationException" ->
          `AuthorizationException (Json_deserializers.authorization_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "RateLimitExceededException" ->
          `RateLimitExceededException
            (Json_deserializers.rate_limit_exceeded_exception_of_yojson tree path)
      | _, "ServerInternalException" ->
          `ServerInternalException
            (Json_deserializers.server_internal_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_license_asset_ruleset_request) -> [])
      ~input_serializer:(fun (request : update_license_asset_ruleset_request) ->
        Json_serializers.update_license_asset_ruleset_request_to_yojson request)
      ~shape_name:"AWSLicenseManager.UpdateLicenseAssetRuleset" ~service
      ~output_deserializer:Json_deserializers.update_license_asset_ruleset_response_of_yojson
      ~error_deserializer

  let request context (request : update_license_asset_ruleset_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_license_asset_ruleset_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateLicenseConfiguration = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.licensemanager#AccessDeniedException"
    | `AuthorizationException _ -> "com.amazonaws.licensemanager#AuthorizationException"
    | `ConflictException _ -> "com.amazonaws.licensemanager#ConflictException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.licensemanager#InvalidParameterValueException"
    | `RateLimitExceededException _ -> "com.amazonaws.licensemanager#RateLimitExceededException"
    | `ResourceLimitExceededException _ ->
        "com.amazonaws.licensemanager#ResourceLimitExceededException"
    | `ServerInternalException _ -> "com.amazonaws.licensemanager#ServerInternalException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AuthorizationException" ->
          `AuthorizationException (Json_deserializers.authorization_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "RateLimitExceededException" ->
          `RateLimitExceededException
            (Json_deserializers.rate_limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceLimitExceededException" ->
          `ResourceLimitExceededException
            (Json_deserializers.resource_limit_exceeded_exception_of_yojson tree path)
      | _, "ServerInternalException" ->
          `ServerInternalException
            (Json_deserializers.server_internal_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_license_configuration_request) -> [])
      ~input_serializer:(fun (request : update_license_configuration_request) ->
        Json_serializers.update_license_configuration_request_to_yojson request)
      ~shape_name:"AWSLicenseManager.UpdateLicenseConfiguration" ~service
      ~output_deserializer:Json_deserializers.update_license_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : update_license_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_license_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateLicenseManagerReportGenerator = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.licensemanager#AccessDeniedException"
    | `AuthorizationException _ -> "com.amazonaws.licensemanager#AuthorizationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.licensemanager#InvalidParameterValueException"
    | `RateLimitExceededException _ -> "com.amazonaws.licensemanager#RateLimitExceededException"
    | `ResourceLimitExceededException _ ->
        "com.amazonaws.licensemanager#ResourceLimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.licensemanager#ResourceNotFoundException"
    | `ServerInternalException _ -> "com.amazonaws.licensemanager#ServerInternalException"
    | `ValidationException _ -> "com.amazonaws.licensemanager#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AuthorizationException" ->
          `AuthorizationException (Json_deserializers.authorization_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "RateLimitExceededException" ->
          `RateLimitExceededException
            (Json_deserializers.rate_limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceLimitExceededException" ->
          `ResourceLimitExceededException
            (Json_deserializers.resource_limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServerInternalException" ->
          `ServerInternalException
            (Json_deserializers.server_internal_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_license_manager_report_generator_request) -> [])
      ~input_serializer:(fun (request : update_license_manager_report_generator_request) ->
        Json_serializers.update_license_manager_report_generator_request_to_yojson request)
      ~shape_name:"AWSLicenseManager.UpdateLicenseManagerReportGenerator" ~service
      ~output_deserializer:
        Json_deserializers.update_license_manager_report_generator_response_of_yojson
      ~error_deserializer

  let request context (request : update_license_manager_report_generator_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_license_manager_report_generator_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateLicenseSpecificationsForResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.licensemanager#AccessDeniedException"
    | `AuthorizationException _ -> "com.amazonaws.licensemanager#AuthorizationException"
    | `ConflictException _ -> "com.amazonaws.licensemanager#ConflictException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.licensemanager#InvalidParameterValueException"
    | `InvalidResourceStateException _ ->
        "com.amazonaws.licensemanager#InvalidResourceStateException"
    | `LicenseUsageException _ -> "com.amazonaws.licensemanager#LicenseUsageException"
    | `RateLimitExceededException _ -> "com.amazonaws.licensemanager#RateLimitExceededException"
    | `ServerInternalException _ -> "com.amazonaws.licensemanager#ServerInternalException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AuthorizationException" ->
          `AuthorizationException (Json_deserializers.authorization_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "InvalidResourceStateException" ->
          `InvalidResourceStateException
            (Json_deserializers.invalid_resource_state_exception_of_yojson tree path)
      | _, "LicenseUsageException" ->
          `LicenseUsageException (Json_deserializers.license_usage_exception_of_yojson tree path)
      | _, "RateLimitExceededException" ->
          `RateLimitExceededException
            (Json_deserializers.rate_limit_exceeded_exception_of_yojson tree path)
      | _, "ServerInternalException" ->
          `ServerInternalException
            (Json_deserializers.server_internal_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_license_specifications_for_resource_request) -> [])
      ~input_serializer:(fun (request : update_license_specifications_for_resource_request) ->
        Json_serializers.update_license_specifications_for_resource_request_to_yojson request)
      ~shape_name:"AWSLicenseManager.UpdateLicenseSpecificationsForResource" ~service
      ~output_deserializer:
        Json_deserializers.update_license_specifications_for_resource_response_of_yojson
      ~error_deserializer

  let request context (request : update_license_specifications_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_license_specifications_for_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateServiceSettings = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.licensemanager#AccessDeniedException"
    | `AuthorizationException _ -> "com.amazonaws.licensemanager#AuthorizationException"
    | `ConflictException _ -> "com.amazonaws.licensemanager#ConflictException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.licensemanager#InvalidParameterValueException"
    | `RateLimitExceededException _ -> "com.amazonaws.licensemanager#RateLimitExceededException"
    | `ServerInternalException _ -> "com.amazonaws.licensemanager#ServerInternalException"
    | `ValidationException _ -> "com.amazonaws.licensemanager#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AuthorizationException" ->
          `AuthorizationException (Json_deserializers.authorization_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "RateLimitExceededException" ->
          `RateLimitExceededException
            (Json_deserializers.rate_limit_exceeded_exception_of_yojson tree path)
      | _, "ServerInternalException" ->
          `ServerInternalException
            (Json_deserializers.server_internal_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_service_settings_request) -> [])
      ~input_serializer:(fun (request : update_service_settings_request) ->
        Json_serializers.update_service_settings_request_to_yojson request)
      ~shape_name:"AWSLicenseManager.UpdateServiceSettings" ~service
      ~output_deserializer:Json_deserializers.update_service_settings_response_of_yojson
      ~error_deserializer

  let request context (request : update_service_settings_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_service_settings_request) =
    Smaws_Lib.Direct.call context operation request
end
