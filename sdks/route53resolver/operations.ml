open Types
open Service_metadata

module Errors = struct
  type t =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidRequestException of invalid_request_exception
    | `ResourceExistsException of resource_exists_exception
    | `ResourceUnavailableException of resource_unavailable_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception
    | `ResourceInUseException of resource_in_use_exception
    | `UnknownResourceException of unknown_resource_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `InvalidPolicyDocument of invalid_policy_document
    | `InvalidTagException of invalid_tag_exception ]

  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.route53resolver#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.route53resolver#ConflictException"
    | `InternalServiceErrorException _ ->
        "com.amazonaws.route53resolver#InternalServiceErrorException"
    | `LimitExceededException _ -> "com.amazonaws.route53resolver#LimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.route53resolver#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.route53resolver#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.route53resolver#ValidationException"
    | `InvalidParameterException _ -> "com.amazonaws.route53resolver#InvalidParameterException"
    | `InvalidRequestException _ -> "com.amazonaws.route53resolver#InvalidRequestException"
    | `ResourceExistsException _ -> "com.amazonaws.route53resolver#ResourceExistsException"
    | `ResourceUnavailableException _ ->
        "com.amazonaws.route53resolver#ResourceUnavailableException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.route53resolver#ServiceQuotaExceededException"
    | `ResourceInUseException _ -> "com.amazonaws.route53resolver#ResourceInUseException"
    | `UnknownResourceException _ -> "com.amazonaws.route53resolver#UnknownResourceException"
    | `InvalidNextTokenException _ -> "com.amazonaws.route53resolver#InvalidNextTokenException"
    | `InvalidPolicyDocument _ -> "com.amazonaws.route53resolver#InvalidPolicyDocument"
    | `InvalidTagException _ -> "com.amazonaws.route53resolver#InvalidTagException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServiceErrorException" ->
          `InternalServiceErrorException
            (Json_deserializers.internal_service_error_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceExistsException" ->
          `ResourceExistsException
            (Json_deserializers.resource_exists_exception_of_yojson tree path)
      | _, "ResourceUnavailableException" ->
          `ResourceUnavailableException
            (Json_deserializers.resource_unavailable_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "UnknownResourceException" ->
          `UnknownResourceException
            (Json_deserializers.unknown_resource_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "InvalidPolicyDocument" ->
          `InvalidPolicyDocument (Json_deserializers.invalid_policy_document_of_yojson tree path)
      | _, "InvalidTagException" ->
          `InvalidTagException (Json_deserializers.invalid_tag_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)
end

module AssociateFirewallRuleGroup = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `LimitExceededException of limit_exceeded_exception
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
      ~endpoint_params:(fun (_ : associate_firewall_rule_group_request) -> [])
      ~input_serializer:(fun (request : associate_firewall_rule_group_request) ->
        Json_serializers.associate_firewall_rule_group_request_to_yojson request)
      ~shape_name:"Route53Resolver.AssociateFirewallRuleGroup" ~service
      ~output_deserializer:Json_deserializers.associate_firewall_rule_group_response_of_yojson
      ~error_deserializer

  let request context (request : associate_firewall_rule_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : associate_firewall_rule_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module AssociateResolverEndpointIpAddress = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidRequestException of invalid_request_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ResourceExistsException of resource_exists_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : associate_resolver_endpoint_ip_address_request) -> [])
      ~input_serializer:(fun (request : associate_resolver_endpoint_ip_address_request) ->
        Json_serializers.associate_resolver_endpoint_ip_address_request_to_yojson request)
      ~shape_name:"Route53Resolver.AssociateResolverEndpointIpAddress" ~service
      ~output_deserializer:
        Json_deserializers.associate_resolver_endpoint_ip_address_response_of_yojson
      ~error_deserializer

  let request context (request : associate_resolver_endpoint_ip_address_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : associate_resolver_endpoint_ip_address_request) =
    Smaws_Lib.Direct.call context operation request
end

module AssociateResolverQueryLogConfig = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidRequestException of invalid_request_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ResourceExistsException of resource_exists_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : associate_resolver_query_log_config_request) -> [])
      ~input_serializer:(fun (request : associate_resolver_query_log_config_request) ->
        Json_serializers.associate_resolver_query_log_config_request_to_yojson request)
      ~shape_name:"Route53Resolver.AssociateResolverQueryLogConfig" ~service
      ~output_deserializer:Json_deserializers.associate_resolver_query_log_config_response_of_yojson
      ~error_deserializer

  let request context (request : associate_resolver_query_log_config_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : associate_resolver_query_log_config_request) =
    Smaws_Lib.Direct.call context operation request
end

module AssociateResolverRule = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidRequestException of invalid_request_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ResourceExistsException of resource_exists_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ResourceUnavailableException of resource_unavailable_exception
    | `ThrottlingException of throttling_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : associate_resolver_rule_request) -> [])
      ~input_serializer:(fun (request : associate_resolver_rule_request) ->
        Json_serializers.associate_resolver_rule_request_to_yojson request)
      ~shape_name:"Route53Resolver.AssociateResolverRule" ~service
      ~output_deserializer:Json_deserializers.associate_resolver_rule_response_of_yojson
      ~error_deserializer

  let request context (request : associate_resolver_rule_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : associate_resolver_rule_request) =
    Smaws_Lib.Direct.call context operation request
end

module BatchCreateFirewallRule = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `LimitExceededException of limit_exceeded_exception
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
      ~endpoint_params:(fun (_ : batch_create_firewall_rule_request) -> [])
      ~input_serializer:(fun (request : batch_create_firewall_rule_request) ->
        Json_serializers.batch_create_firewall_rule_request_to_yojson request)
      ~shape_name:"Route53Resolver.BatchCreateFirewallRule" ~service
      ~output_deserializer:Json_deserializers.batch_create_firewall_rule_response_of_yojson
      ~error_deserializer

  let request context (request : batch_create_firewall_rule_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_create_firewall_rule_request) =
    Smaws_Lib.Direct.call context operation request
