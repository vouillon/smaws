open Types
open Service_metadata
open Query_deserializers
open Query_serializers

module Errors = struct
  type t =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `AlreadyExistsException of already_exists_exception
    | `LimitExceededException of limit_exceeded_exception
    | `RuleSetDoesNotExistException of rule_set_does_not_exist_exception
    | `ConfigurationSetAlreadyExistsException of configuration_set_already_exists_exception
    | `InvalidConfigurationSetException of invalid_configuration_set_exception
    | `ConfigurationSetDoesNotExistException of configuration_set_does_not_exist_exception
    | `EventDestinationAlreadyExistsException of event_destination_already_exists_exception
    | `InvalidCloudWatchDestinationException of invalid_cloud_watch_destination_exception
    | `InvalidFirehoseDestinationException of invalid_firehose_destination_exception
    | `InvalidSNSDestinationException of invalid_sns_destination_exception
    | `InvalidTrackingOptionsException of invalid_tracking_options_exception
    | `TrackingOptionsAlreadyExistsException of tracking_options_already_exists_exception
    | `CustomVerificationEmailInvalidContentException of
      custom_verification_email_invalid_content_exception
    | `CustomVerificationEmailTemplateAlreadyExistsException of
      custom_verification_email_template_already_exists_exception
    | `FromEmailAddressNotVerifiedException of from_email_address_not_verified_exception
    | `InvalidLambdaFunctionException of invalid_lambda_function_exception
    | `InvalidS3ConfigurationException of invalid_s3_configuration_exception
    | `InvalidSnsTopicException of invalid_sns_topic_exception
    | `RuleDoesNotExistException of rule_does_not_exist_exception
    | `InvalidTemplateException of invalid_template_exception
    | `EventDestinationDoesNotExistException of event_destination_does_not_exist_exception
    | `TrackingOptionsDoesNotExistException of tracking_options_does_not_exist_exception
    | `CannotDeleteException of cannot_delete_exception
    | `CustomVerificationEmailTemplateDoesNotExistException of
      custom_verification_email_template_does_not_exist_exception
    | `TemplateDoesNotExistException of template_does_not_exist_exception
    | `InvalidDeliveryOptionsException of invalid_delivery_options_exception
    | `InvalidPolicyException of invalid_policy_exception
    | `MessageRejected of message_rejected
    | `AccountSendingPausedException of account_sending_paused_exception
    | `ConfigurationSetSendingPausedException of configuration_set_sending_paused_exception
    | `MailFromDomainNotVerifiedException of mail_from_domain_not_verified_exception
    | `ProductionAccessNotGrantedException of production_access_not_granted_exception
    | `InvalidRenderingParameterException of invalid_rendering_parameter_exception
    | `MissingRenderingAttributeException of missing_rendering_attribute_exception ]

  let error_to_string = function
    | `AlreadyExistsException _ -> "com.amazonaws.ses#AlreadyExistsException"
    | `LimitExceededException _ -> "com.amazonaws.ses#LimitExceededException"
    | `RuleSetDoesNotExistException _ -> "com.amazonaws.ses#RuleSetDoesNotExistException"
    | `ConfigurationSetAlreadyExistsException _ ->
        "com.amazonaws.ses#ConfigurationSetAlreadyExistsException"
    | `InvalidConfigurationSetException _ -> "com.amazonaws.ses#InvalidConfigurationSetException"
    | `ConfigurationSetDoesNotExistException _ ->
        "com.amazonaws.ses#ConfigurationSetDoesNotExistException"
    | `EventDestinationAlreadyExistsException _ ->
        "com.amazonaws.ses#EventDestinationAlreadyExistsException"
    | `InvalidCloudWatchDestinationException _ ->
        "com.amazonaws.ses#InvalidCloudWatchDestinationException"
    | `InvalidFirehoseDestinationException _ ->
        "com.amazonaws.ses#InvalidFirehoseDestinationException"
    | `InvalidSNSDestinationException _ -> "com.amazonaws.ses#InvalidSNSDestinationException"
    | `InvalidTrackingOptionsException _ -> "com.amazonaws.ses#InvalidTrackingOptionsException"
    | `TrackingOptionsAlreadyExistsException _ ->
        "com.amazonaws.ses#TrackingOptionsAlreadyExistsException"
    | `CustomVerificationEmailInvalidContentException _ ->
        "com.amazonaws.ses#CustomVerificationEmailInvalidContentException"
    | `CustomVerificationEmailTemplateAlreadyExistsException _ ->
        "com.amazonaws.ses#CustomVerificationEmailTemplateAlreadyExistsException"
    | `FromEmailAddressNotVerifiedException _ ->
        "com.amazonaws.ses#FromEmailAddressNotVerifiedException"
    | `InvalidLambdaFunctionException _ -> "com.amazonaws.ses#InvalidLambdaFunctionException"
    | `InvalidS3ConfigurationException _ -> "com.amazonaws.ses#InvalidS3ConfigurationException"
    | `InvalidSnsTopicException _ -> "com.amazonaws.ses#InvalidSnsTopicException"
    | `RuleDoesNotExistException _ -> "com.amazonaws.ses#RuleDoesNotExistException"
    | `InvalidTemplateException _ -> "com.amazonaws.ses#InvalidTemplateException"
    | `EventDestinationDoesNotExistException _ ->
        "com.amazonaws.ses#EventDestinationDoesNotExistException"
    | `TrackingOptionsDoesNotExistException _ ->
        "com.amazonaws.ses#TrackingOptionsDoesNotExistException"
    | `CannotDeleteException _ -> "com.amazonaws.ses#CannotDeleteException"
    | `CustomVerificationEmailTemplateDoesNotExistException _ ->
        "com.amazonaws.ses#CustomVerificationEmailTemplateDoesNotExistException"
    | `TemplateDoesNotExistException _ -> "com.amazonaws.ses#TemplateDoesNotExistException"
    | `InvalidDeliveryOptionsException _ -> "com.amazonaws.ses#InvalidDeliveryOptionsException"
    | `InvalidPolicyException _ -> "com.amazonaws.ses#InvalidPolicyException"
    | `MessageRejected _ -> "com.amazonaws.ses#MessageRejected"
    | `AccountSendingPausedException _ -> "com.amazonaws.ses#AccountSendingPausedException"
    | `ConfigurationSetSendingPausedException _ ->
        "com.amazonaws.ses#ConfigurationSetSendingPausedException"
    | `MailFromDomainNotVerifiedException _ ->
        "com.amazonaws.ses#MailFromDomainNotVerifiedException"
    | `ProductionAccessNotGrantedException _ ->
        "com.amazonaws.ses#ProductionAccessNotGrantedException"
    | `InvalidRenderingParameterException _ ->
        "com.amazonaws.ses#InvalidRenderingParameterException"
    | `MissingRenderingAttributeException _ ->
        "com.amazonaws.ses#MissingRenderingAttributeException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "AlreadyExists" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:already_exists_exception_of_xml
        with
        | Ok s -> `AlreadyExistsException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "RuleSetDoesNotExist" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:rule_set_does_not_exist_exception_of_xml
        with
        | Ok s -> `RuleSetDoesNotExistException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ConfigurationSetAlreadyExists" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:configuration_set_already_exists_exception_of_xml
        with
        | Ok s -> `ConfigurationSetAlreadyExistsException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidConfigurationSet" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_configuration_set_exception_of_xml
        with
        | Ok s -> `InvalidConfigurationSetException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ConfigurationSetDoesNotExist" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:configuration_set_does_not_exist_exception_of_xml
        with
        | Ok s -> `ConfigurationSetDoesNotExistException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "EventDestinationAlreadyExists" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:event_destination_already_exists_exception_of_xml
        with
        | Ok s -> `EventDestinationAlreadyExistsException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidCloudWatchDestination" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_cloud_watch_destination_exception_of_xml
        with
        | Ok s -> `InvalidCloudWatchDestinationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidFirehoseDestination" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_firehose_destination_exception_of_xml
        with
        | Ok s -> `InvalidFirehoseDestinationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidSNSDestination" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_sns_destination_exception_of_xml
        with
        | Ok s -> `InvalidSNSDestinationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidTrackingOptions" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_tracking_options_exception_of_xml
        with
        | Ok s -> `InvalidTrackingOptionsException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TrackingOptionsAlreadyExistsException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:tracking_options_already_exists_exception_of_xml
        with
        | Ok s -> `TrackingOptionsAlreadyExistsException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "CustomVerificationEmailInvalidContent" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:custom_verification_email_invalid_content_exception_of_xml
        with
        | Ok s -> `CustomVerificationEmailInvalidContentException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "CustomVerificationEmailTemplateAlreadyExists" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:custom_verification_email_template_already_exists_exception_of_xml
        with
        | Ok s -> `CustomVerificationEmailTemplateAlreadyExistsException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "FromEmailAddressNotVerified" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:from_email_address_not_verified_exception_of_xml
        with
        | Ok s -> `FromEmailAddressNotVerifiedException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidLambdaFunction" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_lambda_function_exception_of_xml
        with
        | Ok s -> `InvalidLambdaFunctionException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidS3Configuration" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_s3_configuration_exception_of_xml
        with
        | Ok s -> `InvalidS3ConfigurationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidSnsTopic" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_sns_topic_exception_of_xml
        with
        | Ok s -> `InvalidSnsTopicException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "RuleDoesNotExist" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:rule_does_not_exist_exception_of_xml
        with
        | Ok s -> `RuleDoesNotExistException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidTemplate" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_template_exception_of_xml
        with
        | Ok s -> `InvalidTemplateException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "EventDestinationDoesNotExist" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:event_destination_does_not_exist_exception_of_xml
        with
        | Ok s -> `EventDestinationDoesNotExistException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TrackingOptionsDoesNotExistException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:tracking_options_does_not_exist_exception_of_xml
        with
        | Ok s -> `TrackingOptionsDoesNotExistException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "CannotDelete" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:cannot_delete_exception_of_xml
        with
        | Ok s -> `CannotDeleteException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "CustomVerificationEmailTemplateDoesNotExist" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:custom_verification_email_template_does_not_exist_exception_of_xml
        with
        | Ok s -> `CustomVerificationEmailTemplateDoesNotExistException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TemplateDoesNotExist" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:template_does_not_exist_exception_of_xml
        with
        | Ok s -> `TemplateDoesNotExistException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidDeliveryOptions" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_delivery_options_exception_of_xml
        with
        | Ok s -> `InvalidDeliveryOptionsException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidPolicy" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_policy_exception_of_xml
        with
        | Ok s -> `InvalidPolicyException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "MessageRejected" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:message_rejected_of_xml
        with
        | Ok s -> `MessageRejected s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "AccountSendingPausedException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:account_sending_paused_exception_of_xml
        with
        | Ok s -> `AccountSendingPausedException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ConfigurationSetSendingPausedException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:configuration_set_sending_paused_exception_of_xml
        with
        | Ok s -> `ConfigurationSetSendingPausedException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "MailFromDomainNotVerifiedException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:mail_from_domain_not_verified_exception_of_xml
        with
        | Ok s -> `MailFromDomainNotVerifiedException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ProductionAccessNotGranted" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:production_access_not_granted_exception_of_xml
        with
        | Ok s -> `ProductionAccessNotGrantedException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidRenderingParameter" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_rendering_parameter_exception_of_xml
        with
        | Ok s -> `InvalidRenderingParameterException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "MissingRenderingAttribute" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:missing_rendering_attribute_exception_of_xml
        with
        | Ok s -> `MissingRenderingAttributeException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error
end

module CloneReceiptRuleSet = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `AlreadyExistsException of already_exists_exception
    | `LimitExceededException of limit_exceeded_exception
    | `RuleSetDoesNotExistException of rule_set_does_not_exist_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : clone_receipt_rule_set_request) -> [])
      ~input_serializer:(fun (request : clone_receipt_rule_set_request) ->
        clone_receipt_rule_set_request_to_query [] request)
      ~action:"CloneReceiptRuleSet" ~xmlNamespace:"http://ses.amazonaws.com/doc/2010-12-01/"
      ~service ~output_deserializer:clone_receipt_rule_set_response_of_xml ~error_deserializer

  let request context (request : clone_receipt_rule_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : clone_receipt_rule_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateConfigurationSet = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `ConfigurationSetAlreadyExistsException of configuration_set_already_exists_exception
    | `InvalidConfigurationSetException of invalid_configuration_set_exception
    | `LimitExceededException of limit_exceeded_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : create_configuration_set_request) -> [])
      ~input_serializer:(fun (request : create_configuration_set_request) ->
        create_configuration_set_request_to_query [] request)
      ~action:"CreateConfigurationSet" ~xmlNamespace:"http://ses.amazonaws.com/doc/2010-12-01/"
      ~service ~output_deserializer:create_configuration_set_response_of_xml ~error_deserializer

  let request context (request : create_configuration_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_configuration_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateConfigurationSetEventDestination = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `ConfigurationSetDoesNotExistException of configuration_set_does_not_exist_exception
    | `EventDestinationAlreadyExistsException of event_destination_already_exists_exception
    | `InvalidCloudWatchDestinationException of invalid_cloud_watch_destination_exception
    | `InvalidFirehoseDestinationException of invalid_firehose_destination_exception
    | `InvalidSNSDestinationException of invalid_sns_destination_exception
    | `LimitExceededException of limit_exceeded_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : create_configuration_set_event_destination_request) -> [])
      ~input_serializer:(fun (request : create_configuration_set_event_destination_request) ->
        create_configuration_set_event_destination_request_to_query [] request)
      ~action:"CreateConfigurationSetEventDestination"
      ~xmlNamespace:"http://ses.amazonaws.com/doc/2010-12-01/" ~service
      ~output_deserializer:create_configuration_set_event_destination_response_of_xml
      ~error_deserializer

  let request context (request : create_configuration_set_event_destination_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_configuration_set_event_destination_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateConfigurationSetTrackingOptions = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `ConfigurationSetDoesNotExistException of configuration_set_does_not_exist_exception
    | `InvalidTrackingOptionsException of invalid_tracking_options_exception
    | `TrackingOptionsAlreadyExistsException of tracking_options_already_exists_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : create_configuration_set_tracking_options_request) -> [])
      ~input_serializer:(fun (request : create_configuration_set_tracking_options_request) ->
        create_configuration_set_tracking_options_request_to_query [] request)
      ~action:"CreateConfigurationSetTrackingOptions"
      ~xmlNamespace:"http://ses.amazonaws.com/doc/2010-12-01/" ~service
      ~output_deserializer:create_configuration_set_tracking_options_response_of_xml
      ~error_deserializer

  let request context (request : create_configuration_set_tracking_options_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_configuration_set_tracking_options_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateCustomVerificationEmailTemplate = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `CustomVerificationEmailInvalidContentException of
      custom_verification_email_invalid_content_exception
    | `CustomVerificationEmailTemplateAlreadyExistsException of
      custom_verification_email_template_already_exists_exception
    | `FromEmailAddressNotVerifiedException of from_email_address_not_verified_exception
    | `LimitExceededException of limit_exceeded_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : create_custom_verification_email_template_request) -> [])
      ~input_serializer:(fun (request : create_custom_verification_email_template_request) ->
        create_custom_verification_email_template_request_to_query [] request)
      ~action:"CreateCustomVerificationEmailTemplate"
      ~xmlNamespace:"http://ses.amazonaws.com/doc/2010-12-01/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : create_custom_verification_email_template_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_custom_verification_email_template_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateReceiptFilter = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `AlreadyExistsException of already_exists_exception
    | `LimitExceededException of limit_exceeded_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : create_receipt_filter_request) -> [])
      ~input_serializer:(fun (request : create_receipt_filter_request) ->
        create_receipt_filter_request_to_query [] request)
      ~action:"CreateReceiptFilter" ~xmlNamespace:"http://ses.amazonaws.com/doc/2010-12-01/"
      ~service ~output_deserializer:create_receipt_filter_response_of_xml ~error_deserializer

  let request context (request : create_receipt_filter_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_receipt_filter_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateReceiptRule = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `AlreadyExistsException of already_exists_exception
    | `InvalidLambdaFunctionException of invalid_lambda_function_exception
    | `InvalidS3ConfigurationException of invalid_s3_configuration_exception
    | `InvalidSnsTopicException of invalid_sns_topic_exception
    | `LimitExceededException of limit_exceeded_exception
    | `RuleDoesNotExistException of rule_does_not_exist_exception
    | `RuleSetDoesNotExistException of rule_set_does_not_exist_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : create_receipt_rule_request) -> [])
      ~input_serializer:(fun (request : create_receipt_rule_request) ->
        create_receipt_rule_request_to_query [] request)
      ~action:"CreateReceiptRule" ~xmlNamespace:"http://ses.amazonaws.com/doc/2010-12-01/" ~service
      ~output_deserializer:create_receipt_rule_response_of_xml ~error_deserializer

  let request context (request : create_receipt_rule_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_receipt_rule_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateReceiptRuleSet = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `AlreadyExistsException of already_exists_exception
    | `LimitExceededException of limit_exceeded_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : create_receipt_rule_set_request) -> [])
      ~input_serializer:(fun (request : create_receipt_rule_set_request) ->
        create_receipt_rule_set_request_to_query [] request)
      ~action:"CreateReceiptRuleSet" ~xmlNamespace:"http://ses.amazonaws.com/doc/2010-12-01/"
      ~service ~output_deserializer:create_receipt_rule_set_response_of_xml ~error_deserializer

  let request context (request : create_receipt_rule_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_receipt_rule_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateTemplate = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `AlreadyExistsException of already_exists_exception
    | `InvalidTemplateException of invalid_template_exception
    | `LimitExceededException of limit_exceeded_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : create_template_request) -> [])
      ~input_serializer:(fun (request : create_template_request) ->
        create_template_request_to_query [] request)
      ~action:"CreateTemplate" ~xmlNamespace:"http://ses.amazonaws.com/doc/2010-12-01/" ~service
      ~output_deserializer:create_template_response_of_xml ~error_deserializer

  let request context (request : create_template_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_template_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteConfigurationSet = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `ConfigurationSetDoesNotExistException of configuration_set_does_not_exist_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_configuration_set_request) -> [])
      ~input_serializer:(fun (request : delete_configuration_set_request) ->
        delete_configuration_set_request_to_query [] request)
      ~action:"DeleteConfigurationSet" ~xmlNamespace:"http://ses.amazonaws.com/doc/2010-12-01/"
      ~service ~output_deserializer:delete_configuration_set_response_of_xml ~error_deserializer

  let request context (request : delete_configuration_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_configuration_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteConfigurationSetEventDestination = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `ConfigurationSetDoesNotExistException of configuration_set_does_not_exist_exception
    | `EventDestinationDoesNotExistException of event_destination_does_not_exist_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_configuration_set_event_destination_request) -> [])
      ~input_serializer:(fun (request : delete_configuration_set_event_destination_request) ->
        delete_configuration_set_event_destination_request_to_query [] request)
      ~action:"DeleteConfigurationSetEventDestination"
      ~xmlNamespace:"http://ses.amazonaws.com/doc/2010-12-01/" ~service
      ~output_deserializer:delete_configuration_set_event_destination_response_of_xml
      ~error_deserializer

  let request context (request : delete_configuration_set_event_destination_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_configuration_set_event_destination_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteConfigurationSetTrackingOptions = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `ConfigurationSetDoesNotExistException of configuration_set_does_not_exist_exception
    | `TrackingOptionsDoesNotExistException of tracking_options_does_not_exist_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_configuration_set_tracking_options_request) -> [])
      ~input_serializer:(fun (request : delete_configuration_set_tracking_options_request) ->
        delete_configuration_set_tracking_options_request_to_query [] request)
      ~action:"DeleteConfigurationSetTrackingOptions"
      ~xmlNamespace:"http://ses.amazonaws.com/doc/2010-12-01/" ~service
      ~output_deserializer:delete_configuration_set_tracking_options_response_of_xml
      ~error_deserializer

  let request context (request : delete_configuration_set_tracking_options_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_configuration_set_tracking_options_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteCustomVerificationEmailTemplate = struct
  type errors = [ | Smaws_Lib.Protocols.AwsQuery.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_custom_verification_email_template_request) -> [])
      ~input_serializer:(fun (request : delete_custom_verification_email_template_request) ->
        delete_custom_verification_email_template_request_to_query [] request)
      ~action:"DeleteCustomVerificationEmailTemplate"
      ~xmlNamespace:"http://ses.amazonaws.com/doc/2010-12-01/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : delete_custom_verification_email_template_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_custom_verification_email_template_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteIdentity = struct
  type errors = [ | Smaws_Lib.Protocols.AwsQuery.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_identity_request) -> [])
      ~input_serializer:(fun (request : delete_identity_request) ->
        delete_identity_request_to_query [] request)
      ~action:"DeleteIdentity" ~xmlNamespace:"http://ses.amazonaws.com/doc/2010-12-01/" ~service
      ~output_deserializer:delete_identity_response_of_xml ~error_deserializer

  let request context (request : delete_identity_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_identity_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteIdentityPolicy = struct
  type errors = [ | Smaws_Lib.Protocols.AwsQuery.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_identity_policy_request) -> [])
      ~input_serializer:(fun (request : delete_identity_policy_request) ->
        delete_identity_policy_request_to_query [] request)
      ~action:"DeleteIdentityPolicy" ~xmlNamespace:"http://ses.amazonaws.com/doc/2010-12-01/"
      ~service ~output_deserializer:delete_identity_policy_response_of_xml ~error_deserializer

  let request context (request : delete_identity_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_identity_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteReceiptFilter = struct
  type errors = [ | Smaws_Lib.Protocols.AwsQuery.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_receipt_filter_request) -> [])
      ~input_serializer:(fun (request : delete_receipt_filter_request) ->
        delete_receipt_filter_request_to_query [] request)
      ~action:"DeleteReceiptFilter" ~xmlNamespace:"http://ses.amazonaws.com/doc/2010-12-01/"
      ~service ~output_deserializer:delete_receipt_filter_response_of_xml ~error_deserializer

  let request context (request : delete_receipt_filter_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_receipt_filter_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteReceiptRule = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `RuleSetDoesNotExistException of rule_set_does_not_exist_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_receipt_rule_request) -> [])
      ~input_serializer:(fun (request : delete_receipt_rule_request) ->
        delete_receipt_rule_request_to_query [] request)
      ~action:"DeleteReceiptRule" ~xmlNamespace:"http://ses.amazonaws.com/doc/2010-12-01/" ~service
      ~output_deserializer:delete_receipt_rule_response_of_xml ~error_deserializer

  let request context (request : delete_receipt_rule_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_receipt_rule_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteReceiptRuleSet = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error | `CannotDeleteException of cannot_delete_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_receipt_rule_set_request) -> [])
      ~input_serializer:(fun (request : delete_receipt_rule_set_request) ->
        delete_receipt_rule_set_request_to_query [] request)
      ~action:"DeleteReceiptRuleSet" ~xmlNamespace:"http://ses.amazonaws.com/doc/2010-12-01/"
      ~service ~output_deserializer:delete_receipt_rule_set_response_of_xml ~error_deserializer

  let request context (request : delete_receipt_rule_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_receipt_rule_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteTemplate = struct
  type errors = [ | Smaws_Lib.Protocols.AwsQuery.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_template_request) -> [])
      ~input_serializer:(fun (request : delete_template_request) ->
        delete_template_request_to_query [] request)
      ~action:"DeleteTemplate" ~xmlNamespace:"http://ses.amazonaws.com/doc/2010-12-01/" ~service
      ~output_deserializer:delete_template_response_of_xml ~error_deserializer

  let request context (request : delete_template_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_template_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteVerifiedEmailAddress = struct
  type errors = [ | Smaws_Lib.Protocols.AwsQuery.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_verified_email_address_request) -> [])
      ~input_serializer:(fun (request : delete_verified_email_address_request) ->
        delete_verified_email_address_request_to_query [] request)
      ~action:"DeleteVerifiedEmailAddress" ~xmlNamespace:"http://ses.amazonaws.com/doc/2010-12-01/"
      ~service ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml
      ~error_deserializer

  let request context (request : delete_verified_email_address_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_verified_email_address_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeActiveReceiptRuleSet = struct
  type errors = [ | Smaws_Lib.Protocols.AwsQuery.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_active_receipt_rule_set_request) -> [])
      ~input_serializer:(fun (request : describe_active_receipt_rule_set_request) ->
        describe_active_receipt_rule_set_request_to_query [] request)
      ~action:"DescribeActiveReceiptRuleSet"
      ~xmlNamespace:"http://ses.amazonaws.com/doc/2010-12-01/" ~service
      ~output_deserializer:describe_active_receipt_rule_set_response_of_xml ~error_deserializer

  let request context (request : describe_active_receipt_rule_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_active_receipt_rule_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeConfigurationSet = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `ConfigurationSetDoesNotExistException of configuration_set_does_not_exist_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_configuration_set_request) -> [])
      ~input_serializer:(fun (request : describe_configuration_set_request) ->
        describe_configuration_set_request_to_query [] request)
      ~action:"DescribeConfigurationSet" ~xmlNamespace:"http://ses.amazonaws.com/doc/2010-12-01/"
      ~service ~output_deserializer:describe_configuration_set_response_of_xml ~error_deserializer

  let request context (request : describe_configuration_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_configuration_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeReceiptRule = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `RuleDoesNotExistException of rule_does_not_exist_exception
    | `RuleSetDoesNotExistException of rule_set_does_not_exist_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_receipt_rule_request) -> [])
      ~input_serializer:(fun (request : describe_receipt_rule_request) ->
        describe_receipt_rule_request_to_query [] request)
      ~action:"DescribeReceiptRule" ~xmlNamespace:"http://ses.amazonaws.com/doc/2010-12-01/"
      ~service ~output_deserializer:describe_receipt_rule_response_of_xml ~error_deserializer

  let request context (request : describe_receipt_rule_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_receipt_rule_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeReceiptRuleSet = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `RuleSetDoesNotExistException of rule_set_does_not_exist_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_receipt_rule_set_request) -> [])
      ~input_serializer:(fun (request : describe_receipt_rule_set_request) ->
        describe_receipt_rule_set_request_to_query [] request)
      ~action:"DescribeReceiptRuleSet" ~xmlNamespace:"http://ses.amazonaws.com/doc/2010-12-01/"
      ~service ~output_deserializer:describe_receipt_rule_set_response_of_xml ~error_deserializer

  let request context (request : describe_receipt_rule_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_receipt_rule_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetAccountSendingEnabled = struct
  type errors = [ | Smaws_Lib.Protocols.AwsQuery.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : Smaws_Lib.Smithy_api.Types.unit_) -> [])
      ~input_serializer:(fun (request : Smaws_Lib.Smithy_api.Types.unit_) ->
        Smaws_Lib.Smithy_api.Query_serializers.unit__to_query [] request)
      ~action:"GetAccountSendingEnabled" ~xmlNamespace:"http://ses.amazonaws.com/doc/2010-12-01/"
      ~service ~output_deserializer:get_account_sending_enabled_response_of_xml ~error_deserializer

  let request context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.call context operation request
