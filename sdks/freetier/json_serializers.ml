open Smaws_Lib.Json.SerializeHelpers
open Types

let value_to_yojson = string_to_yojson
let values_to_yojson tree = list_to_yojson value_to_yojson tree

let account_plan_type_to_yojson (x : account_plan_type) =
  match x with PAID -> `String "PAID" | FREE -> `String "FREE" | Unknown_value v -> `String v

let upgrade_account_plan_request_to_yojson (x : upgrade_account_plan_request) =
  assoc_to_yojson [ ("accountPlanType", Some (account_plan_type_to_yojson x.account_plan_type)) ]

let next_page_token_to_yojson = string_to_yojson
let max_results_to_yojson = int_to_yojson

let match_option_to_yojson (x : match_option) =
  match x with
  | GREATER_THAN_OR_EQUAL -> `String "GREATER_THAN_OR_EQUAL"
  | CONTAINS -> `String "CONTAINS"
  | ENDS_WITH -> `String "ENDS_WITH"
  | STARTS_WITH -> `String "STARTS_WITH"
  | EQUALS -> `String "EQUALS"
  | Unknown_value v -> `String v

let match_options_to_yojson tree = list_to_yojson match_option_to_yojson tree
let activity_id_to_yojson = string_to_yojson

let activity_status_to_yojson (x : activity_status) =
  match x with
  | EXPIRING -> `String "EXPIRING"
  | COMPLETED -> `String "COMPLETED"
  | IN_PROGRESS -> `String "IN_PROGRESS"
  | NOT_STARTED -> `String "NOT_STARTED"
  | Unknown_value v -> `String v

let filter_activity_statuses_to_yojson tree = list_to_yojson activity_status_to_yojson tree

let language_code_to_yojson (x : language_code) =
  match x with
  | TR_TR -> `String "tr-TR"
  | ZH_TW -> `String "zh-TW"
  | ZH_CN -> `String "zh-CN"
  | KO_KR -> `String "ko-KR"
  | PT_PT -> `String "pt-PT"
  | IT_IT -> `String "it-IT"
  | JA_JP -> `String "ja-JP"
  | FR_FR -> `String "fr-FR"
  | ES_ES -> `String "es-ES"
  | DE_DE -> `String "de-DE"
  | ID_ID -> `String "id-ID"
  | EN_GB -> `String "en-GB"
  | EN_US -> `String "en-US"
  | Unknown_value v -> `String v

let list_account_activities_request_to_yojson (x : list_account_activities_request) =
  assoc_to_yojson
    [
      ("languageCode", option_to_yojson language_code_to_yojson x.language_code);
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson next_page_token_to_yojson x.next_token);
      ( "filterActivityStatuses",
        option_to_yojson filter_activity_statuses_to_yojson x.filter_activity_statuses );
    ]

let dimension_to_yojson (x : dimension) =
  match x with
  | USAGE_PERCENTAGE -> `String "USAGE_PERCENTAGE"
  | DESCRIPTION -> `String "DESCRIPTION"
  | FREE_TIER_TYPE -> `String "FREE_TIER_TYPE"
  | REGION -> `String "REGION"
  | USAGE_TYPE -> `String "USAGE_TYPE"
  | OPERATION -> `String "OPERATION"
  | SERVICE -> `String "SERVICE"
  | Unknown_value v -> `String v

let dimension_values_to_yojson (x : dimension_values) =
  assoc_to_yojson
    [
      ("MatchOptions", Some (match_options_to_yojson x.match_options));
      ("Values", Some (values_to_yojson x.values));
      ("Key", Some (dimension_to_yojson x.key));
    ]

let rec expression_to_yojson (x : expression) =
  assoc_to_yojson
    [
      ("Dimensions", option_to_yojson dimension_values_to_yojson x.dimensions);
      ("Not", option_to_yojson expression_to_yojson x.not);
      ("And", option_to_yojson expressions_to_yojson x.and_);
      ("Or", option_to_yojson expressions_to_yojson x.\#or);
    ]

and expressions_to_yojson tree = list_to_yojson expression_to_yojson tree

let get_free_tier_usage_request_to_yojson (x : get_free_tier_usage_request) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson next_page_token_to_yojson x.next_token);
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("filter", option_to_yojson expression_to_yojson x.filter);
    ]

let get_account_plan_state_request_to_yojson = unit_to_yojson

let get_account_activity_request_to_yojson (x : get_account_activity_request) =
  assoc_to_yojson
    [
      ("languageCode", option_to_yojson language_code_to_yojson x.language_code);
      ("activityId", Some (activity_id_to_yojson x.activity_id));
    ]
