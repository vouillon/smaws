open Types
open Service_metadata
open Query_deserializers
open Query_serializers

module AddPermission = struct
  let error_to_string = function
    | `AuthorizationErrorException _ -> "com.amazonaws.sns#AuthorizationErrorException"
    | `InternalErrorException _ -> "com.amazonaws.sns#InternalErrorException"
    | `InvalidParameterException _ -> "com.amazonaws.sns#InvalidParameterException"
    | `NotFoundException _ -> "com.amazonaws.sns#NotFoundException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "AuthorizationError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:authorization_error_exception_of_xml
        with
        | Ok s -> `AuthorizationErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InternalError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:internal_error_exception_of_xml
        with
        | Ok s -> `InternalErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameter" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_exception_of_xml
        with
        | Ok s -> `InvalidParameterException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:not_found_exception_of_xml
        with
        | Ok s -> `NotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : add_permission_input) -> [])
      ~input_serializer:(fun (request : add_permission_input) ->
        add_permission_input_to_query [] request)
      ~action:"AddPermission" ~xmlNamespace:"http://sns.amazonaws.com/doc/2010-03-31/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : add_permission_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : add_permission_input) =
    Smaws_Lib.Direct.call context operation request
end

module CheckIfPhoneNumberIsOptedOut = struct
  let error_to_string = function
    | `AuthorizationErrorException _ -> "com.amazonaws.sns#AuthorizationErrorException"
    | `InternalErrorException _ -> "com.amazonaws.sns#InternalErrorException"
    | `InvalidParameterException _ -> "com.amazonaws.sns#InvalidParameterException"
    | `ThrottledException _ -> "com.amazonaws.sns#ThrottledException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "AuthorizationError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:authorization_error_exception_of_xml
        with
        | Ok s -> `AuthorizationErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InternalError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:internal_error_exception_of_xml
        with
        | Ok s -> `InternalErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameter" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_exception_of_xml
        with
        | Ok s -> `InvalidParameterException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "Throttled" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:throttled_exception_of_xml
        with
        | Ok s -> `ThrottledException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : check_if_phone_number_is_opted_out_input) -> [])
      ~input_serializer:(fun (request : check_if_phone_number_is_opted_out_input) ->
        check_if_phone_number_is_opted_out_input_to_query [] request)
      ~action:"CheckIfPhoneNumberIsOptedOut"
      ~xmlNamespace:"http://sns.amazonaws.com/doc/2010-03-31/" ~service
      ~output_deserializer:check_if_phone_number_is_opted_out_response_of_xml ~error_deserializer

  let request context (request : check_if_phone_number_is_opted_out_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : check_if_phone_number_is_opted_out_input) =
    Smaws_Lib.Direct.call context operation request
end