end

module GetCustomVerificationEmailTemplate = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `CustomVerificationEmailTemplateDoesNotExistException of
      custom_verification_email_template_does_not_exist_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : get_custom_verification_email_template_request) -> [])
      ~input_serializer:(fun (request : get_custom_verification_email_template_request) ->
        get_custom_verification_email_template_request_to_query [] request)
      ~action:"GetCustomVerificationEmailTemplate"
      ~xmlNamespace:"http://ses.amazonaws.com/doc/2010-12-01/" ~service
      ~output_deserializer:get_custom_verification_email_template_response_of_xml
      ~error_deserializer

  let request context (request : get_custom_verification_email_template_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_custom_verification_email_template_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetIdentityDkimAttributes = struct
  type errors = [ | Smaws_Lib.Protocols.AwsQuery.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : get_identity_dkim_attributes_request) -> [])
      ~input_serializer:(fun (request : get_identity_dkim_attributes_request) ->
        get_identity_dkim_attributes_request_to_query [] request)
      ~action:"GetIdentityDkimAttributes" ~xmlNamespace:"http://ses.amazonaws.com/doc/2010-12-01/"
      ~service ~output_deserializer:get_identity_dkim_attributes_response_of_xml ~error_deserializer

  let request context (request : get_identity_dkim_attributes_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_identity_dkim_attributes_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetIdentityMailFromDomainAttributes = struct
  type errors = [ | Smaws_Lib.Protocols.AwsQuery.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : get_identity_mail_from_domain_attributes_request) -> [])
      ~input_serializer:(fun (request : get_identity_mail_from_domain_attributes_request) ->
        get_identity_mail_from_domain_attributes_request_to_query [] request)
      ~action:"GetIdentityMailFromDomainAttributes"
      ~xmlNamespace:"http://ses.amazonaws.com/doc/2010-12-01/" ~service
      ~output_deserializer:get_identity_mail_from_domain_attributes_response_of_xml
      ~error_deserializer

  let request context (request : get_identity_mail_from_domain_attributes_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_identity_mail_from_domain_attributes_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetIdentityNotificationAttributes = struct
  type errors = [ | Smaws_Lib.Protocols.AwsQuery.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : get_identity_notification_attributes_request) -> [])
      ~input_serializer:(fun (request : get_identity_notification_attributes_request) ->
        get_identity_notification_attributes_request_to_query [] request)
      ~action:"GetIdentityNotificationAttributes"
      ~xmlNamespace:"http://ses.amazonaws.com/doc/2010-12-01/" ~service
      ~output_deserializer:get_identity_notification_attributes_response_of_xml ~error_deserializer

  let request context (request : get_identity_notification_attributes_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_identity_notification_attributes_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetIdentityPolicies = struct
  type errors = [ | Smaws_Lib.Protocols.AwsQuery.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : get_identity_policies_request) -> [])
      ~input_serializer:(fun (request : get_identity_policies_request) ->
        get_identity_policies_request_to_query [] request)
      ~action:"GetIdentityPolicies" ~xmlNamespace:"http://ses.amazonaws.com/doc/2010-12-01/"
      ~service ~output_deserializer:get_identity_policies_response_of_xml ~error_deserializer

  let request context (request : get_identity_policies_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_identity_policies_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetIdentityVerificationAttributes = struct
  type errors = [ | Smaws_Lib.Protocols.AwsQuery.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : get_identity_verification_attributes_request) -> [])
      ~input_serializer:(fun (request : get_identity_verification_attributes_request) ->
        get_identity_verification_attributes_request_to_query [] request)
      ~action:"GetIdentityVerificationAttributes"
      ~xmlNamespace:"http://ses.amazonaws.com/doc/2010-12-01/" ~service
      ~output_deserializer:get_identity_verification_attributes_response_of_xml ~error_deserializer

  let request context (request : get_identity_verification_attributes_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_identity_verification_attributes_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetSendQuota = struct
  type errors = [ | Smaws_Lib.Protocols.AwsQuery.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : Smaws_Lib.Smithy_api.Types.unit_) -> [])
      ~input_serializer:(fun (request : Smaws_Lib.Smithy_api.Types.unit_) ->
        Smaws_Lib.Smithy_api.Query_serializers.unit__to_query [] request)
      ~action:"GetSendQuota" ~xmlNamespace:"http://ses.amazonaws.com/doc/2010-12-01/" ~service
      ~output_deserializer:get_send_quota_response_of_xml ~error_deserializer

  let request context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.call context operation request
end

module GetSendStatistics = struct
  type errors = [ | Smaws_Lib.Protocols.AwsQuery.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : Smaws_Lib.Smithy_api.Types.unit_) -> [])
      ~input_serializer:(fun (request : Smaws_Lib.Smithy_api.Types.unit_) ->
        Smaws_Lib.Smithy_api.Query_serializers.unit__to_query [] request)
      ~action:"GetSendStatistics" ~xmlNamespace:"http://ses.amazonaws.com/doc/2010-12-01/" ~service
      ~output_deserializer:get_send_statistics_response_of_xml ~error_deserializer

  let request context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.call context operation request
end

module GetTemplate = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `TemplateDoesNotExistException of template_does_not_exist_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : get_template_request) -> [])
      ~input_serializer:(fun (request : get_template_request) ->
        get_template_request_to_query [] request)
      ~action:"GetTemplate" ~xmlNamespace:"http://ses.amazonaws.com/doc/2010-12-01/" ~service
      ~output_deserializer:get_template_response_of_xml ~error_deserializer

  let request context (request : get_template_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_template_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListConfigurationSets = struct
  type errors = [ | Smaws_Lib.Protocols.AwsQuery.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_configuration_sets_request) -> [])
      ~input_serializer:(fun (request : list_configuration_sets_request) ->
        list_configuration_sets_request_to_query [] request)
      ~action:"ListConfigurationSets" ~xmlNamespace:"http://ses.amazonaws.com/doc/2010-12-01/"
      ~service ~output_deserializer:list_configuration_sets_response_of_xml ~error_deserializer

  let request context (request : list_configuration_sets_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_configuration_sets_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListCustomVerificationEmailTemplates = struct
  type errors = [ | Smaws_Lib.Protocols.AwsQuery.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_custom_verification_email_templates_request) -> [])
      ~input_serializer:(fun (request : list_custom_verification_email_templates_request) ->
        list_custom_verification_email_templates_request_to_query [] request)
      ~action:"ListCustomVerificationEmailTemplates"
      ~xmlNamespace:"http://ses.amazonaws.com/doc/2010-12-01/" ~service
      ~output_deserializer:list_custom_verification_email_templates_response_of_xml
      ~error_deserializer

  let request context (request : list_custom_verification_email_templates_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_custom_verification_email_templates_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_custom_verification_email_templates_request)
          (output : list_custom_verification_email_templates_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_custom_verification_email_templates_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListIdentities = struct
  type errors = [ | Smaws_Lib.Protocols.AwsQuery.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_identities_request) -> [])
      ~input_serializer:(fun (request : list_identities_request) ->
        list_identities_request_to_query [] request)
      ~action:"ListIdentities" ~xmlNamespace:"http://ses.amazonaws.com/doc/2010-12-01/" ~service
      ~output_deserializer:list_identities_response_of_xml ~error_deserializer

  let request context (request : list_identities_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_identities_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_identities_request) (output : list_identities_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_identities_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_identities_response) =
    match Some output.identities with Some items -> items | None -> []
