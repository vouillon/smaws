open Smaws_Lib.Json.DeserializeHelpers
open Types

let data_set_request_id_of_yojson = string_of_yojson

let start_support_data_export_result_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     data_set_request_id =
       option_of_yojson (value_for_key data_set_request_id_of_yojson "dataSetRequestId") _list path;
   }
    : start_support_data_export_result)

let exception_message_of_yojson = string_of_yojson

let marketplace_commerce_analytics_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key exception_message_of_yojson "message") _list path }
    : marketplace_commerce_analytics_exception)

let generate_data_set_result_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     data_set_request_id =
       option_of_yojson (value_for_key data_set_request_id_of_yojson "dataSetRequestId") _list path;
   }
    : generate_data_set_result)