module ConfirmSubscription = struct
  let error_to_string = function
    | `AuthorizationErrorException _ -> "com.amazonaws.sns#AuthorizationErrorException"
    | `FilterPolicyLimitExceededException _ ->
        "com.amazonaws.sns#FilterPolicyLimitExceededException"
    | `InternalErrorException _ -> "com.amazonaws.sns#InternalErrorException"
    | `InvalidParameterException _ -> "com.amazonaws.sns#InvalidParameterException"
    | `NotFoundException _ -> "com.amazonaws.sns#NotFoundException"
    | `ReplayLimitExceededException _ -> "com.amazonaws.sns#ReplayLimitExceededException"
    | `SubscriptionLimitExceededException _ ->
        "com.amazonaws.sns#SubscriptionLimitExceededException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "AuthorizationError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:authorization_error_exception_of_xml
        with
        | Ok s -> `AuthorizationErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "FilterPolicyLimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:filter_policy_limit_exceeded_exception_of_xml
        with
        | Ok s -> `FilterPolicyLimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InternalError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:internal_error_exception_of_xml
        with
        | Ok s -> `InternalErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameter" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_exception_of_xml
        with
        | Ok s -> `InvalidParameterException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:not_found_exception_of_xml
        with
        | Ok s -> `NotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ReplayLimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:replay_limit_exceeded_exception_of_xml
        with
        | Ok s -> `ReplayLimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "SubscriptionLimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:subscription_limit_exceeded_exception_of_xml
        with
        | Ok s -> `SubscriptionLimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : confirm_subscription_input) -> [])
      ~input_serializer:(fun (request : confirm_subscription_input) ->
        confirm_subscription_input_to_query [] request)
      ~action:"ConfirmSubscription" ~xmlNamespace:"http://sns.amazonaws.com/doc/2010-03-31/"
      ~service ~output_deserializer:confirm_subscription_response_of_xml ~error_deserializer

  let request context (request : confirm_subscription_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : confirm_subscription_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreatePlatformApplication = struct
  let error_to_string = function
    | `AuthorizationErrorException _ -> "com.amazonaws.sns#AuthorizationErrorException"
    | `InternalErrorException _ -> "com.amazonaws.sns#InternalErrorException"
    | `InvalidParameterException _ -> "com.amazonaws.sns#InvalidParameterException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "AuthorizationError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:authorization_error_exception_of_xml
        with
        | Ok s -> `AuthorizationErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InternalError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:internal_error_exception_of_xml
        with
        | Ok s -> `InternalErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameter" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_exception_of_xml
        with
        | Ok s -> `InvalidParameterException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : create_platform_application_input) -> [])
      ~input_serializer:(fun (request : create_platform_application_input) ->
        create_platform_application_input_to_query [] request)
      ~action:"CreatePlatformApplication" ~xmlNamespace:"http://sns.amazonaws.com/doc/2010-03-31/"
      ~service ~output_deserializer:create_platform_application_response_of_xml ~error_deserializer

  let request context (request : create_platform_application_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_platform_application_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreatePlatformEndpoint = struct
  let error_to_string = function
    | `AuthorizationErrorException _ -> "com.amazonaws.sns#AuthorizationErrorException"
    | `InternalErrorException _ -> "com.amazonaws.sns#InternalErrorException"
    | `InvalidParameterException _ -> "com.amazonaws.sns#InvalidParameterException"
    | `NotFoundException _ -> "com.amazonaws.sns#NotFoundException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "AuthorizationError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:authorization_error_exception_of_xml
        with
        | Ok s -> `AuthorizationErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InternalError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:internal_error_exception_of_xml
        with
        | Ok s -> `InternalErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameter" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_exception_of_xml
        with
        | Ok s -> `InvalidParameterException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:not_found_exception_of_xml
        with
        | Ok s -> `NotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : create_platform_endpoint_input) -> [])
      ~input_serializer:(fun (request : create_platform_endpoint_input) ->
        create_platform_endpoint_input_to_query [] request)
      ~action:"CreatePlatformEndpoint" ~xmlNamespace:"http://sns.amazonaws.com/doc/2010-03-31/"
      ~service ~output_deserializer:create_endpoint_response_of_xml ~error_deserializer

  let request context (request : create_platform_endpoint_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_platform_endpoint_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateSMSSandboxPhoneNumber = struct
  let error_to_string = function
    | `AuthorizationErrorException _ -> "com.amazonaws.sns#AuthorizationErrorException"
    | `InternalErrorException _ -> "com.amazonaws.sns#InternalErrorException"
    | `InvalidParameterException _ -> "com.amazonaws.sns#InvalidParameterException"
    | `OptedOutException _ -> "com.amazonaws.sns#OptedOutException"
    | `ThrottledException _ -> "com.amazonaws.sns#ThrottledException"
    | `UserErrorException _ -> "com.amazonaws.sns#UserErrorException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "AuthorizationError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:authorization_error_exception_of_xml
        with
        | Ok s -> `AuthorizationErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InternalError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:internal_error_exception_of_xml
        with
        | Ok s -> `InternalErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameter" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_exception_of_xml
        with
        | Ok s -> `InvalidParameterException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "OptedOut" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:opted_out_exception_of_xml
        with
        | Ok s -> `OptedOutException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "Throttled" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:throttled_exception_of_xml
        with
        | Ok s -> `ThrottledException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "UserError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:user_error_exception_of_xml
        with
        | Ok s -> `UserErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : create_sms_sandbox_phone_number_input) -> [])
      ~input_serializer:(fun (request : create_sms_sandbox_phone_number_input) ->
        create_sms_sandbox_phone_number_input_to_query [] request)
      ~action:"CreateSMSSandboxPhoneNumber" ~xmlNamespace:"http://sns.amazonaws.com/doc/2010-03-31/"
      ~service ~output_deserializer:create_sms_sandbox_phone_number_result_of_xml
      ~error_deserializer

  let request context (request : create_sms_sandbox_phone_number_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_sms_sandbox_phone_number_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateTopic = struct
  let error_to_string = function
    | `AuthorizationErrorException _ -> "com.amazonaws.sns#AuthorizationErrorException"
    | `ConcurrentAccessException _ -> "com.amazonaws.sns#ConcurrentAccessException"
    | `InternalErrorException _ -> "com.amazonaws.sns#InternalErrorException"
    | `InvalidParameterException _ -> "com.amazonaws.sns#InvalidParameterException"
    | `InvalidSecurityException _ -> "com.amazonaws.sns#InvalidSecurityException"
    | `StaleTagException _ -> "com.amazonaws.sns#StaleTagException"
    | `TagLimitExceededException _ -> "com.amazonaws.sns#TagLimitExceededException"
    | `TagPolicyException _ -> "com.amazonaws.sns#TagPolicyException"
    | `TopicLimitExceededException _ -> "com.amazonaws.sns#TopicLimitExceededException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "AuthorizationError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:authorization_error_exception_of_xml
        with
        | Ok s -> `AuthorizationErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ConcurrentAccess" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:concurrent_access_exception_of_xml
        with
        | Ok s -> `ConcurrentAccessException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InternalError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:internal_error_exception_of_xml
        with
        | Ok s -> `InternalErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameter" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_exception_of_xml
        with
        | Ok s -> `InvalidParameterException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidSecurity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_security_exception_of_xml
        with
        | Ok s -> `InvalidSecurityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "StaleTag" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:stale_tag_exception_of_xml
        with
        | Ok s -> `StaleTagException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TagLimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:tag_limit_exceeded_exception_of_xml
        with
        | Ok s -> `TagLimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TagPolicy" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:tag_policy_exception_of_xml
        with
        | Ok s -> `TagPolicyException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TopicLimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:topic_limit_exceeded_exception_of_xml
        with
        | Ok s -> `TopicLimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : create_topic_input) -> [])
      ~input_serializer:(fun (request : create_topic_input) ->
        create_topic_input_to_query [] request)
      ~action:"CreateTopic" ~xmlNamespace:"http://sns.amazonaws.com/doc/2010-03-31/" ~service
      ~output_deserializer:create_topic_response_of_xml ~error_deserializer

  let request context (request : create_topic_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_topic_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteEndpoint = struct
  let error_to_string = function
    | `AuthorizationErrorException _ -> "com.amazonaws.sns#AuthorizationErrorException"
    | `InternalErrorException _ -> "com.amazonaws.sns#InternalErrorException"
    | `InvalidParameterException _ -> "com.amazonaws.sns#InvalidParameterException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "AuthorizationError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:authorization_error_exception_of_xml
        with
        | Ok s -> `AuthorizationErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InternalError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:internal_error_exception_of_xml
        with
        | Ok s -> `InternalErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameter" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_exception_of_xml
        with
        | Ok s -> `InvalidParameterException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_endpoint_input) -> [])
      ~input_serializer:(fun (request : delete_endpoint_input) ->
        delete_endpoint_input_to_query [] request)
      ~action:"DeleteEndpoint" ~xmlNamespace:"http://sns.amazonaws.com/doc/2010-03-31/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : delete_endpoint_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_endpoint_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeletePlatformApplication = struct
  let error_to_string = function
    | `AuthorizationErrorException _ -> "com.amazonaws.sns#AuthorizationErrorException"
    | `InternalErrorException _ -> "com.amazonaws.sns#InternalErrorException"
    | `InvalidParameterException _ -> "com.amazonaws.sns#InvalidParameterException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "AuthorizationError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:authorization_error_exception_of_xml
        with
        | Ok s -> `AuthorizationErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InternalError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:internal_error_exception_of_xml
        with
        | Ok s -> `InternalErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameter" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_exception_of_xml
        with
        | Ok s -> `InvalidParameterException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_platform_application_input) -> [])
      ~input_serializer:(fun (request : delete_platform_application_input) ->
        delete_platform_application_input_to_query [] request)
      ~action:"DeletePlatformApplication" ~xmlNamespace:"http://sns.amazonaws.com/doc/2010-03-31/"
      ~service ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml
      ~error_deserializer

  let request context (request : delete_platform_application_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_platform_application_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteSMSSandboxPhoneNumber = struct
  let error_to_string = function
    | `AuthorizationErrorException _ -> "com.amazonaws.sns#AuthorizationErrorException"
    | `InternalErrorException _ -> "com.amazonaws.sns#InternalErrorException"
    | `InvalidParameterException _ -> "com.amazonaws.sns#InvalidParameterException"
    | `ResourceNotFoundException _ -> "com.amazonaws.sns#ResourceNotFoundException"
    | `ThrottledException _ -> "com.amazonaws.sns#ThrottledException"
    | `UserErrorException _ -> "com.amazonaws.sns#UserErrorException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "AuthorizationError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:authorization_error_exception_of_xml
        with
        | Ok s -> `AuthorizationErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InternalError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:internal_error_exception_of_xml
        with
        | Ok s -> `InternalErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameter" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_exception_of_xml
        with
        | Ok s -> `InvalidParameterException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ResourceNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_not_found_exception_of_xml
        with
        | Ok s -> `ResourceNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "Throttled" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:throttled_exception_of_xml
        with
        | Ok s -> `ThrottledException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "UserError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:user_error_exception_of_xml
        with
        | Ok s -> `UserErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_sms_sandbox_phone_number_input) -> [])
      ~input_serializer:(fun (request : delete_sms_sandbox_phone_number_input) ->
        delete_sms_sandbox_phone_number_input_to_query [] request)
      ~action:"DeleteSMSSandboxPhoneNumber" ~xmlNamespace:"http://sns.amazonaws.com/doc/2010-03-31/"
      ~service ~output_deserializer:delete_sms_sandbox_phone_number_result_of_xml
      ~error_deserializer

  let request context (request : delete_sms_sandbox_phone_number_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_sms_sandbox_phone_number_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteTopic = struct
  let error_to_string = function
    | `AuthorizationErrorException _ -> "com.amazonaws.sns#AuthorizationErrorException"
    | `ConcurrentAccessException _ -> "com.amazonaws.sns#ConcurrentAccessException"
    | `InternalErrorException _ -> "com.amazonaws.sns#InternalErrorException"
    | `InvalidParameterException _ -> "com.amazonaws.sns#InvalidParameterException"
    | `InvalidStateException _ -> "com.amazonaws.sns#InvalidStateException"
    | `NotFoundException _ -> "com.amazonaws.sns#NotFoundException"
    | `StaleTagException _ -> "com.amazonaws.sns#StaleTagException"
    | `TagPolicyException _ -> "com.amazonaws.sns#TagPolicyException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "AuthorizationError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:authorization_error_exception_of_xml
        with
        | Ok s -> `AuthorizationErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ConcurrentAccess" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:concurrent_access_exception_of_xml
        with
        | Ok s -> `ConcurrentAccessException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InternalError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:internal_error_exception_of_xml
        with
        | Ok s -> `InternalErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameter" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_exception_of_xml
        with
        | Ok s -> `InvalidParameterException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_state_exception_of_xml
        with
        | Ok s -> `InvalidStateException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:not_found_exception_of_xml
        with
        | Ok s -> `NotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "StaleTag" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:stale_tag_exception_of_xml
        with
        | Ok s -> `StaleTagException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TagPolicy" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:tag_policy_exception_of_xml
        with
        | Ok s -> `TagPolicyException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_topic_input) -> [])
      ~input_serializer:(fun (request : delete_topic_input) ->
        delete_topic_input_to_query [] request)
      ~action:"DeleteTopic" ~xmlNamespace:"http://sns.amazonaws.com/doc/2010-03-31/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : delete_topic_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_topic_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetDataProtectionPolicy = struct
  let error_to_string = function
    | `AuthorizationErrorException _ -> "com.amazonaws.sns#AuthorizationErrorException"
    | `InternalErrorException _ -> "com.amazonaws.sns#InternalErrorException"
    | `InvalidParameterException _ -> "com.amazonaws.sns#InvalidParameterException"
    | `InvalidSecurityException _ -> "com.amazonaws.sns#InvalidSecurityException"
    | `NotFoundException _ -> "com.amazonaws.sns#NotFoundException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "AuthorizationError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:authorization_error_exception_of_xml
        with
        | Ok s -> `AuthorizationErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InternalError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:internal_error_exception_of_xml
        with
        | Ok s -> `InternalErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameter" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_exception_of_xml
        with
        | Ok s -> `InvalidParameterException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidSecurity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_security_exception_of_xml
        with
        | Ok s -> `InvalidSecurityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:not_found_exception_of_xml
        with
        | Ok s -> `NotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : get_data_protection_policy_input) -> [])
      ~input_serializer:(fun (request : get_data_protection_policy_input) ->
        get_data_protection_policy_input_to_query [] request)
      ~action:"GetDataProtectionPolicy" ~xmlNamespace:"http://sns.amazonaws.com/doc/2010-03-31/"
      ~service ~output_deserializer:get_data_protection_policy_response_of_xml ~error_deserializer

  let request context (request : get_data_protection_policy_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_data_protection_policy_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetEndpointAttributes = struct
  let error_to_string = function
    | `AuthorizationErrorException _ -> "com.amazonaws.sns#AuthorizationErrorException"
    | `InternalErrorException _ -> "com.amazonaws.sns#InternalErrorException"
    | `InvalidParameterException _ -> "com.amazonaws.sns#InvalidParameterException"
    | `NotFoundException _ -> "com.amazonaws.sns#NotFoundException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "AuthorizationError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:authorization_error_exception_of_xml
        with
        | Ok s -> `AuthorizationErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InternalError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:internal_error_exception_of_xml
        with
        | Ok s -> `InternalErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameter" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_exception_of_xml
        with
        | Ok s -> `InvalidParameterException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:not_found_exception_of_xml
        with
        | Ok s -> `NotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : get_endpoint_attributes_input) -> [])
      ~input_serializer:(fun (request : get_endpoint_attributes_input) ->
        get_endpoint_attributes_input_to_query [] request)
      ~action:"GetEndpointAttributes" ~xmlNamespace:"http://sns.amazonaws.com/doc/2010-03-31/"
      ~service ~output_deserializer:get_endpoint_attributes_response_of_xml ~error_deserializer

  let request context (request : get_endpoint_attributes_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_endpoint_attributes_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetPlatformApplicationAttributes = struct
  let error_to_string = function
    | `AuthorizationErrorException _ -> "com.amazonaws.sns#AuthorizationErrorException"
    | `InternalErrorException _ -> "com.amazonaws.sns#InternalErrorException"
    | `InvalidParameterException _ -> "com.amazonaws.sns#InvalidParameterException"
    | `NotFoundException _ -> "com.amazonaws.sns#NotFoundException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "AuthorizationError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:authorization_error_exception_of_xml
        with
        | Ok s -> `AuthorizationErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InternalError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:internal_error_exception_of_xml
        with
        | Ok s -> `InternalErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameter" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_exception_of_xml
        with
        | Ok s -> `InvalidParameterException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:not_found_exception_of_xml
        with
        | Ok s -> `NotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : get_platform_application_attributes_input) -> [])
      ~input_serializer:(fun (request : get_platform_application_attributes_input) ->
        get_platform_application_attributes_input_to_query [] request)
      ~action:"GetPlatformApplicationAttributes"
      ~xmlNamespace:"http://sns.amazonaws.com/doc/2010-03-31/" ~service
      ~output_deserializer:get_platform_application_attributes_response_of_xml ~error_deserializer

  let request context (request : get_platform_application_attributes_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_platform_application_attributes_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetSMSAttributes = struct
  let error_to_string = function
    | `AuthorizationErrorException _ -> "com.amazonaws.sns#AuthorizationErrorException"
    | `InternalErrorException _ -> "com.amazonaws.sns#InternalErrorException"
    | `InvalidParameterException _ -> "com.amazonaws.sns#InvalidParameterException"
    | `ThrottledException _ -> "com.amazonaws.sns#ThrottledException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "AuthorizationError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:authorization_error_exception_of_xml
        with
        | Ok s -> `AuthorizationErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InternalError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:internal_error_exception_of_xml
        with
        | Ok s -> `InternalErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameter" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_exception_of_xml
        with
        | Ok s -> `InvalidParameterException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "Throttled" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:throttled_exception_of_xml
        with
        | Ok s -> `ThrottledException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : get_sms_attributes_input) -> [])
      ~input_serializer:(fun (request : get_sms_attributes_input) ->
        get_sms_attributes_input_to_query [] request)
      ~action:"GetSMSAttributes" ~xmlNamespace:"http://sns.amazonaws.com/doc/2010-03-31/" ~service
      ~output_deserializer:get_sms_attributes_response_of_xml ~error_deserializer

  let request context (request : get_sms_attributes_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_sms_attributes_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetSMSSandboxAccountStatus = struct
  let error_to_string = function
    | `AuthorizationErrorException _ -> "com.amazonaws.sns#AuthorizationErrorException"
    | `InternalErrorException _ -> "com.amazonaws.sns#InternalErrorException"
    | `ThrottledException _ -> "com.amazonaws.sns#ThrottledException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "AuthorizationError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:authorization_error_exception_of_xml
        with
        | Ok s -> `AuthorizationErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InternalError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:internal_error_exception_of_xml
        with
        | Ok s -> `InternalErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "Throttled" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:throttled_exception_of_xml
        with
        | Ok s -> `ThrottledException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : get_sms_sandbox_account_status_input) -> [])
      ~input_serializer:(fun (request : get_sms_sandbox_account_status_input) ->
        get_sms_sandbox_account_status_input_to_query [] request)
      ~action:"GetSMSSandboxAccountStatus" ~xmlNamespace:"http://sns.amazonaws.com/doc/2010-03-31/"
      ~service ~output_deserializer:get_sms_sandbox_account_status_result_of_xml ~error_deserializer

  let request context (request : get_sms_sandbox_account_status_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_sms_sandbox_account_status_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetSubscriptionAttributes = struct
  let error_to_string = function
    | `AuthorizationErrorException _ -> "com.amazonaws.sns#AuthorizationErrorException"
    | `InternalErrorException _ -> "com.amazonaws.sns#InternalErrorException"
    | `InvalidParameterException _ -> "com.amazonaws.sns#InvalidParameterException"
    | `NotFoundException _ -> "com.amazonaws.sns#NotFoundException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "AuthorizationError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:authorization_error_exception_of_xml
        with
        | Ok s -> `AuthorizationErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InternalError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:internal_error_exception_of_xml
        with
        | Ok s -> `InternalErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameter" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_exception_of_xml
        with
        | Ok s -> `InvalidParameterException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:not_found_exception_of_xml
        with
        | Ok s -> `NotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : get_subscription_attributes_input) -> [])
      ~input_serializer:(fun (request : get_subscription_attributes_input) ->
        get_subscription_attributes_input_to_query [] request)
      ~action:"GetSubscriptionAttributes" ~xmlNamespace:"http://sns.amazonaws.com/doc/2010-03-31/"
      ~service ~output_deserializer:get_subscription_attributes_response_of_xml ~error_deserializer

  let request context (request : get_subscription_attributes_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_subscription_attributes_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetTopicAttributes = struct
  let error_to_string = function
    | `AuthorizationErrorException _ -> "com.amazonaws.sns#AuthorizationErrorException"
    | `InternalErrorException _ -> "com.amazonaws.sns#InternalErrorException"
    | `InvalidParameterException _ -> "com.amazonaws.sns#InvalidParameterException"
    | `InvalidSecurityException _ -> "com.amazonaws.sns#InvalidSecurityException"
    | `NotFoundException _ -> "com.amazonaws.sns#NotFoundException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "AuthorizationError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:authorization_error_exception_of_xml
        with
        | Ok s -> `AuthorizationErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InternalError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:internal_error_exception_of_xml
        with
        | Ok s -> `InternalErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameter" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_exception_of_xml
        with
        | Ok s -> `InvalidParameterException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidSecurity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_security_exception_of_xml
        with
        | Ok s -> `InvalidSecurityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:not_found_exception_of_xml
        with
        | Ok s -> `NotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : get_topic_attributes_input) -> [])
      ~input_serializer:(fun (request : get_topic_attributes_input) ->
        get_topic_attributes_input_to_query [] request)
      ~action:"GetTopicAttributes" ~xmlNamespace:"http://sns.amazonaws.com/doc/2010-03-31/" ~service
      ~output_deserializer:get_topic_attributes_response_of_xml ~error_deserializer

  let request context (request : get_topic_attributes_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_topic_attributes_input) =
    Smaws_Lib.Direct.call context operation request