end

module ListIdentityPolicies = struct
  type errors = [ | Smaws_Lib.Protocols.AwsQuery.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_identity_policies_request) -> [])
      ~input_serializer:(fun (request : list_identity_policies_request) ->
        list_identity_policies_request_to_query [] request)
      ~action:"ListIdentityPolicies" ~xmlNamespace:"http://ses.amazonaws.com/doc/2010-12-01/"
      ~service ~output_deserializer:list_identity_policies_response_of_xml ~error_deserializer

  let request context (request : list_identity_policies_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_identity_policies_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListReceiptFilters = struct
  type errors = [ | Smaws_Lib.Protocols.AwsQuery.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_receipt_filters_request) -> [])
      ~input_serializer:(fun (request : list_receipt_filters_request) ->
        list_receipt_filters_request_to_query [] request)
      ~action:"ListReceiptFilters" ~xmlNamespace:"http://ses.amazonaws.com/doc/2010-12-01/" ~service
      ~output_deserializer:list_receipt_filters_response_of_xml ~error_deserializer

  let request context (request : list_receipt_filters_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_receipt_filters_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListReceiptRuleSets = struct
  type errors = [ | Smaws_Lib.Protocols.AwsQuery.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_receipt_rule_sets_request) -> [])
      ~input_serializer:(fun (request : list_receipt_rule_sets_request) ->
        list_receipt_rule_sets_request_to_query [] request)
      ~action:"ListReceiptRuleSets" ~xmlNamespace:"http://ses.amazonaws.com/doc/2010-12-01/"
      ~service ~output_deserializer:list_receipt_rule_sets_response_of_xml ~error_deserializer

  let request context (request : list_receipt_rule_sets_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_receipt_rule_sets_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListTemplates = struct
  type errors = [ | Smaws_Lib.Protocols.AwsQuery.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_templates_request) -> [])
      ~input_serializer:(fun (request : list_templates_request) ->
        list_templates_request_to_query [] request)
      ~action:"ListTemplates" ~xmlNamespace:"http://ses.amazonaws.com/doc/2010-12-01/" ~service
      ~output_deserializer:list_templates_response_of_xml ~error_deserializer

  let request context (request : list_templates_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_templates_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListVerifiedEmailAddresses = struct
  type errors = [ | Smaws_Lib.Protocols.AwsQuery.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : Smaws_Lib.Smithy_api.Types.unit_) -> [])
      ~input_serializer:(fun (request : Smaws_Lib.Smithy_api.Types.unit_) ->
        Smaws_Lib.Smithy_api.Query_serializers.unit__to_query [] request)
      ~action:"ListVerifiedEmailAddresses" ~xmlNamespace:"http://ses.amazonaws.com/doc/2010-12-01/"
      ~service ~output_deserializer:list_verified_email_addresses_response_of_xml
      ~error_deserializer

  let request context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.call context operation request
