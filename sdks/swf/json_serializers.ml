open Smaws_Lib.Json.SerializeHelpers
open Types

let name_to_yojson = string_to_yojson
let version_to_yojson = string_to_yojson

let workflow_type_to_yojson (x : workflow_type) =
  assoc_to_yojson
    [ ("version", Some (version_to_yojson x.version)); ("name", Some (name_to_yojson x.name)) ]

let registration_status_to_yojson (x : registration_status) =
  match x with
  | DEPRECATED -> `String "DEPRECATED"
  | REGISTERED -> `String "REGISTERED"
  | Unknown_value v -> `String v

let description_to_yojson = string_to_yojson
let timestamp_to_yojson = timestamp_epoch_seconds_to_yojson
let page_token_to_yojson = string_to_yojson
let version_optional_to_yojson = string_to_yojson

let workflow_type_filter_to_yojson (x : workflow_type_filter) =
  assoc_to_yojson
    [
      ("version", option_to_yojson version_optional_to_yojson x.version);
      ("name", Some (name_to_yojson x.name));
    ]

let duration_in_seconds_optional_to_yojson = string_to_yojson
let task_list_to_yojson (x : task_list) = assoc_to_yojson [ ("name", Some (name_to_yojson x.name)) ]
let task_priority_to_yojson = string_to_yojson

let child_policy_to_yojson (x : child_policy) =
  match x with
  | ABANDON -> `String "ABANDON"
  | REQUEST_CANCEL -> `String "REQUEST_CANCEL"
  | TERMINATE -> `String "TERMINATE"
  | Unknown_value v -> `String v

let arn_to_yojson = string_to_yojson
let workflow_run_id_optional_to_yojson = string_to_yojson
let workflow_run_id_to_yojson = string_to_yojson
let workflow_id_to_yojson = string_to_yojson
let terminate_reason_to_yojson = string_to_yojson
let data_to_yojson = string_to_yojson
let tag_to_yojson = string_to_yojson
let tag_list_to_yojson tree = list_to_yojson tag_to_yojson tree

let workflow_execution_to_yojson (x : workflow_execution) =
  assoc_to_yojson
    [
      ("runId", Some (workflow_run_id_to_yojson x.run_id));
      ("workflowId", Some (workflow_id_to_yojson x.workflow_id));
    ]

let signal_name_to_yojson = string_to_yojson

let close_status_to_yojson (x : close_status) =
  match x with
  | TIMED_OUT -> `String "TIMED_OUT"
  | CONTINUED_AS_NEW -> `String "CONTINUED_AS_NEW"
  | TERMINATED -> `String "TERMINATED"
  | CANCELED -> `String "CANCELED"
  | FAILED -> `String "FAILED"
  | COMPLETED -> `String "COMPLETED"
  | Unknown_value v -> `String v

let workflow_execution_filter_to_yojson (x : workflow_execution_filter) =
  assoc_to_yojson [ ("workflowId", Some (workflow_id_to_yojson x.workflow_id)) ]

let failure_reason_to_yojson = string_to_yojson
let duration_in_seconds_to_yojson = string_to_yojson
let resource_tag_key_to_yojson = string_to_yojson
let resource_tag_key_list_to_yojson tree = list_to_yojson resource_tag_key_to_yojson tree

let untag_resource_input_to_yojson (x : untag_resource_input) =
  assoc_to_yojson
    [
      ("tagKeys", Some (resource_tag_key_list_to_yojson x.tag_keys));
      ("resourceArn", Some (arn_to_yojson x.resource_arn));
    ]

let domain_name_to_yojson = string_to_yojson

let undeprecate_workflow_type_input_to_yojson (x : undeprecate_workflow_type_input) =
  assoc_to_yojson
    [
      ("workflowType", Some (workflow_type_to_yojson x.workflow_type));
      ("domain", Some (domain_name_to_yojson x.domain));
    ]

let undeprecate_domain_input_to_yojson (x : undeprecate_domain_input) =
  assoc_to_yojson [ ("name", Some (domain_name_to_yojson x.name)) ]

let activity_type_to_yojson (x : activity_type) =
  assoc_to_yojson
    [ ("version", Some (version_to_yojson x.version)); ("name", Some (name_to_yojson x.name)) ]

