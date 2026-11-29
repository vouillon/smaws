open Smaws_Lib.Json.DeserializeHelpers
open Types

let name_of_yojson = string_of_yojson
let version_of_yojson = string_of_yojson

let workflow_type_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     version = value_for_key_or ~default:"" version_of_yojson "version" _list path;
     name = value_for_key_or ~default:"" name_of_yojson "name" _list path;
   }
    : workflow_type)

let registration_status_of_yojson (tree : t) path =
  ((match tree with
    | `String "DEPRECATED" -> DEPRECATED
    | `String "REGISTERED" -> REGISTERED
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "RegistrationStatus")
     : registration_status)
    : registration_status)

let description_of_yojson = string_of_yojson
let timestamp_of_yojson = timestamp_epoch_seconds_of_yojson

let workflow_type_info_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     deprecation_date =
       option_of_yojson (value_for_key timestamp_of_yojson "deprecationDate") _list path;
     creation_date =
       value_for_key_or
         ~default:(Stdlib.Option.get (Smaws_Lib.CoreTypes.Timestamp.of_float_s 0.))
         timestamp_of_yojson "creationDate" _list path;
     description = option_of_yojson (value_for_key description_of_yojson "description") _list path;
     status =
       value_for_key_or
         ~default:(Unknown_value "" : registration_status)
         registration_status_of_yojson "status" _list path;
     workflow_type =
       value_for_key_or
         ~default:({ version = ""; name = "" } : workflow_type)
         workflow_type_of_yojson "workflowType" _list path;
   }
    : workflow_type_info)

let workflow_type_info_list_of_yojson tree path =
  list_of_yojson workflow_type_info_of_yojson tree path

let page_token_of_yojson = string_of_yojson

let workflow_type_infos_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     next_page_token =
       option_of_yojson (value_for_key page_token_of_yojson "nextPageToken") _list path;
     type_infos =
       value_for_key_or ~default:[] workflow_type_info_list_of_yojson "typeInfos" _list path;
   }
    : workflow_type_infos)

let duration_in_seconds_optional_of_yojson = string_of_yojson

let task_list_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ name = value_for_key_or ~default:"" name_of_yojson "name" _list path } : task_list)

let task_priority_of_yojson = string_of_yojson

let child_policy_of_yojson (tree : t) path =
  ((match tree with
    | `String "ABANDON" -> ABANDON
    | `String "REQUEST_CANCEL" -> REQUEST_CANCEL
    | `String "TERMINATE" -> TERMINATE
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "ChildPolicy")
     : child_policy)
    : child_policy)

let arn_of_yojson = string_of_yojson

let workflow_type_configuration_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     default_lambda_role =
       option_of_yojson (value_for_key arn_of_yojson "defaultLambdaRole") _list path;
     default_child_policy =
       option_of_yojson (value_for_key child_policy_of_yojson "defaultChildPolicy") _list path;
     default_task_priority =
       option_of_yojson (value_for_key task_priority_of_yojson "defaultTaskPriority") _list path;
     default_task_list =
       option_of_yojson (value_for_key task_list_of_yojson "defaultTaskList") _list path;
     default_execution_start_to_close_timeout =
       option_of_yojson
         (value_for_key duration_in_seconds_optional_of_yojson "defaultExecutionStartToCloseTimeout")
         _list path;
     default_task_start_to_close_timeout =
       option_of_yojson
         (value_for_key duration_in_seconds_optional_of_yojson "defaultTaskStartToCloseTimeout")
         _list path;
   }
    : workflow_type_configuration)

let workflow_type_detail_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     configuration =
       value_for_key_or
         ~default:
           ({
              default_lambda_role = None;
              default_child_policy = None;
              default_task_priority = None;
              default_task_list = None;
              default_execution_start_to_close_timeout = None;
              default_task_start_to_close_timeout = None;
            }
             : workflow_type_configuration)
         workflow_type_configuration_of_yojson "configuration" _list path;
     type_info =
       value_for_key_or
         ~default:
           ({
              deprecation_date = None;
              creation_date = Stdlib.Option.get (Smaws_Lib.CoreTypes.Timestamp.of_float_s 0.);
              description = None;
              status = (Unknown_value "" : registration_status);
              workflow_type = ({ version = ""; name = "" } : workflow_type);
            }
             : workflow_type_info)
         workflow_type_info_of_yojson "typeInfo" _list path;
   }
    : workflow_type_detail)

let workflow_run_id_optional_of_yojson = string_of_yojson
let workflow_run_id_of_yojson = string_of_yojson
let workflow_id_of_yojson = string_of_yojson

let workflow_execution_timeout_type_of_yojson (tree : t) path =
  ((match tree with
    | `String "START_TO_CLOSE" -> START_TO_CLOSE
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "WorkflowExecutionTimeoutType")
     : workflow_execution_timeout_type)
    : workflow_execution_timeout_type)

let workflow_execution_timed_out_event_attributes_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     child_policy =
       value_for_key_or
         ~default:(Unknown_value "" : child_policy)
         child_policy_of_yojson "childPolicy" _list path;
     timeout_type =
       value_for_key_or
         ~default:(Unknown_value "" : workflow_execution_timeout_type)
         workflow_execution_timeout_type_of_yojson "timeoutType" _list path;
   }
    : workflow_execution_timed_out_event_attributes)

let terminate_reason_of_yojson = string_of_yojson
let data_of_yojson = string_of_yojson