end

module PutConfigurationSetDeliveryOptions = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `ConfigurationSetDoesNotExistException of configuration_set_does_not_exist_exception
    | `InvalidDeliveryOptionsException of invalid_delivery_options_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : put_configuration_set_delivery_options_request) -> [])
      ~input_serializer:(fun (request : put_configuration_set_delivery_options_request) ->
        put_configuration_set_delivery_options_request_to_query [] request)
      ~action:"PutConfigurationSetDeliveryOptions"
      ~xmlNamespace:"http://ses.amazonaws.com/doc/2010-12-01/" ~service
      ~output_deserializer:put_configuration_set_delivery_options_response_of_xml
      ~error_deserializer

  let request context (request : put_configuration_set_delivery_options_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_configuration_set_delivery_options_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutIdentityPolicy = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error | `InvalidPolicyException of invalid_policy_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : put_identity_policy_request) -> [])
      ~input_serializer:(fun (request : put_identity_policy_request) ->
        put_identity_policy_request_to_query [] request)
      ~action:"PutIdentityPolicy" ~xmlNamespace:"http://ses.amazonaws.com/doc/2010-12-01/" ~service
      ~output_deserializer:put_identity_policy_response_of_xml ~error_deserializer

  let request context (request : put_identity_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_identity_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module ReorderReceiptRuleSet = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `RuleDoesNotExistException of rule_does_not_exist_exception
    | `RuleSetDoesNotExistException of rule_set_does_not_exist_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : reorder_receipt_rule_set_request) -> [])
      ~input_serializer:(fun (request : reorder_receipt_rule_set_request) ->
        reorder_receipt_rule_set_request_to_query [] request)
      ~action:"ReorderReceiptRuleSet" ~xmlNamespace:"http://ses.amazonaws.com/doc/2010-12-01/"
      ~service ~output_deserializer:reorder_receipt_rule_set_response_of_xml ~error_deserializer

  let request context (request : reorder_receipt_rule_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : reorder_receipt_rule_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module SendBounce = struct
  type errors = [ Smaws_Lib.Protocols.AwsQuery.error | `MessageRejected of message_rejected ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : send_bounce_request) -> [])
      ~input_serializer:(fun (request : send_bounce_request) ->
        send_bounce_request_to_query [] request)
      ~action:"SendBounce" ~xmlNamespace:"http://ses.amazonaws.com/doc/2010-12-01/" ~service
      ~output_deserializer:send_bounce_response_of_xml ~error_deserializer

  let request context (request : send_bounce_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : send_bounce_request) =
    Smaws_Lib.Direct.call context operation request