end

module BatchDeleteFirewallRule = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `LimitExceededException of limit_exceeded_exception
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
      ~endpoint_params:(fun (_ : batch_delete_firewall_rule_request) -> [])
      ~input_serializer:(fun (request : batch_delete_firewall_rule_request) ->
        Json_serializers.batch_delete_firewall_rule_request_to_yojson request)
      ~shape_name:"Route53Resolver.BatchDeleteFirewallRule" ~service
      ~output_deserializer:Json_deserializers.batch_delete_firewall_rule_response_of_yojson
      ~error_deserializer

  let request context (request : batch_delete_firewall_rule_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_delete_firewall_rule_request) =
    Smaws_Lib.Direct.call context operation request
end

module BatchUpdateFirewallRule = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `LimitExceededException of limit_exceeded_exception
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
      ~endpoint_params:(fun (_ : batch_update_firewall_rule_request) -> [])
      ~input_serializer:(fun (request : batch_update_firewall_rule_request) ->
        Json_serializers.batch_update_firewall_rule_request_to_yojson request)
      ~shape_name:"Route53Resolver.BatchUpdateFirewallRule" ~service
      ~output_deserializer:Json_deserializers.batch_update_firewall_rule_response_of_yojson
      ~error_deserializer

  let request context (request : batch_update_firewall_rule_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_update_firewall_rule_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateFirewallDomainList = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `LimitExceededException of limit_exceeded_exception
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
      ~endpoint_params:(fun (_ : create_firewall_domain_list_request) -> [])
      ~input_serializer:(fun (request : create_firewall_domain_list_request) ->
        Json_serializers.create_firewall_domain_list_request_to_yojson request)
      ~shape_name:"Route53Resolver.CreateFirewallDomainList" ~service
      ~output_deserializer:Json_deserializers.create_firewall_domain_list_response_of_yojson
      ~error_deserializer

  let request context (request : create_firewall_domain_list_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_firewall_domain_list_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateFirewallRule = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `LimitExceededException of limit_exceeded_exception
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
      ~endpoint_params:(fun (_ : create_firewall_rule_request) -> [])
      ~input_serializer:(fun (request : create_firewall_rule_request) ->
        Json_serializers.create_firewall_rule_request_to_yojson request)
      ~shape_name:"Route53Resolver.CreateFirewallRule" ~service
      ~output_deserializer:Json_deserializers.create_firewall_rule_response_of_yojson
      ~error_deserializer

  let request context (request : create_firewall_rule_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_firewall_rule_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateFirewallRuleGroup = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `LimitExceededException of limit_exceeded_exception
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
      ~endpoint_params:(fun (_ : create_firewall_rule_group_request) -> [])
      ~input_serializer:(fun (request : create_firewall_rule_group_request) ->
        Json_serializers.create_firewall_rule_group_request_to_yojson request)
      ~shape_name:"Route53Resolver.CreateFirewallRuleGroup" ~service
      ~output_deserializer:Json_deserializers.create_firewall_rule_group_response_of_yojson
      ~error_deserializer

  let request context (request : create_firewall_rule_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_firewall_rule_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateOutpostResolver = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServiceErrorException of internal_service_error_exception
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
      ~endpoint_params:(fun (_ : create_outpost_resolver_request) -> [])
      ~input_serializer:(fun (request : create_outpost_resolver_request) ->
        Json_serializers.create_outpost_resolver_request_to_yojson request)
      ~shape_name:"Route53Resolver.CreateOutpostResolver" ~service
      ~output_deserializer:Json_deserializers.create_outpost_resolver_response_of_yojson
      ~error_deserializer

  let request context (request : create_outpost_resolver_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_outpost_resolver_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateResolverEndpoint = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidRequestException of invalid_request_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ResourceExistsException of resource_exists_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_resolver_endpoint_request) -> [])
      ~input_serializer:(fun (request : create_resolver_endpoint_request) ->
        Json_serializers.create_resolver_endpoint_request_to_yojson request)
      ~shape_name:"Route53Resolver.CreateResolverEndpoint" ~service
      ~output_deserializer:Json_deserializers.create_resolver_endpoint_response_of_yojson
      ~error_deserializer

  let request context (request : create_resolver_endpoint_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_resolver_endpoint_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateResolverQueryLogConfig = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidRequestException of invalid_request_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ResourceExistsException of resource_exists_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_resolver_query_log_config_request) -> [])
      ~input_serializer:(fun (request : create_resolver_query_log_config_request) ->
        Json_serializers.create_resolver_query_log_config_request_to_yojson request)
      ~shape_name:"Route53Resolver.CreateResolverQueryLogConfig" ~service
      ~output_deserializer:Json_deserializers.create_resolver_query_log_config_response_of_yojson
      ~error_deserializer

  let request context (request : create_resolver_query_log_config_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_resolver_query_log_config_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateResolverRule = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidRequestException of invalid_request_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ResourceExistsException of resource_exists_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ResourceUnavailableException of resource_unavailable_exception
    | `ThrottlingException of throttling_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_resolver_rule_request) -> [])
      ~input_serializer:(fun (request : create_resolver_rule_request) ->
        Json_serializers.create_resolver_rule_request_to_yojson request)
      ~shape_name:"Route53Resolver.CreateResolverRule" ~service
      ~output_deserializer:Json_deserializers.create_resolver_rule_response_of_yojson
      ~error_deserializer

  let request context (request : create_resolver_rule_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_resolver_rule_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteFirewallDomainList = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_firewall_domain_list_request) -> [])
      ~input_serializer:(fun (request : delete_firewall_domain_list_request) ->
        Json_serializers.delete_firewall_domain_list_request_to_yojson request)
      ~shape_name:"Route53Resolver.DeleteFirewallDomainList" ~service
      ~output_deserializer:Json_deserializers.delete_firewall_domain_list_response_of_yojson
      ~error_deserializer

  let request context (request : delete_firewall_domain_list_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_firewall_domain_list_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteFirewallRule = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServiceErrorException of internal_service_error_exception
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
      ~endpoint_params:(fun (_ : delete_firewall_rule_request) -> [])
      ~input_serializer:(fun (request : delete_firewall_rule_request) ->
        Json_serializers.delete_firewall_rule_request_to_yojson request)
      ~shape_name:"Route53Resolver.DeleteFirewallRule" ~service
      ~output_deserializer:Json_deserializers.delete_firewall_rule_response_of_yojson
      ~error_deserializer

  let request context (request : delete_firewall_rule_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_firewall_rule_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteFirewallRuleGroup = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServiceErrorException of internal_service_error_exception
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
      ~endpoint_params:(fun (_ : delete_firewall_rule_group_request) -> [])
      ~input_serializer:(fun (request : delete_firewall_rule_group_request) ->
        Json_serializers.delete_firewall_rule_group_request_to_yojson request)
      ~shape_name:"Route53Resolver.DeleteFirewallRuleGroup" ~service
      ~output_deserializer:Json_deserializers.delete_firewall_rule_group_response_of_yojson
      ~error_deserializer

  let request context (request : delete_firewall_rule_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_firewall_rule_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteOutpostResolver = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServiceErrorException of internal_service_error_exception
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
      ~endpoint_params:(fun (_ : delete_outpost_resolver_request) -> [])
      ~input_serializer:(fun (request : delete_outpost_resolver_request) ->
        Json_serializers.delete_outpost_resolver_request_to_yojson request)
      ~shape_name:"Route53Resolver.DeleteOutpostResolver" ~service
      ~output_deserializer:Json_deserializers.delete_outpost_resolver_response_of_yojson
      ~error_deserializer

  let request context (request : delete_outpost_resolver_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_outpost_resolver_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteResolverEndpoint = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidRequestException of invalid_request_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_resolver_endpoint_request) -> [])
      ~input_serializer:(fun (request : delete_resolver_endpoint_request) ->
        Json_serializers.delete_resolver_endpoint_request_to_yojson request)
      ~shape_name:"Route53Resolver.DeleteResolverEndpoint" ~service
      ~output_deserializer:Json_deserializers.delete_resolver_endpoint_response_of_yojson
      ~error_deserializer

  let request context (request : delete_resolver_endpoint_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_resolver_endpoint_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteResolverQueryLogConfig = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidRequestException of invalid_request_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_resolver_query_log_config_request) -> [])
      ~input_serializer:(fun (request : delete_resolver_query_log_config_request) ->
        Json_serializers.delete_resolver_query_log_config_request_to_yojson request)
      ~shape_name:"Route53Resolver.DeleteResolverQueryLogConfig" ~service
      ~output_deserializer:Json_deserializers.delete_resolver_query_log_config_response_of_yojson
      ~error_deserializer

  let request context (request : delete_resolver_query_log_config_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_resolver_query_log_config_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteResolverRule = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidRequestException of invalid_request_exception
    | `ResourceInUseException of resource_in_use_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_resolver_rule_request) -> [])
      ~input_serializer:(fun (request : delete_resolver_rule_request) ->
        Json_serializers.delete_resolver_rule_request_to_yojson request)
      ~shape_name:"Route53Resolver.DeleteResolverRule" ~service
      ~output_deserializer:Json_deserializers.delete_resolver_rule_response_of_yojson
      ~error_deserializer

  let request context (request : delete_resolver_rule_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_resolver_rule_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisassociateFirewallRuleGroup = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServiceErrorException of internal_service_error_exception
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
      ~endpoint_params:(fun (_ : disassociate_firewall_rule_group_request) -> [])
      ~input_serializer:(fun (request : disassociate_firewall_rule_group_request) ->
        Json_serializers.disassociate_firewall_rule_group_request_to_yojson request)
      ~shape_name:"Route53Resolver.DisassociateFirewallRuleGroup" ~service
      ~output_deserializer:Json_deserializers.disassociate_firewall_rule_group_response_of_yojson
      ~error_deserializer

  let request context (request : disassociate_firewall_rule_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disassociate_firewall_rule_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisassociateResolverEndpointIpAddress = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidRequestException of invalid_request_exception
    | `ResourceExistsException of resource_exists_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : disassociate_resolver_endpoint_ip_address_request) -> [])
      ~input_serializer:(fun (request : disassociate_resolver_endpoint_ip_address_request) ->
        Json_serializers.disassociate_resolver_endpoint_ip_address_request_to_yojson request)
      ~shape_name:"Route53Resolver.DisassociateResolverEndpointIpAddress" ~service
      ~output_deserializer:
        Json_deserializers.disassociate_resolver_endpoint_ip_address_response_of_yojson
      ~error_deserializer

  let request context (request : disassociate_resolver_endpoint_ip_address_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disassociate_resolver_endpoint_ip_address_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisassociateResolverQueryLogConfig = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidRequestException of invalid_request_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : disassociate_resolver_query_log_config_request) -> [])
      ~input_serializer:(fun (request : disassociate_resolver_query_log_config_request) ->
        Json_serializers.disassociate_resolver_query_log_config_request_to_yojson request)
      ~shape_name:"Route53Resolver.DisassociateResolverQueryLogConfig" ~service
      ~output_deserializer:
        Json_deserializers.disassociate_resolver_query_log_config_response_of_yojson
      ~error_deserializer

  let request context (request : disassociate_resolver_query_log_config_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disassociate_resolver_query_log_config_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisassociateResolverRule = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidRequestException of invalid_request_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : disassociate_resolver_rule_request) -> [])
      ~input_serializer:(fun (request : disassociate_resolver_rule_request) ->
        Json_serializers.disassociate_resolver_rule_request_to_yojson request)
      ~shape_name:"Route53Resolver.DisassociateResolverRule" ~service
      ~output_deserializer:Json_deserializers.disassociate_resolver_rule_response_of_yojson
      ~error_deserializer

  let request context (request : disassociate_resolver_rule_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disassociate_resolver_rule_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetFirewallConfig = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServiceErrorException of internal_service_error_exception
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
      ~endpoint_params:(fun (_ : get_firewall_config_request) -> [])
      ~input_serializer:(fun (request : get_firewall_config_request) ->
        Json_serializers.get_firewall_config_request_to_yojson request)
      ~shape_name:"Route53Resolver.GetFirewallConfig" ~service
      ~output_deserializer:Json_deserializers.get_firewall_config_response_of_yojson
      ~error_deserializer

  let request context (request : get_firewall_config_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_firewall_config_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetFirewallDomainList = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_firewall_domain_list_request) -> [])
      ~input_serializer:(fun (request : get_firewall_domain_list_request) ->
        Json_serializers.get_firewall_domain_list_request_to_yojson request)
      ~shape_name:"Route53Resolver.GetFirewallDomainList" ~service
      ~output_deserializer:Json_deserializers.get_firewall_domain_list_response_of_yojson
      ~error_deserializer

  let request context (request : get_firewall_domain_list_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_firewall_domain_list_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetFirewallRuleGroup = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_firewall_rule_group_request) -> [])
      ~input_serializer:(fun (request : get_firewall_rule_group_request) ->
        Json_serializers.get_firewall_rule_group_request_to_yojson request)
      ~shape_name:"Route53Resolver.GetFirewallRuleGroup" ~service
      ~output_deserializer:Json_deserializers.get_firewall_rule_group_response_of_yojson
      ~error_deserializer

  let request context (request : get_firewall_rule_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_firewall_rule_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetFirewallRuleGroupAssociation = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_firewall_rule_group_association_request) -> [])
      ~input_serializer:(fun (request : get_firewall_rule_group_association_request) ->
        Json_serializers.get_firewall_rule_group_association_request_to_yojson request)
      ~shape_name:"Route53Resolver.GetFirewallRuleGroupAssociation" ~service
      ~output_deserializer:Json_deserializers.get_firewall_rule_group_association_response_of_yojson
      ~error_deserializer

  let request context (request : get_firewall_rule_group_association_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_firewall_rule_group_association_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetFirewallRuleGroupPolicy = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServiceErrorException of internal_service_error_exception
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
      ~endpoint_params:(fun (_ : get_firewall_rule_group_policy_request) -> [])
      ~input_serializer:(fun (request : get_firewall_rule_group_policy_request) ->
        Json_serializers.get_firewall_rule_group_policy_request_to_yojson request)
      ~shape_name:"Route53Resolver.GetFirewallRuleGroupPolicy" ~service
      ~output_deserializer:Json_deserializers.get_firewall_rule_group_policy_response_of_yojson
      ~error_deserializer

  let request context (request : get_firewall_rule_group_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_firewall_rule_group_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetOutpostResolver = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServiceErrorException of internal_service_error_exception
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
      ~endpoint_params:(fun (_ : get_outpost_resolver_request) -> [])
      ~input_serializer:(fun (request : get_outpost_resolver_request) ->
        Json_serializers.get_outpost_resolver_request_to_yojson request)
      ~shape_name:"Route53Resolver.GetOutpostResolver" ~service
      ~output_deserializer:Json_deserializers.get_outpost_resolver_response_of_yojson
      ~error_deserializer

  let request context (request : get_outpost_resolver_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_outpost_resolver_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetResolverConfig = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidParameterException of invalid_parameter_exception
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
      ~endpoint_params:(fun (_ : get_resolver_config_request) -> [])
      ~input_serializer:(fun (request : get_resolver_config_request) ->
        Json_serializers.get_resolver_config_request_to_yojson request)
      ~shape_name:"Route53Resolver.GetResolverConfig" ~service
      ~output_deserializer:Json_deserializers.get_resolver_config_response_of_yojson
      ~error_deserializer

  let request context (request : get_resolver_config_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_resolver_config_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetResolverDnssecConfig = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidRequestException of invalid_request_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_resolver_dnssec_config_request) -> [])
      ~input_serializer:(fun (request : get_resolver_dnssec_config_request) ->
        Json_serializers.get_resolver_dnssec_config_request_to_yojson request)
      ~shape_name:"Route53Resolver.GetResolverDnssecConfig" ~service
      ~output_deserializer:Json_deserializers.get_resolver_dnssec_config_response_of_yojson
      ~error_deserializer

  let request context (request : get_resolver_dnssec_config_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_resolver_dnssec_config_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetResolverEndpoint = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_resolver_endpoint_request) -> [])
      ~input_serializer:(fun (request : get_resolver_endpoint_request) ->
        Json_serializers.get_resolver_endpoint_request_to_yojson request)
      ~shape_name:"Route53Resolver.GetResolverEndpoint" ~service
      ~output_deserializer:Json_deserializers.get_resolver_endpoint_response_of_yojson
      ~error_deserializer

  let request context (request : get_resolver_endpoint_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_resolver_endpoint_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetResolverQueryLogConfig = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidRequestException of invalid_request_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_resolver_query_log_config_request) -> [])
      ~input_serializer:(fun (request : get_resolver_query_log_config_request) ->
        Json_serializers.get_resolver_query_log_config_request_to_yojson request)
      ~shape_name:"Route53Resolver.GetResolverQueryLogConfig" ~service
      ~output_deserializer:Json_deserializers.get_resolver_query_log_config_response_of_yojson
      ~error_deserializer

  let request context (request : get_resolver_query_log_config_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_resolver_query_log_config_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetResolverQueryLogConfigAssociation = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidRequestException of invalid_request_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_resolver_query_log_config_association_request) -> [])
      ~input_serializer:(fun (request : get_resolver_query_log_config_association_request) ->
        Json_serializers.get_resolver_query_log_config_association_request_to_yojson request)
      ~shape_name:"Route53Resolver.GetResolverQueryLogConfigAssociation" ~service
      ~output_deserializer:
        Json_deserializers.get_resolver_query_log_config_association_response_of_yojson
      ~error_deserializer

  let request context (request : get_resolver_query_log_config_association_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_resolver_query_log_config_association_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetResolverQueryLogConfigPolicy = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidRequestException of invalid_request_exception
    | `UnknownResourceException of unknown_resource_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_resolver_query_log_config_policy_request) -> [])
      ~input_serializer:(fun (request : get_resolver_query_log_config_policy_request) ->
        Json_serializers.get_resolver_query_log_config_policy_request_to_yojson request)
      ~shape_name:"Route53Resolver.GetResolverQueryLogConfigPolicy" ~service
      ~output_deserializer:
        Json_deserializers.get_resolver_query_log_config_policy_response_of_yojson
      ~error_deserializer

  let request context (request : get_resolver_query_log_config_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_resolver_query_log_config_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetResolverRule = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_resolver_rule_request) -> [])
      ~input_serializer:(fun (request : get_resolver_rule_request) ->
        Json_serializers.get_resolver_rule_request_to_yojson request)
      ~shape_name:"Route53Resolver.GetResolverRule" ~service
      ~output_deserializer:Json_deserializers.get_resolver_rule_response_of_yojson
      ~error_deserializer

  let request context (request : get_resolver_rule_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_resolver_rule_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetResolverRuleAssociation = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_resolver_rule_association_request) -> [])
      ~input_serializer:(fun (request : get_resolver_rule_association_request) ->
        Json_serializers.get_resolver_rule_association_request_to_yojson request)
      ~shape_name:"Route53Resolver.GetResolverRuleAssociation" ~service
      ~output_deserializer:Json_deserializers.get_resolver_rule_association_response_of_yojson
      ~error_deserializer

  let request context (request : get_resolver_rule_association_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_resolver_rule_association_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetResolverRulePolicy = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `UnknownResourceException of unknown_resource_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_resolver_rule_policy_request) -> [])
      ~input_serializer:(fun (request : get_resolver_rule_policy_request) ->
        Json_serializers.get_resolver_rule_policy_request_to_yojson request)
      ~shape_name:"Route53Resolver.GetResolverRulePolicy" ~service
      ~output_deserializer:Json_deserializers.get_resolver_rule_policy_response_of_yojson
      ~error_deserializer

  let request context (request : get_resolver_rule_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_resolver_rule_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module ImportFirewallDomains = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `LimitExceededException of limit_exceeded_exception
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
      ~endpoint_params:(fun (_ : import_firewall_domains_request) -> [])
      ~input_serializer:(fun (request : import_firewall_domains_request) ->
        Json_serializers.import_firewall_domains_request_to_yojson request)
      ~shape_name:"Route53Resolver.ImportFirewallDomains" ~service
      ~output_deserializer:Json_deserializers.import_firewall_domains_response_of_yojson
      ~error_deserializer

  let request context (request : import_firewall_domains_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : import_firewall_domains_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListFirewallConfigs = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServiceErrorException of internal_service_error_exception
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
      ~endpoint_params:(fun (_ : list_firewall_configs_request) -> [])
      ~input_serializer:(fun (request : list_firewall_configs_request) ->
        Json_serializers.list_firewall_configs_request_to_yojson request)
      ~shape_name:"Route53Resolver.ListFirewallConfigs" ~service
      ~output_deserializer:Json_deserializers.list_firewall_configs_response_of_yojson
      ~error_deserializer

  let request context (request : list_firewall_configs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_firewall_configs_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_firewall_configs_request) (output : list_firewall_configs_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_firewall_configs_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_firewall_configs_response) =
    match output.firewall_configs with Some items -> items | None -> []
end

module ListFirewallDomainLists = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServiceErrorException of internal_service_error_exception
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
      ~endpoint_params:(fun (_ : list_firewall_domain_lists_request) -> [])
      ~input_serializer:(fun (request : list_firewall_domain_lists_request) ->
        Json_serializers.list_firewall_domain_lists_request_to_yojson request)
      ~shape_name:"Route53Resolver.ListFirewallDomainLists" ~service
      ~output_deserializer:Json_deserializers.list_firewall_domain_lists_response_of_yojson
      ~error_deserializer

  let request context (request : list_firewall_domain_lists_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_firewall_domain_lists_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_firewall_domain_lists_request)
          (output : list_firewall_domain_lists_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_firewall_domain_lists_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_firewall_domain_lists_response) =
    match output.firewall_domain_lists with Some items -> items | None -> []
end

module ListFirewallDomains = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServiceErrorException of internal_service_error_exception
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
      ~endpoint_params:(fun (_ : list_firewall_domains_request) -> [])
      ~input_serializer:(fun (request : list_firewall_domains_request) ->
        Json_serializers.list_firewall_domains_request_to_yojson request)
      ~shape_name:"Route53Resolver.ListFirewallDomains" ~service
      ~output_deserializer:Json_deserializers.list_firewall_domains_response_of_yojson
      ~error_deserializer

  let request context (request : list_firewall_domains_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_firewall_domains_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_firewall_domains_request) (output : list_firewall_domains_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_firewall_domains_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_firewall_domains_response) =
    match output.domains with Some items -> items | None -> []
end

module ListFirewallRuleGroupAssociations = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServiceErrorException of internal_service_error_exception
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
      ~endpoint_params:(fun (_ : list_firewall_rule_group_associations_request) -> [])
      ~input_serializer:(fun (request : list_firewall_rule_group_associations_request) ->
        Json_serializers.list_firewall_rule_group_associations_request_to_yojson request)
      ~shape_name:"Route53Resolver.ListFirewallRuleGroupAssociations" ~service
      ~output_deserializer:
        Json_deserializers.list_firewall_rule_group_associations_response_of_yojson
      ~error_deserializer

  let request context (request : list_firewall_rule_group_associations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_firewall_rule_group_associations_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_firewall_rule_group_associations_request)
          (output : list_firewall_rule_group_associations_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_firewall_rule_group_associations_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_firewall_rule_group_associations_response) =
    match output.firewall_rule_group_associations with Some items -> items | None -> []
end

module ListFirewallRuleGroups = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServiceErrorException of internal_service_error_exception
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
      ~endpoint_params:(fun (_ : list_firewall_rule_groups_request) -> [])
      ~input_serializer:(fun (request : list_firewall_rule_groups_request) ->
        Json_serializers.list_firewall_rule_groups_request_to_yojson request)
      ~shape_name:"Route53Resolver.ListFirewallRuleGroups" ~service
      ~output_deserializer:Json_deserializers.list_firewall_rule_groups_response_of_yojson
      ~error_deserializer

  let request context (request : list_firewall_rule_groups_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_firewall_rule_groups_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_firewall_rule_groups_request)
          (output : list_firewall_rule_groups_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_firewall_rule_groups_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_firewall_rule_groups_response) =
    match output.firewall_rule_groups with Some items -> items | None -> []
end

module ListFirewallRules = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServiceErrorException of internal_service_error_exception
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
      ~endpoint_params:(fun (_ : list_firewall_rules_request) -> [])
      ~input_serializer:(fun (request : list_firewall_rules_request) ->
        Json_serializers.list_firewall_rules_request_to_yojson request)
      ~shape_name:"Route53Resolver.ListFirewallRules" ~service
      ~output_deserializer:Json_deserializers.list_firewall_rules_response_of_yojson
      ~error_deserializer

  let request context (request : list_firewall_rules_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_firewall_rules_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_firewall_rules_request) (output : list_firewall_rules_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_firewall_rules_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_firewall_rules_response) =
    match output.firewall_rules with Some items -> items | None -> []
end

module ListFirewallRuleTypes = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServiceErrorException of internal_service_error_exception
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
      ~endpoint_params:(fun (_ : list_firewall_rule_types_request) -> [])
      ~input_serializer:(fun (request : list_firewall_rule_types_request) ->
        Json_serializers.list_firewall_rule_types_request_to_yojson request)
      ~shape_name:"Route53Resolver.ListFirewallRuleTypes" ~service
      ~output_deserializer:Json_deserializers.list_firewall_rule_types_response_of_yojson
      ~error_deserializer

  let request context (request : list_firewall_rule_types_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_firewall_rule_types_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_firewall_rule_types_request)
          (output : list_firewall_rule_types_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_firewall_rule_types_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_firewall_rule_types_response) =
    match output.firewall_rule_types with Some items -> items | None -> []
end

module ListOutpostResolvers = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServiceErrorException of internal_service_error_exception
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
      ~endpoint_params:(fun (_ : list_outpost_resolvers_request) -> [])
      ~input_serializer:(fun (request : list_outpost_resolvers_request) ->
        Json_serializers.list_outpost_resolvers_request_to_yojson request)
      ~shape_name:"Route53Resolver.ListOutpostResolvers" ~service
      ~output_deserializer:Json_deserializers.list_outpost_resolvers_response_of_yojson
      ~error_deserializer

  let request context (request : list_outpost_resolvers_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_outpost_resolvers_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_outpost_resolvers_request) (output : list_outpost_resolvers_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_outpost_resolvers_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_outpost_resolvers_response) =
    match output.outpost_resolvers with Some items -> items | None -> []
end

module ListResolverConfigs = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidRequestException of invalid_request_exception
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
      ~endpoint_params:(fun (_ : list_resolver_configs_request) -> [])
      ~input_serializer:(fun (request : list_resolver_configs_request) ->
        Json_serializers.list_resolver_configs_request_to_yojson request)
      ~shape_name:"Route53Resolver.ListResolverConfigs" ~service
      ~output_deserializer:Json_deserializers.list_resolver_configs_response_of_yojson
      ~error_deserializer

  let request context (request : list_resolver_configs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_resolver_configs_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_resolver_configs_request) (output : list_resolver_configs_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_resolver_configs_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_resolver_configs_response) =
    match output.resolver_configs with Some items -> items | None -> []
end

module ListResolverDnssecConfigs = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidRequestException of invalid_request_exception
    | `ThrottlingException of throttling_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_resolver_dnssec_configs_request) -> [])
      ~input_serializer:(fun (request : list_resolver_dnssec_configs_request) ->
        Json_serializers.list_resolver_dnssec_configs_request_to_yojson request)
      ~shape_name:"Route53Resolver.ListResolverDnssecConfigs" ~service
      ~output_deserializer:Json_deserializers.list_resolver_dnssec_configs_response_of_yojson
      ~error_deserializer

  let request context (request : list_resolver_dnssec_configs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_resolver_dnssec_configs_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_resolver_dnssec_configs_request)
          (output : list_resolver_dnssec_configs_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_resolver_dnssec_configs_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_resolver_dnssec_configs_response) =
    match output.resolver_dnssec_configs with Some items -> items | None -> []
