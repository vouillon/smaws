open Smaws_Lib.Json.DeserializeHelpers
open Types

let error_message_of_yojson = string_of_yojson

let validation_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "Message") _list path }
    : validation_exception)

let rescore_execution_plan_id_of_yojson = string_of_yojson
let rescore_execution_plan_name_of_yojson = string_of_yojson
let description_of_yojson = string_of_yojson
let rescore_capacity_unit_of_yojson = int_of_yojson

let capacity_units_configuration_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     rescore_capacity_units =
       value_for_key_or ~default:0 rescore_capacity_unit_of_yojson "RescoreCapacityUnits" _list path;
   }
    : capacity_units_configuration)

let throttling_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "Message") _list path }
    : throttling_exception)

let service_quota_exceeded_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "Message") _list path }
    : service_quota_exceeded_exception)

let resource_not_found_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "Message") _list path }
    : resource_not_found_exception)

let internal_server_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "Message") _list path }
    : internal_server_exception)

let conflict_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "Message") _list path }
    : conflict_exception)

let access_denied_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "Message") _list path }
    : access_denied_exception)

let untag_resource_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  (() : unit)

let tag_key_of_yojson = string_of_yojson

let resource_unavailable_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "Message") _list path }
    : resource_unavailable_exception)

let timestamp_of_yojson = timestamp_epoch_seconds_of_yojson
let tag_value_of_yojson = string_of_yojson

let tag_resource_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  (() : unit)

let tag_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     value = value_for_key_or ~default:"" tag_value_of_yojson "Value" _list path;
     key = value_for_key_or ~default:"" tag_key_of_yojson "Key" _list path;
   }
    : tag)

let tag_list_of_yojson tree path = list_of_yojson tag_of_yojson tree path
let document_id_of_yojson = string_of_yojson
let float__of_yojson = float_of_yojson

let rescore_result_item_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     score = option_of_yojson (value_for_key float__of_yojson "Score") _list path;
     document_id = option_of_yojson (value_for_key document_id_of_yojson "DocumentId") _list path;
   }
    : rescore_result_item)

let rescore_result_item_list_of_yojson tree path =
  list_of_yojson rescore_result_item_of_yojson tree path

let rescore_id_of_yojson = string_of_yojson

let rescore_result_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     result_items =
       option_of_yojson (value_for_key rescore_result_item_list_of_yojson "ResultItems") _list path;
     rescore_id = option_of_yojson (value_for_key rescore_id_of_yojson "RescoreId") _list path;
   }
    : rescore_result)

let rescore_execution_plan_status_of_yojson (tree : t) path =
  ((match tree with
    | `String "FAILED" -> FAILED
    | `String "DELETING" -> DELETING
    | `String "ACTIVE" -> ACTIVE
    | `String "UPDATING" -> UPDATING
    | `String "CREATING" -> CREATING
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "RescoreExecutionPlanStatus")
     : rescore_execution_plan_status)
    : rescore_execution_plan_status)

let rescore_execution_plan_summary_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     status =
       option_of_yojson (value_for_key rescore_execution_plan_status_of_yojson "Status") _list path;
     updated_at = option_of_yojson (value_for_key timestamp_of_yojson "UpdatedAt") _list path;
     created_at = option_of_yojson (value_for_key timestamp_of_yojson "CreatedAt") _list path;
     id = option_of_yojson (value_for_key rescore_execution_plan_id_of_yojson "Id") _list path;
     name = option_of_yojson (value_for_key rescore_execution_plan_name_of_yojson "Name") _list path;
   }
    : rescore_execution_plan_summary)

let rescore_execution_plan_summary_list_of_yojson tree path =
  list_of_yojson rescore_execution_plan_summary_of_yojson tree path

let rescore_execution_plan_arn_of_yojson = string_of_yojson
let next_token_of_yojson = string_of_yojson

let list_tags_for_resource_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ tags = option_of_yojson (value_for_key tag_list_of_yojson "Tags") _list path }
    : list_tags_for_resource_response)

let list_rescore_execution_plans_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     next_token = option_of_yojson (value_for_key next_token_of_yojson "NextToken") _list path;
     summary_items =
       option_of_yojson
         (value_for_key rescore_execution_plan_summary_list_of_yojson "SummaryItems")
         _list path;
   }
    : list_rescore_execution_plans_response)

let describe_rescore_execution_plan_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     error_message =
       option_of_yojson (value_for_key error_message_of_yojson "ErrorMessage") _list path;
     status =
       option_of_yojson (value_for_key rescore_execution_plan_status_of_yojson "Status") _list path;
     updated_at = option_of_yojson (value_for_key timestamp_of_yojson "UpdatedAt") _list path;
     created_at = option_of_yojson (value_for_key timestamp_of_yojson "CreatedAt") _list path;
     capacity_units =
       option_of_yojson
         (value_for_key capacity_units_configuration_of_yojson "CapacityUnits")
         _list path;
     description = option_of_yojson (value_for_key description_of_yojson "Description") _list path;
     name = option_of_yojson (value_for_key rescore_execution_plan_name_of_yojson "Name") _list path;
     arn = option_of_yojson (value_for_key rescore_execution_plan_arn_of_yojson "Arn") _list path;
     id = option_of_yojson (value_for_key rescore_execution_plan_id_of_yojson "Id") _list path;
   }
    : describe_rescore_execution_plan_response)

let create_rescore_execution_plan_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     arn = value_for_key_or ~default:"" rescore_execution_plan_arn_of_yojson "Arn" _list path;
     id = value_for_key_or ~default:"" rescore_execution_plan_id_of_yojson "Id" _list path;
   }
    : create_rescore_execution_plan_response)