let workflow_execution_terminated_cause_of_yojson (tree : t) path =
  ((match tree with
    | `String "OPERATOR_INITIATED" -> OPERATOR_INITIATED
    | `String "EVENT_LIMIT_EXCEEDED" -> EVENT_LIMIT_EXCEEDED
    | `String "CHILD_POLICY_APPLIED" -> CHILD_POLICY_APPLIED
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "WorkflowExecutionTerminatedCause")
     : workflow_execution_terminated_cause)
    : workflow_execution_terminated_cause)

let workflow_execution_terminated_event_attributes_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     cause =
       option_of_yojson
         (value_for_key workflow_execution_terminated_cause_of_yojson "cause")
         _list path;
     child_policy =
       value_for_key_or
         ~default:(Unknown_value "" : child_policy)
         child_policy_of_yojson "childPolicy" _list path;
     details = option_of_yojson (value_for_key data_of_yojson "details") _list path;
     reason = option_of_yojson (value_for_key terminate_reason_of_yojson "reason") _list path;
   }
    : workflow_execution_terminated_event_attributes)

let tag_of_yojson = string_of_yojson
let tag_list_of_yojson tree path = list_of_yojson tag_of_yojson tree path

let workflow_execution_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     run_id = value_for_key_or ~default:"" workflow_run_id_of_yojson "runId" _list path;
     workflow_id = value_for_key_or ~default:"" workflow_id_of_yojson "workflowId" _list path;
   }
    : workflow_execution)

let event_id_of_yojson = long_of_yojson

let workflow_execution_started_event_attributes_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     lambda_role = option_of_yojson (value_for_key arn_of_yojson "lambdaRole") _list path;
     parent_initiated_event_id =
       Some (value_for_key_or ~default:0L event_id_of_yojson "parentInitiatedEventId" _list path);
     parent_workflow_execution =
       option_of_yojson
         (value_for_key workflow_execution_of_yojson "parentWorkflowExecution")
         _list path;
     continued_execution_run_id =
       option_of_yojson
         (value_for_key workflow_run_id_optional_of_yojson "continuedExecutionRunId")
         _list path;
     tag_list = option_of_yojson (value_for_key tag_list_of_yojson "tagList") _list path;
     workflow_type =
       value_for_key_or
         ~default:({ version = ""; name = "" } : workflow_type)
         workflow_type_of_yojson "workflowType" _list path;
     task_priority =
       option_of_yojson (value_for_key task_priority_of_yojson "taskPriority") _list path;
     task_list =
       value_for_key_or
         ~default:({ name = "" } : task_list)
         task_list_of_yojson "taskList" _list path;
     child_policy =
       value_for_key_or
         ~default:(Unknown_value "" : child_policy)
         child_policy_of_yojson "childPolicy" _list path;
     task_start_to_close_timeout =
       option_of_yojson
         (value_for_key duration_in_seconds_optional_of_yojson "taskStartToCloseTimeout")
         _list path;
     execution_start_to_close_timeout =
       option_of_yojson
         (value_for_key duration_in_seconds_optional_of_yojson "executionStartToCloseTimeout")
         _list path;
     input = option_of_yojson (value_for_key data_of_yojson "input") _list path;
   }
    : workflow_execution_started_event_attributes)

let signal_name_of_yojson = string_of_yojson

let workflow_execution_signaled_event_attributes_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     external_initiated_event_id =
       Some (value_for_key_or ~default:0L event_id_of_yojson "externalInitiatedEventId" _list path);
     external_workflow_execution =
       option_of_yojson
         (value_for_key workflow_execution_of_yojson "externalWorkflowExecution")
         _list path;
     input = option_of_yojson (value_for_key data_of_yojson "input") _list path;
     signal_name = value_for_key_or ~default:"" signal_name_of_yojson "signalName" _list path;
   }
    : workflow_execution_signaled_event_attributes)

let count_of_yojson = int_of_yojson
let open_decision_tasks_count_of_yojson = int_of_yojson

let workflow_execution_open_counts_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     open_lambda_functions =
       Some (value_for_key_or ~default:0 count_of_yojson "openLambdaFunctions" _list path);
     open_child_workflow_executions =
       value_for_key_or ~default:0 count_of_yojson "openChildWorkflowExecutions" _list path;
     open_timers = value_for_key_or ~default:0 count_of_yojson "openTimers" _list path;
     open_decision_tasks =
       value_for_key_or ~default:0 open_decision_tasks_count_of_yojson "openDecisionTasks" _list
         path;
     open_activity_tasks =
       value_for_key_or ~default:0 count_of_yojson "openActivityTasks" _list path;
   }
    : workflow_execution_open_counts)

let execution_status_of_yojson (tree : t) path =
  ((match tree with
    | `String "CLOSED" -> CLOSED
    | `String "OPEN" -> OPEN
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "ExecutionStatus")
     : execution_status)
    : execution_status)

let close_status_of_yojson (tree : t) path =
  ((match tree with
    | `String "TIMED_OUT" -> TIMED_OUT
    | `String "CONTINUED_AS_NEW" -> CONTINUED_AS_NEW
    | `String "TERMINATED" -> TERMINATED
    | `String "CANCELED" -> CANCELED
    | `String "FAILED" -> FAILED
    | `String "COMPLETED" -> COMPLETED
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "CloseStatus")
     : close_status)
    : close_status)

let canceled_of_yojson = bool_of_yojson

let workflow_execution_info_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     cancel_requested =
       Some (value_for_key_or ~default:false canceled_of_yojson "cancelRequested" _list path);
     tag_list = option_of_yojson (value_for_key tag_list_of_yojson "tagList") _list path;
     parent = option_of_yojson (value_for_key workflow_execution_of_yojson "parent") _list path;
     close_status = option_of_yojson (value_for_key close_status_of_yojson "closeStatus") _list path;
     execution_status =
       value_for_key_or
         ~default:(Unknown_value "" : execution_status)
         execution_status_of_yojson "executionStatus" _list path;
     close_timestamp =
       option_of_yojson (value_for_key timestamp_of_yojson "closeTimestamp") _list path;
     start_timestamp =
       value_for_key_or
         ~default:(Stdlib.Option.get (Smaws_Lib.CoreTypes.Timestamp.of_float_s 0.))
         timestamp_of_yojson "startTimestamp" _list path;
     workflow_type =
       value_for_key_or
         ~default:({ version = ""; name = "" } : workflow_type)
         workflow_type_of_yojson "workflowType" _list path;
     execution =
       value_for_key_or
         ~default:({ run_id = ""; workflow_id = "" } : workflow_execution)
         workflow_execution_of_yojson "execution" _list path;
   }
    : workflow_execution_info)

let workflow_execution_info_list_of_yojson tree path =
  list_of_yojson workflow_execution_info_of_yojson tree path

let workflow_execution_infos_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     next_page_token =
       option_of_yojson (value_for_key page_token_of_yojson "nextPageToken") _list path;
     execution_infos =
       value_for_key_or ~default:[] workflow_execution_info_list_of_yojson "executionInfos" _list
         path;
   }
    : workflow_execution_infos)

let failure_reason_of_yojson = string_of_yojson

let workflow_execution_failed_event_attributes_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     decision_task_completed_event_id =
       value_for_key_or ~default:0L event_id_of_yojson "decisionTaskCompletedEventId" _list path;
     details = option_of_yojson (value_for_key data_of_yojson "details") _list path;
     reason = option_of_yojson (value_for_key failure_reason_of_yojson "reason") _list path;
   }
    : workflow_execution_failed_event_attributes)

let duration_in_seconds_of_yojson = string_of_yojson

let workflow_execution_configuration_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     lambda_role = option_of_yojson (value_for_key arn_of_yojson "lambdaRole") _list path;
     child_policy =
       value_for_key_or
         ~default:(Unknown_value "" : child_policy)
         child_policy_of_yojson "childPolicy" _list path;
     task_priority =
       option_of_yojson (value_for_key task_priority_of_yojson "taskPriority") _list path;
     task_list =
       value_for_key_or
         ~default:({ name = "" } : task_list)
         task_list_of_yojson "taskList" _list path;
     execution_start_to_close_timeout =
       value_for_key_or ~default:"" duration_in_seconds_of_yojson "executionStartToCloseTimeout"
         _list path;
     task_start_to_close_timeout =
       value_for_key_or ~default:"" duration_in_seconds_of_yojson "taskStartToCloseTimeout" _list
         path;
   }
    : workflow_execution_configuration)

let workflow_execution_detail_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     latest_execution_context =
       option_of_yojson (value_for_key data_of_yojson "latestExecutionContext") _list path;
     latest_activity_task_timestamp =
       option_of_yojson (value_for_key timestamp_of_yojson "latestActivityTaskTimestamp") _list path;
     open_counts =
       value_for_key_or
         ~default:
           ({
              open_lambda_functions = Some 0;
              open_child_workflow_executions = 0;
              open_timers = 0;
              open_decision_tasks = 0;
              open_activity_tasks = 0;
            }
             : workflow_execution_open_counts)
         workflow_execution_open_counts_of_yojson "openCounts" _list path;
     execution_configuration =
       value_for_key_or
         ~default:
           ({
              lambda_role = None;
              child_policy = (Unknown_value "" : child_policy);
              task_priority = None;
              task_list = ({ name = "" } : task_list);
              execution_start_to_close_timeout = "";
              task_start_to_close_timeout = "";
            }
             : workflow_execution_configuration)
         workflow_execution_configuration_of_yojson "executionConfiguration" _list path;
     execution_info =
       value_for_key_or
         ~default:
           ({
              cancel_requested = Some false;
              tag_list = None;
              parent = None;
              close_status = None;
              execution_status = (Unknown_value "" : execution_status);
              close_timestamp = None;
              start_timestamp = Stdlib.Option.get (Smaws_Lib.CoreTypes.Timestamp.of_float_s 0.);
              workflow_type = ({ version = ""; name = "" } : workflow_type);
              execution = ({ run_id = ""; workflow_id = "" } : workflow_execution);
            }
             : workflow_execution_info)
         workflow_execution_info_of_yojson "executionInfo" _list path;
   }
    : workflow_execution_detail)

let truncated_of_yojson = bool_of_yojson

let workflow_execution_count_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     truncated = Some (value_for_key_or ~default:false truncated_of_yojson "truncated" _list path);
     count = value_for_key_or ~default:0 count_of_yojson "count" _list path;
   }
    : workflow_execution_count)

let workflow_execution_continued_as_new_event_attributes_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     lambda_role = option_of_yojson (value_for_key arn_of_yojson "lambdaRole") _list path;
     workflow_type =
       value_for_key_or
         ~default:({ version = ""; name = "" } : workflow_type)
         workflow_type_of_yojson "workflowType" _list path;
     tag_list = option_of_yojson (value_for_key tag_list_of_yojson "tagList") _list path;
     child_policy =
       value_for_key_or
         ~default:(Unknown_value "" : child_policy)
         child_policy_of_yojson "childPolicy" _list path;
     task_start_to_close_timeout =
       option_of_yojson
         (value_for_key duration_in_seconds_optional_of_yojson "taskStartToCloseTimeout")
         _list path;
     task_priority =
       option_of_yojson (value_for_key task_priority_of_yojson "taskPriority") _list path;
     task_list =
       value_for_key_or
         ~default:({ name = "" } : task_list)
         task_list_of_yojson "taskList" _list path;
     execution_start_to_close_timeout =
       option_of_yojson
         (value_for_key duration_in_seconds_optional_of_yojson "executionStartToCloseTimeout")
         _list path;
     new_execution_run_id =
       value_for_key_or ~default:"" workflow_run_id_of_yojson "newExecutionRunId" _list path;
     decision_task_completed_event_id =
       value_for_key_or ~default:0L event_id_of_yojson "decisionTaskCompletedEventId" _list path;
     input = option_of_yojson (value_for_key data_of_yojson "input") _list path;
   }
    : workflow_execution_continued_as_new_event_attributes)

let workflow_execution_completed_event_attributes_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     decision_task_completed_event_id =
       value_for_key_or ~default:0L event_id_of_yojson "decisionTaskCompletedEventId" _list path;
     result_ = option_of_yojson (value_for_key data_of_yojson "result") _list path;
   }
    : workflow_execution_completed_event_attributes)

let workflow_execution_canceled_event_attributes_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     decision_task_completed_event_id =
       value_for_key_or ~default:0L event_id_of_yojson "decisionTaskCompletedEventId" _list path;
     details = option_of_yojson (value_for_key data_of_yojson "details") _list path;
   }
    : workflow_execution_canceled_event_attributes)

let workflow_execution_cancel_requested_cause_of_yojson (tree : t) path =
  ((match tree with
    | `String "CHILD_POLICY_APPLIED" -> CHILD_POLICY_APPLIED
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "WorkflowExecutionCancelRequestedCause")
     : workflow_execution_cancel_requested_cause)
    : workflow_execution_cancel_requested_cause)

let workflow_execution_cancel_requested_event_attributes_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     cause =
       option_of_yojson
         (value_for_key workflow_execution_cancel_requested_cause_of_yojson "cause")
         _list path;
     external_initiated_event_id =
       Some (value_for_key_or ~default:0L event_id_of_yojson "externalInitiatedEventId" _list path);
     external_workflow_execution =
       option_of_yojson
         (value_for_key workflow_execution_of_yojson "externalWorkflowExecution")
         _list path;
   }
    : workflow_execution_cancel_requested_event_attributes)

let error_message_of_yojson = string_of_yojson

let workflow_execution_already_started_fault_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "message") _list path }
    : workflow_execution_already_started_fault)

let resource_tag_key_of_yojson = string_of_yojson

let unknown_resource_fault_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "message") _list path }
    : unknown_resource_fault)

let operation_not_permitted_fault_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "message") _list path }
    : operation_not_permitted_fault)

let limit_exceeded_fault_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "message") _list path }
    : limit_exceeded_fault)

let domain_name_of_yojson = string_of_yojson

let type_already_exists_fault_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "message") _list path }
    : type_already_exists_fault)

let domain_already_exists_fault_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "message") _list path }
    : domain_already_exists_fault)

let activity_type_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     version = value_for_key_or ~default:"" version_of_yojson "version" _list path;
     name = value_for_key_or ~default:"" name_of_yojson "name" _list path;
   }
    : activity_type)

let type_not_deprecated_fault_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "message") _list path }
    : type_not_deprecated_fault)

let type_deprecated_fault_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "message") _list path }
    : type_deprecated_fault)

let too_many_tags_fault_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "message") _list path }
    : too_many_tags_fault)

let timer_id_of_yojson = string_of_yojson

let timer_started_event_attributes_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     decision_task_completed_event_id =
       value_for_key_or ~default:0L event_id_of_yojson "decisionTaskCompletedEventId" _list path;
     start_to_fire_timeout =
       value_for_key_or ~default:"" duration_in_seconds_of_yojson "startToFireTimeout" _list path;
     control = option_of_yojson (value_for_key data_of_yojson "control") _list path;
     timer_id = value_for_key_or ~default:"" timer_id_of_yojson "timerId" _list path;
   }
    : timer_started_event_attributes)

let timer_fired_event_attributes_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     started_event_id = value_for_key_or ~default:0L event_id_of_yojson "startedEventId" _list path;
     timer_id = value_for_key_or ~default:"" timer_id_of_yojson "timerId" _list path;
   }
    : timer_fired_event_attributes)

let timer_canceled_event_attributes_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     decision_task_completed_event_id =
       value_for_key_or ~default:0L event_id_of_yojson "decisionTaskCompletedEventId" _list path;
     started_event_id = value_for_key_or ~default:0L event_id_of_yojson "startedEventId" _list path;
     timer_id = value_for_key_or ~default:"" timer_id_of_yojson "timerId" _list path;
   }
    : timer_canceled_event_attributes)

