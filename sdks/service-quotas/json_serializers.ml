open Smaws_Lib.Json.SerializeHelpers
open Types

let opt_in_type_to_yojson (x : opt_in_type) =
  match x with
  | NotifyAndAdjust -> `String "NotifyAndAdjust"
  | NotifyOnly -> `String "NotifyOnly"
  | Unknown_value v -> `String v

let amazon_resource_name_to_yojson = string_to_yojson
let excluded_limit_to_yojson = string_to_yojson
let excluded_quota_list_to_yojson tree = list_to_yojson excluded_limit_to_yojson tree
let excluded_service_to_yojson = string_to_yojson

let exclusion_list_to_yojson tree =
  map_to_yojson excluded_service_to_yojson excluded_quota_list_to_yojson tree

let update_auto_management_request_to_yojson (x : update_auto_management_request) =
  assoc_to_yojson
    [
      ("ExclusionList", option_to_yojson exclusion_list_to_yojson x.exclusion_list);
      ("NotificationArn", option_to_yojson amazon_resource_name_to_yojson x.notification_arn);
      ("OptInType", option_to_yojson opt_in_type_to_yojson x.opt_in_type);
    ]

let tag_key_to_yojson = string_to_yojson
let input_tag_keys_to_yojson tree = list_to_yojson tag_key_to_yojson tree

let untag_resource_request_to_yojson (x : untag_resource_request) =
  assoc_to_yojson
    [
      ("TagKeys", Some (input_tag_keys_to_yojson x.tag_keys));
      ("ResourceARN", Some (amazon_resource_name_to_yojson x.resource_ar_n));
    ]

let tag_value_to_yojson = string_to_yojson

let tag_to_yojson (x : tag) =
  assoc_to_yojson
    [ ("Value", Some (tag_value_to_yojson x.value)); ("Key", Some (tag_key_to_yojson x.key)) ]

let input_tags_to_yojson tree = list_to_yojson tag_to_yojson tree

let tag_resource_request_to_yojson (x : tag_resource_request) =
  assoc_to_yojson
    [
      ("Tags", Some (input_tags_to_yojson x.tags));
      ("ResourceARN", Some (amazon_resource_name_to_yojson x.resource_ar_n));
    ]

let support_case_allowed_to_yojson = bool_to_yojson
let stop_auto_management_request_to_yojson = unit_to_yojson
let report_id_to_yojson = string_to_yojson
let start_quota_utilization_report_request_to_yojson = unit_to_yojson

let opt_in_level_to_yojson (x : opt_in_level) =
  match x with ACCOUNT -> `String "ACCOUNT" | Unknown_value v -> `String v

let start_auto_management_request_to_yojson (x : start_auto_management_request) =
  assoc_to_yojson
    [
      ("ExclusionList", option_to_yojson exclusion_list_to_yojson x.exclusion_list);
      ("NotificationArn", option_to_yojson amazon_resource_name_to_yojson x.notification_arn);
      ("OptInType", Some (opt_in_type_to_yojson x.opt_in_type));
      ("OptInLevel", Some (opt_in_level_to_yojson x.opt_in_level));
    ]

let request_id_to_yojson = string_to_yojson
let service_code_to_yojson = string_to_yojson
let quota_code_to_yojson = string_to_yojson
let quota_value_to_yojson = double_to_yojson

let request_status_to_yojson (x : request_status) =
  match x with
  | INVALID_REQUEST -> `String "INVALID_REQUEST"
  | NOT_APPROVED -> `String "NOT_APPROVED"
  | CASE_CLOSED -> `String "CASE_CLOSED"
  | DENIED -> `String "DENIED"
  | APPROVED -> `String "APPROVED"
  | CASE_OPENED -> `String "CASE_OPENED"
  | PENDING -> `String "PENDING"
  | Unknown_value v -> `String v

let applied_level_enum_to_yojson (x : applied_level_enum) =
  match x with
  | ALL -> `String "ALL"
  | RESOURCE -> `String "RESOURCE"
  | ACCOUNT -> `String "ACCOUNT"
  | Unknown_value v -> `String v

let quota_context_id_to_yojson = string_to_yojson

let request_service_quota_increase_request_to_yojson (x : request_service_quota_increase_request) =
  assoc_to_yojson
    [
      ("SupportCaseAllowed", option_to_yojson support_case_allowed_to_yojson x.support_case_allowed);
      ("ContextId", option_to_yojson quota_context_id_to_yojson x.context_id);
      ("DesiredValue", Some (quota_value_to_yojson x.desired_value));
      ("QuotaCode", Some (quota_code_to_yojson x.quota_code));
      ("ServiceCode", Some (service_code_to_yojson x.service_code));
    ]

let aws_region_to_yojson = string_to_yojson

let put_service_quota_increase_request_into_template_request_to_yojson
    (x : put_service_quota_increase_request_into_template_request) =
  assoc_to_yojson
    [
      ("DesiredValue", Some (quota_value_to_yojson x.desired_value));
      ("AwsRegion", Some (aws_region_to_yojson x.aws_region));
      ("ServiceCode", Some (service_code_to_yojson x.service_code));
      ("QuotaCode", Some (quota_code_to_yojson x.quota_code));
    ]

let list_tags_for_resource_request_to_yojson (x : list_tags_for_resource_request) =
  assoc_to_yojson [ ("ResourceARN", Some (amazon_resource_name_to_yojson x.resource_ar_n)) ]

let next_token_to_yojson = string_to_yojson
let max_results_to_yojson = int_to_yojson

let list_services_request_to_yojson (x : list_services_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
    ]

let list_service_quotas_request_to_yojson (x : list_service_quotas_request) =
  assoc_to_yojson
    [
      ("QuotaAppliedAtLevel", option_to_yojson applied_level_enum_to_yojson x.quota_applied_at_level);
      ("QuotaCode", option_to_yojson quota_code_to_yojson x.quota_code);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("ServiceCode", Some (service_code_to_yojson x.service_code));
    ]

let list_service_quota_increase_requests_in_template_request_to_yojson
    (x : list_service_quota_increase_requests_in_template_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("AwsRegion", option_to_yojson aws_region_to_yojson x.aws_region);
      ("ServiceCode", option_to_yojson service_code_to_yojson x.service_code);
    ]

let list_requested_service_quota_change_history_by_quota_request_to_yojson
    (x : list_requested_service_quota_change_history_by_quota_request) =
  assoc_to_yojson
    [
      ( "QuotaRequestedAtLevel",
        option_to_yojson applied_level_enum_to_yojson x.quota_requested_at_level );
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("Status", option_to_yojson request_status_to_yojson x.status);
      ("QuotaCode", Some (quota_code_to_yojson x.quota_code));
      ("ServiceCode", Some (service_code_to_yojson x.service_code));
    ]

let list_requested_service_quota_change_history_request_to_yojson
    (x : list_requested_service_quota_change_history_request) =
  assoc_to_yojson
    [
      ( "QuotaRequestedAtLevel",
        option_to_yojson applied_level_enum_to_yojson x.quota_requested_at_level );
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("Status", option_to_yojson request_status_to_yojson x.status);
      ("ServiceCode", option_to_yojson service_code_to_yojson x.service_code);
    ]

let list_aws_default_service_quotas_request_to_yojson (x : list_aws_default_service_quotas_request)
    =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("ServiceCode", Some (service_code_to_yojson x.service_code));
    ]

let get_service_quota_increase_request_from_template_request_to_yojson
    (x : get_service_quota_increase_request_from_template_request) =
  assoc_to_yojson
    [
      ("AwsRegion", Some (aws_region_to_yojson x.aws_region));
      ("QuotaCode", Some (quota_code_to_yojson x.quota_code));
      ("ServiceCode", Some (service_code_to_yojson x.service_code));
    ]

let get_service_quota_request_to_yojson (x : get_service_quota_request) =
  assoc_to_yojson
    [
      ("ContextId", option_to_yojson quota_context_id_to_yojson x.context_id);
      ("QuotaCode", Some (quota_code_to_yojson x.quota_code));
      ("ServiceCode", Some (service_code_to_yojson x.service_code));
    ]

let get_requested_service_quota_change_request_to_yojson
    (x : get_requested_service_quota_change_request) =
  assoc_to_yojson [ ("RequestId", Some (request_id_to_yojson x.request_id)) ]

let max_results_utilization_to_yojson = int_to_yojson

let get_quota_utilization_report_request_to_yojson (x : get_quota_utilization_report_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_utilization_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("ReportId", Some (report_id_to_yojson x.report_id));
    ]

let get_aws_default_service_quota_request_to_yojson (x : get_aws_default_service_quota_request) =
  assoc_to_yojson
    [
      ("QuotaCode", Some (quota_code_to_yojson x.quota_code));
      ("ServiceCode", Some (service_code_to_yojson x.service_code));
    ]

let get_auto_management_configuration_request_to_yojson = unit_to_yojson
let get_association_for_service_quota_template_request_to_yojson = unit_to_yojson
let disassociate_service_quota_template_request_to_yojson = unit_to_yojson

let delete_service_quota_increase_request_from_template_request_to_yojson
    (x : delete_service_quota_increase_request_from_template_request) =
  assoc_to_yojson
    [
      ("AwsRegion", Some (aws_region_to_yojson x.aws_region));
      ("QuotaCode", Some (quota_code_to_yojson x.quota_code));
      ("ServiceCode", Some (service_code_to_yojson x.service_code));
    ]

let create_support_case_request_to_yojson (x : create_support_case_request) =
  assoc_to_yojson [ ("RequestId", Some (request_id_to_yojson x.request_id)) ]

let associate_service_quota_template_request_to_yojson = unit_to_yojson
