open Smaws_Lib.Json.DeserializeHelpers
open Types

let generic_string_of_yojson = string_of_yojson

let validation_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = value_for_key_or ~default:"" generic_string_of_yojson "message" _list path }
    : validation_exception)

let account_id_of_yojson = string_of_yojson

let account_plan_type_of_yojson (tree : t) path =
  ((match tree with
    | `String "PAID" -> PAID
    | `String "FREE" -> FREE
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "AccountPlanType")
     : account_plan_type)
    : account_plan_type)

let account_plan_status_of_yojson (tree : t) path =
  ((match tree with
    | `String "EXPIRED" -> EXPIRED
    | `String "ACTIVE" -> ACTIVE
    | `String "NOT_STARTED" -> NOT_STARTED
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "AccountPlanStatus")
     : account_plan_status)
    : account_plan_status)

let upgrade_account_plan_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     account_plan_status =
       value_for_key_or
         ~default:(Unknown_value "" : account_plan_status)
         account_plan_status_of_yojson "accountPlanStatus" _list path;
     account_plan_type =
       value_for_key_or
         ~default:(Unknown_value "" : account_plan_type)
         account_plan_type_of_yojson "accountPlanType" _list path;
     account_id = value_for_key_or ~default:"" account_id_of_yojson "accountId" _list path;
   }
    : upgrade_account_plan_response)

let throttling_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = value_for_key_or ~default:"" generic_string_of_yojson "message" _list path }
    : throttling_exception)

let resource_not_found_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = value_for_key_or ~default:"" generic_string_of_yojson "message" _list path }
    : resource_not_found_exception)

let internal_server_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = value_for_key_or ~default:"" generic_string_of_yojson "message" _list path }
    : internal_server_exception)

let access_denied_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = value_for_key_or ~default:"" generic_string_of_yojson "message" _list path }
    : access_denied_exception)

let next_page_token_of_yojson = string_of_yojson
let generic_double_of_yojson = double_of_yojson

let currency_code_of_yojson (tree : t) path =
  ((match tree with
    | `String "USD" -> USD
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "CurrencyCode")
     : currency_code)
    : currency_code)

let monetary_amount_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     unit_ =
       value_for_key_or
         ~default:(Unknown_value "" : currency_code)
         currency_code_of_yojson "unit" _list path;
     amount = value_for_key_or ~default:0. generic_double_of_yojson "amount" _list path;
   }
    : monetary_amount)

let activity_id_of_yojson = string_of_yojson

let activity_reward_of_yojson (tree : t) path =
  let key, value_ = union_member_of_yojson tree path in
  (match key with
   | "credit" -> Credit (monetary_amount_of_yojson value_ path)
   | unknown -> Unknown_value unknown
    : activity_reward)

let activity_status_of_yojson (tree : t) path =
  ((match tree with
    | `String "EXPIRING" -> EXPIRING
    | `String "COMPLETED" -> COMPLETED
    | `String "IN_PROGRESS" -> IN_PROGRESS
    | `String "NOT_STARTED" -> NOT_STARTED
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "ActivityStatus")
     : activity_status)
    : activity_status)

let activity_summary_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     status =
       value_for_key_or
         ~default:(Unknown_value "" : activity_status)
         activity_status_of_yojson "status" _list path;
     reward =
       value_for_key_or
         ~default:(Unknown_value "" : activity_reward)
         activity_reward_of_yojson "reward" _list path;
     title = value_for_key_or ~default:"" generic_string_of_yojson "title" _list path;
     activity_id = value_for_key_or ~default:"" activity_id_of_yojson "activityId" _list path;
   }
    : activity_summary)

let activities_of_yojson tree path = list_of_yojson activity_summary_of_yojson tree path

let list_account_activities_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     next_token = option_of_yojson (value_for_key next_page_token_of_yojson "nextToken") _list path;
     activities = value_for_key_or ~default:[] activities_of_yojson "activities" _list path;
   }
    : list_account_activities_response)

