open Smaws_Lib.Json.SerializeHelpers
open Types

let long_arn_to_yojson = string_to_yojson
let date_time_to_yojson = string_to_yojson
let attribute_value_to_yojson = string_to_yojson
let attribute_name_to_yojson = string_to_yojson
let filters_to_yojson tree = map_to_yojson attribute_name_to_yojson attribute_value_to_yojson tree
let next_token_to_yojson = string_to_yojson

let query_what_if_forecast_request_to_yojson (x : query_what_if_forecast_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("Filters", Some (filters_to_yojson x.filters));
      ("EndDate", option_to_yojson date_time_to_yojson x.end_date);
      ("StartDate", option_to_yojson date_time_to_yojson x.start_date);
      ("WhatIfForecastArn", Some (long_arn_to_yojson x.what_if_forecast_arn));
    ]

let arn_to_yojson = string_to_yojson

let query_forecast_request_to_yojson (x : query_forecast_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("Filters", Some (filters_to_yojson x.filters));
      ("EndDate", option_to_yojson date_time_to_yojson x.end_date);
      ("StartDate", option_to_yojson date_time_to_yojson x.start_date);
      ("ForecastArn", Some (arn_to_yojson x.forecast_arn));
    ]