let undeprecate_activity_type_input_to_yojson (x : undeprecate_activity_type_input) =
  assoc_to_yojson
    [
      ("activityType", Some (activity_type_to_yojson x.activity_type));
      ("domain", Some (domain_name_to_yojson x.domain));
    ]

let timer_id_to_yojson = string_to_yojson

let terminate_workflow_execution_input_to_yojson (x : terminate_workflow_execution_input) =
  assoc_to_yojson
    [
      ("childPolicy", option_to_yojson child_policy_to_yojson x.child_policy);
      ("details", option_to_yojson data_to_yojson x.details);
      ("reason", option_to_yojson terminate_reason_to_yojson x.reason);
      ("runId", option_to_yojson workflow_run_id_optional_to_yojson x.run_id);
      ("workflowId", Some (workflow_id_to_yojson x.workflow_id));
      ("domain", Some (domain_name_to_yojson x.domain));
    ]

let task_token_to_yojson = string_to_yojson
let resource_tag_value_to_yojson = string_to_yojson

let resource_tag_to_yojson (x : resource_tag) =
  assoc_to_yojson
    [
      ("value", option_to_yojson resource_tag_value_to_yojson x.value);
      ("key", Some (resource_tag_key_to_yojson x.key));
    ]

let resource_tag_list_to_yojson tree = list_to_yojson resource_tag_to_yojson tree

let tag_resource_input_to_yojson (x : tag_resource_input) =
  assoc_to_yojson
    [
      ("tags", Some (resource_tag_list_to_yojson x.tags));
      ("resourceArn", Some (arn_to_yojson x.resource_arn));
    ]

let tag_filter_to_yojson (x : tag_filter) = assoc_to_yojson [ ("tag", Some (tag_to_yojson x.tag)) ]

let start_workflow_execution_input_to_yojson (x : start_workflow_execution_input) =
  assoc_to_yojson
    [
      ("lambdaRole", option_to_yojson arn_to_yojson x.lambda_role);
      ("childPolicy", option_to_yojson child_policy_to_yojson x.child_policy);
      ( "taskStartToCloseTimeout",
        option_to_yojson duration_in_seconds_optional_to_yojson x.task_start_to_close_timeout );
      ("tagList", option_to_yojson tag_list_to_yojson x.tag_list);
      ( "executionStartToCloseTimeout",
        option_to_yojson duration_in_seconds_optional_to_yojson x.execution_start_to_close_timeout
      );
      ("input", option_to_yojson data_to_yojson x.input);
      ("taskPriority", option_to_yojson task_priority_to_yojson x.task_priority);
      ("taskList", option_to_yojson task_list_to_yojson x.task_list);
      ("workflowType", Some (workflow_type_to_yojson x.workflow_type));
      ("workflowId", Some (workflow_id_to_yojson x.workflow_id));
      ("domain", Some (domain_name_to_yojson x.domain));
    ]

let start_timer_decision_attributes_to_yojson (x : start_timer_decision_attributes) =
  assoc_to_yojson
    [
      ("startToFireTimeout", Some (duration_in_seconds_to_yojson x.start_to_fire_timeout));
      ("control", option_to_yojson data_to_yojson x.control);
      ("timerId", Some (timer_id_to_yojson x.timer_id));
    ]

let start_child_workflow_execution_decision_attributes_to_yojson
    (x : start_child_workflow_execution_decision_attributes) =
  assoc_to_yojson
    [
      ("lambdaRole", option_to_yojson arn_to_yojson x.lambda_role);
      ("tagList", option_to_yojson tag_list_to_yojson x.tag_list);
      ("childPolicy", option_to_yojson child_policy_to_yojson x.child_policy);
      ( "taskStartToCloseTimeout",
        option_to_yojson duration_in_seconds_optional_to_yojson x.task_start_to_close_timeout );
      ("taskPriority", option_to_yojson task_priority_to_yojson x.task_priority);
      ("taskList", option_to_yojson task_list_to_yojson x.task_list);
      ( "executionStartToCloseTimeout",
        option_to_yojson duration_in_seconds_optional_to_yojson x.execution_start_to_close_timeout
      );
      ("input", option_to_yojson data_to_yojson x.input);
      ("control", option_to_yojson data_to_yojson x.control);
      ("workflowId", Some (workflow_id_to_yojson x.workflow_id));
      ("workflowType", Some (workflow_type_to_yojson x.workflow_type));
    ]