let task_token_of_yojson = string_of_yojson
let resource_tag_value_of_yojson = string_of_yojson

let resource_tag_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     value = option_of_yojson (value_for_key resource_tag_value_of_yojson "value") _list path;
     key = value_for_key_or ~default:"" resource_tag_key_of_yojson "key" _list path;
   }
    : resource_tag)

let resource_tag_list_of_yojson tree path = list_of_yojson resource_tag_of_yojson tree path

let default_undefined_fault_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "message") _list path }
    : default_undefined_fault)

let run_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ run_id = option_of_yojson (value_for_key workflow_run_id_of_yojson "runId") _list path } : run)

let start_timer_failed_cause_of_yojson (tree : t) path =
  ((match tree with
    | `String "OPERATION_NOT_PERMITTED" -> OPERATION_NOT_PERMITTED
    | `String "TIMER_CREATION_RATE_EXCEEDED" -> TIMER_CREATION_RATE_EXCEEDED
    | `String "OPEN_TIMERS_LIMIT_EXCEEDED" -> OPEN_TIMERS_LIMIT_EXCEEDED
    | `String "TIMER_ID_ALREADY_IN_USE" -> TIMER_ID_ALREADY_IN_USE
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "StartTimerFailedCause")
     : start_timer_failed_cause)
    : start_timer_failed_cause)

let start_timer_failed_event_attributes_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     decision_task_completed_event_id =
       value_for_key_or ~default:0L event_id_of_yojson "decisionTaskCompletedEventId" _list path;
     cause =
       value_for_key_or
         ~default:(Unknown_value "" : start_timer_failed_cause)
         start_timer_failed_cause_of_yojson "cause" _list path;
     timer_id = value_for_key_or ~default:"" timer_id_of_yojson "timerId" _list path;
   }
    : start_timer_failed_event_attributes)

let start_lambda_function_failed_cause_of_yojson (tree : t) path =
  ((match tree with
    | `String "ASSUME_ROLE_FAILED" -> ASSUME_ROLE_FAILED
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "StartLambdaFunctionFailedCause")
     : start_lambda_function_failed_cause)
    : start_lambda_function_failed_cause)

let cause_message_of_yojson = string_of_yojson

let start_lambda_function_failed_event_attributes_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     message = option_of_yojson (value_for_key cause_message_of_yojson "message") _list path;
     cause =
       option_of_yojson
         (value_for_key start_lambda_function_failed_cause_of_yojson "cause")
         _list path;
     scheduled_event_id =
       Some (value_for_key_or ~default:0L event_id_of_yojson "scheduledEventId" _list path);
   }
    : start_lambda_function_failed_event_attributes)

let start_child_workflow_execution_initiated_event_attributes_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     lambda_role = option_of_yojson (value_for_key arn_of_yojson "lambdaRole") _list path;
     tag_list = option_of_yojson (value_for_key tag_list_of_yojson "tagList") _list path;
     task_start_to_close_timeout =
       option_of_yojson
         (value_for_key duration_in_seconds_optional_of_yojson "taskStartToCloseTimeout")
         _list path;
     child_policy =
       value_for_key_or
         ~default:(Unknown_value "" : child_policy)
         child_policy_of_yojson "childPolicy" _list path;
     decision_task_completed_event_id =
       value_for_key_or ~default:0L event_id_of_yojson "decisionTaskCompletedEventId" _list path;
     task_priority =
       option_of_yojson (value_for_key task_priority_of_yojson "taskPriority") _list path;
     task_list =
       value_for_key_or
         ~default:({ name = "" } : task_list)
         task_list_of_yojson "taskList" _list path;
     execution_start_to_close_timeout =
       option_of_yojson
         (value_for_key duration_in_seconds_optional_of_yojson "executionStartToCloseTimeout")
         _list path;
     input = option_of_yojson (value_for_key data_of_yojson "input") _list path;
     control = option_of_yojson (value_for_key data_of_yojson "control") _list path;
     workflow_type =
       value_for_key_or
         ~default:({ version = ""; name = "" } : workflow_type)
         workflow_type_of_yojson "workflowType" _list path;
     workflow_id = value_for_key_or ~default:"" workflow_id_of_yojson "workflowId" _list path;
   }
    : start_child_workflow_execution_initiated_event_attributes)

let start_child_workflow_execution_failed_cause_of_yojson (tree : t) path =
  ((match tree with
    | `String "OPERATION_NOT_PERMITTED" -> OPERATION_NOT_PERMITTED
    | `String "DEFAULT_CHILD_POLICY_UNDEFINED" -> DEFAULT_CHILD_POLICY_UNDEFINED
    | `String "DEFAULT_TASK_START_TO_CLOSE_TIMEOUT_UNDEFINED" ->
        DEFAULT_TASK_START_TO_CLOSE_TIMEOUT_UNDEFINED
    | `String "DEFAULT_TASK_LIST_UNDEFINED" -> DEFAULT_TASK_LIST_UNDEFINED
    | `String "DEFAULT_EXECUTION_START_TO_CLOSE_TIMEOUT_UNDEFINED" ->
        DEFAULT_EXECUTION_START_TO_CLOSE_TIMEOUT_UNDEFINED
    | `String "WORKFLOW_ALREADY_RUNNING" -> WORKFLOW_ALREADY_RUNNING
    | `String "CHILD_CREATION_RATE_EXCEEDED" -> CHILD_CREATION_RATE_EXCEEDED
    | `String "OPEN_WORKFLOWS_LIMIT_EXCEEDED" -> OPEN_WORKFLOWS_LIMIT_EXCEEDED
    | `String "OPEN_CHILDREN_LIMIT_EXCEEDED" -> OPEN_CHILDREN_LIMIT_EXCEEDED
    | `String "WORKFLOW_TYPE_DEPRECATED" -> WORKFLOW_TYPE_DEPRECATED
    | `String "WORKFLOW_TYPE_DOES_NOT_EXIST" -> WORKFLOW_TYPE_DOES_NOT_EXIST
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "StartChildWorkflowExecutionFailedCause")
     : start_child_workflow_execution_failed_cause)
    : start_child_workflow_execution_failed_cause)

let start_child_workflow_execution_failed_event_attributes_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     control = option_of_yojson (value_for_key data_of_yojson "control") _list path;
     decision_task_completed_event_id =
       value_for_key_or ~default:0L event_id_of_yojson "decisionTaskCompletedEventId" _list path;
     initiated_event_id =
       value_for_key_or ~default:0L event_id_of_yojson "initiatedEventId" _list path;
     workflow_id = value_for_key_or ~default:"" workflow_id_of_yojson "workflowId" _list path;
     cause =
       value_for_key_or
         ~default:(Unknown_value "" : start_child_workflow_execution_failed_cause)
         start_child_workflow_execution_failed_cause_of_yojson "cause" _list path;
     workflow_type =
       value_for_key_or
         ~default:({ version = ""; name = "" } : workflow_type)
         workflow_type_of_yojson "workflowType" _list path;
   }
    : start_child_workflow_execution_failed_event_attributes)

let activity_id_of_yojson = string_of_yojson
let marker_name_of_yojson = string_of_yojson
let function_id_of_yojson = string_of_yojson
let function_name_of_yojson = string_of_yojson
let function_input_of_yojson = string_of_yojson
let duration_in_days_of_yojson = string_of_yojson

let activity_task_status_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     cancel_requested =
       value_for_key_or ~default:false canceled_of_yojson "cancelRequested" _list path;
   }
    : activity_task_status)

let limited_data_of_yojson = string_of_yojson

let event_type_of_yojson (tree : t) path =
  ((match tree with
    | `String "StartLambdaFunctionFailed" -> StartLambdaFunctionFailed
    | `String "ScheduleLambdaFunctionFailed" -> ScheduleLambdaFunctionFailed
    | `String "LambdaFunctionTimedOut" -> LambdaFunctionTimedOut
    | `String "LambdaFunctionFailed" -> LambdaFunctionFailed
    | `String "LambdaFunctionCompleted" -> LambdaFunctionCompleted
    | `String "LambdaFunctionStarted" -> LambdaFunctionStarted
    | `String "LambdaFunctionScheduled" -> LambdaFunctionScheduled
    | `String "ExternalWorkflowExecutionCancelRequested" -> ExternalWorkflowExecutionCancelRequested
    | `String "RequestCancelExternalWorkflowExecutionFailed" ->
        RequestCancelExternalWorkflowExecutionFailed
    | `String "RequestCancelExternalWorkflowExecutionInitiated" ->
        RequestCancelExternalWorkflowExecutionInitiated
    | `String "ExternalWorkflowExecutionSignaled" -> ExternalWorkflowExecutionSignaled
    | `String "SignalExternalWorkflowExecutionFailed" -> SignalExternalWorkflowExecutionFailed
    | `String "SignalExternalWorkflowExecutionInitiated" -> SignalExternalWorkflowExecutionInitiated
    | `String "ChildWorkflowExecutionTerminated" -> ChildWorkflowExecutionTerminated
    | `String "ChildWorkflowExecutionCanceled" -> ChildWorkflowExecutionCanceled
    | `String "ChildWorkflowExecutionTimedOut" -> ChildWorkflowExecutionTimedOut
    | `String "ChildWorkflowExecutionFailed" -> ChildWorkflowExecutionFailed
    | `String "ChildWorkflowExecutionCompleted" -> ChildWorkflowExecutionCompleted
    | `String "ChildWorkflowExecutionStarted" -> ChildWorkflowExecutionStarted
    | `String "StartChildWorkflowExecutionFailed" -> StartChildWorkflowExecutionFailed
    | `String "StartChildWorkflowExecutionInitiated" -> StartChildWorkflowExecutionInitiated
    | `String "CancelTimerFailed" -> CancelTimerFailed
    | `String "TimerCanceled" -> TimerCanceled
    | `String "TimerFired" -> TimerFired
    | `String "StartTimerFailed" -> StartTimerFailed
    | `String "TimerStarted" -> TimerStarted
    | `String "RecordMarkerFailed" -> RecordMarkerFailed
    | `String "MarkerRecorded" -> MarkerRecorded
    | `String "WorkflowExecutionSignaled" -> WorkflowExecutionSignaled
    | `String "RequestCancelActivityTaskFailed" -> RequestCancelActivityTaskFailed
    | `String "ActivityTaskCancelRequested" -> ActivityTaskCancelRequested
    | `String "ActivityTaskCanceled" -> ActivityTaskCanceled
    | `String "ActivityTaskTimedOut" -> ActivityTaskTimedOut
    | `String "ActivityTaskFailed" -> ActivityTaskFailed
    | `String "ActivityTaskCompleted" -> ActivityTaskCompleted
    | `String "ActivityTaskStarted" -> ActivityTaskStarted
    | `String "ScheduleActivityTaskFailed" -> ScheduleActivityTaskFailed
    | `String "ActivityTaskScheduled" -> ActivityTaskScheduled
    | `String "DecisionTaskTimedOut" -> DecisionTaskTimedOut
    | `String "DecisionTaskCompleted" -> DecisionTaskCompleted
    | `String "DecisionTaskStarted" -> DecisionTaskStarted
    | `String "DecisionTaskScheduled" -> DecisionTaskScheduled
    | `String "WorkflowExecutionTerminated" -> WorkflowExecutionTerminated
    | `String "ContinueAsNewWorkflowExecutionFailed" -> ContinueAsNewWorkflowExecutionFailed
    | `String "WorkflowExecutionContinuedAsNew" -> WorkflowExecutionContinuedAsNew
    | `String "CancelWorkflowExecutionFailed" -> CancelWorkflowExecutionFailed
    | `String "WorkflowExecutionCanceled" -> WorkflowExecutionCanceled
    | `String "WorkflowExecutionTimedOut" -> WorkflowExecutionTimedOut
    | `String "FailWorkflowExecutionFailed" -> FailWorkflowExecutionFailed
    | `String "WorkflowExecutionFailed" -> WorkflowExecutionFailed
    | `String "CompleteWorkflowExecutionFailed" -> CompleteWorkflowExecutionFailed
    | `String "WorkflowExecutionCompleted" -> WorkflowExecutionCompleted
    | `String "WorkflowExecutionCancelRequested" -> WorkflowExecutionCancelRequested
    | `String "WorkflowExecutionStarted" -> WorkflowExecutionStarted
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "EventType")
     : event_type)
    : event_type)

