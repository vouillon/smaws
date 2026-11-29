open Smaws_Lib.Json.SerializeHelpers
open Types

let value_to_yojson = string_to_yojson
let string__to_yojson = string_to_yojson
let service_code_to_yojson = string_to_yojson
let region_code_to_yojson = string_to_yojson
let price_list_arn_to_yojson = string_to_yojson
let currency_code_to_yojson = string_to_yojson
let file_format_to_yojson = string_to_yojson
let max_results_to_yojson = int_to_yojson
let effective_date_to_yojson = timestamp_epoch_seconds_to_yojson

let list_price_lists_request_to_yojson (x : list_price_lists_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson string__to_yojson x.next_token);
      ("CurrencyCode", Some (currency_code_to_yojson x.currency_code));
      ("RegionCode", option_to_yojson region_code_to_yojson x.region_code);
      ("EffectiveDate", Some (effective_date_to_yojson x.effective_date));
      ("ServiceCode", Some (service_code_to_yojson x.service_code));
    ]

let format_version_to_yojson = string_to_yojson

let filter_type_to_yojson (x : filter_type) =
  match x with
  | NONE_OF -> `String "NONE_OF"
  | ANY_OF -> `String "ANY_OF"
  | CONTAINS -> `String "CONTAINS"
  | EQUALS -> `String "EQUALS"
  | TERM_MATCH -> `String "TERM_MATCH"
  | Unknown_value v -> `String v

let field_to_yojson = string_to_yojson

let filter_to_yojson (x : filter) =
  assoc_to_yojson
    [
      ("Value", Some (value_to_yojson x.value));
      ("Field", Some (field_to_yojson x.field));
      ("Type", Some (filter_type_to_yojson x.type_));
    ]

let filters_to_yojson tree = list_to_yojson filter_to_yojson tree
let get_products_max_results_to_yojson = int_to_yojson

let get_products_request_to_yojson (x : get_products_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson get_products_max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson string__to_yojson x.next_token);
      ("FormatVersion", option_to_yojson format_version_to_yojson x.format_version);
      ("Filters", option_to_yojson filters_to_yojson x.filters);
      ("ServiceCode", Some (string__to_yojson x.service_code));
    ]

let get_price_list_file_url_request_to_yojson (x : get_price_list_file_url_request) =
  assoc_to_yojson
    [
      ("FileFormat", Some (file_format_to_yojson x.file_format));
      ("PriceListArn", Some (price_list_arn_to_yojson x.price_list_arn));
    ]

let get_attribute_values_max_results_to_yojson = int_to_yojson

let get_attribute_values_request_to_yojson (x : get_attribute_values_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson get_attribute_values_max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson string__to_yojson x.next_token);
      ("AttributeName", Some (string__to_yojson x.attribute_name));
      ("ServiceCode", Some (string__to_yojson x.service_code));
    ]

let describe_services_max_results_to_yojson = int_to_yojson

let describe_services_request_to_yojson (x : describe_services_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson describe_services_max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson string__to_yojson x.next_token);
      ("FormatVersion", option_to_yojson format_version_to_yojson x.format_version);
      ("ServiceCode", option_to_yojson string__to_yojson x.service_code);
    ]