let start_at_previous_started_event_to_yojson = bool_to_yojson

let signal_workflow_execution_input_to_yojson (x : signal_workflow_execution_input) =
  assoc_to_yojson
    [
      ("input", option_to_yojson data_to_yojson x.input);
      ("signalName", Some (signal_name_to_yojson x.signal_name));
      ("runId", option_to_yojson workflow_run_id_optional_to_yojson x.run_id);
      ("workflowId", Some (workflow_id_to_yojson x.workflow_id));
      ("domain", Some (domain_name_to_yojson x.domain));
    ]

let decision_type_to_yojson (x : decision_type) =
  match x with
  | ScheduleLambdaFunction -> `String "ScheduleLambdaFunction"
  | StartChildWorkflowExecution -> `String "StartChildWorkflowExecution"
  | RequestCancelExternalWorkflowExecution -> `String "RequestCancelExternalWorkflowExecution"
  | SignalExternalWorkflowExecution -> `String "SignalExternalWorkflowExecution"
  | CancelTimer -> `String "CancelTimer"
  | StartTimer -> `String "StartTimer"
  | RecordMarker -> `String "RecordMarker"
  | ContinueAsNewWorkflowExecution -> `String "ContinueAsNewWorkflowExecution"
  | CancelWorkflowExecution -> `String "CancelWorkflowExecution"
  | FailWorkflowExecution -> `String "FailWorkflowExecution"
  | CompleteWorkflowExecution -> `String "CompleteWorkflowExecution"
  | RequestCancelActivityTask -> `String "RequestCancelActivityTask"
  | ScheduleActivityTask -> `String "ScheduleActivityTask"
  | Unknown_value v -> `String v

let activity_id_to_yojson = string_to_yojson

let schedule_activity_task_decision_attributes_to_yojson
    (x : schedule_activity_task_decision_attributes) =
  assoc_to_yojson
    [
      ( "heartbeatTimeout",
        option_to_yojson duration_in_seconds_optional_to_yojson x.heartbeat_timeout );
      ( "startToCloseTimeout",
        option_to_yojson duration_in_seconds_optional_to_yojson x.start_to_close_timeout );
      ( "scheduleToStartTimeout",
        option_to_yojson duration_in_seconds_optional_to_yojson x.schedule_to_start_timeout );
      ("taskPriority", option_to_yojson task_priority_to_yojson x.task_priority);
      ("taskList", option_to_yojson task_list_to_yojson x.task_list);
      ( "scheduleToCloseTimeout",
        option_to_yojson duration_in_seconds_optional_to_yojson x.schedule_to_close_timeout );
      ("input", option_to_yojson data_to_yojson x.input);
      ("control", option_to_yojson data_to_yojson x.control);
      ("activityId", Some (activity_id_to_yojson x.activity_id));
      ("activityType", Some (activity_type_to_yojson x.activity_type));
    ]

let request_cancel_activity_task_decision_attributes_to_yojson
    (x : request_cancel_activity_task_decision_attributes) =
  assoc_to_yojson [ ("activityId", Some (activity_id_to_yojson x.activity_id)) ]

let complete_workflow_execution_decision_attributes_to_yojson
    (x : complete_workflow_execution_decision_attributes) =
  assoc_to_yojson [ ("result", option_to_yojson data_to_yojson x.result_) ]

let fail_workflow_execution_decision_attributes_to_yojson
    (x : fail_workflow_execution_decision_attributes) =
  assoc_to_yojson
    [
      ("details", option_to_yojson data_to_yojson x.details);
      ("reason", option_to_yojson failure_reason_to_yojson x.reason);
    ]

let cancel_workflow_execution_decision_attributes_to_yojson
    (x : cancel_workflow_execution_decision_attributes) =
  assoc_to_yojson [ ("details", option_to_yojson data_to_yojson x.details) ]

