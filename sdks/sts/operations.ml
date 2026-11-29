open Types
open Service_metadata
open Query_deserializers
open Query_serializers

module Errors = struct
  type t =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `ExpiredTokenException of expired_token_exception
    | `MalformedPolicyDocumentException of malformed_policy_document_exception
    | `PackedPolicyTooLargeException of packed_policy_too_large_exception
    | `RegionDisabledException of region_disabled_exception
    | `IDPRejectedClaimException of idp_rejected_claim_exception
    | `InvalidIdentityTokenException of invalid_identity_token_exception
    | `IDPCommunicationErrorException of idp_communication_error_exception
    | `InvalidAuthorizationMessageException of invalid_authorization_message_exception
    | `ExpiredTradeInTokenException of expired_trade_in_token_exception
    | `JWTPayloadSizeExceededException of jwt_payload_size_exceeded_exception
    | `OutboundWebIdentityFederationDisabledException of
      outbound_web_identity_federation_disabled_exception
    | `SessionDurationEscalationException of session_duration_escalation_exception ]

  let error_to_string = function
    | `ExpiredTokenException _ -> "com.amazonaws.sts#ExpiredTokenException"
    | `MalformedPolicyDocumentException _ -> "com.amazonaws.sts#MalformedPolicyDocumentException"
    | `PackedPolicyTooLargeException _ -> "com.amazonaws.sts#PackedPolicyTooLargeException"
    | `RegionDisabledException _ -> "com.amazonaws.sts#RegionDisabledException"
    | `IDPRejectedClaimException _ -> "com.amazonaws.sts#IDPRejectedClaimException"
    | `InvalidIdentityTokenException _ -> "com.amazonaws.sts#InvalidIdentityTokenException"
    | `IDPCommunicationErrorException _ -> "com.amazonaws.sts#IDPCommunicationErrorException"
    | `InvalidAuthorizationMessageException _ ->
        "com.amazonaws.sts#InvalidAuthorizationMessageException"
    | `ExpiredTradeInTokenException _ -> "com.amazonaws.sts#ExpiredTradeInTokenException"
    | `JWTPayloadSizeExceededException _ -> "com.amazonaws.sts#JWTPayloadSizeExceededException"
    | `OutboundWebIdentityFederationDisabledException _ ->
        "com.amazonaws.sts#OutboundWebIdentityFederationDisabledException"
    | `SessionDurationEscalationException _ ->
        "com.amazonaws.sts#SessionDurationEscalationException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ExpiredTokenException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:expired_token_exception_of_xml
        with
        | Ok s -> `ExpiredTokenException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "MalformedPolicyDocument" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:malformed_policy_document_exception_of_xml
        with
        | Ok s -> `MalformedPolicyDocumentException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "PackedPolicyTooLarge" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:packed_policy_too_large_exception_of_xml
        with
        | Ok s -> `PackedPolicyTooLargeException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "RegionDisabledException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:region_disabled_exception_of_xml
        with
        | Ok s -> `RegionDisabledException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "IDPRejectedClaim" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:idp_rejected_claim_exception_of_xml
        with
        | Ok s -> `IDPRejectedClaimException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidIdentityToken" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_identity_token_exception_of_xml
        with
        | Ok s -> `InvalidIdentityTokenException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "IDPCommunicationError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:idp_communication_error_exception_of_xml
        with
        | Ok s -> `IDPCommunicationErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidAuthorizationMessageException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_authorization_message_exception_of_xml
        with
        | Ok s -> `InvalidAuthorizationMessageException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ExpiredTradeInTokenException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:expired_trade_in_token_exception_of_xml
        with
        | Ok s -> `ExpiredTradeInTokenException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "JWTPayloadSizeExceededException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:jwt_payload_size_exceeded_exception_of_xml
        with
        | Ok s -> `JWTPayloadSizeExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "OutboundWebIdentityFederationDisabledException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:outbound_web_identity_federation_disabled_exception_of_xml
        with
        | Ok s -> `OutboundWebIdentityFederationDisabledException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "SessionDurationEscalationException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:session_duration_escalation_exception_of_xml
        with
        | Ok s -> `SessionDurationEscalationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error