end

module ListEndpointsByPlatformApplication = struct
  let error_to_string = function
    | `AuthorizationErrorException _ -> "com.amazonaws.sns#AuthorizationErrorException"
    | `InternalErrorException _ -> "com.amazonaws.sns#InternalErrorException"
    | `InvalidParameterException _ -> "com.amazonaws.sns#InvalidParameterException"
    | `NotFoundException _ -> "com.amazonaws.sns#NotFoundException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "AuthorizationError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:authorization_error_exception_of_xml
        with
        | Ok s -> `AuthorizationErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InternalError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:internal_error_exception_of_xml
        with
        | Ok s -> `InternalErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameter" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_exception_of_xml
        with
        | Ok s -> `InvalidParameterException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:not_found_exception_of_xml
        with
        | Ok s -> `NotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_endpoints_by_platform_application_input) -> [])
      ~input_serializer:(fun (request : list_endpoints_by_platform_application_input) ->
        list_endpoints_by_platform_application_input_to_query [] request)
      ~action:"ListEndpointsByPlatformApplication"
      ~xmlNamespace:"http://sns.amazonaws.com/doc/2010-03-31/" ~service
      ~output_deserializer:list_endpoints_by_platform_application_response_of_xml
      ~error_deserializer

  let request context (request : list_endpoints_by_platform_application_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_endpoints_by_platform_application_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_endpoints_by_platform_application_input)
          (output : list_endpoints_by_platform_application_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_endpoints_by_platform_application_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_endpoints_by_platform_application_response) =
    match output.endpoints with Some items -> items | None -> []