let complete_workflow_execution_failed_cause_of_yojson (tree : t) path =
  ((match tree with
    | `String "OPERATION_NOT_PERMITTED" -> OPERATION_NOT_PERMITTED
    | `String "UNHANDLED_DECISION" -> UNHANDLED_DECISION
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "CompleteWorkflowExecutionFailedCause")
     : complete_workflow_execution_failed_cause)
    : complete_workflow_execution_failed_cause)

let complete_workflow_execution_failed_event_attributes_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     decision_task_completed_event_id =
       value_for_key_or ~default:0L event_id_of_yojson "decisionTaskCompletedEventId" _list path;
     cause =
       value_for_key_or
         ~default:(Unknown_value "" : complete_workflow_execution_failed_cause)
         complete_workflow_execution_failed_cause_of_yojson "cause" _list path;
   }
    : complete_workflow_execution_failed_event_attributes)

let fail_workflow_execution_failed_cause_of_yojson (tree : t) path =
  ((match tree with
    | `String "OPERATION_NOT_PERMITTED" -> OPERATION_NOT_PERMITTED
    | `String "UNHANDLED_DECISION" -> UNHANDLED_DECISION
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "FailWorkflowExecutionFailedCause")
     : fail_workflow_execution_failed_cause)
    : fail_workflow_execution_failed_cause)

let fail_workflow_execution_failed_event_attributes_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     decision_task_completed_event_id =
       value_for_key_or ~default:0L event_id_of_yojson "decisionTaskCompletedEventId" _list path;
     cause =
       value_for_key_or
         ~default:(Unknown_value "" : fail_workflow_execution_failed_cause)
         fail_workflow_execution_failed_cause_of_yojson "cause" _list path;
   }
    : fail_workflow_execution_failed_event_attributes)

let cancel_workflow_execution_failed_cause_of_yojson (tree : t) path =
  ((match tree with
    | `String "OPERATION_NOT_PERMITTED" -> OPERATION_NOT_PERMITTED
    | `String "UNHANDLED_DECISION" -> UNHANDLED_DECISION
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "CancelWorkflowExecutionFailedCause")
     : cancel_workflow_execution_failed_cause)
    : cancel_workflow_execution_failed_cause)

let cancel_workflow_execution_failed_event_attributes_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     decision_task_completed_event_id =
       value_for_key_or ~default:0L event_id_of_yojson "decisionTaskCompletedEventId" _list path;
     cause =
       value_for_key_or
         ~default:(Unknown_value "" : cancel_workflow_execution_failed_cause)
         cancel_workflow_execution_failed_cause_of_yojson "cause" _list path;
   }
    : cancel_workflow_execution_failed_event_attributes)

let continue_as_new_workflow_execution_failed_cause_of_yojson (tree : t) path =
  ((match tree with
    | `String "OPERATION_NOT_PERMITTED" -> OPERATION_NOT_PERMITTED
    | `String "CONTINUE_AS_NEW_WORKFLOW_EXECUTION_RATE_EXCEEDED" ->
        CONTINUE_AS_NEW_WORKFLOW_EXECUTION_RATE_EXCEEDED
    | `String "DEFAULT_CHILD_POLICY_UNDEFINED" -> DEFAULT_CHILD_POLICY_UNDEFINED
    | `String "DEFAULT_TASK_LIST_UNDEFINED" -> DEFAULT_TASK_LIST_UNDEFINED
    | `String "DEFAULT_TASK_START_TO_CLOSE_TIMEOUT_UNDEFINED" ->
        DEFAULT_TASK_START_TO_CLOSE_TIMEOUT_UNDEFINED
    | `String "DEFAULT_EXECUTION_START_TO_CLOSE_TIMEOUT_UNDEFINED" ->
        DEFAULT_EXECUTION_START_TO_CLOSE_TIMEOUT_UNDEFINED
    | `String "WORKFLOW_TYPE_DOES_NOT_EXIST" -> WORKFLOW_TYPE_DOES_NOT_EXIST
    | `String "WORKFLOW_TYPE_DEPRECATED" -> WORKFLOW_TYPE_DEPRECATED
    | `String "UNHANDLED_DECISION" -> UNHANDLED_DECISION
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "ContinueAsNewWorkflowExecutionFailedCause")
     : continue_as_new_workflow_execution_failed_cause)
    : continue_as_new_workflow_execution_failed_cause)

let continue_as_new_workflow_execution_failed_event_attributes_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     decision_task_completed_event_id =
       value_for_key_or ~default:0L event_id_of_yojson "decisionTaskCompletedEventId" _list path;
     cause =
       value_for_key_or
         ~default:(Unknown_value "" : continue_as_new_workflow_execution_failed_cause)
         continue_as_new_workflow_execution_failed_cause_of_yojson "cause" _list path;
   }
    : continue_as_new_workflow_execution_failed_event_attributes)

let decision_task_scheduled_event_attributes_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     schedule_to_start_timeout =
       option_of_yojson
         (value_for_key duration_in_seconds_optional_of_yojson "scheduleToStartTimeout")
         _list path;
     start_to_close_timeout =
       option_of_yojson
         (value_for_key duration_in_seconds_optional_of_yojson "startToCloseTimeout")
         _list path;
     task_priority =
       option_of_yojson (value_for_key task_priority_of_yojson "taskPriority") _list path;
     task_list =
       value_for_key_or
         ~default:({ name = "" } : task_list)
         task_list_of_yojson "taskList" _list path;
   }
    : decision_task_scheduled_event_attributes)

let identity_of_yojson = string_of_yojson

let decision_task_started_event_attributes_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     scheduled_event_id =
       value_for_key_or ~default:0L event_id_of_yojson "scheduledEventId" _list path;
     identity = option_of_yojson (value_for_key identity_of_yojson "identity") _list path;
   }
    : decision_task_started_event_attributes)

let decision_task_completed_event_attributes_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     task_list_schedule_to_start_timeout =
       option_of_yojson
         (value_for_key duration_in_seconds_optional_of_yojson "taskListScheduleToStartTimeout")
         _list path;
     task_list = option_of_yojson (value_for_key task_list_of_yojson "taskList") _list path;
     started_event_id = value_for_key_or ~default:0L event_id_of_yojson "startedEventId" _list path;
     scheduled_event_id =
       value_for_key_or ~default:0L event_id_of_yojson "scheduledEventId" _list path;
     execution_context =
       option_of_yojson (value_for_key data_of_yojson "executionContext") _list path;
   }
    : decision_task_completed_event_attributes)

let decision_task_timeout_type_of_yojson (tree : t) path =
  ((match tree with
    | `String "SCHEDULE_TO_START" -> SCHEDULE_TO_START
    | `String "START_TO_CLOSE" -> START_TO_CLOSE
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "DecisionTaskTimeoutType")
     : decision_task_timeout_type)
    : decision_task_timeout_type)

let decision_task_timed_out_event_attributes_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     started_event_id = value_for_key_or ~default:0L event_id_of_yojson "startedEventId" _list path;
     scheduled_event_id =
       value_for_key_or ~default:0L event_id_of_yojson "scheduledEventId" _list path;
     timeout_type =
       value_for_key_or
         ~default:(Unknown_value "" : decision_task_timeout_type)
         decision_task_timeout_type_of_yojson "timeoutType" _list path;
   }
    : decision_task_timed_out_event_attributes)

let activity_task_scheduled_event_attributes_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     heartbeat_timeout =
       option_of_yojson
         (value_for_key duration_in_seconds_optional_of_yojson "heartbeatTimeout")
         _list path;
     decision_task_completed_event_id =
       value_for_key_or ~default:0L event_id_of_yojson "decisionTaskCompletedEventId" _list path;
     task_priority =
       option_of_yojson (value_for_key task_priority_of_yojson "taskPriority") _list path;
     task_list =
       value_for_key_or
         ~default:({ name = "" } : task_list)
         task_list_of_yojson "taskList" _list path;
     start_to_close_timeout =
       option_of_yojson
         (value_for_key duration_in_seconds_optional_of_yojson "startToCloseTimeout")
         _list path;
     schedule_to_close_timeout =
       option_of_yojson
         (value_for_key duration_in_seconds_optional_of_yojson "scheduleToCloseTimeout")
         _list path;
     schedule_to_start_timeout =
       option_of_yojson
         (value_for_key duration_in_seconds_optional_of_yojson "scheduleToStartTimeout")
         _list path;
     control = option_of_yojson (value_for_key data_of_yojson "control") _list path;
     input = option_of_yojson (value_for_key data_of_yojson "input") _list path;
     activity_id = value_for_key_or ~default:"" activity_id_of_yojson "activityId" _list path;
     activity_type =
       value_for_key_or
         ~default:({ version = ""; name = "" } : activity_type)
         activity_type_of_yojson "activityType" _list path;
   }
    : activity_task_scheduled_event_attributes)

let activity_task_started_event_attributes_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     scheduled_event_id =
       value_for_key_or ~default:0L event_id_of_yojson "scheduledEventId" _list path;
     identity = option_of_yojson (value_for_key identity_of_yojson "identity") _list path;
   }
    : activity_task_started_event_attributes)

let activity_task_completed_event_attributes_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     started_event_id = value_for_key_or ~default:0L event_id_of_yojson "startedEventId" _list path;
     scheduled_event_id =
       value_for_key_or ~default:0L event_id_of_yojson "scheduledEventId" _list path;
     result_ = option_of_yojson (value_for_key data_of_yojson "result") _list path;
   }
    : activity_task_completed_event_attributes)

let activity_task_failed_event_attributes_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     started_event_id = value_for_key_or ~default:0L event_id_of_yojson "startedEventId" _list path;
     scheduled_event_id =
       value_for_key_or ~default:0L event_id_of_yojson "scheduledEventId" _list path;
     details = option_of_yojson (value_for_key data_of_yojson "details") _list path;
     reason = option_of_yojson (value_for_key failure_reason_of_yojson "reason") _list path;
   }
    : activity_task_failed_event_attributes)

let activity_task_timeout_type_of_yojson (tree : t) path =
  ((match tree with
    | `String "HEARTBEAT" -> HEARTBEAT
    | `String "SCHEDULE_TO_CLOSE" -> SCHEDULE_TO_CLOSE
    | `String "SCHEDULE_TO_START" -> SCHEDULE_TO_START
    | `String "START_TO_CLOSE" -> START_TO_CLOSE
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "ActivityTaskTimeoutType")
     : activity_task_timeout_type)
    : activity_task_timeout_type)

let activity_task_timed_out_event_attributes_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     details = option_of_yojson (value_for_key limited_data_of_yojson "details") _list path;
     started_event_id = value_for_key_or ~default:0L event_id_of_yojson "startedEventId" _list path;
     scheduled_event_id =
       value_for_key_or ~default:0L event_id_of_yojson "scheduledEventId" _list path;
     timeout_type =
       value_for_key_or
         ~default:(Unknown_value "" : activity_task_timeout_type)
         activity_task_timeout_type_of_yojson "timeoutType" _list path;
   }
    : activity_task_timed_out_event_attributes)

let activity_task_canceled_event_attributes_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     latest_cancel_requested_event_id =
       Some
         (value_for_key_or ~default:0L event_id_of_yojson "latestCancelRequestedEventId" _list path);
     started_event_id = value_for_key_or ~default:0L event_id_of_yojson "startedEventId" _list path;
     scheduled_event_id =
       value_for_key_or ~default:0L event_id_of_yojson "scheduledEventId" _list path;
     details = option_of_yojson (value_for_key data_of_yojson "details") _list path;
   }
    : activity_task_canceled_event_attributes)

let activity_task_cancel_requested_event_attributes_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     activity_id = value_for_key_or ~default:"" activity_id_of_yojson "activityId" _list path;
     decision_task_completed_event_id =
       value_for_key_or ~default:0L event_id_of_yojson "decisionTaskCompletedEventId" _list path;
   }
    : activity_task_cancel_requested_event_attributes)

let marker_recorded_event_attributes_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     decision_task_completed_event_id =
       value_for_key_or ~default:0L event_id_of_yojson "decisionTaskCompletedEventId" _list path;
     details = option_of_yojson (value_for_key data_of_yojson "details") _list path;
     marker_name = value_for_key_or ~default:"" marker_name_of_yojson "markerName" _list path;
   }
    : marker_recorded_event_attributes)

let record_marker_failed_cause_of_yojson (tree : t) path =
  ((match tree with
    | `String "OPERATION_NOT_PERMITTED" -> OPERATION_NOT_PERMITTED
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "RecordMarkerFailedCause")
     : record_marker_failed_cause)
    : record_marker_failed_cause)