let continue_as_new_workflow_execution_decision_attributes_to_yojson
    (x : continue_as_new_workflow_execution_decision_attributes) =
  assoc_to_yojson
    [
      ("lambdaRole", option_to_yojson arn_to_yojson x.lambda_role);
      ("workflowTypeVersion", option_to_yojson version_to_yojson x.workflow_type_version);
      ("tagList", option_to_yojson tag_list_to_yojson x.tag_list);
      ("childPolicy", option_to_yojson child_policy_to_yojson x.child_policy);
      ( "taskStartToCloseTimeout",
        option_to_yojson duration_in_seconds_optional_to_yojson x.task_start_to_close_timeout );
      ("taskPriority", option_to_yojson task_priority_to_yojson x.task_priority);
      ("taskList", option_to_yojson task_list_to_yojson x.task_list);
      ( "executionStartToCloseTimeout",
        option_to_yojson duration_in_seconds_optional_to_yojson x.execution_start_to_close_timeout
      );
      ("input", option_to_yojson data_to_yojson x.input);
    ]

let marker_name_to_yojson = string_to_yojson

let record_marker_decision_attributes_to_yojson (x : record_marker_decision_attributes) =
  assoc_to_yojson
    [
      ("details", option_to_yojson data_to_yojson x.details);
      ("markerName", Some (marker_name_to_yojson x.marker_name));
    ]

let cancel_timer_decision_attributes_to_yojson (x : cancel_timer_decision_attributes) =
  assoc_to_yojson [ ("timerId", Some (timer_id_to_yojson x.timer_id)) ]

let signal_external_workflow_execution_decision_attributes_to_yojson
    (x : signal_external_workflow_execution_decision_attributes) =
  assoc_to_yojson
    [
      ("control", option_to_yojson data_to_yojson x.control);
      ("input", option_to_yojson data_to_yojson x.input);
      ("signalName", Some (signal_name_to_yojson x.signal_name));
      ("runId", option_to_yojson workflow_run_id_optional_to_yojson x.run_id);
      ("workflowId", Some (workflow_id_to_yojson x.workflow_id));
    ]

let request_cancel_external_workflow_execution_decision_attributes_to_yojson
    (x : request_cancel_external_workflow_execution_decision_attributes) =
  assoc_to_yojson
    [
      ("control", option_to_yojson data_to_yojson x.control);
      ("runId", option_to_yojson workflow_run_id_optional_to_yojson x.run_id);
      ("workflowId", Some (workflow_id_to_yojson x.workflow_id));
    ]

let function_id_to_yojson = string_to_yojson
let function_name_to_yojson = string_to_yojson
let function_input_to_yojson = string_to_yojson

let schedule_lambda_function_decision_attributes_to_yojson
    (x : schedule_lambda_function_decision_attributes) =
  assoc_to_yojson
    [
      ( "startToCloseTimeout",
        option_to_yojson duration_in_seconds_optional_to_yojson x.start_to_close_timeout );
      ("input", option_to_yojson function_input_to_yojson x.input);
      ("control", option_to_yojson data_to_yojson x.control);
      ("name", Some (function_name_to_yojson x.name));
      ("id", Some (function_id_to_yojson x.id));
    ]