end

module ListOriginationNumbers = struct
  let error_to_string = function
    | `AuthorizationErrorException _ -> "com.amazonaws.sns#AuthorizationErrorException"
    | `InternalErrorException _ -> "com.amazonaws.sns#InternalErrorException"
    | `InvalidParameterException _ -> "com.amazonaws.sns#InvalidParameterException"
    | `ThrottledException _ -> "com.amazonaws.sns#ThrottledException"
    | `ValidationException _ -> "com.amazonaws.sns#ValidationException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "AuthorizationError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:authorization_error_exception_of_xml
        with
        | Ok s -> `AuthorizationErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InternalError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:internal_error_exception_of_xml
        with
        | Ok s -> `InternalErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameter" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_exception_of_xml
        with
        | Ok s -> `InvalidParameterException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "Throttled" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:throttled_exception_of_xml
        with
        | Ok s -> `ThrottledException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ValidationException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:validation_exception_of_xml
        with
        | Ok s -> `ValidationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_origination_numbers_request) -> [])
      ~input_serializer:(fun (request : list_origination_numbers_request) ->
        list_origination_numbers_request_to_query [] request)
      ~action:"ListOriginationNumbers" ~xmlNamespace:"http://sns.amazonaws.com/doc/2010-03-31/"
      ~service ~output_deserializer:list_origination_numbers_result_of_xml ~error_deserializer

  let request context (request : list_origination_numbers_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_origination_numbers_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_origination_numbers_request)
          (output : list_origination_numbers_result)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_origination_numbers_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_origination_numbers_result) =
    match output.phone_numbers with Some items -> items | None -> []
end

module ListPhoneNumbersOptedOut = struct
  let error_to_string = function
    | `AuthorizationErrorException _ -> "com.amazonaws.sns#AuthorizationErrorException"
    | `InternalErrorException _ -> "com.amazonaws.sns#InternalErrorException"
    | `InvalidParameterException _ -> "com.amazonaws.sns#InvalidParameterException"
    | `ThrottledException _ -> "com.amazonaws.sns#ThrottledException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "AuthorizationError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:authorization_error_exception_of_xml
        with
        | Ok s -> `AuthorizationErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InternalError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:internal_error_exception_of_xml
        with
        | Ok s -> `InternalErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameter" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_exception_of_xml
        with
        | Ok s -> `InvalidParameterException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "Throttled" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:throttled_exception_of_xml
        with
        | Ok s -> `ThrottledException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_phone_numbers_opted_out_input) -> [])
      ~input_serializer:(fun (request : list_phone_numbers_opted_out_input) ->
        list_phone_numbers_opted_out_input_to_query [] request)
      ~action:"ListPhoneNumbersOptedOut" ~xmlNamespace:"http://sns.amazonaws.com/doc/2010-03-31/"
      ~service ~output_deserializer:list_phone_numbers_opted_out_response_of_xml ~error_deserializer

  let request context (request : list_phone_numbers_opted_out_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_phone_numbers_opted_out_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_phone_numbers_opted_out_input)
          (output : list_phone_numbers_opted_out_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { next_token = Some token });
    }

  let pages context (input : list_phone_numbers_opted_out_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_phone_numbers_opted_out_response) =
    match output.phone_numbers with Some items -> items | None -> []
end

module ListPlatformApplications = struct
  let error_to_string = function
    | `AuthorizationErrorException _ -> "com.amazonaws.sns#AuthorizationErrorException"
    | `InternalErrorException _ -> "com.amazonaws.sns#InternalErrorException"
    | `InvalidParameterException _ -> "com.amazonaws.sns#InvalidParameterException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "AuthorizationError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:authorization_error_exception_of_xml
        with
        | Ok s -> `AuthorizationErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InternalError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:internal_error_exception_of_xml
        with
        | Ok s -> `InternalErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameter" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_exception_of_xml
        with
        | Ok s -> `InvalidParameterException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_platform_applications_input) -> [])
      ~input_serializer:(fun (request : list_platform_applications_input) ->
        list_platform_applications_input_to_query [] request)
      ~action:"ListPlatformApplications" ~xmlNamespace:"http://sns.amazonaws.com/doc/2010-03-31/"
      ~service ~output_deserializer:list_platform_applications_response_of_xml ~error_deserializer

  let request context (request : list_platform_applications_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_platform_applications_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_platform_applications_input)
          (output : list_platform_applications_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { next_token = Some token });
    }

  let pages context (input : list_platform_applications_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_platform_applications_response) =
    match output.platform_applications with Some items -> items | None -> []
end

module ListSMSSandboxPhoneNumbers = struct
  let error_to_string = function
    | `AuthorizationErrorException _ -> "com.amazonaws.sns#AuthorizationErrorException"
    | `InternalErrorException _ -> "com.amazonaws.sns#InternalErrorException"
    | `InvalidParameterException _ -> "com.amazonaws.sns#InvalidParameterException"
    | `ResourceNotFoundException _ -> "com.amazonaws.sns#ResourceNotFoundException"
    | `ThrottledException _ -> "com.amazonaws.sns#ThrottledException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "AuthorizationError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:authorization_error_exception_of_xml
        with
        | Ok s -> `AuthorizationErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InternalError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:internal_error_exception_of_xml
        with
        | Ok s -> `InternalErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameter" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_exception_of_xml
        with
        | Ok s -> `InvalidParameterException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ResourceNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_not_found_exception_of_xml
        with
        | Ok s -> `ResourceNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "Throttled" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:throttled_exception_of_xml
        with
        | Ok s -> `ThrottledException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_sms_sandbox_phone_numbers_input) -> [])
      ~input_serializer:(fun (request : list_sms_sandbox_phone_numbers_input) ->
        list_sms_sandbox_phone_numbers_input_to_query [] request)
      ~action:"ListSMSSandboxPhoneNumbers" ~xmlNamespace:"http://sns.amazonaws.com/doc/2010-03-31/"
      ~service ~output_deserializer:list_sms_sandbox_phone_numbers_result_of_xml ~error_deserializer

  let request context (request : list_sms_sandbox_phone_numbers_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_sms_sandbox_phone_numbers_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_sms_sandbox_phone_numbers_input)
          (output : list_sms_sandbox_phone_numbers_result)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_sms_sandbox_phone_numbers_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_sms_sandbox_phone_numbers_result) =
    match Some output.phone_numbers with Some items -> items | None -> []
