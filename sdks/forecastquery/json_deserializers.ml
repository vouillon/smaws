open Smaws_Lib.Json.DeserializeHelpers
open Types

let timestamp_of_yojson = string_of_yojson
let double_of_yojson = double_of_yojson

let data_point_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     value = option_of_yojson (value_for_key double_of_yojson "Value") _list path;
     timestamp = option_of_yojson (value_for_key timestamp_of_yojson "Timestamp") _list path;
   }
    : data_point)

let time_series_of_yojson tree path = list_of_yojson data_point_of_yojson tree path
let statistic_of_yojson = string_of_yojson
let error_message_of_yojson = string_of_yojson

let resource_not_found_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "Message") _list path }
    : resource_not_found_exception)

let resource_in_use_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "Message") _list path }
    : resource_in_use_exception)

let predictions_of_yojson tree path =
  map_of_yojson statistic_of_yojson time_series_of_yojson tree path

let forecast_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ predictions = option_of_yojson (value_for_key predictions_of_yojson "Predictions") _list path }
    : forecast)

let query_what_if_forecast_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ forecast = option_of_yojson (value_for_key forecast_of_yojson "Forecast") _list path }
    : query_what_if_forecast_response)

let limit_exceeded_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "Message") _list path }
    : limit_exceeded_exception)

let invalid_next_token_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "Message") _list path }
    : invalid_next_token_exception)

let invalid_input_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "Message") _list path }
    : invalid_input_exception)

let query_forecast_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ forecast = option_of_yojson (value_for_key forecast_of_yojson "Forecast") _list path }
    : query_forecast_response)