let decision_to_yojson (x : decision) =
  assoc_to_yojson
    [
      ( "scheduleLambdaFunctionDecisionAttributes",
        option_to_yojson schedule_lambda_function_decision_attributes_to_yojson
          x.schedule_lambda_function_decision_attributes );
      ( "startChildWorkflowExecutionDecisionAttributes",
        option_to_yojson start_child_workflow_execution_decision_attributes_to_yojson
          x.start_child_workflow_execution_decision_attributes );
      ( "requestCancelExternalWorkflowExecutionDecisionAttributes",
        option_to_yojson request_cancel_external_workflow_execution_decision_attributes_to_yojson
          x.request_cancel_external_workflow_execution_decision_attributes );
      ( "signalExternalWorkflowExecutionDecisionAttributes",
        option_to_yojson signal_external_workflow_execution_decision_attributes_to_yojson
          x.signal_external_workflow_execution_decision_attributes );
      ( "cancelTimerDecisionAttributes",
        option_to_yojson cancel_timer_decision_attributes_to_yojson
          x.cancel_timer_decision_attributes );
      ( "startTimerDecisionAttributes",
        option_to_yojson start_timer_decision_attributes_to_yojson x.start_timer_decision_attributes
      );
      ( "recordMarkerDecisionAttributes",
        option_to_yojson record_marker_decision_attributes_to_yojson
          x.record_marker_decision_attributes );
      ( "continueAsNewWorkflowExecutionDecisionAttributes",
        option_to_yojson continue_as_new_workflow_execution_decision_attributes_to_yojson
          x.continue_as_new_workflow_execution_decision_attributes );
      ( "cancelWorkflowExecutionDecisionAttributes",
        option_to_yojson cancel_workflow_execution_decision_attributes_to_yojson
          x.cancel_workflow_execution_decision_attributes );
      ( "failWorkflowExecutionDecisionAttributes",
        option_to_yojson fail_workflow_execution_decision_attributes_to_yojson
          x.fail_workflow_execution_decision_attributes );
      ( "completeWorkflowExecutionDecisionAttributes",
        option_to_yojson complete_workflow_execution_decision_attributes_to_yojson
          x.complete_workflow_execution_decision_attributes );
      ( "requestCancelActivityTaskDecisionAttributes",
        option_to_yojson request_cancel_activity_task_decision_attributes_to_yojson
          x.request_cancel_activity_task_decision_attributes );
      ( "scheduleActivityTaskDecisionAttributes",
        option_to_yojson schedule_activity_task_decision_attributes_to_yojson
          x.schedule_activity_task_decision_attributes );
      ("decisionType", Some (decision_type_to_yojson x.decision_type));
    ]

let decision_list_to_yojson tree = list_to_yojson decision_to_yojson tree

let respond_decision_task_completed_input_to_yojson (x : respond_decision_task_completed_input) =
  assoc_to_yojson
    [
      ( "taskListScheduleToStartTimeout",
        option_to_yojson duration_in_seconds_optional_to_yojson
          x.task_list_schedule_to_start_timeout );
      ("taskList", option_to_yojson task_list_to_yojson x.task_list);
      ("executionContext", option_to_yojson data_to_yojson x.execution_context);
      ("decisions", option_to_yojson decision_list_to_yojson x.decisions);
      ("taskToken", Some (task_token_to_yojson x.task_token));
    ]

let respond_activity_task_failed_input_to_yojson (x : respond_activity_task_failed_input) =
  assoc_to_yojson
    [
      ("details", option_to_yojson data_to_yojson x.details);
      ("reason", option_to_yojson failure_reason_to_yojson x.reason);
      ("taskToken", Some (task_token_to_yojson x.task_token));
    ]

let respond_activity_task_completed_input_to_yojson (x : respond_activity_task_completed_input) =
  assoc_to_yojson
    [
      ("result", option_to_yojson data_to_yojson x.result_);
      ("taskToken", Some (task_token_to_yojson x.task_token));
    ]

let respond_activity_task_canceled_input_to_yojson (x : respond_activity_task_canceled_input) =
  assoc_to_yojson
    [
      ("details", option_to_yojson data_to_yojson x.details);
      ("taskToken", Some (task_token_to_yojson x.task_token));
    ]

let request_cancel_workflow_execution_input_to_yojson (x : request_cancel_workflow_execution_input)
    =
  assoc_to_yojson
    [
      ("runId", option_to_yojson workflow_run_id_optional_to_yojson x.run_id);
      ("workflowId", Some (workflow_id_to_yojson x.workflow_id));
      ("domain", Some (domain_name_to_yojson x.domain));
    ]

let register_workflow_type_input_to_yojson (x : register_workflow_type_input) =
  assoc_to_yojson
    [
      ("defaultLambdaRole", option_to_yojson arn_to_yojson x.default_lambda_role);
      ("defaultChildPolicy", option_to_yojson child_policy_to_yojson x.default_child_policy);
      ("defaultTaskPriority", option_to_yojson task_priority_to_yojson x.default_task_priority);
      ("defaultTaskList", option_to_yojson task_list_to_yojson x.default_task_list);
      ( "defaultExecutionStartToCloseTimeout",
        option_to_yojson duration_in_seconds_optional_to_yojson
          x.default_execution_start_to_close_timeout );
      ( "defaultTaskStartToCloseTimeout",
        option_to_yojson duration_in_seconds_optional_to_yojson
          x.default_task_start_to_close_timeout );
      ("description", option_to_yojson description_to_yojson x.description);
      ("version", Some (version_to_yojson x.version));
      ("name", Some (name_to_yojson x.name));
      ("domain", Some (domain_name_to_yojson x.domain));
    ]