end

module ListResolverEndpointIpAddresses = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_resolver_endpoint_ip_addresses_request) -> [])
      ~input_serializer:(fun (request : list_resolver_endpoint_ip_addresses_request) ->
        Json_serializers.list_resolver_endpoint_ip_addresses_request_to_yojson request)
      ~shape_name:"Route53Resolver.ListResolverEndpointIpAddresses" ~service
      ~output_deserializer:Json_deserializers.list_resolver_endpoint_ip_addresses_response_of_yojson
      ~error_deserializer

  let request context (request : list_resolver_endpoint_ip_addresses_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_resolver_endpoint_ip_addresses_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_resolver_endpoint_ip_addresses_request)
          (output : list_resolver_endpoint_ip_addresses_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_resolver_endpoint_ip_addresses_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_resolver_endpoint_ip_addresses_response) =
    match output.ip_addresses with Some items -> items | None -> []
end

module ListResolverEndpoints = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidRequestException of invalid_request_exception
    | `ThrottlingException of throttling_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_resolver_endpoints_request) -> [])
      ~input_serializer:(fun (request : list_resolver_endpoints_request) ->
        Json_serializers.list_resolver_endpoints_request_to_yojson request)
      ~shape_name:"Route53Resolver.ListResolverEndpoints" ~service
      ~output_deserializer:Json_deserializers.list_resolver_endpoints_response_of_yojson
      ~error_deserializer

  let request context (request : list_resolver_endpoints_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_resolver_endpoints_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_resolver_endpoints_request)
          (output : list_resolver_endpoints_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_resolver_endpoints_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_resolver_endpoints_response) =
    match output.resolver_endpoints with Some items -> items | None -> []
end

module ListResolverQueryLogConfigAssociations = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidRequestException of invalid_request_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ThrottlingException of throttling_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_resolver_query_log_config_associations_request) -> [])
      ~input_serializer:(fun (request : list_resolver_query_log_config_associations_request) ->
        Json_serializers.list_resolver_query_log_config_associations_request_to_yojson request)
      ~shape_name:"Route53Resolver.ListResolverQueryLogConfigAssociations" ~service
      ~output_deserializer:
        Json_deserializers.list_resolver_query_log_config_associations_response_of_yojson
      ~error_deserializer

  let request context (request : list_resolver_query_log_config_associations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_resolver_query_log_config_associations_request)
      =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_resolver_query_log_config_associations_request)
          (output : list_resolver_query_log_config_associations_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_resolver_query_log_config_associations_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_resolver_query_log_config_associations_response) =
    match output.resolver_query_log_config_associations with Some items -> items | None -> []
end

module ListResolverQueryLogConfigs = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidRequestException of invalid_request_exception
    | `ThrottlingException of throttling_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_resolver_query_log_configs_request) -> [])
      ~input_serializer:(fun (request : list_resolver_query_log_configs_request) ->
        Json_serializers.list_resolver_query_log_configs_request_to_yojson request)
      ~shape_name:"Route53Resolver.ListResolverQueryLogConfigs" ~service
      ~output_deserializer:Json_deserializers.list_resolver_query_log_configs_response_of_yojson
      ~error_deserializer

  let request context (request : list_resolver_query_log_configs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_resolver_query_log_configs_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_resolver_query_log_configs_request)
          (output : list_resolver_query_log_configs_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_resolver_query_log_configs_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_resolver_query_log_configs_response) =
    match output.resolver_query_log_configs with Some items -> items | None -> []