let free_tier_usage_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     free_tier_type =
       option_of_yojson (value_for_key generic_string_of_yojson "freeTierType") _list path;
     description =
       option_of_yojson (value_for_key generic_string_of_yojson "description") _list path;
     unit_ = option_of_yojson (value_for_key generic_string_of_yojson "unit") _list path;
     limit = Some (value_for_key_or ~default:0. generic_double_of_yojson "limit" _list path);
     forecasted_usage_amount =
       Some
         (value_for_key_or ~default:0. generic_double_of_yojson "forecastedUsageAmount" _list path);
     actual_usage_amount =
       Some (value_for_key_or ~default:0. generic_double_of_yojson "actualUsageAmount" _list path);
     region = option_of_yojson (value_for_key generic_string_of_yojson "region") _list path;
     usage_type = option_of_yojson (value_for_key generic_string_of_yojson "usageType") _list path;
     operation = option_of_yojson (value_for_key generic_string_of_yojson "operation") _list path;
     service = option_of_yojson (value_for_key generic_string_of_yojson "service") _list path;
   }
    : free_tier_usage)

let free_tier_usages_of_yojson tree path = list_of_yojson free_tier_usage_of_yojson tree path

let get_free_tier_usage_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     next_token = option_of_yojson (value_for_key next_page_token_of_yojson "nextToken") _list path;
     free_tier_usages =
       value_for_key_or ~default:[] free_tier_usages_of_yojson "freeTierUsages" _list path;
   }
    : get_free_tier_usage_response)

let get_account_plan_state_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     account_plan_expiration_date =
       option_of_yojson
         (value_for_key Smaws_Lib.Smithy_api.Json_deserializers.timestamp_iso_8601_of_yojson
            "accountPlanExpirationDate")
         _list path;
     account_plan_remaining_credits =
       option_of_yojson
         (value_for_key monetary_amount_of_yojson "accountPlanRemainingCredits")
         _list path;
     account_plan_status =
       value_for_key_or
         ~default:(Unknown_value "" : account_plan_status)
         account_plan_status_of_yojson "accountPlanStatus" _list path;
     account_plan_type =
       value_for_key_or
         ~default:(Unknown_value "" : account_plan_type)
         account_plan_type_of_yojson "accountPlanType" _list path;
     account_id = value_for_key_or ~default:"" account_id_of_yojson "accountId" _list path;
   }
    : get_account_plan_state_response)

let get_account_activity_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     completed_at =
       option_of_yojson
         (value_for_key Smaws_Lib.Smithy_api.Json_deserializers.timestamp_iso_8601_of_yojson
            "completedAt")
         _list path;
     started_at =
       option_of_yojson
         (value_for_key Smaws_Lib.Smithy_api.Json_deserializers.timestamp_iso_8601_of_yojson
            "startedAt")
         _list path;
     expires_at =
       option_of_yojson
         (value_for_key Smaws_Lib.Smithy_api.Json_deserializers.timestamp_iso_8601_of_yojson
            "expiresAt")
         _list path;
     estimated_time_to_complete_in_minutes =
       option_of_yojson
         (value_for_key Smaws_Lib.Smithy_api.Json_deserializers.integer_of_yojson
            "estimatedTimeToCompleteInMinutes")
         _list path;
     reward =
       value_for_key_or
         ~default:(Unknown_value "" : activity_reward)
         activity_reward_of_yojson "reward" _list path;
     instructions_url =
       value_for_key_or ~default:"" generic_string_of_yojson "instructionsUrl" _list path;
     status =
       value_for_key_or
         ~default:(Unknown_value "" : activity_status)
         activity_status_of_yojson "status" _list path;
     description = value_for_key_or ~default:"" generic_string_of_yojson "description" _list path;
     title = value_for_key_or ~default:"" generic_string_of_yojson "title" _list path;
     activity_id = value_for_key_or ~default:"" activity_id_of_yojson "activityId" _list path;
   }
    : get_account_activity_response)