end

module ListSubscriptions = struct
  let error_to_string = function
    | `AuthorizationErrorException _ -> "com.amazonaws.sns#AuthorizationErrorException"
    | `InternalErrorException _ -> "com.amazonaws.sns#InternalErrorException"
    | `InvalidParameterException _ -> "com.amazonaws.sns#InvalidParameterException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "AuthorizationError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:authorization_error_exception_of_xml
        with
        | Ok s -> `AuthorizationErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InternalError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:internal_error_exception_of_xml
        with
        | Ok s -> `InternalErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameter" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_exception_of_xml
        with
        | Ok s -> `InvalidParameterException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_subscriptions_input) -> [])
      ~input_serializer:(fun (request : list_subscriptions_input) ->
        list_subscriptions_input_to_query [] request)
      ~action:"ListSubscriptions" ~xmlNamespace:"http://sns.amazonaws.com/doc/2010-03-31/" ~service
      ~output_deserializer:list_subscriptions_response_of_xml ~error_deserializer

  let request context (request : list_subscriptions_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_subscriptions_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_subscriptions_input) (output : list_subscriptions_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { next_token = Some token });
    }

  let pages context (input : list_subscriptions_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_subscriptions_response) =
    match output.subscriptions with Some items -> items | None -> []
end

module ListSubscriptionsByTopic = struct
  let error_to_string = function
    | `AuthorizationErrorException _ -> "com.amazonaws.sns#AuthorizationErrorException"
    | `InternalErrorException _ -> "com.amazonaws.sns#InternalErrorException"
    | `InvalidParameterException _ -> "com.amazonaws.sns#InvalidParameterException"
    | `NotFoundException _ -> "com.amazonaws.sns#NotFoundException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "AuthorizationError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:authorization_error_exception_of_xml
        with
        | Ok s -> `AuthorizationErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InternalError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:internal_error_exception_of_xml
        with
        | Ok s -> `InternalErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameter" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_exception_of_xml
        with
        | Ok s -> `InvalidParameterException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:not_found_exception_of_xml
        with
        | Ok s -> `NotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_subscriptions_by_topic_input) -> [])
      ~input_serializer:(fun (request : list_subscriptions_by_topic_input) ->
        list_subscriptions_by_topic_input_to_query [] request)
      ~action:"ListSubscriptionsByTopic" ~xmlNamespace:"http://sns.amazonaws.com/doc/2010-03-31/"
      ~service ~output_deserializer:list_subscriptions_by_topic_response_of_xml ~error_deserializer

  let request context (request : list_subscriptions_by_topic_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_subscriptions_by_topic_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_subscriptions_by_topic_input)
          (output : list_subscriptions_by_topic_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_subscriptions_by_topic_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_subscriptions_by_topic_response) =
    match output.subscriptions with Some items -> items | None -> []
end

module ListTagsForResource = struct
  let error_to_string = function
    | `AuthorizationErrorException _ -> "com.amazonaws.sns#AuthorizationErrorException"
    | `ConcurrentAccessException _ -> "com.amazonaws.sns#ConcurrentAccessException"
    | `InvalidParameterException _ -> "com.amazonaws.sns#InvalidParameterException"
    | `ResourceNotFoundException _ -> "com.amazonaws.sns#ResourceNotFoundException"
    | `TagPolicyException _ -> "com.amazonaws.sns#TagPolicyException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "AuthorizationError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:authorization_error_exception_of_xml
        with
        | Ok s -> `AuthorizationErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ConcurrentAccess" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:concurrent_access_exception_of_xml
        with
        | Ok s -> `ConcurrentAccessException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameter" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_exception_of_xml
        with
        | Ok s -> `InvalidParameterException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ResourceNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_not_found_exception_of_xml
        with
        | Ok s -> `ResourceNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TagPolicy" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:tag_policy_exception_of_xml
        with
        | Ok s -> `TagPolicyException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_tags_for_resource_request) -> [])
      ~input_serializer:(fun (request : list_tags_for_resource_request) ->
        list_tags_for_resource_request_to_query [] request)
      ~action:"ListTagsForResource" ~xmlNamespace:"http://sns.amazonaws.com/doc/2010-03-31/"
      ~service ~output_deserializer:list_tags_for_resource_response_of_xml ~error_deserializer

  let request context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListTopics = struct
  let error_to_string = function
    | `AuthorizationErrorException _ -> "com.amazonaws.sns#AuthorizationErrorException"
    | `InternalErrorException _ -> "com.amazonaws.sns#InternalErrorException"
    | `InvalidParameterException _ -> "com.amazonaws.sns#InvalidParameterException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "AuthorizationError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:authorization_error_exception_of_xml
        with
        | Ok s -> `AuthorizationErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InternalError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:internal_error_exception_of_xml
        with
        | Ok s -> `InternalErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameter" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_exception_of_xml
        with
        | Ok s -> `InvalidParameterException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_topics_input) -> [])
      ~input_serializer:(fun (request : list_topics_input) -> list_topics_input_to_query [] request)
      ~action:"ListTopics" ~xmlNamespace:"http://sns.amazonaws.com/doc/2010-03-31/" ~service
      ~output_deserializer:list_topics_response_of_xml ~error_deserializer

  let request context (request : list_topics_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_topics_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_topics_input) (output : list_topics_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { next_token = Some token });
    }

  let pages context (input : list_topics_input) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_topics_response) =
    match output.topics with Some items -> items | None -> []
end

module OptInPhoneNumber = struct
  let error_to_string = function
    | `AuthorizationErrorException _ -> "com.amazonaws.sns#AuthorizationErrorException"
    | `InternalErrorException _ -> "com.amazonaws.sns#InternalErrorException"
    | `InvalidParameterException _ -> "com.amazonaws.sns#InvalidParameterException"
    | `ThrottledException _ -> "com.amazonaws.sns#ThrottledException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "AuthorizationError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:authorization_error_exception_of_xml
        with
        | Ok s -> `AuthorizationErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InternalError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:internal_error_exception_of_xml
        with
        | Ok s -> `InternalErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameter" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_exception_of_xml
        with
        | Ok s -> `InvalidParameterException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "Throttled" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:throttled_exception_of_xml
        with
        | Ok s -> `ThrottledException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : opt_in_phone_number_input) -> [])
      ~input_serializer:(fun (request : opt_in_phone_number_input) ->
        opt_in_phone_number_input_to_query [] request)
      ~action:"OptInPhoneNumber" ~xmlNamespace:"http://sns.amazonaws.com/doc/2010-03-31/" ~service
      ~output_deserializer:opt_in_phone_number_response_of_xml ~error_deserializer

  let request context (request : opt_in_phone_number_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : opt_in_phone_number_input) =
    Smaws_Lib.Direct.call context operation request
end

