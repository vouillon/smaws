open Smaws_Lib.Json.SerializeHelpers
open Types

let product_code_to_yojson = string_to_yojson
let page_size_integer_to_yojson = int_to_yojson
let non_empty_string_to_yojson = string_to_yojson
let filter_value_to_yojson = string_to_yojson
let filter_value_list_to_yojson tree = list_to_yojson filter_value_to_yojson tree

let get_entitlement_filter_name_to_yojson (x : get_entitlement_filter_name) =
  match x with
  | LICENSE_ARN -> `String "LICENSE_ARN"
  | CUSTOMER_AWS_ACCOUNT_ID -> `String "CUSTOMER_AWS_ACCOUNT_ID"
  | DIMENSION -> `String "DIMENSION"
  | CUSTOMER_IDENTIFIER -> `String "CUSTOMER_IDENTIFIER"
  | Unknown_value v -> `String v

let get_entitlement_filters_to_yojson tree =
  map_to_yojson get_entitlement_filter_name_to_yojson filter_value_list_to_yojson tree

let get_entitlements_request_to_yojson (x : get_entitlements_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson page_size_integer_to_yojson x.max_results);
      ("NextToken", option_to_yojson non_empty_string_to_yojson x.next_token);
      ("Filter", option_to_yojson get_entitlement_filters_to_yojson x.filter);
      ("ProductCode", Some (product_code_to_yojson x.product_code));
    ]
