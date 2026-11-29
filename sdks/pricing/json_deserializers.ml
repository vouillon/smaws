open Smaws_Lib.Json.DeserializeHelpers
open Types

let error_message_of_yojson = string_of_yojson

let throttling_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "Message") _list path }
    : throttling_exception)

let synthesized_json_price_list_json_item_of_yojson = string_of_yojson
let string__of_yojson = string_of_yojson
let attribute_name_list_of_yojson tree path = list_of_yojson string__of_yojson tree path

let service_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     attribute_names =
       option_of_yojson (value_for_key attribute_name_list_of_yojson "AttributeNames") _list path;
     service_code = value_for_key_or ~default:"" string__of_yojson "ServiceCode" _list path;
   }
    : service)

let service_list_of_yojson tree path = list_of_yojson service_of_yojson tree path

let resource_not_found_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "Message") _list path }
    : resource_not_found_exception)

let region_code_of_yojson = string_of_yojson
let price_list_arn_of_yojson = string_of_yojson
let currency_code_of_yojson = string_of_yojson
let file_format_of_yojson = string_of_yojson
let file_formats_of_yojson tree path = list_of_yojson file_format_of_yojson tree path

let price_list_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     file_formats = option_of_yojson (value_for_key file_formats_of_yojson "FileFormats") _list path;
     currency_code =
       option_of_yojson (value_for_key currency_code_of_yojson "CurrencyCode") _list path;
     region_code = option_of_yojson (value_for_key region_code_of_yojson "RegionCode") _list path;
     price_list_arn =
       option_of_yojson (value_for_key price_list_arn_of_yojson "PriceListArn") _list path;
   }
    : price_list)

let price_lists_of_yojson tree path = list_of_yojson price_list_of_yojson tree path

let price_list_json_items_of_yojson tree path =
  list_of_yojson synthesized_json_price_list_json_item_of_yojson tree path

let not_found_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "Message") _list path }
    : not_found_exception)

let list_price_lists_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     next_token = option_of_yojson (value_for_key string__of_yojson "NextToken") _list path;
     price_lists = option_of_yojson (value_for_key price_lists_of_yojson "PriceLists") _list path;
   }
    : list_price_lists_response)

let invalid_parameter_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "Message") _list path }
    : invalid_parameter_exception)

let invalid_next_token_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "Message") _list path }
    : invalid_next_token_exception)

let internal_error_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "Message") _list path }
    : internal_error_exception)

let expired_next_token_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "Message") _list path }
    : expired_next_token_exception)

let access_denied_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "Message") _list path }
    : access_denied_exception)

let format_version_of_yojson = string_of_yojson

let get_products_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     next_token = option_of_yojson (value_for_key string__of_yojson "NextToken") _list path;
     price_list =
       option_of_yojson (value_for_key price_list_json_items_of_yojson "PriceList") _list path;
     format_version =
       option_of_yojson (value_for_key format_version_of_yojson "FormatVersion") _list path;
   }
    : get_products_response)

let get_price_list_file_url_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ url = option_of_yojson (value_for_key string__of_yojson "Url") _list path }
    : get_price_list_file_url_response)

let attribute_value_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ value = option_of_yojson (value_for_key string__of_yojson "Value") _list path }
    : attribute_value)

let attribute_value_list_of_yojson tree path = list_of_yojson attribute_value_of_yojson tree path

let get_attribute_values_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     next_token = option_of_yojson (value_for_key string__of_yojson "NextToken") _list path;
     attribute_values =
       option_of_yojson (value_for_key attribute_value_list_of_yojson "AttributeValues") _list path;
   }
    : get_attribute_values_response)

let describe_services_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     next_token = option_of_yojson (value_for_key string__of_yojson "NextToken") _list path;
     format_version =
       option_of_yojson (value_for_key format_version_of_yojson "FormatVersion") _list path;
     services = option_of_yojson (value_for_key service_list_of_yojson "Services") _list path;
   }
    : describe_services_response)