end

module SendBulkTemplatedEmail = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `AccountSendingPausedException of account_sending_paused_exception
    | `ConfigurationSetDoesNotExistException of configuration_set_does_not_exist_exception
    | `ConfigurationSetSendingPausedException of configuration_set_sending_paused_exception
    | `MailFromDomainNotVerifiedException of mail_from_domain_not_verified_exception
    | `MessageRejected of message_rejected
    | `TemplateDoesNotExistException of template_does_not_exist_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : send_bulk_templated_email_request) -> [])
      ~input_serializer:(fun (request : send_bulk_templated_email_request) ->
        send_bulk_templated_email_request_to_query [] request)
      ~action:"SendBulkTemplatedEmail" ~xmlNamespace:"http://ses.amazonaws.com/doc/2010-12-01/"
      ~service ~output_deserializer:send_bulk_templated_email_response_of_xml ~error_deserializer

  let request context (request : send_bulk_templated_email_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : send_bulk_templated_email_request) =
    Smaws_Lib.Direct.call context operation request
end

module SendCustomVerificationEmail = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `ConfigurationSetDoesNotExistException of configuration_set_does_not_exist_exception
    | `CustomVerificationEmailTemplateDoesNotExistException of
      custom_verification_email_template_does_not_exist_exception
    | `FromEmailAddressNotVerifiedException of from_email_address_not_verified_exception
    | `MessageRejected of message_rejected
    | `ProductionAccessNotGrantedException of production_access_not_granted_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : send_custom_verification_email_request) -> [])
      ~input_serializer:(fun (request : send_custom_verification_email_request) ->
        send_custom_verification_email_request_to_query [] request)
      ~action:"SendCustomVerificationEmail" ~xmlNamespace:"http://ses.amazonaws.com/doc/2010-12-01/"
      ~service ~output_deserializer:send_custom_verification_email_response_of_xml
      ~error_deserializer

  let request context (request : send_custom_verification_email_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : send_custom_verification_email_request) =
    Smaws_Lib.Direct.call context operation request
end

module SendEmail = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `AccountSendingPausedException of account_sending_paused_exception
    | `ConfigurationSetDoesNotExistException of configuration_set_does_not_exist_exception
    | `ConfigurationSetSendingPausedException of configuration_set_sending_paused_exception
    | `MailFromDomainNotVerifiedException of mail_from_domain_not_verified_exception
    | `MessageRejected of message_rejected ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : send_email_request) -> [])
      ~input_serializer:(fun (request : send_email_request) ->
        send_email_request_to_query [] request)
      ~action:"SendEmail" ~xmlNamespace:"http://ses.amazonaws.com/doc/2010-12-01/" ~service
      ~output_deserializer:send_email_response_of_xml ~error_deserializer

  let request context (request : send_email_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : send_email_request) =
    Smaws_Lib.Direct.call context operation request
