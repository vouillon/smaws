open Types

module Errors : sig
  type t =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AuthorizationException of authorization_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `RateLimitExceededException of rate_limit_exceeded_exception
    | `ResourceLimitExceededException of resource_limit_exceeded_exception
    | `ServerInternalException of server_internal_exception
    | `ValidationException of validation_exception
    | `ConflictException of conflict_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `EntitlementNotAllowedException of entitlement_not_allowed_exception
    | `NoEntitlementsAllowedException of no_entitlements_allowed_exception
    | `RedirectException of redirect_exception
    | `UnsupportedDigitalSignatureMethodException of unsupported_digital_signature_method_exception
    | `FilterLimitExceededException of filter_limit_exceeded_exception
    | `FailedDependencyException of failed_dependency_exception
    | `InvalidResourceStateException of invalid_resource_state_exception
    | `LicenseUsageException of license_usage_exception ]

  val error_to_string : t -> string
end
[@@ocaml.doc
  "The errors of the service's operations: the protocol's errors and every error that an operation \
   declares. Each operation narrows it to its own [errors]."]

module AcceptGrant : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AuthorizationException of authorization_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `RateLimitExceededException of rate_limit_exceeded_exception
    | `ResourceLimitExceededException of resource_limit_exceeded_exception
    | `ServerInternalException of server_internal_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation : (accept_grant_request, accept_grant_response, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    accept_grant_request ->
    (accept_grant_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    accept_grant_request ->
    (accept_grant_response Smaws_Lib.Response.t, [> errors ] * Smaws_Lib.Response.metadata) result
end
[@@ocaml.doc "Accepts the specified grant."]

module CheckInLicense : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AuthorizationException of authorization_exception
    | `ConflictException of conflict_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `RateLimitExceededException of rate_limit_exceeded_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServerInternalException of server_internal_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (check_in_license_request, check_in_license_response, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    check_in_license_request ->
    (check_in_license_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    check_in_license_request ->
    ( check_in_license_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Checks in the specified license. Check in a license when it is no longer in use."]

module CheckoutBorrowLicense : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AuthorizationException of authorization_exception
    | `EntitlementNotAllowedException of entitlement_not_allowed_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `NoEntitlementsAllowedException of no_entitlements_allowed_exception
    | `RateLimitExceededException of rate_limit_exceeded_exception
    | `RedirectException of redirect_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServerInternalException of server_internal_exception
    | `UnsupportedDigitalSignatureMethodException of unsupported_digital_signature_method_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( checkout_borrow_license_request,
      checkout_borrow_license_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    checkout_borrow_license_request ->
    (checkout_borrow_license_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    checkout_borrow_license_request ->
    ( checkout_borrow_license_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Checks out the specified license for offline use."]

module CheckoutLicense : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AuthorizationException of authorization_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `NoEntitlementsAllowedException of no_entitlements_allowed_exception
    | `RateLimitExceededException of rate_limit_exceeded_exception
    | `RedirectException of redirect_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServerInternalException of server_internal_exception
    | `UnsupportedDigitalSignatureMethodException of unsupported_digital_signature_method_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (checkout_license_request, checkout_license_response, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    checkout_license_request ->
    (checkout_license_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    checkout_license_request ->
    ( checkout_license_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Checks out the specified license.\n\n\
  \  If the account that created the license is the same that is performing the check out, you \
   must specify the account as the beneficiary."]

module CreateGrant : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AuthorizationException of authorization_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `RateLimitExceededException of rate_limit_exceeded_exception
    | `ResourceLimitExceededException of resource_limit_exceeded_exception
    | `ServerInternalException of server_internal_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation : (create_grant_request, create_grant_response, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_grant_request ->
    (create_grant_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_grant_request ->
    (create_grant_response Smaws_Lib.Response.t, [> errors ] * Smaws_Lib.Response.metadata) result
end
[@@ocaml.doc
  "Creates a grant for the specified license. A grant shares the use of license entitlements with \
   a specific Amazon Web Services account, an organization, or an organizational unit (OU). For \
   more information, see {{: \
   https://docs.aws.amazon.com/license-manager/latest/userguide/granted-licenses.html }Granted \
   licenses in License Manager} in the {i License Manager User Guide}."]

module CreateGrantVersion : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AuthorizationException of authorization_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `RateLimitExceededException of rate_limit_exceeded_exception
    | `ResourceLimitExceededException of resource_limit_exceeded_exception
    | `ServerInternalException of server_internal_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (create_grant_version_request, create_grant_version_response, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_grant_version_request ->
    (create_grant_version_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_grant_version_request ->
    ( create_grant_version_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Creates a new version of the specified grant. For more information, see {{: \
   https://docs.aws.amazon.com/license-manager/latest/userguide/granted-licenses.html }Granted \
   licenses in License Manager} in the {i License Manager User Guide}."]

module CreateLicense : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AuthorizationException of authorization_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `RateLimitExceededException of rate_limit_exceeded_exception
    | `RedirectException of redirect_exception
    | `ServerInternalException of server_internal_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (create_license_request, create_license_response, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_license_request ->
    (create_license_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_license_request ->
    (create_license_response Smaws_Lib.Response.t, [> errors ] * Smaws_Lib.Response.metadata) result
end
[@@ocaml.doc "Creates a license."]

module CreateLicenseAssetGroup : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AuthorizationException of authorization_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `RateLimitExceededException of rate_limit_exceeded_exception
    | `ServerInternalException of server_internal_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( create_license_asset_group_request,
      create_license_asset_group_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_license_asset_group_request ->
    (create_license_asset_group_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_license_asset_group_request ->
    ( create_license_asset_group_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Creates a license asset group."]

module CreateLicenseAssetRuleset : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AuthorizationException of authorization_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `RateLimitExceededException of rate_limit_exceeded_exception
    | `ServerInternalException of server_internal_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( create_license_asset_ruleset_request,
      create_license_asset_ruleset_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_license_asset_ruleset_request ->
    (create_license_asset_ruleset_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_license_asset_ruleset_request ->
    ( create_license_asset_ruleset_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Creates a license asset ruleset."]

module CreateLicenseConfiguration : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AuthorizationException of authorization_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `RateLimitExceededException of rate_limit_exceeded_exception
    | `ResourceLimitExceededException of resource_limit_exceeded_exception
    | `ServerInternalException of server_internal_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( create_license_configuration_request,
      create_license_configuration_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_license_configuration_request ->
    (create_license_configuration_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_license_configuration_request ->
    ( create_license_configuration_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Creates a license configuration.\n\n\
  \ A license configuration is an abstraction of a customer license agreement that can be consumed \
   and enforced by License Manager. Components include specifications for the license type \
   (licensing by instance, socket, CPU, or vCPU), allowed tenancy (shared tenancy, Dedicated \
   Instance, Dedicated Host, or all of these), license affinity to host (how long a license must \
   be associated with a host), and the number of licenses purchased and used."]

module CreateLicenseConversionTaskForResource : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AuthorizationException of authorization_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `RateLimitExceededException of rate_limit_exceeded_exception
    | `ServerInternalException of server_internal_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( create_license_conversion_task_for_resource_request,
      create_license_conversion_task_for_resource_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_license_conversion_task_for_resource_request ->
    (create_license_conversion_task_for_resource_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_license_conversion_task_for_resource_request ->
    ( create_license_conversion_task_for_resource_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Creates a new license conversion task."]

module CreateLicenseManagerReportGenerator : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AuthorizationException of authorization_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `RateLimitExceededException of rate_limit_exceeded_exception
    | `ResourceLimitExceededException of resource_limit_exceeded_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServerInternalException of server_internal_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( create_license_manager_report_generator_request,
      create_license_manager_report_generator_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_license_manager_report_generator_request ->
    (create_license_manager_report_generator_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_license_manager_report_generator_request ->
    ( create_license_manager_report_generator_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Creates a report generator."]

module CreateLicenseVersion : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AuthorizationException of authorization_exception
    | `ConflictException of conflict_exception
    | `RateLimitExceededException of rate_limit_exceeded_exception
    | `RedirectException of redirect_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServerInternalException of server_internal_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( create_license_version_request,
      create_license_version_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_license_version_request ->
    (create_license_version_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_license_version_request ->
    ( create_license_version_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Creates a new version of the specified license."]

module CreateToken : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AuthorizationException of authorization_exception
    | `RateLimitExceededException of rate_limit_exceeded_exception
    | `RedirectException of redirect_exception
    | `ResourceLimitExceededException of resource_limit_exceeded_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServerInternalException of server_internal_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation : (create_token_request, create_token_response, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_token_request ->
    (create_token_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_token_request ->
    (create_token_response Smaws_Lib.Response.t, [> errors ] * Smaws_Lib.Response.metadata) result
end
[@@ocaml.doc
  "Creates a long-lived token.\n\n\
  \ A refresh token is a JWT token used to get an access token. With an access token, you can call \
   AssumeRoleWithWebIdentity to get role credentials that you can use to call License Manager to \
   manage the specified license."]

module DeleteGrant : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AuthorizationException of authorization_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `RateLimitExceededException of rate_limit_exceeded_exception
    | `ResourceLimitExceededException of resource_limit_exceeded_exception
    | `ServerInternalException of server_internal_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation : (delete_grant_request, delete_grant_response, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_grant_request ->
    (delete_grant_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_grant_request ->
    (delete_grant_response Smaws_Lib.Response.t, [> errors ] * Smaws_Lib.Response.metadata) result
end
[@@ocaml.doc "Deletes the specified grant."]

module DeleteLicense : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AuthorizationException of authorization_exception
    | `ConflictException of conflict_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `RateLimitExceededException of rate_limit_exceeded_exception
    | `RedirectException of redirect_exception
    | `ServerInternalException of server_internal_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (delete_license_request, delete_license_response, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_license_request ->
    (delete_license_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_license_request ->
    (delete_license_response Smaws_Lib.Response.t, [> errors ] * Smaws_Lib.Response.metadata) result
end
[@@ocaml.doc "Deletes the specified license."]

module DeleteLicenseAssetGroup : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AuthorizationException of authorization_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `RateLimitExceededException of rate_limit_exceeded_exception
    | `ServerInternalException of server_internal_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( delete_license_asset_group_request,
      delete_license_asset_group_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_license_asset_group_request ->
    (delete_license_asset_group_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_license_asset_group_request ->
    ( delete_license_asset_group_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Deletes a license asset group."]

module DeleteLicenseAssetRuleset : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AuthorizationException of authorization_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `RateLimitExceededException of rate_limit_exceeded_exception
    | `ServerInternalException of server_internal_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( delete_license_asset_ruleset_request,
      delete_license_asset_ruleset_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_license_asset_ruleset_request ->
    (delete_license_asset_ruleset_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_license_asset_ruleset_request ->
    ( delete_license_asset_ruleset_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Deletes a license asset ruleset."]

module DeleteLicenseConfiguration : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AuthorizationException of authorization_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `RateLimitExceededException of rate_limit_exceeded_exception
    | `ServerInternalException of server_internal_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( delete_license_configuration_request,
      delete_license_configuration_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_license_configuration_request ->
    (delete_license_configuration_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_license_configuration_request ->
    ( delete_license_configuration_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Deletes the specified license configuration.\n\n\
  \ You cannot delete a license configuration that is in use."]

module DeleteLicenseManagerReportGenerator : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AuthorizationException of authorization_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `RateLimitExceededException of rate_limit_exceeded_exception
    | `ResourceLimitExceededException of resource_limit_exceeded_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServerInternalException of server_internal_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( delete_license_manager_report_generator_request,
      delete_license_manager_report_generator_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_license_manager_report_generator_request ->
    (delete_license_manager_report_generator_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_license_manager_report_generator_request ->
    ( delete_license_manager_report_generator_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Deletes the specified report generator.\n\n\
  \ This action deletes the report generator, which stops it from generating future reports. The \
   action cannot be reversed. It has no effect on the previous reports from this generator."]

module DeleteToken : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AuthorizationException of authorization_exception
    | `RateLimitExceededException of rate_limit_exceeded_exception
    | `RedirectException of redirect_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServerInternalException of server_internal_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation : (delete_token_request, delete_token_response, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_token_request ->
    (delete_token_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_token_request ->
    (delete_token_response Smaws_Lib.Response.t, [> errors ] * Smaws_Lib.Response.metadata) result
end
[@@ocaml.doc "Deletes the specified token. Must be called in the license home Region."]

module ExtendLicenseConsumption : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AuthorizationException of authorization_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `RateLimitExceededException of rate_limit_exceeded_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServerInternalException of server_internal_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( extend_license_consumption_request,
      extend_license_consumption_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    extend_license_consumption_request ->
    (extend_license_consumption_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    extend_license_consumption_request ->
    ( extend_license_consumption_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Extends the expiration date for license consumption."]

module GetAccessToken : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AuthorizationException of authorization_exception
    | `RateLimitExceededException of rate_limit_exceeded_exception
    | `ServerInternalException of server_internal_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (get_access_token_request, get_access_token_response, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_access_token_request ->
    (get_access_token_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_access_token_request ->
    ( get_access_token_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Gets a temporary access token to use with AssumeRoleWithWebIdentity. Access tokens are valid \
   for one hour."]

module GetGrant : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AuthorizationException of authorization_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `RateLimitExceededException of rate_limit_exceeded_exception
    | `ResourceLimitExceededException of resource_limit_exceeded_exception
    | `ServerInternalException of server_internal_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation : (get_grant_request, get_grant_response, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t -> get_grant_request -> (get_grant_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_grant_request ->
    (get_grant_response Smaws_Lib.Response.t, [> errors ] * Smaws_Lib.Response.metadata) result
end
[@@ocaml.doc "Gets detailed information about the specified grant."]

module GetLicense : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AuthorizationException of authorization_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `RateLimitExceededException of rate_limit_exceeded_exception
    | `ServerInternalException of server_internal_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation : (get_license_request, get_license_response, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_license_request ->
    (get_license_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_license_request ->
    (get_license_response Smaws_Lib.Response.t, [> errors ] * Smaws_Lib.Response.metadata) result
end
[@@ocaml.doc "Gets detailed information about the specified license."]

module GetLicenseAssetGroup : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AuthorizationException of authorization_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `RateLimitExceededException of rate_limit_exceeded_exception
    | `ServerInternalException of server_internal_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( get_license_asset_group_request,
      get_license_asset_group_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_license_asset_group_request ->
    (get_license_asset_group_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_license_asset_group_request ->
    ( get_license_asset_group_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Gets a license asset group."]

module GetLicenseAssetRuleset : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AuthorizationException of authorization_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `RateLimitExceededException of rate_limit_exceeded_exception
    | `ServerInternalException of server_internal_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( get_license_asset_ruleset_request,
      get_license_asset_ruleset_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_license_asset_ruleset_request ->
    (get_license_asset_ruleset_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_license_asset_ruleset_request ->
    ( get_license_asset_ruleset_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Gets a license asset ruleset."]

module GetLicenseConfiguration : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AuthorizationException of authorization_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `RateLimitExceededException of rate_limit_exceeded_exception
    | `ServerInternalException of server_internal_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( get_license_configuration_request,
      get_license_configuration_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_license_configuration_request ->
    (get_license_configuration_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_license_configuration_request ->
    ( get_license_configuration_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Gets detailed information about the specified license configuration."]

module GetLicenseConversionTask : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AuthorizationException of authorization_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `RateLimitExceededException of rate_limit_exceeded_exception
    | `ServerInternalException of server_internal_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( get_license_conversion_task_request,
      get_license_conversion_task_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_license_conversion_task_request ->
    (get_license_conversion_task_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_license_conversion_task_request ->
    ( get_license_conversion_task_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Gets information about the specified license type conversion task."]

module GetLicenseManagerReportGenerator : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AuthorizationException of authorization_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `RateLimitExceededException of rate_limit_exceeded_exception
    | `ResourceLimitExceededException of resource_limit_exceeded_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServerInternalException of server_internal_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( get_license_manager_report_generator_request,
      get_license_manager_report_generator_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_license_manager_report_generator_request ->
    (get_license_manager_report_generator_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_license_manager_report_generator_request ->
    ( get_license_manager_report_generator_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Gets information about the specified report generator."]

module GetLicenseUsage : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AuthorizationException of authorization_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `RateLimitExceededException of rate_limit_exceeded_exception
    | `ServerInternalException of server_internal_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (get_license_usage_request, get_license_usage_response, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_license_usage_request ->
    (get_license_usage_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_license_usage_request ->
    ( get_license_usage_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Gets detailed information about the usage of the specified license."]

module GetServiceSettings : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AuthorizationException of authorization_exception
    | `RateLimitExceededException of rate_limit_exceeded_exception
    | `ServerInternalException of server_internal_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (get_service_settings_request, get_service_settings_response, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_service_settings_request ->
    (get_service_settings_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_service_settings_request ->
    ( get_service_settings_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Gets the License Manager settings for the current Region."]

module ListAssetsForLicenseAssetGroup : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AuthorizationException of authorization_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `RateLimitExceededException of rate_limit_exceeded_exception
    | `ServerInternalException of server_internal_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( list_assets_for_license_asset_group_request,
      list_assets_for_license_asset_group_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_assets_for_license_asset_group_request ->
    (list_assets_for_license_asset_group_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_assets_for_license_asset_group_request ->
    ( list_assets_for_license_asset_group_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Lists assets for a license asset group."]

module ListAssociationsForLicenseConfiguration : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AuthorizationException of authorization_exception
    | `FilterLimitExceededException of filter_limit_exceeded_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `RateLimitExceededException of rate_limit_exceeded_exception
    | `ServerInternalException of server_internal_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( list_associations_for_license_configuration_request,
      list_associations_for_license_configuration_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_associations_for_license_configuration_request ->
    (list_associations_for_license_configuration_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_associations_for_license_configuration_request ->
    ( list_associations_for_license_configuration_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Lists the resource associations for the specified license configuration.\n\n\
  \ Resource associations need not consume licenses from a license configuration. For example, an \
   AMI or a stopped instance might not consume a license (depending on the license rules)."]

module ListDistributedGrants : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AuthorizationException of authorization_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `RateLimitExceededException of rate_limit_exceeded_exception
    | `ResourceLimitExceededException of resource_limit_exceeded_exception
    | `ServerInternalException of server_internal_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( list_distributed_grants_request,
      list_distributed_grants_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_distributed_grants_request ->
    (list_distributed_grants_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_distributed_grants_request ->
    ( list_distributed_grants_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Lists the grants distributed for the specified license."]

module ListFailuresForLicenseConfigurationOperations : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AuthorizationException of authorization_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `RateLimitExceededException of rate_limit_exceeded_exception
    | `ServerInternalException of server_internal_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( list_failures_for_license_configuration_operations_request,
      list_failures_for_license_configuration_operations_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_failures_for_license_configuration_operations_request ->
    (list_failures_for_license_configuration_operations_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_failures_for_license_configuration_operations_request ->
    ( list_failures_for_license_configuration_operations_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Lists the license configuration operations that failed."]

module ListLicenseAssetGroups : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AuthorizationException of authorization_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `RateLimitExceededException of rate_limit_exceeded_exception
    | `ServerInternalException of server_internal_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( list_license_asset_groups_request,
      list_license_asset_groups_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_license_asset_groups_request ->
    (list_license_asset_groups_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_license_asset_groups_request ->
    ( list_license_asset_groups_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Lists license asset groups."]

module ListLicenseAssetRulesets : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AuthorizationException of authorization_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `RateLimitExceededException of rate_limit_exceeded_exception
    | `ServerInternalException of server_internal_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( list_license_asset_rulesets_request,
      list_license_asset_rulesets_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_license_asset_rulesets_request ->
    (list_license_asset_rulesets_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_license_asset_rulesets_request ->
    ( list_license_asset_rulesets_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Lists license asset rulesets."]

module ListLicenseConfigurations : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AuthorizationException of authorization_exception
    | `FilterLimitExceededException of filter_limit_exceeded_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `RateLimitExceededException of rate_limit_exceeded_exception
    | `ServerInternalException of server_internal_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( list_license_configurations_request,
      list_license_configurations_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_license_configurations_request ->
    (list_license_configurations_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_license_configurations_request ->
    ( list_license_configurations_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Lists the license configurations for your account."]

module ListLicenseConfigurationsForOrganization : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AuthorizationException of authorization_exception
    | `FilterLimitExceededException of filter_limit_exceeded_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `RateLimitExceededException of rate_limit_exceeded_exception
    | `ServerInternalException of server_internal_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( list_license_configurations_for_organization_request,
      list_license_configurations_for_organization_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_license_configurations_for_organization_request ->
    (list_license_configurations_for_organization_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_license_configurations_for_organization_request ->
    ( list_license_configurations_for_organization_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Lists license configurations for an organization."]

module ListLicenseConversionTasks : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AuthorizationException of authorization_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `RateLimitExceededException of rate_limit_exceeded_exception
    | `ServerInternalException of server_internal_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( list_license_conversion_tasks_request,
      list_license_conversion_tasks_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_license_conversion_tasks_request ->
    (list_license_conversion_tasks_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_license_conversion_tasks_request ->
    ( list_license_conversion_tasks_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Lists the license type conversion tasks for your account."]

module ListLicenseManagerReportGenerators : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AuthorizationException of authorization_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `RateLimitExceededException of rate_limit_exceeded_exception
    | `ResourceLimitExceededException of resource_limit_exceeded_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServerInternalException of server_internal_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( list_license_manager_report_generators_request,
      list_license_manager_report_generators_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_license_manager_report_generators_request ->
    (list_license_manager_report_generators_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_license_manager_report_generators_request ->
    ( list_license_manager_report_generators_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Lists the report generators for your account."]

module ListLicenseSpecificationsForResource : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AuthorizationException of authorization_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `RateLimitExceededException of rate_limit_exceeded_exception
    | `ServerInternalException of server_internal_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( list_license_specifications_for_resource_request,
      list_license_specifications_for_resource_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_license_specifications_for_resource_request ->
    (list_license_specifications_for_resource_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_license_specifications_for_resource_request ->
    ( list_license_specifications_for_resource_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Describes the license configurations for the specified resource."]

module ListLicenseVersions : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AuthorizationException of authorization_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `RateLimitExceededException of rate_limit_exceeded_exception
    | `ServerInternalException of server_internal_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( list_license_versions_request,
      list_license_versions_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_license_versions_request ->
    (list_license_versions_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_license_versions_request ->
    ( list_license_versions_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Lists all versions of the specified license."]

module ListLicenses : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AuthorizationException of authorization_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `RateLimitExceededException of rate_limit_exceeded_exception
    | `ServerInternalException of server_internal_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation : (list_licenses_request, list_licenses_response, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_licenses_request ->
    (list_licenses_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_licenses_request ->
    (list_licenses_response Smaws_Lib.Response.t, [> errors ] * Smaws_Lib.Response.metadata) result
end
[@@ocaml.doc "Lists the licenses for your account."]

module ListReceivedGrants : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AuthorizationException of authorization_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `RateLimitExceededException of rate_limit_exceeded_exception
    | `ResourceLimitExceededException of resource_limit_exceeded_exception
    | `ServerInternalException of server_internal_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (list_received_grants_request, list_received_grants_response, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_received_grants_request ->
    (list_received_grants_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_received_grants_request ->
    ( list_received_grants_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Lists grants that are received. Received grants are grants created while specifying the \
   recipient as this Amazon Web Services account, your organization, or an organizational unit \
   (OU) to which this member account belongs."]

module ListReceivedGrantsForOrganization : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AuthorizationException of authorization_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `RateLimitExceededException of rate_limit_exceeded_exception
    | `ResourceLimitExceededException of resource_limit_exceeded_exception
    | `ServerInternalException of server_internal_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( list_received_grants_for_organization_request,
      list_received_grants_for_organization_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_received_grants_for_organization_request ->
    (list_received_grants_for_organization_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_received_grants_for_organization_request ->
    ( list_received_grants_for_organization_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Lists the grants received for all accounts in the organization."]

module ListReceivedLicenses : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AuthorizationException of authorization_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `RateLimitExceededException of rate_limit_exceeded_exception
    | `ResourceLimitExceededException of resource_limit_exceeded_exception
    | `ServerInternalException of server_internal_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( list_received_licenses_request,
      list_received_licenses_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_received_licenses_request ->
    (list_received_licenses_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_received_licenses_request ->
    ( list_received_licenses_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Lists received licenses."]

module ListReceivedLicensesForOrganization : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AuthorizationException of authorization_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `RateLimitExceededException of rate_limit_exceeded_exception
    | `ResourceLimitExceededException of resource_limit_exceeded_exception
    | `ServerInternalException of server_internal_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( list_received_licenses_for_organization_request,
      list_received_licenses_for_organization_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_received_licenses_for_organization_request ->
    (list_received_licenses_for_organization_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_received_licenses_for_organization_request ->
    ( list_received_licenses_for_organization_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Lists the licenses received for all accounts in the organization."]

module ListResourceInventory : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AuthorizationException of authorization_exception
    | `FailedDependencyException of failed_dependency_exception
    | `FilterLimitExceededException of filter_limit_exceeded_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `RateLimitExceededException of rate_limit_exceeded_exception
    | `ServerInternalException of server_internal_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( list_resource_inventory_request,
      list_resource_inventory_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_resource_inventory_request ->
    (list_resource_inventory_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_resource_inventory_request ->
    ( list_resource_inventory_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Lists resources managed using Systems Manager inventory."]

module ListTagsForResource : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AuthorizationException of authorization_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `RateLimitExceededException of rate_limit_exceeded_exception
    | `ServerInternalException of server_internal_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( list_tags_for_resource_request,
      list_tags_for_resource_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_tags_for_resource_request ->
    (list_tags_for_resource_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_tags_for_resource_request ->
    ( list_tags_for_resource_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Lists the tags for the specified resource. For more information about tagging support in \
   License Manager, see the {{: \
   https://docs.aws.amazon.com/license-manager/latest/APIReference/API_TagResource.html \
   }TagResource} operation."]

module ListTokens : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AuthorizationException of authorization_exception
    | `RateLimitExceededException of rate_limit_exceeded_exception
    | `ServerInternalException of server_internal_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation : (list_tokens_request, list_tokens_response, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_tokens_request ->
    (list_tokens_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_tokens_request ->
    (list_tokens_response Smaws_Lib.Response.t, [> errors ] * Smaws_Lib.Response.metadata) result
end
[@@ocaml.doc "Lists your tokens."]

module ListUsageForLicenseConfiguration : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AuthorizationException of authorization_exception
    | `FilterLimitExceededException of filter_limit_exceeded_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `RateLimitExceededException of rate_limit_exceeded_exception
    | `ServerInternalException of server_internal_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( list_usage_for_license_configuration_request,
      list_usage_for_license_configuration_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_usage_for_license_configuration_request ->
    (list_usage_for_license_configuration_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_usage_for_license_configuration_request ->
    ( list_usage_for_license_configuration_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Lists all license usage records for a license configuration, displaying license consumption \
   details by resource at a selected point in time. Use this action to audit the current license \
   consumption for any license inventory and configuration."]

module RejectGrant : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AuthorizationException of authorization_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `RateLimitExceededException of rate_limit_exceeded_exception
    | `ResourceLimitExceededException of resource_limit_exceeded_exception
    | `ServerInternalException of server_internal_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation : (reject_grant_request, reject_grant_response, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    reject_grant_request ->
    (reject_grant_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    reject_grant_request ->
    (reject_grant_response Smaws_Lib.Response.t, [> errors ] * Smaws_Lib.Response.metadata) result
end
[@@ocaml.doc "Rejects the specified grant."]

module TagResource : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AuthorizationException of authorization_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `RateLimitExceededException of rate_limit_exceeded_exception
    | `ServerInternalException of server_internal_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation : (tag_resource_request, tag_resource_response, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    tag_resource_request ->
    (tag_resource_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    tag_resource_request ->
    (tag_resource_response Smaws_Lib.Response.t, [> errors ] * Smaws_Lib.Response.metadata) result
end
[@@ocaml.doc
  "Adds the specified tags to the specified resource. The following resources support tagging in \
   License Manager:\n\n\
  \ \n\
   {ul {- Licenses} {- Grants} {- License configurations} {- Report generators}}"]

module UntagResource : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AuthorizationException of authorization_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `RateLimitExceededException of rate_limit_exceeded_exception
    | `ServerInternalException of server_internal_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (untag_resource_request, untag_resource_response, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    untag_resource_request ->
    (untag_resource_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    untag_resource_request ->
    (untag_resource_response Smaws_Lib.Response.t, [> errors ] * Smaws_Lib.Response.metadata) result
end
[@@ocaml.doc "Removes the specified tags from the specified resource."]

module UpdateLicenseAssetGroup : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AuthorizationException of authorization_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `RateLimitExceededException of rate_limit_exceeded_exception
    | `ServerInternalException of server_internal_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( update_license_asset_group_request,
      update_license_asset_group_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_license_asset_group_request ->
    (update_license_asset_group_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_license_asset_group_request ->
    ( update_license_asset_group_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Updates a license asset group."]

module UpdateLicenseAssetRuleset : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AuthorizationException of authorization_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `RateLimitExceededException of rate_limit_exceeded_exception
    | `ServerInternalException of server_internal_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( update_license_asset_ruleset_request,
      update_license_asset_ruleset_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_license_asset_ruleset_request ->
    (update_license_asset_ruleset_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_license_asset_ruleset_request ->
    ( update_license_asset_ruleset_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Updates a license asset ruleset."]

module UpdateLicenseConfiguration : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AuthorizationException of authorization_exception
    | `ConflictException of conflict_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `RateLimitExceededException of rate_limit_exceeded_exception
    | `ResourceLimitExceededException of resource_limit_exceeded_exception
    | `ServerInternalException of server_internal_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( update_license_configuration_request,
      update_license_configuration_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_license_configuration_request ->
    (update_license_configuration_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_license_configuration_request ->
    ( update_license_configuration_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Modifies the attributes of an existing license configuration."]

module UpdateLicenseManagerReportGenerator : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AuthorizationException of authorization_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `RateLimitExceededException of rate_limit_exceeded_exception
    | `ResourceLimitExceededException of resource_limit_exceeded_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServerInternalException of server_internal_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( update_license_manager_report_generator_request,
      update_license_manager_report_generator_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_license_manager_report_generator_request ->
    (update_license_manager_report_generator_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_license_manager_report_generator_request ->
    ( update_license_manager_report_generator_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Updates a report generator.\n\n\
  \ After you make changes to a report generator, it starts generating new reports within 60 \
   minutes of being updated."]

module UpdateLicenseSpecificationsForResource : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AuthorizationException of authorization_exception
    | `ConflictException of conflict_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `InvalidResourceStateException of invalid_resource_state_exception
    | `LicenseUsageException of license_usage_exception
    | `RateLimitExceededException of rate_limit_exceeded_exception
    | `ServerInternalException of server_internal_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( update_license_specifications_for_resource_request,
      update_license_specifications_for_resource_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_license_specifications_for_resource_request ->
    (update_license_specifications_for_resource_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_license_specifications_for_resource_request ->
    ( update_license_specifications_for_resource_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Adds or removes the specified license configurations for the specified Amazon Web Services \
   resource.\n\n\
  \ You can update the license specifications of AMIs, instances, and hosts. You cannot update the \
   license specifications for launch templates and CloudFormation templates, as they send license \
   configurations to the operation that creates the resource."]

module UpdateServiceSettings : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AuthorizationException of authorization_exception
    | `ConflictException of conflict_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `RateLimitExceededException of rate_limit_exceeded_exception
    | `ServerInternalException of server_internal_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( update_service_settings_request,
      update_service_settings_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_service_settings_request ->
    (update_service_settings_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_service_settings_request ->
    ( update_service_settings_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Updates License Manager settings for the current Region."]
