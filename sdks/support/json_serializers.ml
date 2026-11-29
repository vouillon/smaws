open Smaws_Lib.Json.SerializeHelpers
open Types

let validated_service_code_to_yojson = string_to_yojson
let validated_issue_type_string_to_yojson = string_to_yojson
let validated_category_code_to_yojson = string_to_yojson
let string__to_yojson = string_to_yojson
let string_list_to_yojson tree = list_to_yojson (nullable_to_yojson string__to_yojson) tree
let language_to_yojson = string_to_yojson
let subject_to_yojson = string_to_yojson
let severity_code_to_yojson = string_to_yojson
let category_code_to_yojson = string_to_yojson
let service_code2_to_yojson = string_to_yojson
let service_code_list_to_yojson tree = list_to_yojson service_code2_to_yojson tree
let case_id_to_yojson = string_to_yojson

let resolve_case_request_to_yojson (x : resolve_case_request) =
  assoc_to_yojson [ ("caseId", option_to_yojson case_id_to_yojson x.case_id) ]

let refresh_trusted_advisor_check_request_to_yojson (x : refresh_trusted_advisor_check_request) =
  assoc_to_yojson [ ("checkId", Some (string__to_yojson x.check_id)) ]

let attachment_id_to_yojson = string_to_yojson
let file_name_to_yojson = string_to_yojson
let next_token_to_yojson = string_to_yojson
let max_results_to_yojson = int_to_yojson
let issue_type_to_yojson = string_to_yojson
let include_resolved_cases_to_yojson = bool_to_yojson
let include_communications_to_yojson = bool_to_yojson
let display_id_to_yojson = string_to_yojson

let describe_trusted_advisor_checks_request_to_yojson (x : describe_trusted_advisor_checks_request)
    =
  assoc_to_yojson [ ("language", Some (string__to_yojson x.language)) ]

let describe_trusted_advisor_check_summaries_request_to_yojson
    (x : describe_trusted_advisor_check_summaries_request) =
  assoc_to_yojson [ ("checkIds", Some (string_list_to_yojson x.check_ids)) ]

let describe_trusted_advisor_check_result_request_to_yojson
    (x : describe_trusted_advisor_check_result_request) =
  assoc_to_yojson
    [
      ("language", option_to_yojson string__to_yojson x.language);
      ("checkId", Some (string__to_yojson x.check_id));
    ]

let describe_trusted_advisor_check_refresh_statuses_request_to_yojson
    (x : describe_trusted_advisor_check_refresh_statuses_request) =
  assoc_to_yojson [ ("checkIds", Some (string_list_to_yojson x.check_ids)) ]

let describe_supported_languages_request_to_yojson (x : describe_supported_languages_request) =
  assoc_to_yojson
    [
      ("categoryCode", Some (validated_category_code_to_yojson x.category_code));
      ("serviceCode", Some (validated_service_code_to_yojson x.service_code));
      ("issueType", Some (validated_issue_type_string_to_yojson x.issue_type));
    ]

let describe_severity_levels_request_to_yojson (x : describe_severity_levels_request) =
  assoc_to_yojson [ ("language", option_to_yojson language_to_yojson x.language) ]

let describe_services_request_to_yojson (x : describe_services_request) =
  assoc_to_yojson
    [
      ("language", option_to_yojson language_to_yojson x.language);
      ("serviceCodeList", option_to_yojson service_code_list_to_yojson x.service_code_list);
    ]

let describe_create_case_options_request_to_yojson (x : describe_create_case_options_request) =
  assoc_to_yojson
    [
      ("categoryCode", Some (category_code_to_yojson x.category_code));
      ("language", Some (language_to_yojson x.language));
      ("serviceCode", Some (service_code2_to_yojson x.service_code));
      ("issueType", Some (issue_type_to_yojson x.issue_type));
    ]

let before_time_to_yojson = string_to_yojson
let after_time_to_yojson = string_to_yojson

let describe_communications_request_to_yojson (x : describe_communications_request) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("afterTime", option_to_yojson after_time_to_yojson x.after_time);
      ("beforeTime", option_to_yojson before_time_to_yojson x.before_time);
      ("caseId", Some (case_id_to_yojson x.case_id));
    ]

let cc_email_address_to_yojson = string_to_yojson
let cc_email_address_list_to_yojson tree = list_to_yojson cc_email_address_to_yojson tree
let case_id_list_to_yojson tree = list_to_yojson case_id_to_yojson tree

let describe_cases_request_to_yojson (x : describe_cases_request) =
  assoc_to_yojson
    [
      ( "includeCommunications",
        option_to_yojson include_communications_to_yojson x.include_communications );
      ("language", option_to_yojson language_to_yojson x.language);
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ( "includeResolvedCases",
        option_to_yojson include_resolved_cases_to_yojson x.include_resolved_cases );
      ("beforeTime", option_to_yojson before_time_to_yojson x.before_time);
      ("afterTime", option_to_yojson after_time_to_yojson x.after_time);
      ("displayId", option_to_yojson display_id_to_yojson x.display_id);
      ("caseIdList", option_to_yojson case_id_list_to_yojson x.case_id_list);
    ]

let data_to_yojson = blob_to_yojson

let attachment_to_yojson (x : attachment) =
  assoc_to_yojson
    [
      ("data", option_to_yojson data_to_yojson x.data);
      ("fileName", option_to_yojson file_name_to_yojson x.file_name);
    ]

let describe_attachment_request_to_yojson (x : describe_attachment_request) =
  assoc_to_yojson [ ("attachmentId", Some (attachment_id_to_yojson x.attachment_id)) ]

let communication_body_to_yojson = string_to_yojson
let attachment_set_id_to_yojson = string_to_yojson

let create_case_request_to_yojson (x : create_case_request) =
  assoc_to_yojson
    [
      ("attachmentSetId", option_to_yojson attachment_set_id_to_yojson x.attachment_set_id);
      ("issueType", option_to_yojson issue_type_to_yojson x.issue_type);
      ("language", option_to_yojson language_to_yojson x.language);
      ("ccEmailAddresses", option_to_yojson cc_email_address_list_to_yojson x.cc_email_addresses);
      ("communicationBody", Some (communication_body_to_yojson x.communication_body));
      ("categoryCode", option_to_yojson category_code_to_yojson x.category_code);
      ("severityCode", option_to_yojson severity_code_to_yojson x.severity_code);
      ("serviceCode", option_to_yojson service_code2_to_yojson x.service_code);
      ("subject", Some (subject_to_yojson x.subject));
    ]

let attachments_to_yojson tree = list_to_yojson attachment_to_yojson tree

let add_communication_to_case_request_to_yojson (x : add_communication_to_case_request) =
  assoc_to_yojson
    [
      ("attachmentSetId", option_to_yojson attachment_set_id_to_yojson x.attachment_set_id);
      ("ccEmailAddresses", option_to_yojson cc_email_address_list_to_yojson x.cc_email_addresses);
      ("communicationBody", Some (communication_body_to_yojson x.communication_body));
      ("caseId", option_to_yojson case_id_to_yojson x.case_id);
    ]

let add_attachments_to_set_request_to_yojson (x : add_attachments_to_set_request) =
  assoc_to_yojson
    [
      ("attachments", Some (attachments_to_yojson x.attachments));
      ("attachmentSetId", option_to_yojson attachment_set_id_to_yojson x.attachment_set_id);
    ]