let record_marker_failed_event_attributes_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     decision_task_completed_event_id =
       value_for_key_or ~default:0L event_id_of_yojson "decisionTaskCompletedEventId" _list path;
     cause =
       value_for_key_or
         ~default:(Unknown_value "" : record_marker_failed_cause)
         record_marker_failed_cause_of_yojson "cause" _list path;
     marker_name = value_for_key_or ~default:"" marker_name_of_yojson "markerName" _list path;
   }
    : record_marker_failed_event_attributes)

let child_workflow_execution_started_event_attributes_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     initiated_event_id =
       value_for_key_or ~default:0L event_id_of_yojson "initiatedEventId" _list path;
     workflow_type =
       value_for_key_or
         ~default:({ version = ""; name = "" } : workflow_type)
         workflow_type_of_yojson "workflowType" _list path;
     workflow_execution =
       value_for_key_or
         ~default:({ run_id = ""; workflow_id = "" } : workflow_execution)
         workflow_execution_of_yojson "workflowExecution" _list path;
   }
    : child_workflow_execution_started_event_attributes)

let child_workflow_execution_completed_event_attributes_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     started_event_id = value_for_key_or ~default:0L event_id_of_yojson "startedEventId" _list path;
     initiated_event_id =
       value_for_key_or ~default:0L event_id_of_yojson "initiatedEventId" _list path;
     result_ = option_of_yojson (value_for_key data_of_yojson "result") _list path;
     workflow_type =
       value_for_key_or
         ~default:({ version = ""; name = "" } : workflow_type)
         workflow_type_of_yojson "workflowType" _list path;
     workflow_execution =
       value_for_key_or
         ~default:({ run_id = ""; workflow_id = "" } : workflow_execution)
         workflow_execution_of_yojson "workflowExecution" _list path;
   }
    : child_workflow_execution_completed_event_attributes)

let child_workflow_execution_failed_event_attributes_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     started_event_id = value_for_key_or ~default:0L event_id_of_yojson "startedEventId" _list path;
     initiated_event_id =
       value_for_key_or ~default:0L event_id_of_yojson "initiatedEventId" _list path;
     details = option_of_yojson (value_for_key data_of_yojson "details") _list path;
     reason = option_of_yojson (value_for_key failure_reason_of_yojson "reason") _list path;
     workflow_type =
       value_for_key_or
         ~default:({ version = ""; name = "" } : workflow_type)
         workflow_type_of_yojson "workflowType" _list path;
     workflow_execution =
       value_for_key_or
         ~default:({ run_id = ""; workflow_id = "" } : workflow_execution)
         workflow_execution_of_yojson "workflowExecution" _list path;
   }
    : child_workflow_execution_failed_event_attributes)

let child_workflow_execution_timed_out_event_attributes_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     started_event_id = value_for_key_or ~default:0L event_id_of_yojson "startedEventId" _list path;
     initiated_event_id =
       value_for_key_or ~default:0L event_id_of_yojson "initiatedEventId" _list path;
     timeout_type =
       value_for_key_or
         ~default:(Unknown_value "" : workflow_execution_timeout_type)
         workflow_execution_timeout_type_of_yojson "timeoutType" _list path;
     workflow_type =
       value_for_key_or
         ~default:({ version = ""; name = "" } : workflow_type)
         workflow_type_of_yojson "workflowType" _list path;
     workflow_execution =
       value_for_key_or
         ~default:({ run_id = ""; workflow_id = "" } : workflow_execution)
         workflow_execution_of_yojson "workflowExecution" _list path;
   }
    : child_workflow_execution_timed_out_event_attributes)

let child_workflow_execution_canceled_event_attributes_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     started_event_id = value_for_key_or ~default:0L event_id_of_yojson "startedEventId" _list path;
     initiated_event_id =
       value_for_key_or ~default:0L event_id_of_yojson "initiatedEventId" _list path;
     details = option_of_yojson (value_for_key data_of_yojson "details") _list path;
     workflow_type =
       value_for_key_or
         ~default:({ version = ""; name = "" } : workflow_type)
         workflow_type_of_yojson "workflowType" _list path;
     workflow_execution =
       value_for_key_or
         ~default:({ run_id = ""; workflow_id = "" } : workflow_execution)
         workflow_execution_of_yojson "workflowExecution" _list path;
   }
    : child_workflow_execution_canceled_event_attributes)

let child_workflow_execution_terminated_event_attributes_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     started_event_id = value_for_key_or ~default:0L event_id_of_yojson "startedEventId" _list path;
     initiated_event_id =
       value_for_key_or ~default:0L event_id_of_yojson "initiatedEventId" _list path;
     workflow_type =
       value_for_key_or
         ~default:({ version = ""; name = "" } : workflow_type)
         workflow_type_of_yojson "workflowType" _list path;
     workflow_execution =
       value_for_key_or
         ~default:({ run_id = ""; workflow_id = "" } : workflow_execution)
         workflow_execution_of_yojson "workflowExecution" _list path;
   }
    : child_workflow_execution_terminated_event_attributes)

let signal_external_workflow_execution_initiated_event_attributes_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     control = option_of_yojson (value_for_key data_of_yojson "control") _list path;
     decision_task_completed_event_id =
       value_for_key_or ~default:0L event_id_of_yojson "decisionTaskCompletedEventId" _list path;
     input = option_of_yojson (value_for_key data_of_yojson "input") _list path;
     signal_name = value_for_key_or ~default:"" signal_name_of_yojson "signalName" _list path;
     run_id = option_of_yojson (value_for_key workflow_run_id_optional_of_yojson "runId") _list path;
     workflow_id = value_for_key_or ~default:"" workflow_id_of_yojson "workflowId" _list path;
   }
    : signal_external_workflow_execution_initiated_event_attributes)

let external_workflow_execution_signaled_event_attributes_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     initiated_event_id =
       value_for_key_or ~default:0L event_id_of_yojson "initiatedEventId" _list path;
     workflow_execution =
       value_for_key_or
         ~default:({ run_id = ""; workflow_id = "" } : workflow_execution)
         workflow_execution_of_yojson "workflowExecution" _list path;
   }
    : external_workflow_execution_signaled_event_attributes)

