open Smaws_Lib.Json.DeserializeHelpers
open Types

let validation_message_of_yojson = string_of_yojson
let validation_messages_of_yojson tree path = list_of_yojson validation_message_of_yojson tree path
let task_id_of_yojson = string_of_yojson
let tag_value_of_yojson = string_of_yojson
let tag_key_of_yojson = string_of_yojson

let tag_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     value = value_for_key_or ~default:"" tag_value_of_yojson "value" _list path;
     key = value_for_key_or ~default:"" tag_key_of_yojson "key" _list path;
   }
    : tag)

let tag_list_of_yojson tree path = list_of_yojson tag_of_yojson tree path
let string__of_yojson = string_of_yojson
let id_of_yojson = string_of_yojson

let pipeline_id_name_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     name = option_of_yojson (value_for_key id_of_yojson "name") _list path;
     id = option_of_yojson (value_for_key id_of_yojson "id") _list path;
   }
    : pipeline_id_name)

let pipeline_list_of_yojson tree path = list_of_yojson pipeline_id_name_of_yojson tree path
let long_string_of_yojson = string_of_yojson
let id_list_of_yojson tree path = list_of_yojson id_of_yojson tree path
let field_string_value_of_yojson = string_of_yojson
let field_name_string_of_yojson = string_of_yojson

let field_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     ref_value = option_of_yojson (value_for_key field_name_string_of_yojson "refValue") _list path;
     string_value =
       option_of_yojson (value_for_key field_string_value_of_yojson "stringValue") _list path;
     key = value_for_key_or ~default:"" field_name_string_of_yojson "key" _list path;
   }
    : field)

let field_list_of_yojson tree path = list_of_yojson field_of_yojson tree path
let error_message_of_yojson = string_of_yojson
let boolean__of_yojson = bool_of_yojson
let attribute_value_string_of_yojson = string_of_yojson
let attribute_name_string_of_yojson = string_of_yojson

let validation_warning_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     warnings = option_of_yojson (value_for_key validation_messages_of_yojson "warnings") _list path;
     id = option_of_yojson (value_for_key id_of_yojson "id") _list path;
   }
    : validation_warning)

let validation_warnings_of_yojson tree path = list_of_yojson validation_warning_of_yojson tree path

let validation_error_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     errors = option_of_yojson (value_for_key validation_messages_of_yojson "errors") _list path;
     id = option_of_yojson (value_for_key id_of_yojson "id") _list path;
   }
    : validation_error)

let validation_errors_of_yojson tree path = list_of_yojson validation_error_of_yojson tree path

let validate_pipeline_definition_output_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     errored = value_for_key_or ~default:false boolean__of_yojson "errored" _list path;
     validation_warnings =
       option_of_yojson
         (value_for_key validation_warnings_of_yojson "validationWarnings")
         _list path;
     validation_errors =
       option_of_yojson (value_for_key validation_errors_of_yojson "validationErrors") _list path;
   }
    : validate_pipeline_definition_output)

let pipeline_object_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     fields = value_for_key_or ~default:[] field_list_of_yojson "fields" _list path;
     name = value_for_key_or ~default:"" id_of_yojson "name" _list path;
     id = value_for_key_or ~default:"" id_of_yojson "id" _list path;
   }
    : pipeline_object)

let pipeline_object_list_of_yojson tree path = list_of_yojson pipeline_object_of_yojson tree path

let parameter_attribute_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     string_value =
       value_for_key_or ~default:"" attribute_value_string_of_yojson "stringValue" _list path;
     key = value_for_key_or ~default:"" attribute_name_string_of_yojson "key" _list path;
   }
    : parameter_attribute)

let parameter_attribute_list_of_yojson tree path =
  list_of_yojson parameter_attribute_of_yojson tree path

let parameter_object_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     attributes =
       value_for_key_or ~default:[] parameter_attribute_list_of_yojson "attributes" _list path;
     id = value_for_key_or ~default:"" field_name_string_of_yojson "id" _list path;
   }
    : parameter_object)

let parameter_object_list_of_yojson tree path = list_of_yojson parameter_object_of_yojson tree path

let parameter_value_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     string_value =
       value_for_key_or ~default:"" field_string_value_of_yojson "stringValue" _list path;
     id = value_for_key_or ~default:"" field_name_string_of_yojson "id" _list path;
   }
    : parameter_value)

let parameter_value_list_of_yojson tree path = list_of_yojson parameter_value_of_yojson tree path

let pipeline_not_found_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "message") _list path }
    : pipeline_not_found_exception)

let pipeline_deleted_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "message") _list path }
    : pipeline_deleted_exception)