let duration_in_days_to_yojson = string_to_yojson

let register_domain_input_to_yojson (x : register_domain_input) =
  assoc_to_yojson
    [
      ("tags", option_to_yojson resource_tag_list_to_yojson x.tags);
      ( "workflowExecutionRetentionPeriodInDays",
        Some (duration_in_days_to_yojson x.workflow_execution_retention_period_in_days) );
      ("description", option_to_yojson description_to_yojson x.description);
      ("name", Some (domain_name_to_yojson x.name));
    ]

let register_activity_type_input_to_yojson (x : register_activity_type_input) =
  assoc_to_yojson
    [
      ( "defaultTaskScheduleToCloseTimeout",
        option_to_yojson duration_in_seconds_optional_to_yojson
          x.default_task_schedule_to_close_timeout );
      ( "defaultTaskScheduleToStartTimeout",
        option_to_yojson duration_in_seconds_optional_to_yojson
          x.default_task_schedule_to_start_timeout );
      ("defaultTaskPriority", option_to_yojson task_priority_to_yojson x.default_task_priority);
      ("defaultTaskList", option_to_yojson task_list_to_yojson x.default_task_list);
      ( "defaultTaskHeartbeatTimeout",
        option_to_yojson duration_in_seconds_optional_to_yojson x.default_task_heartbeat_timeout );
      ( "defaultTaskStartToCloseTimeout",
        option_to_yojson duration_in_seconds_optional_to_yojson
          x.default_task_start_to_close_timeout );
      ("description", option_to_yojson description_to_yojson x.description);
      ("version", Some (version_to_yojson x.version));
      ("name", Some (name_to_yojson x.name));
      ("domain", Some (domain_name_to_yojson x.domain));
    ]

let limited_data_to_yojson = string_to_yojson

let record_activity_task_heartbeat_input_to_yojson (x : record_activity_task_heartbeat_input) =
  assoc_to_yojson
    [
      ("details", option_to_yojson limited_data_to_yojson x.details);
      ("taskToken", Some (task_token_to_yojson x.task_token));
    ]

let identity_to_yojson = string_to_yojson
let page_size_to_yojson = int_to_yojson
let reverse_order_to_yojson = bool_to_yojson

let poll_for_decision_task_input_to_yojson (x : poll_for_decision_task_input) =
  assoc_to_yojson
    [
      ( "startAtPreviousStartedEvent",
        option_to_yojson start_at_previous_started_event_to_yojson x.start_at_previous_started_event
      );
      ("reverseOrder", option_to_yojson reverse_order_to_yojson x.reverse_order);
      ("maximumPageSize", option_to_yojson page_size_to_yojson x.maximum_page_size);
      ("nextPageToken", option_to_yojson page_token_to_yojson x.next_page_token);
      ("identity", option_to_yojson identity_to_yojson x.identity);
      ("taskList", Some (task_list_to_yojson x.task_list));
      ("domain", Some (domain_name_to_yojson x.domain));
    ]

let poll_for_activity_task_input_to_yojson (x : poll_for_activity_task_input) =
  assoc_to_yojson
    [
      ("identity", option_to_yojson identity_to_yojson x.identity);
      ("taskList", Some (task_list_to_yojson x.task_list));
      ("domain", Some (domain_name_to_yojson x.domain));
    ]

let list_workflow_types_input_to_yojson (x : list_workflow_types_input) =
  assoc_to_yojson
    [
      ("reverseOrder", option_to_yojson reverse_order_to_yojson x.reverse_order);
      ("maximumPageSize", option_to_yojson page_size_to_yojson x.maximum_page_size);
      ("nextPageToken", option_to_yojson page_token_to_yojson x.next_page_token);
      ("registrationStatus", Some (registration_status_to_yojson x.registration_status));
      ("name", option_to_yojson name_to_yojson x.name);
      ("domain", Some (domain_name_to_yojson x.domain));
    ]