let signal_external_workflow_execution_failed_cause_of_yojson (tree : t) path =
  ((match tree with
    | `String "OPERATION_NOT_PERMITTED" -> OPERATION_NOT_PERMITTED
    | `String "SIGNAL_EXTERNAL_WORKFLOW_EXECUTION_RATE_EXCEEDED" ->
        SIGNAL_EXTERNAL_WORKFLOW_EXECUTION_RATE_EXCEEDED
    | `String "UNKNOWN_EXTERNAL_WORKFLOW_EXECUTION" -> UNKNOWN_EXTERNAL_WORKFLOW_EXECUTION
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "SignalExternalWorkflowExecutionFailedCause")
     : signal_external_workflow_execution_failed_cause)
    : signal_external_workflow_execution_failed_cause)

let signal_external_workflow_execution_failed_event_attributes_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     control = option_of_yojson (value_for_key data_of_yojson "control") _list path;
     decision_task_completed_event_id =
       value_for_key_or ~default:0L event_id_of_yojson "decisionTaskCompletedEventId" _list path;
     initiated_event_id =
       value_for_key_or ~default:0L event_id_of_yojson "initiatedEventId" _list path;
     cause =
       value_for_key_or
         ~default:(Unknown_value "" : signal_external_workflow_execution_failed_cause)
         signal_external_workflow_execution_failed_cause_of_yojson "cause" _list path;
     run_id = option_of_yojson (value_for_key workflow_run_id_optional_of_yojson "runId") _list path;
     workflow_id = value_for_key_or ~default:"" workflow_id_of_yojson "workflowId" _list path;
   }
    : signal_external_workflow_execution_failed_event_attributes)

let external_workflow_execution_cancel_requested_event_attributes_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     initiated_event_id =
       value_for_key_or ~default:0L event_id_of_yojson "initiatedEventId" _list path;
     workflow_execution =
       value_for_key_or
         ~default:({ run_id = ""; workflow_id = "" } : workflow_execution)
         workflow_execution_of_yojson "workflowExecution" _list path;
   }
    : external_workflow_execution_cancel_requested_event_attributes)

let request_cancel_external_workflow_execution_initiated_event_attributes_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     control = option_of_yojson (value_for_key data_of_yojson "control") _list path;
     decision_task_completed_event_id =
       value_for_key_or ~default:0L event_id_of_yojson "decisionTaskCompletedEventId" _list path;
     run_id = option_of_yojson (value_for_key workflow_run_id_optional_of_yojson "runId") _list path;
     workflow_id = value_for_key_or ~default:"" workflow_id_of_yojson "workflowId" _list path;
   }
    : request_cancel_external_workflow_execution_initiated_event_attributes)

let request_cancel_external_workflow_execution_failed_cause_of_yojson (tree : t) path =
  ((match tree with
    | `String "OPERATION_NOT_PERMITTED" -> OPERATION_NOT_PERMITTED
    | `String "REQUEST_CANCEL_EXTERNAL_WORKFLOW_EXECUTION_RATE_EXCEEDED" ->
        REQUEST_CANCEL_EXTERNAL_WORKFLOW_EXECUTION_RATE_EXCEEDED
    | `String "UNKNOWN_EXTERNAL_WORKFLOW_EXECUTION" -> UNKNOWN_EXTERNAL_WORKFLOW_EXECUTION
    | `String value -> Unknown_value value
    | _ ->
        raise
          (deserialize_wrong_type_error path "RequestCancelExternalWorkflowExecutionFailedCause")
     : request_cancel_external_workflow_execution_failed_cause)
    : request_cancel_external_workflow_execution_failed_cause)

let request_cancel_external_workflow_execution_failed_event_attributes_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     control = option_of_yojson (value_for_key data_of_yojson "control") _list path;
     decision_task_completed_event_id =
       value_for_key_or ~default:0L event_id_of_yojson "decisionTaskCompletedEventId" _list path;
     initiated_event_id =
       value_for_key_or ~default:0L event_id_of_yojson "initiatedEventId" _list path;
     cause =
       value_for_key_or
         ~default:(Unknown_value "" : request_cancel_external_workflow_execution_failed_cause)
         request_cancel_external_workflow_execution_failed_cause_of_yojson "cause" _list path;
     run_id = option_of_yojson (value_for_key workflow_run_id_optional_of_yojson "runId") _list path;
     workflow_id = value_for_key_or ~default:"" workflow_id_of_yojson "workflowId" _list path;
   }
    : request_cancel_external_workflow_execution_failed_event_attributes)

let schedule_activity_task_failed_cause_of_yojson (tree : t) path =
  ((match tree with
    | `String "OPERATION_NOT_PERMITTED" -> OPERATION_NOT_PERMITTED
    | `String "DEFAULT_HEARTBEAT_TIMEOUT_UNDEFINED" -> DEFAULT_HEARTBEAT_TIMEOUT_UNDEFINED
    | `String "DEFAULT_START_TO_CLOSE_TIMEOUT_UNDEFINED" -> DEFAULT_START_TO_CLOSE_TIMEOUT_UNDEFINED
    | `String "DEFAULT_SCHEDULE_TO_START_TIMEOUT_UNDEFINED" ->
        DEFAULT_SCHEDULE_TO_START_TIMEOUT_UNDEFINED
    | `String "DEFAULT_TASK_LIST_UNDEFINED" -> DEFAULT_TASK_LIST_UNDEFINED
    | `String "DEFAULT_SCHEDULE_TO_CLOSE_TIMEOUT_UNDEFINED" ->
        DEFAULT_SCHEDULE_TO_CLOSE_TIMEOUT_UNDEFINED
    | `String "ACTIVITY_CREATION_RATE_EXCEEDED" -> ACTIVITY_CREATION_RATE_EXCEEDED
    | `String "OPEN_ACTIVITIES_LIMIT_EXCEEDED" -> OPEN_ACTIVITIES_LIMIT_EXCEEDED
    | `String "ACTIVITY_ID_ALREADY_IN_USE" -> ACTIVITY_ID_ALREADY_IN_USE
    | `String "ACTIVITY_TYPE_DOES_NOT_EXIST" -> ACTIVITY_TYPE_DOES_NOT_EXIST
    | `String "ACTIVITY_TYPE_DEPRECATED" -> ACTIVITY_TYPE_DEPRECATED
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "ScheduleActivityTaskFailedCause")
     : schedule_activity_task_failed_cause)
    : schedule_activity_task_failed_cause)

let schedule_activity_task_failed_event_attributes_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     decision_task_completed_event_id =
       value_for_key_or ~default:0L event_id_of_yojson "decisionTaskCompletedEventId" _list path;
     cause =
       value_for_key_or
         ~default:(Unknown_value "" : schedule_activity_task_failed_cause)
         schedule_activity_task_failed_cause_of_yojson "cause" _list path;
     activity_id = value_for_key_or ~default:"" activity_id_of_yojson "activityId" _list path;
     activity_type =
       value_for_key_or
         ~default:({ version = ""; name = "" } : activity_type)
         activity_type_of_yojson "activityType" _list path;
   }
    : schedule_activity_task_failed_event_attributes)

let request_cancel_activity_task_failed_cause_of_yojson (tree : t) path =
  ((match tree with
    | `String "OPERATION_NOT_PERMITTED" -> OPERATION_NOT_PERMITTED
    | `String "ACTIVITY_ID_UNKNOWN" -> ACTIVITY_ID_UNKNOWN
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "RequestCancelActivityTaskFailedCause")
     : request_cancel_activity_task_failed_cause)
    : request_cancel_activity_task_failed_cause)

let request_cancel_activity_task_failed_event_attributes_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     decision_task_completed_event_id =
       value_for_key_or ~default:0L event_id_of_yojson "decisionTaskCompletedEventId" _list path;
     cause =
       value_for_key_or
         ~default:(Unknown_value "" : request_cancel_activity_task_failed_cause)
         request_cancel_activity_task_failed_cause_of_yojson "cause" _list path;
     activity_id = value_for_key_or ~default:"" activity_id_of_yojson "activityId" _list path;
   }
    : request_cancel_activity_task_failed_event_attributes)

let cancel_timer_failed_cause_of_yojson (tree : t) path =
  ((match tree with
    | `String "OPERATION_NOT_PERMITTED" -> OPERATION_NOT_PERMITTED
    | `String "TIMER_ID_UNKNOWN" -> TIMER_ID_UNKNOWN
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "CancelTimerFailedCause")
     : cancel_timer_failed_cause)
    : cancel_timer_failed_cause)

let cancel_timer_failed_event_attributes_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     decision_task_completed_event_id =
       value_for_key_or ~default:0L event_id_of_yojson "decisionTaskCompletedEventId" _list path;
     cause =
       value_for_key_or
         ~default:(Unknown_value "" : cancel_timer_failed_cause)
         cancel_timer_failed_cause_of_yojson "cause" _list path;
     timer_id = value_for_key_or ~default:"" timer_id_of_yojson "timerId" _list path;
   }
    : cancel_timer_failed_event_attributes)

let lambda_function_scheduled_event_attributes_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     decision_task_completed_event_id =
       value_for_key_or ~default:0L event_id_of_yojson "decisionTaskCompletedEventId" _list path;
     start_to_close_timeout =
       option_of_yojson
         (value_for_key duration_in_seconds_optional_of_yojson "startToCloseTimeout")
         _list path;
     input = option_of_yojson (value_for_key function_input_of_yojson "input") _list path;
     control = option_of_yojson (value_for_key data_of_yojson "control") _list path;
     name = value_for_key_or ~default:"" function_name_of_yojson "name" _list path;
     id = value_for_key_or ~default:"" function_id_of_yojson "id" _list path;
   }
    : lambda_function_scheduled_event_attributes)

let lambda_function_started_event_attributes_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     scheduled_event_id =
       value_for_key_or ~default:0L event_id_of_yojson "scheduledEventId" _list path;
   }
    : lambda_function_started_event_attributes)

let lambda_function_completed_event_attributes_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     result_ = option_of_yojson (value_for_key data_of_yojson "result") _list path;
     started_event_id = value_for_key_or ~default:0L event_id_of_yojson "startedEventId" _list path;
     scheduled_event_id =
       value_for_key_or ~default:0L event_id_of_yojson "scheduledEventId" _list path;
   }
    : lambda_function_completed_event_attributes)

let lambda_function_failed_event_attributes_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     details = option_of_yojson (value_for_key data_of_yojson "details") _list path;
     reason = option_of_yojson (value_for_key failure_reason_of_yojson "reason") _list path;
     started_event_id = value_for_key_or ~default:0L event_id_of_yojson "startedEventId" _list path;
     scheduled_event_id =
       value_for_key_or ~default:0L event_id_of_yojson "scheduledEventId" _list path;
   }
    : lambda_function_failed_event_attributes)