module Publish = struct
  let error_to_string = function
    | `AuthorizationErrorException _ -> "com.amazonaws.sns#AuthorizationErrorException"
    | `EndpointDisabledException _ -> "com.amazonaws.sns#EndpointDisabledException"
    | `InternalErrorException _ -> "com.amazonaws.sns#InternalErrorException"
    | `InvalidParameterException _ -> "com.amazonaws.sns#InvalidParameterException"
    | `InvalidParameterValueException _ -> "com.amazonaws.sns#InvalidParameterValueException"
    | `InvalidSecurityException _ -> "com.amazonaws.sns#InvalidSecurityException"
    | `KMSAccessDeniedException _ -> "com.amazonaws.sns#KMSAccessDeniedException"
    | `KMSDisabledException _ -> "com.amazonaws.sns#KMSDisabledException"
    | `KMSInvalidStateException _ -> "com.amazonaws.sns#KMSInvalidStateException"
    | `KMSNotFoundException _ -> "com.amazonaws.sns#KMSNotFoundException"
    | `KMSOptInRequired _ -> "com.amazonaws.sns#KMSOptInRequired"
    | `KMSThrottlingException _ -> "com.amazonaws.sns#KMSThrottlingException"
    | `NotFoundException _ -> "com.amazonaws.sns#NotFoundException"
    | `PlatformApplicationDisabledException _ ->
        "com.amazonaws.sns#PlatformApplicationDisabledException"
    | `ValidationException _ -> "com.amazonaws.sns#ValidationException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "AuthorizationError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:authorization_error_exception_of_xml
        with
        | Ok s -> `AuthorizationErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "EndpointDisabled" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:endpoint_disabled_exception_of_xml
        with
        | Ok s -> `EndpointDisabledException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InternalError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:internal_error_exception_of_xml
        with
        | Ok s -> `InternalErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameter" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_exception_of_xml
        with
        | Ok s -> `InvalidParameterException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ParameterValueInvalid" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidSecurity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_security_exception_of_xml
        with
        | Ok s -> `InvalidSecurityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "KMSAccessDenied" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:kms_access_denied_exception_of_xml
        with
        | Ok s -> `KMSAccessDeniedException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "KMSDisabled" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:kms_disabled_exception_of_xml
        with
        | Ok s -> `KMSDisabledException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "KMSInvalidState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:kms_invalid_state_exception_of_xml
        with
        | Ok s -> `KMSInvalidStateException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "KMSNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:kms_not_found_exception_of_xml
        with
        | Ok s -> `KMSNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "KMSOptInRequired" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:kms_opt_in_required_of_xml
        with
        | Ok s -> `KMSOptInRequired s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "KMSThrottling" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:kms_throttling_exception_of_xml
        with
        | Ok s -> `KMSThrottlingException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:not_found_exception_of_xml
        with
        | Ok s -> `NotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "PlatformApplicationDisabled" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:platform_application_disabled_exception_of_xml
        with
        | Ok s -> `PlatformApplicationDisabledException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ValidationException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:validation_exception_of_xml
        with
        | Ok s -> `ValidationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : publish_input) -> [])
      ~input_serializer:(fun (request : publish_input) -> publish_input_to_query [] request)
      ~action:"Publish" ~xmlNamespace:"http://sns.amazonaws.com/doc/2010-03-31/" ~service
      ~output_deserializer:publish_response_of_xml ~error_deserializer

  let request context (request : publish_input) = Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : publish_input) =
    Smaws_Lib.Direct.call context operation request
end

module PublishBatch = struct
  let error_to_string = function
    | `AuthorizationErrorException _ -> "com.amazonaws.sns#AuthorizationErrorException"
    | `BatchEntryIdsNotDistinctException _ -> "com.amazonaws.sns#BatchEntryIdsNotDistinctException"
    | `BatchRequestTooLongException _ -> "com.amazonaws.sns#BatchRequestTooLongException"
    | `EmptyBatchRequestException _ -> "com.amazonaws.sns#EmptyBatchRequestException"
    | `EndpointDisabledException _ -> "com.amazonaws.sns#EndpointDisabledException"
    | `InternalErrorException _ -> "com.amazonaws.sns#InternalErrorException"
    | `InvalidBatchEntryIdException _ -> "com.amazonaws.sns#InvalidBatchEntryIdException"
    | `InvalidParameterException _ -> "com.amazonaws.sns#InvalidParameterException"
    | `InvalidParameterValueException _ -> "com.amazonaws.sns#InvalidParameterValueException"
    | `InvalidSecurityException _ -> "com.amazonaws.sns#InvalidSecurityException"
    | `KMSAccessDeniedException _ -> "com.amazonaws.sns#KMSAccessDeniedException"
    | `KMSDisabledException _ -> "com.amazonaws.sns#KMSDisabledException"
    | `KMSInvalidStateException _ -> "com.amazonaws.sns#KMSInvalidStateException"
    | `KMSNotFoundException _ -> "com.amazonaws.sns#KMSNotFoundException"
    | `KMSOptInRequired _ -> "com.amazonaws.sns#KMSOptInRequired"
    | `KMSThrottlingException _ -> "com.amazonaws.sns#KMSThrottlingException"
    | `NotFoundException _ -> "com.amazonaws.sns#NotFoundException"
    | `PlatformApplicationDisabledException _ ->
        "com.amazonaws.sns#PlatformApplicationDisabledException"
    | `TooManyEntriesInBatchRequestException _ ->
        "com.amazonaws.sns#TooManyEntriesInBatchRequestException"
    | `ValidationException _ -> "com.amazonaws.sns#ValidationException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "AuthorizationError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:authorization_error_exception_of_xml
        with
        | Ok s -> `AuthorizationErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "BatchEntryIdsNotDistinct" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:batch_entry_ids_not_distinct_exception_of_xml
        with
        | Ok s -> `BatchEntryIdsNotDistinctException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "BatchRequestTooLong" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:batch_request_too_long_exception_of_xml
        with
        | Ok s -> `BatchRequestTooLongException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "EmptyBatchRequest" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:empty_batch_request_exception_of_xml
        with
        | Ok s -> `EmptyBatchRequestException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "EndpointDisabled" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:endpoint_disabled_exception_of_xml
        with
        | Ok s -> `EndpointDisabledException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InternalError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:internal_error_exception_of_xml
        with
        | Ok s -> `InternalErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidBatchEntryId" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_batch_entry_id_exception_of_xml
        with
        | Ok s -> `InvalidBatchEntryIdException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameter" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_exception_of_xml
        with
        | Ok s -> `InvalidParameterException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ParameterValueInvalid" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidSecurity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_security_exception_of_xml
        with
        | Ok s -> `InvalidSecurityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "KMSAccessDenied" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:kms_access_denied_exception_of_xml
        with
        | Ok s -> `KMSAccessDeniedException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "KMSDisabled" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:kms_disabled_exception_of_xml
        with
        | Ok s -> `KMSDisabledException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "KMSInvalidState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:kms_invalid_state_exception_of_xml
        with
        | Ok s -> `KMSInvalidStateException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "KMSNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:kms_not_found_exception_of_xml
        with
        | Ok s -> `KMSNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "KMSOptInRequired" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:kms_opt_in_required_of_xml
        with
        | Ok s -> `KMSOptInRequired s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "KMSThrottling" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:kms_throttling_exception_of_xml
        with
        | Ok s -> `KMSThrottlingException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:not_found_exception_of_xml
        with
        | Ok s -> `NotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "PlatformApplicationDisabled" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:platform_application_disabled_exception_of_xml
        with
        | Ok s -> `PlatformApplicationDisabledException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TooManyEntriesInBatchRequest" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:too_many_entries_in_batch_request_exception_of_xml
        with
        | Ok s -> `TooManyEntriesInBatchRequestException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ValidationException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:validation_exception_of_xml
        with
        | Ok s -> `ValidationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : publish_batch_input) -> [])
      ~input_serializer:(fun (request : publish_batch_input) ->
        publish_batch_input_to_query [] request)
      ~action:"PublishBatch" ~xmlNamespace:"http://sns.amazonaws.com/doc/2010-03-31/" ~service
      ~output_deserializer:publish_batch_response_of_xml ~error_deserializer

  let request context (request : publish_batch_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : publish_batch_input) =
    Smaws_Lib.Direct.call context operation request
end

module PutDataProtectionPolicy = struct
  let error_to_string = function
    | `AuthorizationErrorException _ -> "com.amazonaws.sns#AuthorizationErrorException"
    | `InternalErrorException _ -> "com.amazonaws.sns#InternalErrorException"
    | `InvalidParameterException _ -> "com.amazonaws.sns#InvalidParameterException"
    | `InvalidSecurityException _ -> "com.amazonaws.sns#InvalidSecurityException"
    | `NotFoundException _ -> "com.amazonaws.sns#NotFoundException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "AuthorizationError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:authorization_error_exception_of_xml
        with
        | Ok s -> `AuthorizationErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InternalError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:internal_error_exception_of_xml
        with
        | Ok s -> `InternalErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameter" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_exception_of_xml
        with
        | Ok s -> `InvalidParameterException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidSecurity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_security_exception_of_xml
        with
        | Ok s -> `InvalidSecurityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:not_found_exception_of_xml
        with
        | Ok s -> `NotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : put_data_protection_policy_input) -> [])
      ~input_serializer:(fun (request : put_data_protection_policy_input) ->
        put_data_protection_policy_input_to_query [] request)
      ~action:"PutDataProtectionPolicy" ~xmlNamespace:"http://sns.amazonaws.com/doc/2010-03-31/"
      ~service ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml
      ~error_deserializer

  let request context (request : put_data_protection_policy_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_data_protection_policy_input) =
    Smaws_Lib.Direct.call context operation request
end