let invalid_request_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "message") _list path }
    : invalid_request_exception)

let internal_service_error_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "message") _list path }
    : internal_service_error)

let pipeline_object_map_of_yojson tree path =
  map_of_yojson id_of_yojson pipeline_object_of_yojson tree path

let task_object_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     objects = option_of_yojson (value_for_key pipeline_object_map_of_yojson "objects") _list path;
     attempt_id = option_of_yojson (value_for_key id_of_yojson "attemptId") _list path;
     pipeline_id = option_of_yojson (value_for_key id_of_yojson "pipelineId") _list path;
     task_id = option_of_yojson (value_for_key task_id_of_yojson "taskId") _list path;
   }
    : task_object)

let task_not_found_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "message") _list path }
    : task_not_found_exception)

let set_task_status_output_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  (() : unit)

let report_task_runner_heartbeat_output_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ terminate = value_for_key_or ~default:false boolean__of_yojson "terminate" _list path }
    : report_task_runner_heartbeat_output)

let report_task_progress_output_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ canceled = value_for_key_or ~default:false boolean__of_yojson "canceled" _list path }
    : report_task_progress_output)

let remove_tags_output_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  (() : unit)

let query_objects_output_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     has_more_results =
       Some (value_for_key_or ~default:false boolean__of_yojson "hasMoreResults" _list path);
     marker = option_of_yojson (value_for_key string__of_yojson "marker") _list path;
     ids = option_of_yojson (value_for_key id_list_of_yojson "ids") _list path;
   }
    : query_objects_output)

let put_pipeline_definition_output_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     errored = value_for_key_or ~default:false boolean__of_yojson "errored" _list path;
     validation_warnings =
       option_of_yojson
         (value_for_key validation_warnings_of_yojson "validationWarnings")
         _list path;
     validation_errors =
       option_of_yojson (value_for_key validation_errors_of_yojson "validationErrors") _list path;
   }
    : put_pipeline_definition_output)

let poll_for_task_output_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ task_object = option_of_yojson (value_for_key task_object_of_yojson "taskObject") _list path }
    : poll_for_task_output)

let pipeline_description_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     tags = option_of_yojson (value_for_key tag_list_of_yojson "tags") _list path;
     description = option_of_yojson (value_for_key string__of_yojson "description") _list path;
     fields = value_for_key_or ~default:[] field_list_of_yojson "fields" _list path;
     name = value_for_key_or ~default:"" id_of_yojson "name" _list path;
     pipeline_id = value_for_key_or ~default:"" id_of_yojson "pipelineId" _list path;
   }
    : pipeline_description)

let pipeline_description_list_of_yojson tree path =
  list_of_yojson pipeline_description_of_yojson tree path

let list_pipelines_output_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     has_more_results =
       Some (value_for_key_or ~default:false boolean__of_yojson "hasMoreResults" _list path);
     marker = option_of_yojson (value_for_key string__of_yojson "marker") _list path;
     pipeline_id_list =
       value_for_key_or ~default:[] pipeline_list_of_yojson "pipelineIdList" _list path;
   }
    : list_pipelines_output)

let get_pipeline_definition_output_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     parameter_values =
       option_of_yojson (value_for_key parameter_value_list_of_yojson "parameterValues") _list path;
     parameter_objects =
       option_of_yojson
         (value_for_key parameter_object_list_of_yojson "parameterObjects")
         _list path;
     pipeline_objects =
       option_of_yojson (value_for_key pipeline_object_list_of_yojson "pipelineObjects") _list path;
   }
    : get_pipeline_definition_output)

let evaluate_expression_output_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     evaluated_expression =
       value_for_key_or ~default:"" long_string_of_yojson "evaluatedExpression" _list path;
   }
    : evaluate_expression_output)

let describe_pipelines_output_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     pipeline_description_list =
       value_for_key_or ~default:[] pipeline_description_list_of_yojson "pipelineDescriptionList"
         _list path;
   }
    : describe_pipelines_output)

let describe_objects_output_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     has_more_results =
       Some (value_for_key_or ~default:false boolean__of_yojson "hasMoreResults" _list path);
     marker = option_of_yojson (value_for_key string__of_yojson "marker") _list path;
     pipeline_objects =
       value_for_key_or ~default:[] pipeline_object_list_of_yojson "pipelineObjects" _list path;
   }
    : describe_objects_output)

let deactivate_pipeline_output_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  (() : unit)

let create_pipeline_output_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ pipeline_id = value_for_key_or ~default:"" id_of_yojson "pipelineId" _list path }
    : create_pipeline_output)

let add_tags_output_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  (() : unit)

let activate_pipeline_output_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  (() : unit)
