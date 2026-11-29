open Smaws_Lib.Json.SerializeHelpers
open Types

let filter_name_to_yojson (x : filter_name) =
  match x with
  | TYPE -> `String "TYPE"
  | SEVERITY -> `String "SEVERITY"
  | FEATURE -> `String "FEATURE"
  | Unknown_value v -> `String v

let match_option_to_yojson (x : match_option) =
  match x with
  | NOT_EQUALS -> `String "NOT_EQUALS"
  | EQUALS -> `String "EQUALS"
  | Unknown_value v -> `String v

let filter_value_to_yojson = string_to_yojson
let filter_values_to_yojson tree = list_to_yojson filter_value_to_yojson tree

let action_filter_to_yojson (x : action_filter) =
  assoc_to_yojson
    [
      ("values", Some (filter_values_to_yojson x.values));
      ("matchOption", Some (match_option_to_yojson x.match_option));
      ("key", Some (filter_name_to_yojson x.key));
    ]

let action_filter_list_to_yojson tree = list_to_yojson action_filter_to_yojson tree

let request_filter_to_yojson (x : request_filter) =
  assoc_to_yojson [ ("actions", option_to_yojson action_filter_list_to_yojson x.actions) ]

let next_token_to_yojson = string_to_yojson
let max_results_to_yojson = int_to_yojson

let list_recommended_actions_request_to_yojson (x : list_recommended_actions_request) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("filter", option_to_yojson request_filter_to_yojson x.filter);
    ]