let list_tags_for_resource_input_to_yojson (x : list_tags_for_resource_input) =
  assoc_to_yojson [ ("resourceArn", Some (arn_to_yojson x.resource_arn)) ]

let execution_time_filter_to_yojson (x : execution_time_filter) =
  assoc_to_yojson
    [
      ("latestDate", option_to_yojson timestamp_to_yojson x.latest_date);
      ("oldestDate", Some (timestamp_to_yojson x.oldest_date));
    ]

let list_open_workflow_executions_input_to_yojson (x : list_open_workflow_executions_input) =
  assoc_to_yojson
    [
      ("executionFilter", option_to_yojson workflow_execution_filter_to_yojson x.execution_filter);
      ("reverseOrder", option_to_yojson reverse_order_to_yojson x.reverse_order);
      ("maximumPageSize", option_to_yojson page_size_to_yojson x.maximum_page_size);
      ("nextPageToken", option_to_yojson page_token_to_yojson x.next_page_token);
      ("tagFilter", option_to_yojson tag_filter_to_yojson x.tag_filter);
      ("typeFilter", option_to_yojson workflow_type_filter_to_yojson x.type_filter);
      ("startTimeFilter", Some (execution_time_filter_to_yojson x.start_time_filter));
      ("domain", Some (domain_name_to_yojson x.domain));
    ]

let list_domains_input_to_yojson (x : list_domains_input) =
  assoc_to_yojson
    [
      ("reverseOrder", option_to_yojson reverse_order_to_yojson x.reverse_order);
      ("maximumPageSize", option_to_yojson page_size_to_yojson x.maximum_page_size);
      ("registrationStatus", Some (registration_status_to_yojson x.registration_status));
      ("nextPageToken", option_to_yojson page_token_to_yojson x.next_page_token);
    ]

let close_status_filter_to_yojson (x : close_status_filter) =
  assoc_to_yojson [ ("status", Some (close_status_to_yojson x.status)) ]

let list_closed_workflow_executions_input_to_yojson (x : list_closed_workflow_executions_input) =
  assoc_to_yojson
    [
      ("reverseOrder", option_to_yojson reverse_order_to_yojson x.reverse_order);
      ("maximumPageSize", option_to_yojson page_size_to_yojson x.maximum_page_size);
      ("nextPageToken", option_to_yojson page_token_to_yojson x.next_page_token);
      ("tagFilter", option_to_yojson tag_filter_to_yojson x.tag_filter);
      ("typeFilter", option_to_yojson workflow_type_filter_to_yojson x.type_filter);
      ("closeStatusFilter", option_to_yojson close_status_filter_to_yojson x.close_status_filter);
      ("executionFilter", option_to_yojson workflow_execution_filter_to_yojson x.execution_filter);
      ("closeTimeFilter", option_to_yojson execution_time_filter_to_yojson x.close_time_filter);
      ("startTimeFilter", option_to_yojson execution_time_filter_to_yojson x.start_time_filter);
      ("domain", Some (domain_name_to_yojson x.domain));
    ]

let list_activity_types_input_to_yojson (x : list_activity_types_input) =
  assoc_to_yojson
    [
      ("reverseOrder", option_to_yojson reverse_order_to_yojson x.reverse_order);
      ("maximumPageSize", option_to_yojson page_size_to_yojson x.maximum_page_size);
      ("nextPageToken", option_to_yojson page_token_to_yojson x.next_page_token);
      ("registrationStatus", Some (registration_status_to_yojson x.registration_status));
      ("name", option_to_yojson name_to_yojson x.name);
      ("domain", Some (domain_name_to_yojson x.domain));
    ]

let get_workflow_execution_history_input_to_yojson (x : get_workflow_execution_history_input) =
  assoc_to_yojson
    [
      ("reverseOrder", option_to_yojson reverse_order_to_yojson x.reverse_order);
      ("maximumPageSize", option_to_yojson page_size_to_yojson x.maximum_page_size);
      ("nextPageToken", option_to_yojson page_token_to_yojson x.next_page_token);
      ("execution", Some (workflow_execution_to_yojson x.execution));
      ("domain", Some (domain_name_to_yojson x.domain));
    ]