end

module SendRawEmail = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `AccountSendingPausedException of account_sending_paused_exception
    | `ConfigurationSetDoesNotExistException of configuration_set_does_not_exist_exception
    | `ConfigurationSetSendingPausedException of configuration_set_sending_paused_exception
    | `MailFromDomainNotVerifiedException of mail_from_domain_not_verified_exception
    | `MessageRejected of message_rejected ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : send_raw_email_request) -> [])
      ~input_serializer:(fun (request : send_raw_email_request) ->
        send_raw_email_request_to_query [] request)
      ~action:"SendRawEmail" ~xmlNamespace:"http://ses.amazonaws.com/doc/2010-12-01/" ~service
      ~output_deserializer:send_raw_email_response_of_xml ~error_deserializer

  let request context (request : send_raw_email_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : send_raw_email_request) =
    Smaws_Lib.Direct.call context operation request
end

module SendTemplatedEmail = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `AccountSendingPausedException of account_sending_paused_exception
    | `ConfigurationSetDoesNotExistException of configuration_set_does_not_exist_exception
    | `ConfigurationSetSendingPausedException of configuration_set_sending_paused_exception
    | `MailFromDomainNotVerifiedException of mail_from_domain_not_verified_exception
    | `MessageRejected of message_rejected
    | `TemplateDoesNotExistException of template_does_not_exist_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : send_templated_email_request) -> [])
      ~input_serializer:(fun (request : send_templated_email_request) ->
        send_templated_email_request_to_query [] request)
      ~action:"SendTemplatedEmail" ~xmlNamespace:"http://ses.amazonaws.com/doc/2010-12-01/" ~service
      ~output_deserializer:send_templated_email_response_of_xml ~error_deserializer

  let request context (request : send_templated_email_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : send_templated_email_request) =
    Smaws_Lib.Direct.call context operation request
end

module SetActiveReceiptRuleSet = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `RuleSetDoesNotExistException of rule_set_does_not_exist_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : set_active_receipt_rule_set_request) -> [])
      ~input_serializer:(fun (request : set_active_receipt_rule_set_request) ->
        set_active_receipt_rule_set_request_to_query [] request)
      ~action:"SetActiveReceiptRuleSet" ~xmlNamespace:"http://ses.amazonaws.com/doc/2010-12-01/"
      ~service ~output_deserializer:set_active_receipt_rule_set_response_of_xml ~error_deserializer

  let request context (request : set_active_receipt_rule_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : set_active_receipt_rule_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module SetIdentityDkimEnabled = struct
  type errors = [ | Smaws_Lib.Protocols.AwsQuery.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : set_identity_dkim_enabled_request) -> [])
      ~input_serializer:(fun (request : set_identity_dkim_enabled_request) ->
        set_identity_dkim_enabled_request_to_query [] request)
      ~action:"SetIdentityDkimEnabled" ~xmlNamespace:"http://ses.amazonaws.com/doc/2010-12-01/"
      ~service ~output_deserializer:set_identity_dkim_enabled_response_of_xml ~error_deserializer

  let request context (request : set_identity_dkim_enabled_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : set_identity_dkim_enabled_request) =
    Smaws_Lib.Direct.call context operation request
