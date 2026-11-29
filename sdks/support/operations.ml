open Types
open Service_metadata

module Errors = struct
  type t =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AttachmentLimitExceeded of attachment_limit_exceeded
    | `AttachmentSetExpired of attachment_set_expired
    | `AttachmentSetIdNotFound of attachment_set_id_not_found
    | `AttachmentSetSizeLimitExceeded of attachment_set_size_limit_exceeded
    | `InternalServerError of internal_server_error
    | `CaseIdNotFound of case_id_not_found
    | `CaseCreationLimitExceeded of case_creation_limit_exceeded
    | `AttachmentIdNotFound of attachment_id_not_found
    | `DescribeAttachmentLimitExceeded of describe_attachment_limit_exceeded
    | `ThrottlingException of throttling_exception ]

  let error_to_string = function
    | `AttachmentLimitExceeded _ -> "com.amazonaws.support#AttachmentLimitExceeded"
    | `AttachmentSetExpired _ -> "com.amazonaws.support#AttachmentSetExpired"
    | `AttachmentSetIdNotFound _ -> "com.amazonaws.support#AttachmentSetIdNotFound"
    | `AttachmentSetSizeLimitExceeded _ -> "com.amazonaws.support#AttachmentSetSizeLimitExceeded"
    | `InternalServerError _ -> "com.amazonaws.support#InternalServerError"
    | `CaseIdNotFound _ -> "com.amazonaws.support#CaseIdNotFound"
    | `CaseCreationLimitExceeded _ -> "com.amazonaws.support#CaseCreationLimitExceeded"
    | `AttachmentIdNotFound _ -> "com.amazonaws.support#AttachmentIdNotFound"
    | `DescribeAttachmentLimitExceeded _ -> "com.amazonaws.support#DescribeAttachmentLimitExceeded"
    | `ThrottlingException _ -> "com.amazonaws.support#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AttachmentLimitExceeded" ->
          `AttachmentLimitExceeded
            (Json_deserializers.attachment_limit_exceeded_of_yojson tree path)
      | _, "AttachmentSetExpired" ->
          `AttachmentSetExpired (Json_deserializers.attachment_set_expired_of_yojson tree path)
      | _, "AttachmentSetIdNotFound" ->
          `AttachmentSetIdNotFound
            (Json_deserializers.attachment_set_id_not_found_of_yojson tree path)
      | _, "AttachmentSetSizeLimitExceeded" ->
          `AttachmentSetSizeLimitExceeded
            (Json_deserializers.attachment_set_size_limit_exceeded_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "CaseIdNotFound" ->
          `CaseIdNotFound (Json_deserializers.case_id_not_found_of_yojson tree path)
      | _, "CaseCreationLimitExceeded" ->
          `CaseCreationLimitExceeded
            (Json_deserializers.case_creation_limit_exceeded_of_yojson tree path)
      | _, "AttachmentIdNotFound" ->
          `AttachmentIdNotFound (Json_deserializers.attachment_id_not_found_of_yojson tree path)
      | _, "DescribeAttachmentLimitExceeded" ->
          `DescribeAttachmentLimitExceeded
            (Json_deserializers.describe_attachment_limit_exceeded_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)
end

module AddAttachmentsToSet = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AttachmentLimitExceeded of attachment_limit_exceeded
    | `AttachmentSetExpired of attachment_set_expired
    | `AttachmentSetIdNotFound of attachment_set_id_not_found
    | `AttachmentSetSizeLimitExceeded of attachment_set_size_limit_exceeded
    | `InternalServerError of internal_server_error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : add_attachments_to_set_request) -> [])
      ~input_serializer:(fun (request : add_attachments_to_set_request) ->
        Json_serializers.add_attachments_to_set_request_to_yojson request)
      ~shape_name:"AWSSupport_20130415.AddAttachmentsToSet" ~service
      ~output_deserializer:Json_deserializers.add_attachments_to_set_response_of_yojson
      ~error_deserializer

  let request context (request : add_attachments_to_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : add_attachments_to_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module AddCommunicationToCase = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AttachmentSetExpired of attachment_set_expired
    | `AttachmentSetIdNotFound of attachment_set_id_not_found
    | `CaseIdNotFound of case_id_not_found
    | `InternalServerError of internal_server_error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : add_communication_to_case_request) -> [])
      ~input_serializer:(fun (request : add_communication_to_case_request) ->
        Json_serializers.add_communication_to_case_request_to_yojson request)
      ~shape_name:"AWSSupport_20130415.AddCommunicationToCase" ~service
      ~output_deserializer:Json_deserializers.add_communication_to_case_response_of_yojson
      ~error_deserializer

  let request context (request : add_communication_to_case_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : add_communication_to_case_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateCase = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AttachmentSetExpired of attachment_set_expired
    | `AttachmentSetIdNotFound of attachment_set_id_not_found
    | `CaseCreationLimitExceeded of case_creation_limit_exceeded
    | `InternalServerError of internal_server_error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_case_request) -> [])
      ~input_serializer:(fun (request : create_case_request) ->
        Json_serializers.create_case_request_to_yojson request)
      ~shape_name:"AWSSupport_20130415.CreateCase" ~service
      ~output_deserializer:Json_deserializers.create_case_response_of_yojson ~error_deserializer

  let request context (request : create_case_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_case_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeAttachment = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AttachmentIdNotFound of attachment_id_not_found
    | `DescribeAttachmentLimitExceeded of describe_attachment_limit_exceeded
    | `InternalServerError of internal_server_error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_attachment_request) -> [])
      ~input_serializer:(fun (request : describe_attachment_request) ->
        Json_serializers.describe_attachment_request_to_yojson request)
      ~shape_name:"AWSSupport_20130415.DescribeAttachment" ~service
      ~output_deserializer:Json_deserializers.describe_attachment_response_of_yojson
      ~error_deserializer

  let request context (request : describe_attachment_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_attachment_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeCases = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `CaseIdNotFound of case_id_not_found
    | `InternalServerError of internal_server_error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_cases_request) -> [])
      ~input_serializer:(fun (request : describe_cases_request) ->
        Json_serializers.describe_cases_request_to_yojson request)
      ~shape_name:"AWSSupport_20130415.DescribeCases" ~service
      ~output_deserializer:Json_deserializers.describe_cases_response_of_yojson ~error_deserializer

  let request context (request : describe_cases_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_cases_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_cases_request) (output : describe_cases_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_cases_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_cases_response) =
    match output.cases with Some items -> items | None -> []
end

module DescribeCommunications = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `CaseIdNotFound of case_id_not_found
    | `InternalServerError of internal_server_error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_communications_request) -> [])
      ~input_serializer:(fun (request : describe_communications_request) ->
        Json_serializers.describe_communications_request_to_yojson request)
      ~shape_name:"AWSSupport_20130415.DescribeCommunications" ~service
      ~output_deserializer:Json_deserializers.describe_communications_response_of_yojson
      ~error_deserializer

  let request context (request : describe_communications_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_communications_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_communications_request)
          (output : describe_communications_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_communications_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_communications_response) =
    match output.communications with Some items -> items | None -> []
end

module DescribeCreateCaseOptions = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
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
      ~endpoint_params:(fun (_ : describe_create_case_options_request) -> [])
      ~input_serializer:(fun (request : describe_create_case_options_request) ->
        Json_serializers.describe_create_case_options_request_to_yojson request)
      ~shape_name:"AWSSupport_20130415.DescribeCreateCaseOptions" ~service
      ~output_deserializer:Json_deserializers.describe_create_case_options_response_of_yojson
      ~error_deserializer

  let request context (request : describe_create_case_options_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_create_case_options_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeServices = struct
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `InternalServerError of internal_server_error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_services_request) -> [])
      ~input_serializer:(fun (request : describe_services_request) ->
        Json_serializers.describe_services_request_to_yojson request)
      ~shape_name:"AWSSupport_20130415.DescribeServices" ~service
      ~output_deserializer:Json_deserializers.describe_services_response_of_yojson
      ~error_deserializer

  let request context (request : describe_services_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_services_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeSeverityLevels = struct
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `InternalServerError of internal_server_error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_severity_levels_request) -> [])
      ~input_serializer:(fun (request : describe_severity_levels_request) ->
        Json_serializers.describe_severity_levels_request_to_yojson request)
      ~shape_name:"AWSSupport_20130415.DescribeSeverityLevels" ~service
      ~output_deserializer:Json_deserializers.describe_severity_levels_response_of_yojson
      ~error_deserializer

  let request context (request : describe_severity_levels_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_severity_levels_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeSupportedLanguages = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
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
      ~endpoint_params:(fun (_ : describe_supported_languages_request) -> [])
      ~input_serializer:(fun (request : describe_supported_languages_request) ->
        Json_serializers.describe_supported_languages_request_to_yojson request)
      ~shape_name:"AWSSupport_20130415.DescribeSupportedLanguages" ~service
      ~output_deserializer:Json_deserializers.describe_supported_languages_response_of_yojson
      ~error_deserializer

  let request context (request : describe_supported_languages_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_supported_languages_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeTrustedAdvisorCheckRefreshStatuses = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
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
      ~endpoint_params:(fun (_ : describe_trusted_advisor_check_refresh_statuses_request) -> [])
      ~input_serializer:(fun (request : describe_trusted_advisor_check_refresh_statuses_request) ->
        Json_serializers.describe_trusted_advisor_check_refresh_statuses_request_to_yojson request)
      ~shape_name:"AWSSupport_20130415.DescribeTrustedAdvisorCheckRefreshStatuses" ~service
      ~output_deserializer:
        Json_deserializers.describe_trusted_advisor_check_refresh_statuses_response_of_yojson
      ~error_deserializer

  let request context (request : describe_trusted_advisor_check_refresh_statuses_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : describe_trusted_advisor_check_refresh_statuses_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeTrustedAdvisorCheckResult = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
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
      ~endpoint_params:(fun (_ : describe_trusted_advisor_check_result_request) -> [])
      ~input_serializer:(fun (request : describe_trusted_advisor_check_result_request) ->
        Json_serializers.describe_trusted_advisor_check_result_request_to_yojson request)
      ~shape_name:"AWSSupport_20130415.DescribeTrustedAdvisorCheckResult" ~service
      ~output_deserializer:
        Json_deserializers.describe_trusted_advisor_check_result_response_of_yojson
      ~error_deserializer

  let request context (request : describe_trusted_advisor_check_result_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_trusted_advisor_check_result_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeTrustedAdvisorCheckSummaries = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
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
      ~endpoint_params:(fun (_ : describe_trusted_advisor_check_summaries_request) -> [])
      ~input_serializer:(fun (request : describe_trusted_advisor_check_summaries_request) ->
        Json_serializers.describe_trusted_advisor_check_summaries_request_to_yojson request)
      ~shape_name:"AWSSupport_20130415.DescribeTrustedAdvisorCheckSummaries" ~service
      ~output_deserializer:
        Json_deserializers.describe_trusted_advisor_check_summaries_response_of_yojson
      ~error_deserializer

  let request context (request : describe_trusted_advisor_check_summaries_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_trusted_advisor_check_summaries_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeTrustedAdvisorChecks = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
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
      ~endpoint_params:(fun (_ : describe_trusted_advisor_checks_request) -> [])
      ~input_serializer:(fun (request : describe_trusted_advisor_checks_request) ->
        Json_serializers.describe_trusted_advisor_checks_request_to_yojson request)
      ~shape_name:"AWSSupport_20130415.DescribeTrustedAdvisorChecks" ~service
      ~output_deserializer:Json_deserializers.describe_trusted_advisor_checks_response_of_yojson
      ~error_deserializer

  let request context (request : describe_trusted_advisor_checks_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_trusted_advisor_checks_request) =
    Smaws_Lib.Direct.call context operation request
end

module RefreshTrustedAdvisorCheck = struct
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `InternalServerError of internal_server_error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : refresh_trusted_advisor_check_request) -> [])
      ~input_serializer:(fun (request : refresh_trusted_advisor_check_request) ->
        Json_serializers.refresh_trusted_advisor_check_request_to_yojson request)
      ~shape_name:"AWSSupport_20130415.RefreshTrustedAdvisorCheck" ~service
      ~output_deserializer:Json_deserializers.refresh_trusted_advisor_check_response_of_yojson
      ~error_deserializer

  let request context (request : refresh_trusted_advisor_check_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : refresh_trusted_advisor_check_request) =
    Smaws_Lib.Direct.call context operation request
end

module ResolveCase = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `CaseIdNotFound of case_id_not_found
    | `InternalServerError of internal_server_error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : resolve_case_request) -> [])
      ~input_serializer:(fun (request : resolve_case_request) ->
        Json_serializers.resolve_case_request_to_yojson request)
      ~shape_name:"AWSSupport_20130415.ResolveCase" ~service
      ~output_deserializer:Json_deserializers.resolve_case_response_of_yojson ~error_deserializer

  let request context (request : resolve_case_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : resolve_case_request) =
    Smaws_Lib.Direct.call context operation request
end
