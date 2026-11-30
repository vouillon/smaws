open Smaws_Lib.Json.SerializeHelpers
open Types

let value_to_yojson = string_to_yojson
let values_to_yojson tree = list_to_yojson value_to_yojson tree
let billing_view_arn_to_yojson = string_to_yojson
let billing_view_name_to_yojson = string_to_yojson
let billing_view_description_to_yojson = string_to_yojson

let dimension_to_yojson (x : dimension) =
  match x with LINKED_ACCOUNT -> `String "LINKED_ACCOUNT" | Unknown_value v -> `String v

let dimension_values_to_yojson (x : dimension_values) =
  assoc_to_yojson
    [ ("values", Some (values_to_yojson x.values)); ("key", Some (dimension_to_yojson x.key)) ]

let tag_key_to_yojson = string_to_yojson

let tag_values_to_yojson (x : tag_values) =
  assoc_to_yojson
    [ ("values", Some (values_to_yojson x.values)); ("key", Some (tag_key_to_yojson x.key)) ]

let cost_category_name_to_yojson = string_to_yojson

let cost_category_values_to_yojson (x : cost_category_values) =
  assoc_to_yojson
    [
      ("values", Some (values_to_yojson x.values));
      ("key", Some (cost_category_name_to_yojson x.key));
    ]

let time_range_to_yojson (x : time_range) =
  assoc_to_yojson
    [
      ( "endDateInclusive",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.timestamp_epoch_seconds_to_yojson
          x.end_date_inclusive );
      ( "beginDateInclusive",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.timestamp_epoch_seconds_to_yojson
          x.begin_date_inclusive );
    ]

let expression_to_yojson (x : expression) =
  assoc_to_yojson
    [
      ("timeRange", option_to_yojson time_range_to_yojson x.time_range);
      ("costCategories", option_to_yojson cost_category_values_to_yojson x.cost_categories);
      ("tags", option_to_yojson tag_values_to_yojson x.tags);
      ("dimensions", option_to_yojson dimension_values_to_yojson x.dimensions);
    ]

let update_billing_view_request_to_yojson (x : update_billing_view_request) =
  assoc_to_yojson
    [
      ("dataFilterExpression", option_to_yojson expression_to_yojson x.data_filter_expression);
      ("description", option_to_yojson billing_view_description_to_yojson x.description);
      ("name", option_to_yojson billing_view_name_to_yojson x.name);
      ("arn", Some (billing_view_arn_to_yojson x.arn));
    ]

let resource_arn_to_yojson = string_to_yojson
let resource_tag_key_to_yojson = string_to_yojson
let resource_tag_key_list_to_yojson tree = list_to_yojson resource_tag_key_to_yojson tree

let untag_resource_request_to_yojson (x : untag_resource_request) =
  assoc_to_yojson
    [
      ("resourceTagKeys", Some (resource_tag_key_list_to_yojson x.resource_tag_keys));
      ("resourceArn", Some (resource_arn_to_yojson x.resource_arn));
    ]

let resource_tag_value_to_yojson = string_to_yojson

let resource_tag_to_yojson (x : resource_tag) =
  assoc_to_yojson
    [
      ("value", option_to_yojson resource_tag_value_to_yojson x.value);
      ("key", Some (resource_tag_key_to_yojson x.key));
    ]

let resource_tag_list_to_yojson tree = list_to_yojson resource_tag_to_yojson tree

let tag_resource_request_to_yojson (x : tag_resource_request) =
  assoc_to_yojson
    [
      ("resourceTags", Some (resource_tag_list_to_yojson x.resource_tags));
      ("resourceArn", Some (resource_arn_to_yojson x.resource_arn));
    ]

let search_option_to_yojson (x : search_option) =
  match x with STARTS_WITH -> `String "STARTS_WITH" | Unknown_value v -> `String v

let search_value_to_yojson = string_to_yojson

let string_search_to_yojson (x : string_search) =
  assoc_to_yojson
    [
      ("searchValue", Some (search_value_to_yojson x.search_value));
      ("searchOption", Some (search_option_to_yojson x.search_option));
    ]

let string_searches_to_yojson tree = list_to_yojson string_search_to_yojson tree
let page_token_to_yojson = string_to_yojson

let list_tags_for_resource_request_to_yojson (x : list_tags_for_resource_request) =
  assoc_to_yojson [ ("resourceArn", Some (resource_arn_to_yojson x.resource_arn)) ]

