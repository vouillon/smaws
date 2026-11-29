open Smaws_Lib.Json.SerializeHelpers
open Types

let resource_ar_n_to_yojson = string_to_yojson
let resource_arn_list_for_tag_untag_to_yojson tree = list_to_yojson resource_ar_n_to_yojson tree
let tag_key_to_yojson = string_to_yojson
let tag_key_list_for_untag_to_yojson tree = list_to_yojson tag_key_to_yojson tree

let untag_resources_input_to_yojson (x : untag_resources_input) =
  assoc_to_yojson
    [
      ("TagKeys", Some (tag_key_list_for_untag_to_yojson x.tag_keys));
      ("ResourceARNList", Some (resource_arn_list_for_tag_untag_to_yojson x.resource_arn_list));
    ]

let target_id_to_yojson = string_to_yojson
let target_id_filter_list_to_yojson tree = list_to_yojson target_id_to_yojson tree
let tags_per_page_to_yojson = int_to_yojson
let tag_value_to_yojson = string_to_yojson
let tag_value_list_to_yojson tree = list_to_yojson tag_value_to_yojson tree
let tag_map_to_yojson tree = map_to_yojson tag_key_to_yojson tag_value_to_yojson tree

let tag_resources_input_to_yojson (x : tag_resources_input) =
  assoc_to_yojson
    [
      ("Tags", Some (tag_map_to_yojson x.tags));
      ("ResourceARNList", Some (resource_arn_list_for_tag_untag_to_yojson x.resource_arn_list));
    ]

let tag_key_filter_list_to_yojson tree = list_to_yojson tag_key_to_yojson tree

let tag_filter_to_yojson (x : tag_filter) =
  assoc_to_yojson
    [
      ("Values", option_to_yojson tag_value_list_to_yojson x.values);
      ("Key", option_to_yojson tag_key_to_yojson x.key);
    ]

let tag_filter_list_to_yojson tree = list_to_yojson tag_filter_to_yojson tree
let region_to_yojson = string_to_yojson
let amazon_resource_type_to_yojson = string_to_yojson
let s3_bucket_to_yojson = string_to_yojson

let start_report_creation_input_to_yojson (x : start_report_creation_input) =
  assoc_to_yojson [ ("S3Bucket", Some (s3_bucket_to_yojson x.s3_bucket)) ]

let resources_per_page_to_yojson = int_to_yojson
let resource_type_filter_list_to_yojson tree = list_to_yojson amazon_resource_type_to_yojson tree
let pagination_token_to_yojson = string_to_yojson
let max_results_for_list_required_tags_to_yojson = int_to_yojson

let list_required_tags_input_to_yojson (x : list_required_tags_input) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_for_list_required_tags_to_yojson x.max_results);
      ("NextToken", option_to_yojson pagination_token_to_yojson x.next_token);
    ]

let get_tag_values_input_to_yojson (x : get_tag_values_input) =
  assoc_to_yojson
    [
      ("Key", Some (tag_key_to_yojson x.key));
      ("PaginationToken", option_to_yojson pagination_token_to_yojson x.pagination_token);
    ]

let get_tag_keys_input_to_yojson (x : get_tag_keys_input) =
  assoc_to_yojson
    [ ("PaginationToken", option_to_yojson pagination_token_to_yojson x.pagination_token) ]

let include_compliance_details_to_yojson = bool_to_yojson
let exclude_compliant_resources_to_yojson = bool_to_yojson
let resource_arn_list_for_get_to_yojson tree = list_to_yojson resource_ar_n_to_yojson tree

let get_resources_input_to_yojson (x : get_resources_input) =
  assoc_to_yojson
    [
      ("ResourceARNList", option_to_yojson resource_arn_list_for_get_to_yojson x.resource_arn_list);
      ( "ExcludeCompliantResources",
        option_to_yojson exclude_compliant_resources_to_yojson x.exclude_compliant_resources );
      ( "IncludeComplianceDetails",
        option_to_yojson include_compliance_details_to_yojson x.include_compliance_details );
      ( "ResourceTypeFilters",
        option_to_yojson resource_type_filter_list_to_yojson x.resource_type_filters );
      ("TagsPerPage", option_to_yojson tags_per_page_to_yojson x.tags_per_page);
      ("ResourcesPerPage", option_to_yojson resources_per_page_to_yojson x.resources_per_page);
      ("TagFilters", option_to_yojson tag_filter_list_to_yojson x.tag_filters);
      ("PaginationToken", option_to_yojson pagination_token_to_yojson x.pagination_token);
    ]

let region_filter_list_to_yojson tree = list_to_yojson region_to_yojson tree

let group_by_attribute_to_yojson (x : group_by_attribute) =
  match x with
  | RESOURCE_TYPE -> `String "RESOURCE_TYPE"
  | REGION -> `String "REGION"
  | TARGET_ID -> `String "TARGET_ID"
  | Unknown_value v -> `String v

let group_by_to_yojson tree = list_to_yojson group_by_attribute_to_yojson tree
let max_results_get_compliance_summary_to_yojson = int_to_yojson

let get_compliance_summary_input_to_yojson (x : get_compliance_summary_input) =
  assoc_to_yojson
    [
      ("PaginationToken", option_to_yojson pagination_token_to_yojson x.pagination_token);
      ("MaxResults", option_to_yojson max_results_get_compliance_summary_to_yojson x.max_results);
      ("GroupBy", option_to_yojson group_by_to_yojson x.group_by);
      ("TagKeyFilters", option_to_yojson tag_key_filter_list_to_yojson x.tag_key_filters);
      ( "ResourceTypeFilters",
        option_to_yojson resource_type_filter_list_to_yojson x.resource_type_filters );
      ("RegionFilters", option_to_yojson region_filter_list_to_yojson x.region_filters);
      ("TargetIdFilters", option_to_yojson target_id_filter_list_to_yojson x.target_id_filters);
    ]

let describe_report_creation_input_to_yojson = unit_to_yojson