module RemovePermission = struct
  let error_to_string = function
    | `AuthorizationErrorException _ -> "com.amazonaws.sns#AuthorizationErrorException"
    | `InternalErrorException _ -> "com.amazonaws.sns#InternalErrorException"
    | `InvalidParameterException _ -> "com.amazonaws.sns#InvalidParameterException"
    | `NotFoundException _ -> "com.amazonaws.sns#NotFoundException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "AuthorizationError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:authorization_error_exception_of_xml
        with
        | Ok s -> `AuthorizationErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InternalError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:internal_error_exception_of_xml
        with
        | Ok s -> `InternalErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameter" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_exception_of_xml
        with
        | Ok s -> `InvalidParameterException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:not_found_exception_of_xml
        with
        | Ok s -> `NotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : remove_permission_input) -> [])
      ~input_serializer:(fun (request : remove_permission_input) ->
        remove_permission_input_to_query [] request)
      ~action:"RemovePermission" ~xmlNamespace:"http://sns.amazonaws.com/doc/2010-03-31/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : remove_permission_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : remove_permission_input) =
    Smaws_Lib.Direct.call context operation request
end

module SetEndpointAttributes = struct
  let error_to_string = function
    | `AuthorizationErrorException _ -> "com.amazonaws.sns#AuthorizationErrorException"
    | `InternalErrorException _ -> "com.amazonaws.sns#InternalErrorException"
    | `InvalidParameterException _ -> "com.amazonaws.sns#InvalidParameterException"
    | `NotFoundException _ -> "com.amazonaws.sns#NotFoundException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "AuthorizationError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:authorization_error_exception_of_xml
        with
        | Ok s -> `AuthorizationErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InternalError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:internal_error_exception_of_xml
        with
        | Ok s -> `InternalErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameter" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_exception_of_xml
        with
        | Ok s -> `InvalidParameterException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:not_found_exception_of_xml
        with
        | Ok s -> `NotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : set_endpoint_attributes_input) -> [])
      ~input_serializer:(fun (request : set_endpoint_attributes_input) ->
        set_endpoint_attributes_input_to_query [] request)
      ~action:"SetEndpointAttributes" ~xmlNamespace:"http://sns.amazonaws.com/doc/2010-03-31/"
      ~service ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml
      ~error_deserializer

  let request context (request : set_endpoint_attributes_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : set_endpoint_attributes_input) =
    Smaws_Lib.Direct.call context operation request
end

module SetPlatformApplicationAttributes = struct
  let error_to_string = function
    | `AuthorizationErrorException _ -> "com.amazonaws.sns#AuthorizationErrorException"
    | `InternalErrorException _ -> "com.amazonaws.sns#InternalErrorException"
    | `InvalidParameterException _ -> "com.amazonaws.sns#InvalidParameterException"
    | `NotFoundException _ -> "com.amazonaws.sns#NotFoundException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "AuthorizationError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:authorization_error_exception_of_xml
        with
        | Ok s -> `AuthorizationErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InternalError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:internal_error_exception_of_xml
        with
        | Ok s -> `InternalErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameter" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_exception_of_xml
        with
        | Ok s -> `InvalidParameterException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:not_found_exception_of_xml
        with
        | Ok s -> `NotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : set_platform_application_attributes_input) -> [])
      ~input_serializer:(fun (request : set_platform_application_attributes_input) ->
        set_platform_application_attributes_input_to_query [] request)
      ~action:"SetPlatformApplicationAttributes"
      ~xmlNamespace:"http://sns.amazonaws.com/doc/2010-03-31/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : set_platform_application_attributes_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : set_platform_application_attributes_input) =
    Smaws_Lib.Direct.call context operation request
end

module SetSMSAttributes = struct
  let error_to_string = function
    | `AuthorizationErrorException _ -> "com.amazonaws.sns#AuthorizationErrorException"
    | `InternalErrorException _ -> "com.amazonaws.sns#InternalErrorException"
    | `InvalidParameterException _ -> "com.amazonaws.sns#InvalidParameterException"
    | `ThrottledException _ -> "com.amazonaws.sns#ThrottledException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "AuthorizationError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:authorization_error_exception_of_xml
        with
        | Ok s -> `AuthorizationErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InternalError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:internal_error_exception_of_xml
        with
        | Ok s -> `InternalErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameter" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_exception_of_xml
        with
        | Ok s -> `InvalidParameterException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "Throttled" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:throttled_exception_of_xml
        with
        | Ok s -> `ThrottledException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : set_sms_attributes_input) -> [])
      ~input_serializer:(fun (request : set_sms_attributes_input) ->
        set_sms_attributes_input_to_query [] request)
      ~action:"SetSMSAttributes" ~xmlNamespace:"http://sns.amazonaws.com/doc/2010-03-31/" ~service
      ~output_deserializer:set_sms_attributes_response_of_xml ~error_deserializer

  let request context (request : set_sms_attributes_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : set_sms_attributes_input) =
    Smaws_Lib.Direct.call context operation request
end

module SetSubscriptionAttributes = struct
  let error_to_string = function
    | `AuthorizationErrorException _ -> "com.amazonaws.sns#AuthorizationErrorException"
    | `FilterPolicyLimitExceededException _ ->
        "com.amazonaws.sns#FilterPolicyLimitExceededException"
    | `InternalErrorException _ -> "com.amazonaws.sns#InternalErrorException"
    | `InvalidParameterException _ -> "com.amazonaws.sns#InvalidParameterException"
    | `NotFoundException _ -> "com.amazonaws.sns#NotFoundException"
    | `ReplayLimitExceededException _ -> "com.amazonaws.sns#ReplayLimitExceededException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "AuthorizationError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:authorization_error_exception_of_xml
        with
        | Ok s -> `AuthorizationErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "FilterPolicyLimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:filter_policy_limit_exceeded_exception_of_xml
        with
        | Ok s -> `FilterPolicyLimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InternalError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:internal_error_exception_of_xml
        with
        | Ok s -> `InternalErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameter" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_exception_of_xml
        with
        | Ok s -> `InvalidParameterException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:not_found_exception_of_xml
        with
        | Ok s -> `NotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ReplayLimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:replay_limit_exceeded_exception_of_xml
        with
        | Ok s -> `ReplayLimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : set_subscription_attributes_input) -> [])
      ~input_serializer:(fun (request : set_subscription_attributes_input) ->
        set_subscription_attributes_input_to_query [] request)
      ~action:"SetSubscriptionAttributes" ~xmlNamespace:"http://sns.amazonaws.com/doc/2010-03-31/"
      ~service ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml
      ~error_deserializer

  let request context (request : set_subscription_attributes_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : set_subscription_attributes_input) =
    Smaws_Lib.Direct.call context operation request
end

module SetTopicAttributes = struct
  let error_to_string = function
    | `AuthorizationErrorException _ -> "com.amazonaws.sns#AuthorizationErrorException"
    | `InternalErrorException _ -> "com.amazonaws.sns#InternalErrorException"
    | `InvalidParameterException _ -> "com.amazonaws.sns#InvalidParameterException"
    | `InvalidSecurityException _ -> "com.amazonaws.sns#InvalidSecurityException"
    | `NotFoundException _ -> "com.amazonaws.sns#NotFoundException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "AuthorizationError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:authorization_error_exception_of_xml
        with
        | Ok s -> `AuthorizationErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InternalError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:internal_error_exception_of_xml
        with
        | Ok s -> `InternalErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameter" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_exception_of_xml
        with
        | Ok s -> `InvalidParameterException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidSecurity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_security_exception_of_xml
        with
        | Ok s -> `InvalidSecurityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:not_found_exception_of_xml
        with
        | Ok s -> `NotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : set_topic_attributes_input) -> [])
      ~input_serializer:(fun (request : set_topic_attributes_input) ->
        set_topic_attributes_input_to_query [] request)
      ~action:"SetTopicAttributes" ~xmlNamespace:"http://sns.amazonaws.com/doc/2010-03-31/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : set_topic_attributes_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : set_topic_attributes_input) =
    Smaws_Lib.Direct.call context operation request
end