let lambda_function_timeout_type_of_yojson (tree : t) path =
  ((match tree with
    | `String "START_TO_CLOSE" -> START_TO_CLOSE
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "LambdaFunctionTimeoutType")
     : lambda_function_timeout_type)
    : lambda_function_timeout_type)

let lambda_function_timed_out_event_attributes_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     timeout_type =
       option_of_yojson
         (value_for_key lambda_function_timeout_type_of_yojson "timeoutType")
         _list path;
     started_event_id = value_for_key_or ~default:0L event_id_of_yojson "startedEventId" _list path;
     scheduled_event_id =
       value_for_key_or ~default:0L event_id_of_yojson "scheduledEventId" _list path;
   }
    : lambda_function_timed_out_event_attributes)

let schedule_lambda_function_failed_cause_of_yojson (tree : t) path =
  ((match tree with
    | `String "LAMBDA_SERVICE_NOT_AVAILABLE_IN_REGION" -> LAMBDA_SERVICE_NOT_AVAILABLE_IN_REGION
    | `String "LAMBDA_FUNCTION_CREATION_RATE_EXCEEDED" -> LAMBDA_FUNCTION_CREATION_RATE_EXCEEDED
    | `String "OPEN_LAMBDA_FUNCTIONS_LIMIT_EXCEEDED" -> OPEN_LAMBDA_FUNCTIONS_LIMIT_EXCEEDED
    | `String "ID_ALREADY_IN_USE" -> ID_ALREADY_IN_USE
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "ScheduleLambdaFunctionFailedCause")
     : schedule_lambda_function_failed_cause)
    : schedule_lambda_function_failed_cause)

let schedule_lambda_function_failed_event_attributes_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     decision_task_completed_event_id =
       value_for_key_or ~default:0L event_id_of_yojson "decisionTaskCompletedEventId" _list path;
     cause =
       value_for_key_or
         ~default:(Unknown_value "" : schedule_lambda_function_failed_cause)
         schedule_lambda_function_failed_cause_of_yojson "cause" _list path;
     name = value_for_key_or ~default:"" function_name_of_yojson "name" _list path;
     id = value_for_key_or ~default:"" function_id_of_yojson "id" _list path;
   }
    : schedule_lambda_function_failed_event_attributes)

let history_event_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     start_lambda_function_failed_event_attributes =
       option_of_yojson
         (value_for_key start_lambda_function_failed_event_attributes_of_yojson
            "startLambdaFunctionFailedEventAttributes")
         _list path;
     schedule_lambda_function_failed_event_attributes =
       option_of_yojson
         (value_for_key schedule_lambda_function_failed_event_attributes_of_yojson
            "scheduleLambdaFunctionFailedEventAttributes")
         _list path;
     lambda_function_timed_out_event_attributes =
       option_of_yojson
         (value_for_key lambda_function_timed_out_event_attributes_of_yojson
            "lambdaFunctionTimedOutEventAttributes")
         _list path;
     lambda_function_failed_event_attributes =
       option_of_yojson
         (value_for_key lambda_function_failed_event_attributes_of_yojson
            "lambdaFunctionFailedEventAttributes")
         _list path;
     lambda_function_completed_event_attributes =
       option_of_yojson
         (value_for_key lambda_function_completed_event_attributes_of_yojson
            "lambdaFunctionCompletedEventAttributes")
         _list path;
     lambda_function_started_event_attributes =
       option_of_yojson
         (value_for_key lambda_function_started_event_attributes_of_yojson
            "lambdaFunctionStartedEventAttributes")
         _list path;
     lambda_function_scheduled_event_attributes =
       option_of_yojson
         (value_for_key lambda_function_scheduled_event_attributes_of_yojson
            "lambdaFunctionScheduledEventAttributes")
         _list path;
     start_child_workflow_execution_failed_event_attributes =
       option_of_yojson
         (value_for_key start_child_workflow_execution_failed_event_attributes_of_yojson
            "startChildWorkflowExecutionFailedEventAttributes")
         _list path;
     cancel_timer_failed_event_attributes =
       option_of_yojson
         (value_for_key cancel_timer_failed_event_attributes_of_yojson
            "cancelTimerFailedEventAttributes")
         _list path;
     start_timer_failed_event_attributes =
       option_of_yojson
         (value_for_key start_timer_failed_event_attributes_of_yojson
            "startTimerFailedEventAttributes")
         _list path;
     request_cancel_activity_task_failed_event_attributes =
       option_of_yojson
         (value_for_key request_cancel_activity_task_failed_event_attributes_of_yojson
            "requestCancelActivityTaskFailedEventAttributes")
         _list path;
     schedule_activity_task_failed_event_attributes =
       option_of_yojson
         (value_for_key schedule_activity_task_failed_event_attributes_of_yojson
            "scheduleActivityTaskFailedEventAttributes")
         _list path;
     request_cancel_external_workflow_execution_failed_event_attributes =
       option_of_yojson
         (value_for_key request_cancel_external_workflow_execution_failed_event_attributes_of_yojson
            "requestCancelExternalWorkflowExecutionFailedEventAttributes")
         _list path;
     request_cancel_external_workflow_execution_initiated_event_attributes =
       option_of_yojson
         (value_for_key
            request_cancel_external_workflow_execution_initiated_event_attributes_of_yojson
            "requestCancelExternalWorkflowExecutionInitiatedEventAttributes")
         _list path;
     external_workflow_execution_cancel_requested_event_attributes =
       option_of_yojson
         (value_for_key external_workflow_execution_cancel_requested_event_attributes_of_yojson
            "externalWorkflowExecutionCancelRequestedEventAttributes")
         _list path;
     signal_external_workflow_execution_failed_event_attributes =
       option_of_yojson
         (value_for_key signal_external_workflow_execution_failed_event_attributes_of_yojson
            "signalExternalWorkflowExecutionFailedEventAttributes")
         _list path;
     external_workflow_execution_signaled_event_attributes =
       option_of_yojson
         (value_for_key external_workflow_execution_signaled_event_attributes_of_yojson
            "externalWorkflowExecutionSignaledEventAttributes")
         _list path;
     signal_external_workflow_execution_initiated_event_attributes =
       option_of_yojson
         (value_for_key signal_external_workflow_execution_initiated_event_attributes_of_yojson
            "signalExternalWorkflowExecutionInitiatedEventAttributes")
         _list path;
     child_workflow_execution_terminated_event_attributes =
       option_of_yojson
         (value_for_key child_workflow_execution_terminated_event_attributes_of_yojson
            "childWorkflowExecutionTerminatedEventAttributes")
         _list path;
     child_workflow_execution_canceled_event_attributes =
       option_of_yojson
         (value_for_key child_workflow_execution_canceled_event_attributes_of_yojson
            "childWorkflowExecutionCanceledEventAttributes")
         _list path;
     child_workflow_execution_timed_out_event_attributes =
       option_of_yojson
         (value_for_key child_workflow_execution_timed_out_event_attributes_of_yojson
            "childWorkflowExecutionTimedOutEventAttributes")
         _list path;
     child_workflow_execution_failed_event_attributes =
       option_of_yojson
         (value_for_key child_workflow_execution_failed_event_attributes_of_yojson
            "childWorkflowExecutionFailedEventAttributes")
         _list path;
     child_workflow_execution_completed_event_attributes =
       option_of_yojson
         (value_for_key child_workflow_execution_completed_event_attributes_of_yojson
            "childWorkflowExecutionCompletedEventAttributes")
         _list path;
     child_workflow_execution_started_event_attributes =
       option_of_yojson
         (value_for_key child_workflow_execution_started_event_attributes_of_yojson
            "childWorkflowExecutionStartedEventAttributes")
         _list path;
     start_child_workflow_execution_initiated_event_attributes =
       option_of_yojson
         (value_for_key start_child_workflow_execution_initiated_event_attributes_of_yojson
            "startChildWorkflowExecutionInitiatedEventAttributes")
         _list path;
     timer_canceled_event_attributes =
       option_of_yojson
         (value_for_key timer_canceled_event_attributes_of_yojson "timerCanceledEventAttributes")
         _list path;
     timer_fired_event_attributes =
       option_of_yojson
         (value_for_key timer_fired_event_attributes_of_yojson "timerFiredEventAttributes")
         _list path;
     timer_started_event_attributes =
       option_of_yojson
         (value_for_key timer_started_event_attributes_of_yojson "timerStartedEventAttributes")
         _list path;
     record_marker_failed_event_attributes =
       option_of_yojson
         (value_for_key record_marker_failed_event_attributes_of_yojson
            "recordMarkerFailedEventAttributes")
         _list path;
     marker_recorded_event_attributes =
       option_of_yojson
         (value_for_key marker_recorded_event_attributes_of_yojson "markerRecordedEventAttributes")
         _list path;
     workflow_execution_signaled_event_attributes =
       option_of_yojson
         (value_for_key workflow_execution_signaled_event_attributes_of_yojson
            "workflowExecutionSignaledEventAttributes")
         _list path;
     activity_task_cancel_requested_event_attributes =
       option_of_yojson
         (value_for_key activity_task_cancel_requested_event_attributes_of_yojson
            "activityTaskCancelRequestedEventAttributes")
         _list path;
     activity_task_canceled_event_attributes =
       option_of_yojson
         (value_for_key activity_task_canceled_event_attributes_of_yojson
            "activityTaskCanceledEventAttributes")
         _list path;
     activity_task_timed_out_event_attributes =
       option_of_yojson
         (value_for_key activity_task_timed_out_event_attributes_of_yojson
            "activityTaskTimedOutEventAttributes")
         _list path;
     activity_task_failed_event_attributes =
       option_of_yojson
         (value_for_key activity_task_failed_event_attributes_of_yojson
            "activityTaskFailedEventAttributes")
         _list path;
     activity_task_completed_event_attributes =
       option_of_yojson
         (value_for_key activity_task_completed_event_attributes_of_yojson
            "activityTaskCompletedEventAttributes")
         _list path;
     activity_task_started_event_attributes =
       option_of_yojson
         (value_for_key activity_task_started_event_attributes_of_yojson
            "activityTaskStartedEventAttributes")
         _list path;
     activity_task_scheduled_event_attributes =
       option_of_yojson
         (value_for_key activity_task_scheduled_event_attributes_of_yojson
            "activityTaskScheduledEventAttributes")
         _list path;
     decision_task_timed_out_event_attributes =
       option_of_yojson
         (value_for_key decision_task_timed_out_event_attributes_of_yojson
            "decisionTaskTimedOutEventAttributes")
         _list path;
     decision_task_completed_event_attributes =
       option_of_yojson
         (value_for_key decision_task_completed_event_attributes_of_yojson
            "decisionTaskCompletedEventAttributes")
         _list path;
     decision_task_started_event_attributes =
       option_of_yojson
         (value_for_key decision_task_started_event_attributes_of_yojson
            "decisionTaskStartedEventAttributes")
         _list path;
     decision_task_scheduled_event_attributes =
       option_of_yojson
         (value_for_key decision_task_scheduled_event_attributes_of_yojson
            "decisionTaskScheduledEventAttributes")
         _list path;
     workflow_execution_cancel_requested_event_attributes =
       option_of_yojson
         (value_for_key workflow_execution_cancel_requested_event_attributes_of_yojson
            "workflowExecutionCancelRequestedEventAttributes")
         _list path;
     workflow_execution_terminated_event_attributes =
       option_of_yojson
         (value_for_key workflow_execution_terminated_event_attributes_of_yojson
            "workflowExecutionTerminatedEventAttributes")
         _list path;
     continue_as_new_workflow_execution_failed_event_attributes =
       option_of_yojson
         (value_for_key continue_as_new_workflow_execution_failed_event_attributes_of_yojson
            "continueAsNewWorkflowExecutionFailedEventAttributes")
         _list path;
     workflow_execution_continued_as_new_event_attributes =
       option_of_yojson
         (value_for_key workflow_execution_continued_as_new_event_attributes_of_yojson
            "workflowExecutionContinuedAsNewEventAttributes")
         _list path;
     cancel_workflow_execution_failed_event_attributes =
       option_of_yojson
         (value_for_key cancel_workflow_execution_failed_event_attributes_of_yojson
            "cancelWorkflowExecutionFailedEventAttributes")
         _list path;
     workflow_execution_canceled_event_attributes =
       option_of_yojson
         (value_for_key workflow_execution_canceled_event_attributes_of_yojson
            "workflowExecutionCanceledEventAttributes")
         _list path;
     workflow_execution_timed_out_event_attributes =
       option_of_yojson
         (value_for_key workflow_execution_timed_out_event_attributes_of_yojson
            "workflowExecutionTimedOutEventAttributes")
         _list path;
     fail_workflow_execution_failed_event_attributes =
       option_of_yojson
         (value_for_key fail_workflow_execution_failed_event_attributes_of_yojson
            "failWorkflowExecutionFailedEventAttributes")
         _list path;
     workflow_execution_failed_event_attributes =
       option_of_yojson
         (value_for_key workflow_execution_failed_event_attributes_of_yojson
            "workflowExecutionFailedEventAttributes")
         _list path;
     complete_workflow_execution_failed_event_attributes =
       option_of_yojson
         (value_for_key complete_workflow_execution_failed_event_attributes_of_yojson
            "completeWorkflowExecutionFailedEventAttributes")
         _list path;
     workflow_execution_completed_event_attributes =
       option_of_yojson
         (value_for_key workflow_execution_completed_event_attributes_of_yojson
            "workflowExecutionCompletedEventAttributes")
         _list path;
     workflow_execution_started_event_attributes =
       option_of_yojson
         (value_for_key workflow_execution_started_event_attributes_of_yojson
            "workflowExecutionStartedEventAttributes")
         _list path;
     event_id = value_for_key_or ~default:0L event_id_of_yojson "eventId" _list path;
     event_type =
       value_for_key_or
         ~default:(Unknown_value "" : event_type)
         event_type_of_yojson "eventType" _list path;
     event_timestamp =
       value_for_key_or
         ~default:(Stdlib.Option.get (Smaws_Lib.CoreTypes.Timestamp.of_float_s 0.))
         timestamp_of_yojson "eventTimestamp" _list path;
   }
    : history_event)

let history_event_list_of_yojson tree path = list_of_yojson history_event_of_yojson tree path

let decision_task_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     previous_started_event_id =
       Some (value_for_key_or ~default:0L event_id_of_yojson "previousStartedEventId" _list path);
     next_page_token =
       option_of_yojson (value_for_key page_token_of_yojson "nextPageToken") _list path;
     events = value_for_key_or ~default:[] history_event_list_of_yojson "events" _list path;
     workflow_type =
       value_for_key_or
         ~default:({ version = ""; name = "" } : workflow_type)
         workflow_type_of_yojson "workflowType" _list path;
     workflow_execution =
       value_for_key_or
         ~default:({ run_id = ""; workflow_id = "" } : workflow_execution)
         workflow_execution_of_yojson "workflowExecution" _list path;
     started_event_id = value_for_key_or ~default:0L event_id_of_yojson "startedEventId" _list path;
     task_token = value_for_key_or ~default:"" task_token_of_yojson "taskToken" _list path;
   }
    : decision_task)

let activity_task_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     input = option_of_yojson (value_for_key data_of_yojson "input") _list path;
     activity_type =
       value_for_key_or
         ~default:({ version = ""; name = "" } : activity_type)
         activity_type_of_yojson "activityType" _list path;
     workflow_execution =
       value_for_key_or
         ~default:({ run_id = ""; workflow_id = "" } : workflow_execution)
         workflow_execution_of_yojson "workflowExecution" _list path;
     started_event_id = value_for_key_or ~default:0L event_id_of_yojson "startedEventId" _list path;
     activity_id = value_for_key_or ~default:"" activity_id_of_yojson "activityId" _list path;
     task_token = value_for_key_or ~default:"" task_token_of_yojson "taskToken" _list path;
   }
    : activity_task)

let list_tags_for_resource_output_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ tags = option_of_yojson (value_for_key resource_tag_list_of_yojson "tags") _list path }
    : list_tags_for_resource_output)

let domain_info_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     arn = option_of_yojson (value_for_key arn_of_yojson "arn") _list path;
     description = option_of_yojson (value_for_key description_of_yojson "description") _list path;
     status =
       value_for_key_or
         ~default:(Unknown_value "" : registration_status)
         registration_status_of_yojson "status" _list path;
     name = value_for_key_or ~default:"" domain_name_of_yojson "name" _list path;
   }
    : domain_info)

let domain_info_list_of_yojson tree path = list_of_yojson domain_info_of_yojson tree path

let domain_infos_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     next_page_token =
       option_of_yojson (value_for_key page_token_of_yojson "nextPageToken") _list path;
     domain_infos = value_for_key_or ~default:[] domain_info_list_of_yojson "domainInfos" _list path;
   }
    : domain_infos)

let activity_type_info_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     deprecation_date =
       option_of_yojson (value_for_key timestamp_of_yojson "deprecationDate") _list path;
     creation_date =
       value_for_key_or
         ~default:(Stdlib.Option.get (Smaws_Lib.CoreTypes.Timestamp.of_float_s 0.))
         timestamp_of_yojson "creationDate" _list path;
     description = option_of_yojson (value_for_key description_of_yojson "description") _list path;
     status =
       value_for_key_or
         ~default:(Unknown_value "" : registration_status)
         registration_status_of_yojson "status" _list path;
     activity_type =
       value_for_key_or
         ~default:({ version = ""; name = "" } : activity_type)
         activity_type_of_yojson "activityType" _list path;
   }
    : activity_type_info)

let activity_type_info_list_of_yojson tree path =
  list_of_yojson activity_type_info_of_yojson tree path

let activity_type_infos_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     next_page_token =
       option_of_yojson (value_for_key page_token_of_yojson "nextPageToken") _list path;
     type_infos =
       value_for_key_or ~default:[] activity_type_info_list_of_yojson "typeInfos" _list path;
   }
    : activity_type_infos)

let history_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     next_page_token =
       option_of_yojson (value_for_key page_token_of_yojson "nextPageToken") _list path;
     events = value_for_key_or ~default:[] history_event_list_of_yojson "events" _list path;
   }
    : history)

let domain_configuration_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     workflow_execution_retention_period_in_days =
       value_for_key_or ~default:"" duration_in_days_of_yojson
         "workflowExecutionRetentionPeriodInDays" _list path;
   }
    : domain_configuration)

let domain_detail_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     configuration =
       value_for_key_or
         ~default:({ workflow_execution_retention_period_in_days = "" } : domain_configuration)
         domain_configuration_of_yojson "configuration" _list path;
     domain_info =
       value_for_key_or
         ~default:
           ({
              arn = None;
              description = None;
              status = (Unknown_value "" : registration_status);
              name = "";
            }
             : domain_info)
         domain_info_of_yojson "domainInfo" _list path;
   }
    : domain_detail)

let activity_type_configuration_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     default_task_schedule_to_close_timeout =
       option_of_yojson
         (value_for_key duration_in_seconds_optional_of_yojson "defaultTaskScheduleToCloseTimeout")
         _list path;
     default_task_schedule_to_start_timeout =
       option_of_yojson
         (value_for_key duration_in_seconds_optional_of_yojson "defaultTaskScheduleToStartTimeout")
         _list path;
     default_task_priority =
       option_of_yojson (value_for_key task_priority_of_yojson "defaultTaskPriority") _list path;
     default_task_list =
       option_of_yojson (value_for_key task_list_of_yojson "defaultTaskList") _list path;
     default_task_heartbeat_timeout =
       option_of_yojson
         (value_for_key duration_in_seconds_optional_of_yojson "defaultTaskHeartbeatTimeout")
         _list path;
     default_task_start_to_close_timeout =
       option_of_yojson
         (value_for_key duration_in_seconds_optional_of_yojson "defaultTaskStartToCloseTimeout")
         _list path;
   }
    : activity_type_configuration)

let activity_type_detail_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     configuration =
       value_for_key_or
         ~default:
           ({
              default_task_schedule_to_close_timeout = None;
              default_task_schedule_to_start_timeout = None;
              default_task_priority = None;
              default_task_list = None;
              default_task_heartbeat_timeout = None;
              default_task_start_to_close_timeout = None;
            }
             : activity_type_configuration)
         activity_type_configuration_of_yojson "configuration" _list path;
     type_info =
       value_for_key_or
         ~default:
           ({
              deprecation_date = None;
              creation_date = Stdlib.Option.get (Smaws_Lib.CoreTypes.Timestamp.of_float_s 0.);
              description = None;
              status = (Unknown_value "" : registration_status);
              activity_type = ({ version = ""; name = "" } : activity_type);
            }
             : activity_type_info)
         activity_type_info_of_yojson "typeInfo" _list path;
   }
    : activity_type_detail)

let domain_deprecated_fault_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "message") _list path }
    : domain_deprecated_fault)

let pending_task_count_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     truncated = Some (value_for_key_or ~default:false truncated_of_yojson "truncated" _list path);
     count = value_for_key_or ~default:0 count_of_yojson "count" _list path;
   }
    : pending_task_count)