end

module SetIdentityFeedbackForwardingEnabled = struct
  type errors = [ | Smaws_Lib.Protocols.AwsQuery.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : set_identity_feedback_forwarding_enabled_request) -> [])
      ~input_serializer:(fun (request : set_identity_feedback_forwarding_enabled_request) ->
        set_identity_feedback_forwarding_enabled_request_to_query [] request)
      ~action:"SetIdentityFeedbackForwardingEnabled"
      ~xmlNamespace:"http://ses.amazonaws.com/doc/2010-12-01/" ~service
      ~output_deserializer:set_identity_feedback_forwarding_enabled_response_of_xml
      ~error_deserializer

  let request context (request : set_identity_feedback_forwarding_enabled_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : set_identity_feedback_forwarding_enabled_request) =
    Smaws_Lib.Direct.call context operation request
end

module SetIdentityHeadersInNotificationsEnabled = struct
  type errors = [ | Smaws_Lib.Protocols.AwsQuery.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : set_identity_headers_in_notifications_enabled_request) -> [])
      ~input_serializer:(fun (request : set_identity_headers_in_notifications_enabled_request) ->
        set_identity_headers_in_notifications_enabled_request_to_query [] request)
      ~action:"SetIdentityHeadersInNotificationsEnabled"
      ~xmlNamespace:"http://ses.amazonaws.com/doc/2010-12-01/" ~service
      ~output_deserializer:set_identity_headers_in_notifications_enabled_response_of_xml
      ~error_deserializer

  let request context (request : set_identity_headers_in_notifications_enabled_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : set_identity_headers_in_notifications_enabled_request) =
    Smaws_Lib.Direct.call context operation request
end

module SetIdentityMailFromDomain = struct
  type errors = [ | Smaws_Lib.Protocols.AwsQuery.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : set_identity_mail_from_domain_request) -> [])
      ~input_serializer:(fun (request : set_identity_mail_from_domain_request) ->
        set_identity_mail_from_domain_request_to_query [] request)
      ~action:"SetIdentityMailFromDomain" ~xmlNamespace:"http://ses.amazonaws.com/doc/2010-12-01/"
      ~service ~output_deserializer:set_identity_mail_from_domain_response_of_xml
      ~error_deserializer

  let request context (request : set_identity_mail_from_domain_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : set_identity_mail_from_domain_request) =
    Smaws_Lib.Direct.call context operation request
end

module SetIdentityNotificationTopic = struct
  type errors = [ | Smaws_Lib.Protocols.AwsQuery.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : set_identity_notification_topic_request) -> [])
      ~input_serializer:(fun (request : set_identity_notification_topic_request) ->
        set_identity_notification_topic_request_to_query [] request)
      ~action:"SetIdentityNotificationTopic"
      ~xmlNamespace:"http://ses.amazonaws.com/doc/2010-12-01/" ~service
      ~output_deserializer:set_identity_notification_topic_response_of_xml ~error_deserializer

  let request context (request : set_identity_notification_topic_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : set_identity_notification_topic_request) =
    Smaws_Lib.Direct.call context operation request
end

module SetReceiptRulePosition = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `RuleDoesNotExistException of rule_does_not_exist_exception
    | `RuleSetDoesNotExistException of rule_set_does_not_exist_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : set_receipt_rule_position_request) -> [])
      ~input_serializer:(fun (request : set_receipt_rule_position_request) ->
        set_receipt_rule_position_request_to_query [] request)
      ~action:"SetReceiptRulePosition" ~xmlNamespace:"http://ses.amazonaws.com/doc/2010-12-01/"
      ~service ~output_deserializer:set_receipt_rule_position_response_of_xml ~error_deserializer

  let request context (request : set_receipt_rule_position_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : set_receipt_rule_position_request) =
    Smaws_Lib.Direct.call context operation request
end