end

module AssumeRole = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `ExpiredTokenException of expired_token_exception
    | `MalformedPolicyDocumentException of malformed_policy_document_exception
    | `PackedPolicyTooLargeException of packed_policy_too_large_exception
    | `RegionDisabledException of region_disabled_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : assume_role_request) -> [])
      ~input_serializer:(fun (request : assume_role_request) ->
        assume_role_request_to_query [] request)
      ~action:"AssumeRole" ~xmlNamespace:"https://sts.amazonaws.com/doc/2011-06-15/" ~service
      ~output_deserializer:assume_role_response_of_xml ~error_deserializer

  let request context (request : assume_role_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : assume_role_request) =
    Smaws_Lib.Direct.call context operation request
end

module AssumeRoleWithSAML = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `ExpiredTokenException of expired_token_exception
    | `IDPRejectedClaimException of idp_rejected_claim_exception
    | `InvalidIdentityTokenException of invalid_identity_token_exception
    | `MalformedPolicyDocumentException of malformed_policy_document_exception
    | `PackedPolicyTooLargeException of packed_policy_too_large_exception
    | `RegionDisabledException of region_disabled_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : assume_role_with_saml_request) -> [])
      ~input_serializer:(fun (request : assume_role_with_saml_request) ->
        assume_role_with_saml_request_to_query [] request)
      ~action:"AssumeRoleWithSAML" ~xmlNamespace:"https://sts.amazonaws.com/doc/2011-06-15/"
      ~service ~output_deserializer:assume_role_with_saml_response_of_xml ~error_deserializer

  let request context (request : assume_role_with_saml_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : assume_role_with_saml_request) =
    Smaws_Lib.Direct.call context operation request
end

