open Smaws_Lib.Json.SerializeHelpers
open Types

let rescore_execution_plan_id_to_yojson = string_to_yojson
let rescore_execution_plan_name_to_yojson = string_to_yojson
let description_to_yojson = string_to_yojson
let rescore_capacity_unit_to_yojson = int_to_yojson

let capacity_units_configuration_to_yojson (x : capacity_units_configuration) =
  assoc_to_yojson
    [ ("RescoreCapacityUnits", Some (rescore_capacity_unit_to_yojson x.rescore_capacity_units)) ]

let update_rescore_execution_plan_request_to_yojson (x : update_rescore_execution_plan_request) =
  assoc_to_yojson
    [
      ("CapacityUnits", option_to_yojson capacity_units_configuration_to_yojson x.capacity_units);
      ("Description", option_to_yojson description_to_yojson x.description);
      ("Name", option_to_yojson rescore_execution_plan_name_to_yojson x.name);
      ("Id", Some (rescore_execution_plan_id_to_yojson x.id));
    ]

let amazon_resource_name_to_yojson = string_to_yojson
let tag_key_to_yojson = string_to_yojson
let tag_key_list_to_yojson tree = list_to_yojson tag_key_to_yojson tree

let untag_resource_request_to_yojson (x : untag_resource_request) =
  assoc_to_yojson
    [
      ("TagKeys", Some (tag_key_list_to_yojson x.tag_keys));
      ("ResourceARN", Some (amazon_resource_name_to_yojson x.resource_ar_n));
    ]

let tokens_to_yojson = string_to_yojson
let title_tokens_list_to_yojson tree = list_to_yojson tokens_to_yojson tree
let tag_value_to_yojson = string_to_yojson

let tag_to_yojson (x : tag) =
  assoc_to_yojson
    [ ("Value", Some (tag_value_to_yojson x.value)); ("Key", Some (tag_key_to_yojson x.key)) ]

let tag_list_to_yojson tree = list_to_yojson tag_to_yojson tree

let tag_resource_request_to_yojson (x : tag_resource_request) =
  assoc_to_yojson
    [
      ("Tags", Some (tag_list_to_yojson x.tags));
      ("ResourceARN", Some (amazon_resource_name_to_yojson x.resource_ar_n));
    ]

let search_query_to_yojson = string_to_yojson
let document_id_to_yojson = string_to_yojson
let float__to_yojson = float_to_yojson
let group_id_to_yojson = string_to_yojson
let document_title_to_yojson = string_to_yojson
let document_body_to_yojson = string_to_yojson
let body_tokens_list_to_yojson tree = list_to_yojson tokens_to_yojson tree

let document_to_yojson (x : document) =
  assoc_to_yojson
    [
      ("OriginalScore", Some (float__to_yojson x.original_score));
      ("TokenizedBody", option_to_yojson body_tokens_list_to_yojson x.tokenized_body);
      ("TokenizedTitle", option_to_yojson title_tokens_list_to_yojson x.tokenized_title);
      ("Body", option_to_yojson document_body_to_yojson x.body);
      ("Title", option_to_yojson document_title_to_yojson x.title);
      ("GroupId", option_to_yojson group_id_to_yojson x.group_id);
      ("Id", Some (document_id_to_yojson x.id));
    ]

let document_list_to_yojson tree = list_to_yojson document_to_yojson tree

let rescore_request_to_yojson (x : rescore_request) =
  assoc_to_yojson
    [
      ("Documents", Some (document_list_to_yojson x.documents));
      ("SearchQuery", Some (search_query_to_yojson x.search_query));
      ( "RescoreExecutionPlanId",
        Some (rescore_execution_plan_id_to_yojson x.rescore_execution_plan_id) );
    ]

let next_token_to_yojson = string_to_yojson
let max_results_integer_for_list_rescore_execution_plans_request_to_yojson = int_to_yojson

let list_tags_for_resource_request_to_yojson (x : list_tags_for_resource_request) =
  assoc_to_yojson [ ("ResourceARN", Some (amazon_resource_name_to_yojson x.resource_ar_n)) ]

let list_rescore_execution_plans_request_to_yojson (x : list_rescore_execution_plans_request) =
  assoc_to_yojson
    [
      ( "MaxResults",
        option_to_yojson max_results_integer_for_list_rescore_execution_plans_request_to_yojson
          x.max_results );
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
    ]

let describe_rescore_execution_plan_request_to_yojson (x : describe_rescore_execution_plan_request)
    =
  assoc_to_yojson [ ("Id", Some (rescore_execution_plan_id_to_yojson x.id)) ]

let delete_rescore_execution_plan_request_to_yojson (x : delete_rescore_execution_plan_request) =
  assoc_to_yojson [ ("Id", Some (rescore_execution_plan_id_to_yojson x.id)) ]

let client_token_name_to_yojson = string_to_yojson

let create_rescore_execution_plan_request_to_yojson (x : create_rescore_execution_plan_request) =
  assoc_to_yojson
    [
      ( "ClientToken",
        Some
          (client_token_name_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ("CapacityUnits", option_to_yojson capacity_units_configuration_to_yojson x.capacity_units);
      ("Description", option_to_yojson description_to_yojson x.description);
      ("Name", Some (rescore_execution_plan_name_to_yojson x.name));
    ]
