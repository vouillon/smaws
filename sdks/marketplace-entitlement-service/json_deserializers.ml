open Smaws_Lib.Json.DeserializeHelpers
open Types

let timestamp_of_yojson = timestamp_epoch_seconds_of_yojson
let error_message_of_yojson = string_of_yojson

let throttling_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "message") _list path }
    : throttling_exception)

let string__of_yojson = string_of_yojson
let product_code_of_yojson = string_of_yojson
let non_empty_string_of_yojson = string_of_yojson

let invalid_parameter_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "message") _list path }
    : invalid_parameter_exception)

let internal_service_error_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "message") _list path }
    : internal_service_error_exception)

let integer_of_yojson = int_of_yojson
let double_of_yojson = double_of_yojson
let boolean__of_yojson = bool_of_yojson

let entitlement_value_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     string_value = option_of_yojson (value_for_key string__of_yojson "StringValue") _list path;
     boolean_value = option_of_yojson (value_for_key boolean__of_yojson "BooleanValue") _list path;
     double_value = option_of_yojson (value_for_key double_of_yojson "DoubleValue") _list path;
     integer_value = option_of_yojson (value_for_key integer_of_yojson "IntegerValue") _list path;
   }
    : entitlement_value)

let entitlement_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     license_arn = option_of_yojson (value_for_key string__of_yojson "LicenseArn") _list path;
     expiration_date =
       option_of_yojson (value_for_key timestamp_of_yojson "ExpirationDate") _list path;
     value = option_of_yojson (value_for_key entitlement_value_of_yojson "Value") _list path;
     customer_aws_account_id =
       option_of_yojson (value_for_key non_empty_string_of_yojson "CustomerAWSAccountId") _list path;
     customer_identifier =
       option_of_yojson (value_for_key non_empty_string_of_yojson "CustomerIdentifier") _list path;
     dimension = option_of_yojson (value_for_key non_empty_string_of_yojson "Dimension") _list path;
     product_code = option_of_yojson (value_for_key product_code_of_yojson "ProductCode") _list path;
   }
    : entitlement)

let entitlement_list_of_yojson tree path = list_of_yojson entitlement_of_yojson tree path

let get_entitlements_result_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     next_token = option_of_yojson (value_for_key non_empty_string_of_yojson "NextToken") _list path;
     entitlements =
       option_of_yojson (value_for_key entitlement_list_of_yojson "Entitlements") _list path;
   }
    : get_entitlements_result)