module AssumeRoleWithWebIdentity = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `ExpiredTokenException of expired_token_exception
    | `IDPCommunicationErrorException of idp_communication_error_exception
    | `IDPRejectedClaimException of idp_rejected_claim_exception
    | `InvalidIdentityTokenException of invalid_identity_token_exception
    | `MalformedPolicyDocumentException of malformed_policy_document_exception
    | `PackedPolicyTooLargeException of packed_policy_too_large_exception
    | `RegionDisabledException of region_disabled_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : assume_role_with_web_identity_request) -> [])
      ~input_serializer:(fun (request : assume_role_with_web_identity_request) ->
        assume_role_with_web_identity_request_to_query [] request)
      ~action:"AssumeRoleWithWebIdentity" ~xmlNamespace:"https://sts.amazonaws.com/doc/2011-06-15/"
      ~service ~output_deserializer:assume_role_with_web_identity_response_of_xml
      ~error_deserializer

  let request context (request : assume_role_with_web_identity_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : assume_role_with_web_identity_request) =
    Smaws_Lib.Direct.call context operation request
end

module AssumeRoot = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `ExpiredTokenException of expired_token_exception
    | `RegionDisabledException of region_disabled_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : assume_root_request) -> [])
      ~input_serializer:(fun (request : assume_root_request) ->
        assume_root_request_to_query [] request)
      ~action:"AssumeRoot" ~xmlNamespace:"https://sts.amazonaws.com/doc/2011-06-15/" ~service
      ~output_deserializer:assume_root_response_of_xml ~error_deserializer

  let request context (request : assume_root_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : assume_root_request) =
    Smaws_Lib.Direct.call context operation request
end

module DecodeAuthorizationMessage = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `InvalidAuthorizationMessageException of invalid_authorization_message_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : decode_authorization_message_request) -> [])
      ~input_serializer:(fun (request : decode_authorization_message_request) ->
        decode_authorization_message_request_to_query [] request)
      ~action:"DecodeAuthorizationMessage" ~xmlNamespace:"https://sts.amazonaws.com/doc/2011-06-15/"
      ~service ~output_deserializer:decode_authorization_message_response_of_xml ~error_deserializer

  let request context (request : decode_authorization_message_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : decode_authorization_message_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetAccessKeyInfo = struct
  type errors = [ | Smaws_Lib.Protocols.AwsQuery.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : get_access_key_info_request) -> [])
      ~input_serializer:(fun (request : get_access_key_info_request) ->
        get_access_key_info_request_to_query [] request)
      ~action:"GetAccessKeyInfo" ~xmlNamespace:"https://sts.amazonaws.com/doc/2011-06-15/" ~service
      ~output_deserializer:get_access_key_info_response_of_xml ~error_deserializer

  let request context (request : get_access_key_info_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_access_key_info_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetCallerIdentity = struct
  type errors = [ | Smaws_Lib.Protocols.AwsQuery.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : get_caller_identity_request) -> [])
      ~input_serializer:(fun (request : get_caller_identity_request) ->
        get_caller_identity_request_to_query [] request)
      ~action:"GetCallerIdentity" ~xmlNamespace:"https://sts.amazonaws.com/doc/2011-06-15/" ~service
      ~output_deserializer:get_caller_identity_response_of_xml ~error_deserializer

  let request context (request : get_caller_identity_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_caller_identity_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetDelegatedAccessToken = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `ExpiredTradeInTokenException of expired_trade_in_token_exception
    | `PackedPolicyTooLargeException of packed_policy_too_large_exception
    | `RegionDisabledException of region_disabled_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : get_delegated_access_token_request) -> [])
      ~input_serializer:(fun (request : get_delegated_access_token_request) ->
        get_delegated_access_token_request_to_query [] request)
      ~action:"GetDelegatedAccessToken" ~xmlNamespace:"https://sts.amazonaws.com/doc/2011-06-15/"
      ~service ~output_deserializer:get_delegated_access_token_response_of_xml ~error_deserializer

  let request context (request : get_delegated_access_token_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_delegated_access_token_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetFederationToken = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `MalformedPolicyDocumentException of malformed_policy_document_exception
    | `PackedPolicyTooLargeException of packed_policy_too_large_exception
    | `RegionDisabledException of region_disabled_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : get_federation_token_request) -> [])
      ~input_serializer:(fun (request : get_federation_token_request) ->
        get_federation_token_request_to_query [] request)
      ~action:"GetFederationToken" ~xmlNamespace:"https://sts.amazonaws.com/doc/2011-06-15/"
      ~service ~output_deserializer:get_federation_token_response_of_xml ~error_deserializer

  let request context (request : get_federation_token_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_federation_token_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetSessionToken = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error | `RegionDisabledException of region_disabled_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : get_session_token_request) -> [])
      ~input_serializer:(fun (request : get_session_token_request) ->
        get_session_token_request_to_query [] request)
      ~action:"GetSessionToken" ~xmlNamespace:"https://sts.amazonaws.com/doc/2011-06-15/" ~service
      ~output_deserializer:get_session_token_response_of_xml ~error_deserializer

  let request context (request : get_session_token_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_session_token_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetWebIdentityToken = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `JWTPayloadSizeExceededException of jwt_payload_size_exceeded_exception
    | `OutboundWebIdentityFederationDisabledException of
      outbound_web_identity_federation_disabled_exception
    | `SessionDurationEscalationException of session_duration_escalation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : get_web_identity_token_request) -> [])
      ~input_serializer:(fun (request : get_web_identity_token_request) ->
        get_web_identity_token_request_to_query [] request)
      ~action:"GetWebIdentityToken" ~xmlNamespace:"https://sts.amazonaws.com/doc/2011-06-15/"
      ~service ~output_deserializer:get_web_identity_token_response_of_xml ~error_deserializer

  let request context (request : get_web_identity_token_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_web_identity_token_request) =
    Smaws_Lib.Direct.call context operation request
end