module Subscribe = struct
  let error_to_string = function
    | `AuthorizationErrorException _ -> "com.amazonaws.sns#AuthorizationErrorException"
    | `FilterPolicyLimitExceededException _ ->
        "com.amazonaws.sns#FilterPolicyLimitExceededException"
    | `InternalErrorException _ -> "com.amazonaws.sns#InternalErrorException"
    | `InvalidParameterException _ -> "com.amazonaws.sns#InvalidParameterException"
    | `InvalidSecurityException _ -> "com.amazonaws.sns#InvalidSecurityException"
    | `NotFoundException _ -> "com.amazonaws.sns#NotFoundException"
    | `ReplayLimitExceededException _ -> "com.amazonaws.sns#ReplayLimitExceededException"
    | `SubscriptionLimitExceededException _ ->
        "com.amazonaws.sns#SubscriptionLimitExceededException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "AuthorizationError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:authorization_error_exception_of_xml
        with
        | Ok s -> `AuthorizationErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "FilterPolicyLimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:filter_policy_limit_exceeded_exception_of_xml
        with
        | Ok s -> `FilterPolicyLimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InternalError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:internal_error_exception_of_xml
        with
        | Ok s -> `InternalErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameter" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_exception_of_xml
        with
        | Ok s -> `InvalidParameterException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidSecurity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_security_exception_of_xml
        with
        | Ok s -> `InvalidSecurityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:not_found_exception_of_xml
        with
        | Ok s -> `NotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ReplayLimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:replay_limit_exceeded_exception_of_xml
        with
        | Ok s -> `ReplayLimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "SubscriptionLimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:subscription_limit_exceeded_exception_of_xml
        with
        | Ok s -> `SubscriptionLimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : subscribe_input) -> [])
      ~input_serializer:(fun (request : subscribe_input) -> subscribe_input_to_query [] request)
      ~action:"Subscribe" ~xmlNamespace:"http://sns.amazonaws.com/doc/2010-03-31/" ~service
      ~output_deserializer:subscribe_response_of_xml ~error_deserializer

  let request context (request : subscribe_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : subscribe_input) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  let error_to_string = function
    | `AuthorizationErrorException _ -> "com.amazonaws.sns#AuthorizationErrorException"
    | `ConcurrentAccessException _ -> "com.amazonaws.sns#ConcurrentAccessException"
    | `InvalidParameterException _ -> "com.amazonaws.sns#InvalidParameterException"
    | `ResourceNotFoundException _ -> "com.amazonaws.sns#ResourceNotFoundException"
    | `StaleTagException _ -> "com.amazonaws.sns#StaleTagException"
    | `TagLimitExceededException _ -> "com.amazonaws.sns#TagLimitExceededException"
    | `TagPolicyException _ -> "com.amazonaws.sns#TagPolicyException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "AuthorizationError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:authorization_error_exception_of_xml
        with
        | Ok s -> `AuthorizationErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ConcurrentAccess" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:concurrent_access_exception_of_xml
        with
        | Ok s -> `ConcurrentAccessException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameter" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_exception_of_xml
        with
        | Ok s -> `InvalidParameterException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ResourceNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_not_found_exception_of_xml
        with
        | Ok s -> `ResourceNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "StaleTag" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:stale_tag_exception_of_xml
        with
        | Ok s -> `StaleTagException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TagLimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:tag_limit_exceeded_exception_of_xml
        with
        | Ok s -> `TagLimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TagPolicy" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:tag_policy_exception_of_xml
        with
        | Ok s -> `TagPolicyException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : tag_resource_request) -> [])
      ~input_serializer:(fun (request : tag_resource_request) ->
        tag_resource_request_to_query [] request)
      ~action:"TagResource" ~xmlNamespace:"http://sns.amazonaws.com/doc/2010-03-31/" ~service
      ~output_deserializer:tag_resource_response_of_xml ~error_deserializer

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module Unsubscribe = struct
  let error_to_string = function
    | `AuthorizationErrorException _ -> "com.amazonaws.sns#AuthorizationErrorException"
    | `InternalErrorException _ -> "com.amazonaws.sns#InternalErrorException"
    | `InvalidParameterException _ -> "com.amazonaws.sns#InvalidParameterException"
    | `InvalidSecurityException _ -> "com.amazonaws.sns#InvalidSecurityException"
    | `NotFoundException _ -> "com.amazonaws.sns#NotFoundException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "AuthorizationError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:authorization_error_exception_of_xml
        with
        | Ok s -> `AuthorizationErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InternalError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:internal_error_exception_of_xml
        with
        | Ok s -> `InternalErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameter" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_exception_of_xml
        with
        | Ok s -> `InvalidParameterException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidSecurity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_security_exception_of_xml
        with
        | Ok s -> `InvalidSecurityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:not_found_exception_of_xml
        with
        | Ok s -> `NotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : unsubscribe_input) -> [])
      ~input_serializer:(fun (request : unsubscribe_input) -> unsubscribe_input_to_query [] request)
      ~action:"Unsubscribe" ~xmlNamespace:"http://sns.amazonaws.com/doc/2010-03-31/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : unsubscribe_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : unsubscribe_input) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  let error_to_string = function
    | `AuthorizationErrorException _ -> "com.amazonaws.sns#AuthorizationErrorException"
    | `ConcurrentAccessException _ -> "com.amazonaws.sns#ConcurrentAccessException"
    | `InvalidParameterException _ -> "com.amazonaws.sns#InvalidParameterException"
    | `ResourceNotFoundException _ -> "com.amazonaws.sns#ResourceNotFoundException"
    | `StaleTagException _ -> "com.amazonaws.sns#StaleTagException"
    | `TagLimitExceededException _ -> "com.amazonaws.sns#TagLimitExceededException"
    | `TagPolicyException _ -> "com.amazonaws.sns#TagPolicyException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "AuthorizationError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:authorization_error_exception_of_xml
        with
        | Ok s -> `AuthorizationErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ConcurrentAccess" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:concurrent_access_exception_of_xml
        with
        | Ok s -> `ConcurrentAccessException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameter" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_exception_of_xml
        with
        | Ok s -> `InvalidParameterException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ResourceNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_not_found_exception_of_xml
        with
        | Ok s -> `ResourceNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "StaleTag" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:stale_tag_exception_of_xml
        with
        | Ok s -> `StaleTagException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TagLimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:tag_limit_exceeded_exception_of_xml
        with
        | Ok s -> `TagLimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TagPolicy" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:tag_policy_exception_of_xml
        with
        | Ok s -> `TagPolicyException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : untag_resource_request) -> [])
      ~input_serializer:(fun (request : untag_resource_request) ->
        untag_resource_request_to_query [] request)
      ~action:"UntagResource" ~xmlNamespace:"http://sns.amazonaws.com/doc/2010-03-31/" ~service
      ~output_deserializer:untag_resource_response_of_xml ~error_deserializer

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module VerifySMSSandboxPhoneNumber = struct
  let error_to_string = function
    | `AuthorizationErrorException _ -> "com.amazonaws.sns#AuthorizationErrorException"
    | `InternalErrorException _ -> "com.amazonaws.sns#InternalErrorException"
    | `InvalidParameterException _ -> "com.amazonaws.sns#InvalidParameterException"
    | `ResourceNotFoundException _ -> "com.amazonaws.sns#ResourceNotFoundException"
    | `ThrottledException _ -> "com.amazonaws.sns#ThrottledException"
    | `VerificationException _ -> "com.amazonaws.sns#VerificationException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "AuthorizationError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:authorization_error_exception_of_xml
        with
        | Ok s -> `AuthorizationErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InternalError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:internal_error_exception_of_xml
        with
        | Ok s -> `InternalErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameter" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_exception_of_xml
        with
        | Ok s -> `InvalidParameterException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ResourceNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_not_found_exception_of_xml
        with
        | Ok s -> `ResourceNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "Throttled" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:throttled_exception_of_xml
        with
        | Ok s -> `ThrottledException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "VerificationException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:verification_exception_of_xml
        with
        | Ok s -> `VerificationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : verify_sms_sandbox_phone_number_input) -> [])
      ~input_serializer:(fun (request : verify_sms_sandbox_phone_number_input) ->
        verify_sms_sandbox_phone_number_input_to_query [] request)
      ~action:"VerifySMSSandboxPhoneNumber" ~xmlNamespace:"http://sns.amazonaws.com/doc/2010-03-31/"
      ~service ~output_deserializer:verify_sms_sandbox_phone_number_result_of_xml
      ~error_deserializer

  let request context (request : verify_sms_sandbox_phone_number_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : verify_sms_sandbox_phone_number_input) =
    Smaws_Lib.Direct.call context operation request
end