end

module ListResolverRuleAssociations = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidRequestException of invalid_request_exception
    | `ThrottlingException of throttling_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_resolver_rule_associations_request) -> [])
      ~input_serializer:(fun (request : list_resolver_rule_associations_request) ->
        Json_serializers.list_resolver_rule_associations_request_to_yojson request)
      ~shape_name:"Route53Resolver.ListResolverRuleAssociations" ~service
      ~output_deserializer:Json_deserializers.list_resolver_rule_associations_response_of_yojson
      ~error_deserializer

  let request context (request : list_resolver_rule_associations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_resolver_rule_associations_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_resolver_rule_associations_request)
          (output : list_resolver_rule_associations_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_resolver_rule_associations_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_resolver_rule_associations_response) =
    match output.resolver_rule_associations with Some items -> items | None -> []
end

module ListResolverRules = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidRequestException of invalid_request_exception
    | `ThrottlingException of throttling_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_resolver_rules_request) -> [])
      ~input_serializer:(fun (request : list_resolver_rules_request) ->
        Json_serializers.list_resolver_rules_request_to_yojson request)
      ~shape_name:"Route53Resolver.ListResolverRules" ~service
      ~output_deserializer:Json_deserializers.list_resolver_rules_response_of_yojson
      ~error_deserializer

  let request context (request : list_resolver_rules_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_resolver_rules_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_resolver_rules_request) (output : list_resolver_rules_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_resolver_rules_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_resolver_rules_response) =
    match output.resolver_rules with Some items -> items | None -> []