let billing_view_source_views_list_to_yojson tree = list_to_yojson billing_view_arn_to_yojson tree
let billing_views_max_results_to_yojson = int_to_yojson

let list_source_views_for_billing_view_request_to_yojson
    (x : list_source_views_for_billing_view_request) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson page_token_to_yojson x.next_token);
      ("maxResults", option_to_yojson billing_views_max_results_to_yojson x.max_results);
      ("arn", Some (billing_view_arn_to_yojson x.arn));
    ]

let account_id_to_yojson = string_to_yojson

let billing_view_type_to_yojson (x : billing_view_type) =
  match x with
  | BILLING_TRANSFER_SHOWBACK -> `String "BILLING_TRANSFER_SHOWBACK"
  | BILLING_TRANSFER -> `String "BILLING_TRANSFER"
  | CUSTOM -> `String "CUSTOM"
  | BILLING_GROUP -> `String "BILLING_GROUP"
  | PRIMARY -> `String "PRIMARY"
  | Unknown_value v -> `String v

let active_time_range_to_yojson (x : active_time_range) =
  assoc_to_yojson
    [
      ( "activeBeforeInclusive",
        Some
          (Smaws_Lib.Smithy_api.Json_serializers.timestamp_epoch_seconds_to_yojson
             x.active_before_inclusive) );
      ( "activeAfterInclusive",
        Some
          (Smaws_Lib.Smithy_api.Json_serializers.timestamp_epoch_seconds_to_yojson
             x.active_after_inclusive) );
    ]

let billing_view_arn_list_to_yojson tree = list_to_yojson billing_view_arn_to_yojson tree
let billing_view_type_list_to_yojson tree = list_to_yojson billing_view_type_to_yojson tree

let list_billing_views_request_to_yojson (x : list_billing_views_request) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson page_token_to_yojson x.next_token);
      ("maxResults", option_to_yojson billing_views_max_results_to_yojson x.max_results);
      ("sourceAccountId", option_to_yojson account_id_to_yojson x.source_account_id);
      ("ownerAccountId", option_to_yojson account_id_to_yojson x.owner_account_id);
      ("names", option_to_yojson string_searches_to_yojson x.names);
      ("billingViewTypes", option_to_yojson billing_view_type_list_to_yojson x.billing_view_types);
      ("arns", option_to_yojson billing_view_arn_list_to_yojson x.arns);
      ("activeTimeRange", option_to_yojson active_time_range_to_yojson x.active_time_range);
    ]

let get_resource_policy_request_to_yojson (x : get_resource_policy_request) =
  assoc_to_yojson [ ("resourceArn", Some (resource_arn_to_yojson x.resource_arn)) ]

let get_billing_view_request_to_yojson (x : get_billing_view_request) =
  assoc_to_yojson [ ("arn", Some (billing_view_arn_to_yojson x.arn)) ]

let disassociate_source_views_request_to_yojson (x : disassociate_source_views_request) =
  assoc_to_yojson
    [
      ("sourceViews", Some (billing_view_source_views_list_to_yojson x.source_views));
      ("arn", Some (billing_view_arn_to_yojson x.arn));
    ]

let delete_billing_view_request_to_yojson (x : delete_billing_view_request) =
  assoc_to_yojson
    [
      ("force", option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.boolean__to_yojson x.force);
      ("arn", Some (billing_view_arn_to_yojson x.arn));
    ]

let client_token_to_yojson = string_to_yojson

let create_billing_view_request_to_yojson (x : create_billing_view_request) =
  assoc_to_yojson
    [
      ("resourceTags", option_to_yojson resource_tag_list_to_yojson x.resource_tags);
      ( "clientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("dataFilterExpression", option_to_yojson expression_to_yojson x.data_filter_expression);
      ("sourceViews", Some (billing_view_source_views_list_to_yojson x.source_views));
      ("description", option_to_yojson billing_view_description_to_yojson x.description);
      ("name", Some (billing_view_name_to_yojson x.name));
    ]

let associate_source_views_request_to_yojson (x : associate_source_views_request) =
  assoc_to_yojson
    [
      ("sourceViews", Some (billing_view_source_views_list_to_yojson x.source_views));
      ("arn", Some (billing_view_arn_to_yojson x.arn));
    ]