let describe_workflow_type_input_to_yojson (x : describe_workflow_type_input) =
  assoc_to_yojson
    [
      ("workflowType", Some (workflow_type_to_yojson x.workflow_type));
      ("domain", Some (domain_name_to_yojson x.domain));
    ]

let describe_workflow_execution_input_to_yojson (x : describe_workflow_execution_input) =
  assoc_to_yojson
    [
      ("execution", Some (workflow_execution_to_yojson x.execution));
      ("domain", Some (domain_name_to_yojson x.domain));
    ]

let describe_domain_input_to_yojson (x : describe_domain_input) =
  assoc_to_yojson [ ("name", Some (domain_name_to_yojson x.name)) ]

let describe_activity_type_input_to_yojson (x : describe_activity_type_input) =
  assoc_to_yojson
    [
      ("activityType", Some (activity_type_to_yojson x.activity_type));
      ("domain", Some (domain_name_to_yojson x.domain));
    ]

let deprecate_workflow_type_input_to_yojson (x : deprecate_workflow_type_input) =
  assoc_to_yojson
    [
      ("workflowType", Some (workflow_type_to_yojson x.workflow_type));
      ("domain", Some (domain_name_to_yojson x.domain));
    ]

let deprecate_domain_input_to_yojson (x : deprecate_domain_input) =
  assoc_to_yojson [ ("name", Some (domain_name_to_yojson x.name)) ]

let deprecate_activity_type_input_to_yojson (x : deprecate_activity_type_input) =
  assoc_to_yojson
    [
      ("activityType", Some (activity_type_to_yojson x.activity_type));
      ("domain", Some (domain_name_to_yojson x.domain));
    ]

let delete_workflow_type_input_to_yojson (x : delete_workflow_type_input) =
  assoc_to_yojson
    [
      ("workflowType", Some (workflow_type_to_yojson x.workflow_type));
      ("domain", Some (domain_name_to_yojson x.domain));
    ]

let delete_activity_type_input_to_yojson (x : delete_activity_type_input) =
  assoc_to_yojson
    [
      ("activityType", Some (activity_type_to_yojson x.activity_type));
      ("domain", Some (domain_name_to_yojson x.domain));
    ]

let count_pending_decision_tasks_input_to_yojson (x : count_pending_decision_tasks_input) =
  assoc_to_yojson
    [
      ("taskList", Some (task_list_to_yojson x.task_list));
      ("domain", Some (domain_name_to_yojson x.domain));
    ]

let count_pending_activity_tasks_input_to_yojson (x : count_pending_activity_tasks_input) =
  assoc_to_yojson
    [
      ("taskList", Some (task_list_to_yojson x.task_list));
      ("domain", Some (domain_name_to_yojson x.domain));
    ]

let count_open_workflow_executions_input_to_yojson (x : count_open_workflow_executions_input) =
  assoc_to_yojson
    [
      ("executionFilter", option_to_yojson workflow_execution_filter_to_yojson x.execution_filter);
      ("tagFilter", option_to_yojson tag_filter_to_yojson x.tag_filter);
      ("typeFilter", option_to_yojson workflow_type_filter_to_yojson x.type_filter);
      ("startTimeFilter", Some (execution_time_filter_to_yojson x.start_time_filter));
      ("domain", Some (domain_name_to_yojson x.domain));
    ]

let count_closed_workflow_executions_input_to_yojson (x : count_closed_workflow_executions_input) =
  assoc_to_yojson
    [
      ("closeStatusFilter", option_to_yojson close_status_filter_to_yojson x.close_status_filter);
      ("tagFilter", option_to_yojson tag_filter_to_yojson x.tag_filter);
      ("typeFilter", option_to_yojson workflow_type_filter_to_yojson x.type_filter);
      ("executionFilter", option_to_yojson workflow_execution_filter_to_yojson x.execution_filter);
      ("closeTimeFilter", option_to_yojson execution_time_filter_to_yojson x.close_time_filter);
      ("startTimeFilter", option_to_yojson execution_time_filter_to_yojson x.start_time_filter);
      ("domain", Some (domain_name_to_yojson x.domain));
    ]