end

module ListTagsForResource = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidRequestException of invalid_request_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception ]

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
      ~shape_name:"Route53Resolver.ListTagsForResource" ~service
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

module PutFirewallRuleGroupPolicy = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServiceErrorException of internal_service_error_exception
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
      ~endpoint_params:(fun (_ : put_firewall_rule_group_policy_request) -> [])
      ~input_serializer:(fun (request : put_firewall_rule_group_policy_request) ->
        Json_serializers.put_firewall_rule_group_policy_request_to_yojson request)
      ~shape_name:"Route53Resolver.PutFirewallRuleGroupPolicy" ~service
      ~output_deserializer:Json_deserializers.put_firewall_rule_group_policy_response_of_yojson
      ~error_deserializer

  let request context (request : put_firewall_rule_group_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_firewall_rule_group_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutResolverQueryLogConfigPolicy = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidPolicyDocument of invalid_policy_document
    | `InvalidRequestException of invalid_request_exception
    | `UnknownResourceException of unknown_resource_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_resolver_query_log_config_policy_request) -> [])
      ~input_serializer:(fun (request : put_resolver_query_log_config_policy_request) ->
        Json_serializers.put_resolver_query_log_config_policy_request_to_yojson request)
      ~shape_name:"Route53Resolver.PutResolverQueryLogConfigPolicy" ~service
      ~output_deserializer:
        Json_deserializers.put_resolver_query_log_config_policy_response_of_yojson
      ~error_deserializer

  let request context (request : put_resolver_query_log_config_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_resolver_query_log_config_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutResolverRulePolicy = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidPolicyDocument of invalid_policy_document
    | `UnknownResourceException of unknown_resource_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_resolver_rule_policy_request) -> [])
      ~input_serializer:(fun (request : put_resolver_rule_policy_request) ->
        Json_serializers.put_resolver_rule_policy_request_to_yojson request)
      ~shape_name:"Route53Resolver.PutResolverRulePolicy" ~service
      ~output_deserializer:Json_deserializers.put_resolver_rule_policy_response_of_yojson
      ~error_deserializer

  let request context (request : put_resolver_rule_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_resolver_rule_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidRequestException of invalid_request_exception
    | `InvalidTagException of invalid_tag_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception ]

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
      ~shape_name:"Route53Resolver.TagResource" ~service
      ~output_deserializer:Json_deserializers.tag_resource_response_of_yojson ~error_deserializer

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidRequestException of invalid_request_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception ]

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
      ~shape_name:"Route53Resolver.UntagResource" ~service
      ~output_deserializer:Json_deserializers.untag_resource_response_of_yojson ~error_deserializer

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateFirewallConfig = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServiceErrorException of internal_service_error_exception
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
      ~endpoint_params:(fun (_ : update_firewall_config_request) -> [])
      ~input_serializer:(fun (request : update_firewall_config_request) ->
        Json_serializers.update_firewall_config_request_to_yojson request)
      ~shape_name:"Route53Resolver.UpdateFirewallConfig" ~service
      ~output_deserializer:Json_deserializers.update_firewall_config_response_of_yojson
      ~error_deserializer

  let request context (request : update_firewall_config_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_firewall_config_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateFirewallDomains = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `LimitExceededException of limit_exceeded_exception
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
      ~endpoint_params:(fun (_ : update_firewall_domains_request) -> [])
      ~input_serializer:(fun (request : update_firewall_domains_request) ->
        Json_serializers.update_firewall_domains_request_to_yojson request)
      ~shape_name:"Route53Resolver.UpdateFirewallDomains" ~service
      ~output_deserializer:Json_deserializers.update_firewall_domains_response_of_yojson
      ~error_deserializer

  let request context (request : update_firewall_domains_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_firewall_domains_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateFirewallRule = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServiceErrorException of internal_service_error_exception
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
      ~endpoint_params:(fun (_ : update_firewall_rule_request) -> [])
      ~input_serializer:(fun (request : update_firewall_rule_request) ->
        Json_serializers.update_firewall_rule_request_to_yojson request)
      ~shape_name:"Route53Resolver.UpdateFirewallRule" ~service
      ~output_deserializer:Json_deserializers.update_firewall_rule_response_of_yojson
      ~error_deserializer

  let request context (request : update_firewall_rule_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_firewall_rule_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateFirewallRuleGroupAssociation = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServiceErrorException of internal_service_error_exception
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
      ~endpoint_params:(fun (_ : update_firewall_rule_group_association_request) -> [])
      ~input_serializer:(fun (request : update_firewall_rule_group_association_request) ->
        Json_serializers.update_firewall_rule_group_association_request_to_yojson request)
      ~shape_name:"Route53Resolver.UpdateFirewallRuleGroupAssociation" ~service
      ~output_deserializer:
        Json_deserializers.update_firewall_rule_group_association_response_of_yojson
      ~error_deserializer

  let request context (request : update_firewall_rule_group_association_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_firewall_rule_group_association_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateOutpostResolver = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServiceErrorException of internal_service_error_exception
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
      ~endpoint_params:(fun (_ : update_outpost_resolver_request) -> [])
      ~input_serializer:(fun (request : update_outpost_resolver_request) ->
        Json_serializers.update_outpost_resolver_request_to_yojson request)
      ~shape_name:"Route53Resolver.UpdateOutpostResolver" ~service
      ~output_deserializer:Json_deserializers.update_outpost_resolver_response_of_yojson
      ~error_deserializer

  let request context (request : update_outpost_resolver_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_outpost_resolver_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateResolverConfig = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidRequestException of invalid_request_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ResourceUnavailableException of resource_unavailable_exception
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
      ~endpoint_params:(fun (_ : update_resolver_config_request) -> [])
      ~input_serializer:(fun (request : update_resolver_config_request) ->
        Json_serializers.update_resolver_config_request_to_yojson request)
      ~shape_name:"Route53Resolver.UpdateResolverConfig" ~service
      ~output_deserializer:Json_deserializers.update_resolver_config_response_of_yojson
      ~error_deserializer

  let request context (request : update_resolver_config_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_resolver_config_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateResolverDnssecConfig = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidRequestException of invalid_request_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_resolver_dnssec_config_request) -> [])
      ~input_serializer:(fun (request : update_resolver_dnssec_config_request) ->
        Json_serializers.update_resolver_dnssec_config_request_to_yojson request)
      ~shape_name:"Route53Resolver.UpdateResolverDnssecConfig" ~service
      ~output_deserializer:Json_deserializers.update_resolver_dnssec_config_response_of_yojson
      ~error_deserializer

  let request context (request : update_resolver_dnssec_config_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_resolver_dnssec_config_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateResolverEndpoint = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidRequestException of invalid_request_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_resolver_endpoint_request) -> [])
      ~input_serializer:(fun (request : update_resolver_endpoint_request) ->
        Json_serializers.update_resolver_endpoint_request_to_yojson request)
      ~shape_name:"Route53Resolver.UpdateResolverEndpoint" ~service
      ~output_deserializer:Json_deserializers.update_resolver_endpoint_response_of_yojson
      ~error_deserializer

  let request context (request : update_resolver_endpoint_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_resolver_endpoint_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateResolverRule = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidRequestException of invalid_request_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ResourceUnavailableException of resource_unavailable_exception
    | `ThrottlingException of throttling_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_resolver_rule_request) -> [])
      ~input_serializer:(fun (request : update_resolver_rule_request) ->
        Json_serializers.update_resolver_rule_request_to_yojson request)
      ~shape_name:"Route53Resolver.UpdateResolverRule" ~service
      ~output_deserializer:Json_deserializers.update_resolver_rule_response_of_yojson
      ~error_deserializer

  let request context (request : update_resolver_rule_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_resolver_rule_request) =
    Smaws_Lib.Direct.call context operation request
end