module TestRenderTemplate = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `InvalidRenderingParameterException of invalid_rendering_parameter_exception
    | `MissingRenderingAttributeException of missing_rendering_attribute_exception
    | `TemplateDoesNotExistException of template_does_not_exist_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : test_render_template_request) -> [])
      ~input_serializer:(fun (request : test_render_template_request) ->
        test_render_template_request_to_query [] request)
      ~action:"TestRenderTemplate" ~xmlNamespace:"http://ses.amazonaws.com/doc/2010-12-01/" ~service
      ~output_deserializer:test_render_template_response_of_xml ~error_deserializer

  let request context (request : test_render_template_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : test_render_template_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateAccountSendingEnabled = struct
  type errors = [ | Smaws_Lib.Protocols.AwsQuery.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : update_account_sending_enabled_request) -> [])
      ~input_serializer:(fun (request : update_account_sending_enabled_request) ->
        update_account_sending_enabled_request_to_query [] request)
      ~action:"UpdateAccountSendingEnabled" ~xmlNamespace:"http://ses.amazonaws.com/doc/2010-12-01/"
      ~service ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml
      ~error_deserializer

  let request context (request : update_account_sending_enabled_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_account_sending_enabled_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateConfigurationSetEventDestination = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `ConfigurationSetDoesNotExistException of configuration_set_does_not_exist_exception
    | `EventDestinationDoesNotExistException of event_destination_does_not_exist_exception
    | `InvalidCloudWatchDestinationException of invalid_cloud_watch_destination_exception
    | `InvalidFirehoseDestinationException of invalid_firehose_destination_exception
    | `InvalidSNSDestinationException of invalid_sns_destination_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : update_configuration_set_event_destination_request) -> [])
      ~input_serializer:(fun (request : update_configuration_set_event_destination_request) ->
        update_configuration_set_event_destination_request_to_query [] request)
      ~action:"UpdateConfigurationSetEventDestination"
      ~xmlNamespace:"http://ses.amazonaws.com/doc/2010-12-01/" ~service
      ~output_deserializer:update_configuration_set_event_destination_response_of_xml
      ~error_deserializer

  let request context (request : update_configuration_set_event_destination_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_configuration_set_event_destination_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateConfigurationSetReputationMetricsEnabled = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `ConfigurationSetDoesNotExistException of configuration_set_does_not_exist_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : update_configuration_set_reputation_metrics_enabled_request) -> [])
      ~input_serializer:(fun
          (request : update_configuration_set_reputation_metrics_enabled_request) ->
        update_configuration_set_reputation_metrics_enabled_request_to_query [] request)
      ~action:"UpdateConfigurationSetReputationMetricsEnabled"
      ~xmlNamespace:"http://ses.amazonaws.com/doc/2010-12-01/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : update_configuration_set_reputation_metrics_enabled_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : update_configuration_set_reputation_metrics_enabled_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateConfigurationSetSendingEnabled = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `ConfigurationSetDoesNotExistException of configuration_set_does_not_exist_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : update_configuration_set_sending_enabled_request) -> [])
      ~input_serializer:(fun (request : update_configuration_set_sending_enabled_request) ->
        update_configuration_set_sending_enabled_request_to_query [] request)
      ~action:"UpdateConfigurationSetSendingEnabled"
      ~xmlNamespace:"http://ses.amazonaws.com/doc/2010-12-01/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : update_configuration_set_sending_enabled_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_configuration_set_sending_enabled_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateConfigurationSetTrackingOptions = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `ConfigurationSetDoesNotExistException of configuration_set_does_not_exist_exception
    | `InvalidTrackingOptionsException of invalid_tracking_options_exception
    | `TrackingOptionsDoesNotExistException of tracking_options_does_not_exist_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : update_configuration_set_tracking_options_request) -> [])
      ~input_serializer:(fun (request : update_configuration_set_tracking_options_request) ->
        update_configuration_set_tracking_options_request_to_query [] request)
      ~action:"UpdateConfigurationSetTrackingOptions"
      ~xmlNamespace:"http://ses.amazonaws.com/doc/2010-12-01/" ~service
      ~output_deserializer:update_configuration_set_tracking_options_response_of_xml
      ~error_deserializer

  let request context (request : update_configuration_set_tracking_options_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_configuration_set_tracking_options_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateCustomVerificationEmailTemplate = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `CustomVerificationEmailInvalidContentException of
      custom_verification_email_invalid_content_exception
    | `CustomVerificationEmailTemplateDoesNotExistException of
      custom_verification_email_template_does_not_exist_exception
    | `FromEmailAddressNotVerifiedException of from_email_address_not_verified_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : update_custom_verification_email_template_request) -> [])
      ~input_serializer:(fun (request : update_custom_verification_email_template_request) ->
        update_custom_verification_email_template_request_to_query [] request)
      ~action:"UpdateCustomVerificationEmailTemplate"
      ~xmlNamespace:"http://ses.amazonaws.com/doc/2010-12-01/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : update_custom_verification_email_template_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_custom_verification_email_template_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateReceiptRule = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `InvalidLambdaFunctionException of invalid_lambda_function_exception
    | `InvalidS3ConfigurationException of invalid_s3_configuration_exception
    | `InvalidSnsTopicException of invalid_sns_topic_exception
    | `LimitExceededException of limit_exceeded_exception
    | `RuleDoesNotExistException of rule_does_not_exist_exception
    | `RuleSetDoesNotExistException of rule_set_does_not_exist_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : update_receipt_rule_request) -> [])
      ~input_serializer:(fun (request : update_receipt_rule_request) ->
        update_receipt_rule_request_to_query [] request)
      ~action:"UpdateReceiptRule" ~xmlNamespace:"http://ses.amazonaws.com/doc/2010-12-01/" ~service
      ~output_deserializer:update_receipt_rule_response_of_xml ~error_deserializer

  let request context (request : update_receipt_rule_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_receipt_rule_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateTemplate = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `InvalidTemplateException of invalid_template_exception
    | `TemplateDoesNotExistException of template_does_not_exist_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : update_template_request) -> [])
      ~input_serializer:(fun (request : update_template_request) ->
        update_template_request_to_query [] request)
      ~action:"UpdateTemplate" ~xmlNamespace:"http://ses.amazonaws.com/doc/2010-12-01/" ~service
      ~output_deserializer:update_template_response_of_xml ~error_deserializer

  let request context (request : update_template_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_template_request) =
    Smaws_Lib.Direct.call context operation request
end

module VerifyDomainDkim = struct
  type errors = [ | Smaws_Lib.Protocols.AwsQuery.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : verify_domain_dkim_request) -> [])
      ~input_serializer:(fun (request : verify_domain_dkim_request) ->
        verify_domain_dkim_request_to_query [] request)
      ~action:"VerifyDomainDkim" ~xmlNamespace:"http://ses.amazonaws.com/doc/2010-12-01/" ~service
      ~output_deserializer:verify_domain_dkim_response_of_xml ~error_deserializer

  let request context (request : verify_domain_dkim_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : verify_domain_dkim_request) =
    Smaws_Lib.Direct.call context operation request
end

module VerifyDomainIdentity = struct
  type errors = [ | Smaws_Lib.Protocols.AwsQuery.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : verify_domain_identity_request) -> [])
      ~input_serializer:(fun (request : verify_domain_identity_request) ->
        verify_domain_identity_request_to_query [] request)
      ~action:"VerifyDomainIdentity" ~xmlNamespace:"http://ses.amazonaws.com/doc/2010-12-01/"
      ~service ~output_deserializer:verify_domain_identity_response_of_xml ~error_deserializer

  let request context (request : verify_domain_identity_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : verify_domain_identity_request) =
    Smaws_Lib.Direct.call context operation request
end

module VerifyEmailAddress = struct
  type errors = [ | Smaws_Lib.Protocols.AwsQuery.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : verify_email_address_request) -> [])
      ~input_serializer:(fun (request : verify_email_address_request) ->
        verify_email_address_request_to_query [] request)
      ~action:"VerifyEmailAddress" ~xmlNamespace:"http://ses.amazonaws.com/doc/2010-12-01/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : verify_email_address_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : verify_email_address_request) =
    Smaws_Lib.Direct.call context operation request
end

module VerifyEmailIdentity = struct
  type errors = [ | Smaws_Lib.Protocols.AwsQuery.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : verify_email_identity_request) -> [])
      ~input_serializer:(fun (request : verify_email_identity_request) ->
        verify_email_identity_request_to_query [] request)
      ~action:"VerifyEmailIdentity" ~xmlNamespace:"http://ses.amazonaws.com/doc/2010-12-01/"
      ~service ~output_deserializer:verify_email_identity_response_of_xml ~error_deserializer

  let request context (request : verify_email_identity_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : verify_email_identity_request) =
    Smaws_Lib.Direct.call context operation request
end

module Waiters = struct
  let rec jmespath_of_get_identity_verification_attributes_response
      (x : get_identity_verification_attributes_response) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.required "VerificationAttributes"
          (jmespath_of_verification_attributes x.verification_attributes);
      ]

  and jmespath_of_verification_attributes (x : verification_attributes) =
    Smaws_Lib.Jmespath.Object
      (List.map
         (fun (k, v) ->
           ( Smaws_Lib.Waiter.Convert.key (Smaws_Lib.Jmespath.String k),
             jmespath_of_identity_verification_attributes v ))
         x)

  and jmespath_of_identity_verification_attributes (x : identity_verification_attributes) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "VerificationToken"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.verification_token;
        Smaws_Lib.Waiter.Convert.required "VerificationStatus"
          (jmespath_of_verification_status x.verification_status);
      ]

  and jmespath_of_verification_status (x : verification_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | NotStarted -> "NotStarted"
      | TemporaryFailure -> "TemporaryFailure"
      | Failed -> "Failed"
      | Success -> "Success"
      | Pending -> "Pending"
      | Unknown_value v -> v)

  let identity_exists =
    {
      Smaws_Lib.Waiter.name = "IdentityExists";
      operation = GetIdentityVerificationAttributes.operation;
      to_jmespath = jmespath_of_get_identity_verification_attributes_response;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "VerificationAttributes.*.VerificationStatus";
                  expected = "Success";
                  comparator = Smaws_Lib.Waiter.All_string_equals;
                };
          };
        ];
      min_delay = 3.;
      max_delay = 120.;
    }

  let wait_until_identity_exists context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait identity_exists input
end
