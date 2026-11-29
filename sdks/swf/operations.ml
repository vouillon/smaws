open Types
open Service_metadata

module CountClosedWorkflowExecutions = struct
  let error_to_string = function
    | `OperationNotPermittedFault _ -> "com.amazonaws.swf#OperationNotPermittedFault"
    | `UnknownResourceFault _ -> "com.amazonaws.swf#UnknownResourceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "OperationNotPermittedFault" ->
          `OperationNotPermittedFault
            (Json_deserializers.operation_not_permitted_fault_of_yojson tree path)
      | _, "UnknownResourceFault" ->
          `UnknownResourceFault (Json_deserializers.unknown_resource_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : count_closed_workflow_executions_input) -> [])
      ~input_serializer:(fun (request : count_closed_workflow_executions_input) ->
        Json_serializers.count_closed_workflow_executions_input_to_yojson request)
      ~shape_name:"SimpleWorkflowService.CountClosedWorkflowExecutions" ~service
      ~output_deserializer:Json_deserializers.workflow_execution_count_of_yojson ~error_deserializer

  let request context (request : count_closed_workflow_executions_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : count_closed_workflow_executions_input) =
    Smaws_Lib.Direct.call context operation request
end

module CountOpenWorkflowExecutions = struct
  let error_to_string = function
    | `OperationNotPermittedFault _ -> "com.amazonaws.swf#OperationNotPermittedFault"
    | `UnknownResourceFault _ -> "com.amazonaws.swf#UnknownResourceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "OperationNotPermittedFault" ->
          `OperationNotPermittedFault
            (Json_deserializers.operation_not_permitted_fault_of_yojson tree path)
      | _, "UnknownResourceFault" ->
          `UnknownResourceFault (Json_deserializers.unknown_resource_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : count_open_workflow_executions_input) -> [])
      ~input_serializer:(fun (request : count_open_workflow_executions_input) ->
        Json_serializers.count_open_workflow_executions_input_to_yojson request)
      ~shape_name:"SimpleWorkflowService.CountOpenWorkflowExecutions" ~service
      ~output_deserializer:Json_deserializers.workflow_execution_count_of_yojson ~error_deserializer

  let request context (request : count_open_workflow_executions_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : count_open_workflow_executions_input) =
    Smaws_Lib.Direct.call context operation request
end

module CountPendingActivityTasks = struct
  let error_to_string = function
    | `OperationNotPermittedFault _ -> "com.amazonaws.swf#OperationNotPermittedFault"
    | `UnknownResourceFault _ -> "com.amazonaws.swf#UnknownResourceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "OperationNotPermittedFault" ->
          `OperationNotPermittedFault
            (Json_deserializers.operation_not_permitted_fault_of_yojson tree path)
      | _, "UnknownResourceFault" ->
          `UnknownResourceFault (Json_deserializers.unknown_resource_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : count_pending_activity_tasks_input) -> [])
      ~input_serializer:(fun (request : count_pending_activity_tasks_input) ->
        Json_serializers.count_pending_activity_tasks_input_to_yojson request)
      ~shape_name:"SimpleWorkflowService.CountPendingActivityTasks" ~service
      ~output_deserializer:Json_deserializers.pending_task_count_of_yojson ~error_deserializer

  let request context (request : count_pending_activity_tasks_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : count_pending_activity_tasks_input) =
    Smaws_Lib.Direct.call context operation request
end

module CountPendingDecisionTasks = struct
  let error_to_string = function
    | `OperationNotPermittedFault _ -> "com.amazonaws.swf#OperationNotPermittedFault"
    | `UnknownResourceFault _ -> "com.amazonaws.swf#UnknownResourceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "OperationNotPermittedFault" ->
          `OperationNotPermittedFault
            (Json_deserializers.operation_not_permitted_fault_of_yojson tree path)
      | _, "UnknownResourceFault" ->
          `UnknownResourceFault (Json_deserializers.unknown_resource_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : count_pending_decision_tasks_input) -> [])
      ~input_serializer:(fun (request : count_pending_decision_tasks_input) ->
        Json_serializers.count_pending_decision_tasks_input_to_yojson request)
      ~shape_name:"SimpleWorkflowService.CountPendingDecisionTasks" ~service
      ~output_deserializer:Json_deserializers.pending_task_count_of_yojson ~error_deserializer

  let request context (request : count_pending_decision_tasks_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : count_pending_decision_tasks_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteActivityType = struct
  let error_to_string = function
    | `OperationNotPermittedFault _ -> "com.amazonaws.swf#OperationNotPermittedFault"
    | `TypeNotDeprecatedFault _ -> "com.amazonaws.swf#TypeNotDeprecatedFault"
    | `UnknownResourceFault _ -> "com.amazonaws.swf#UnknownResourceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "OperationNotPermittedFault" ->
          `OperationNotPermittedFault
            (Json_deserializers.operation_not_permitted_fault_of_yojson tree path)
      | _, "TypeNotDeprecatedFault" ->
          `TypeNotDeprecatedFault (Json_deserializers.type_not_deprecated_fault_of_yojson tree path)
      | _, "UnknownResourceFault" ->
          `UnknownResourceFault (Json_deserializers.unknown_resource_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_activity_type_input) -> [])
      ~input_serializer:(fun (request : delete_activity_type_input) ->
        Json_serializers.delete_activity_type_input_to_yojson request)
      ~shape_name:"SimpleWorkflowService.DeleteActivityType" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_activity_type_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_activity_type_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteWorkflowType = struct
  let error_to_string = function
    | `OperationNotPermittedFault _ -> "com.amazonaws.swf#OperationNotPermittedFault"
    | `TypeNotDeprecatedFault _ -> "com.amazonaws.swf#TypeNotDeprecatedFault"
    | `UnknownResourceFault _ -> "com.amazonaws.swf#UnknownResourceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "OperationNotPermittedFault" ->
          `OperationNotPermittedFault
            (Json_deserializers.operation_not_permitted_fault_of_yojson tree path)
      | _, "TypeNotDeprecatedFault" ->
          `TypeNotDeprecatedFault (Json_deserializers.type_not_deprecated_fault_of_yojson tree path)
      | _, "UnknownResourceFault" ->
          `UnknownResourceFault (Json_deserializers.unknown_resource_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_workflow_type_input) -> [])
      ~input_serializer:(fun (request : delete_workflow_type_input) ->
        Json_serializers.delete_workflow_type_input_to_yojson request)
      ~shape_name:"SimpleWorkflowService.DeleteWorkflowType" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_workflow_type_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_workflow_type_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeprecateActivityType = struct
  let error_to_string = function
    | `OperationNotPermittedFault _ -> "com.amazonaws.swf#OperationNotPermittedFault"
    | `TypeDeprecatedFault _ -> "com.amazonaws.swf#TypeDeprecatedFault"
    | `UnknownResourceFault _ -> "com.amazonaws.swf#UnknownResourceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "OperationNotPermittedFault" ->
          `OperationNotPermittedFault
            (Json_deserializers.operation_not_permitted_fault_of_yojson tree path)
      | _, "TypeDeprecatedFault" ->
          `TypeDeprecatedFault (Json_deserializers.type_deprecated_fault_of_yojson tree path)
      | _, "UnknownResourceFault" ->
          `UnknownResourceFault (Json_deserializers.unknown_resource_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : deprecate_activity_type_input) -> [])
      ~input_serializer:(fun (request : deprecate_activity_type_input) ->
        Json_serializers.deprecate_activity_type_input_to_yojson request)
      ~shape_name:"SimpleWorkflowService.DeprecateActivityType" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : deprecate_activity_type_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : deprecate_activity_type_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeprecateDomain = struct
  let error_to_string = function
    | `DomainDeprecatedFault _ -> "com.amazonaws.swf#DomainDeprecatedFault"
    | `OperationNotPermittedFault _ -> "com.amazonaws.swf#OperationNotPermittedFault"
    | `UnknownResourceFault _ -> "com.amazonaws.swf#UnknownResourceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DomainDeprecatedFault" ->
          `DomainDeprecatedFault (Json_deserializers.domain_deprecated_fault_of_yojson tree path)
      | _, "OperationNotPermittedFault" ->
          `OperationNotPermittedFault
            (Json_deserializers.operation_not_permitted_fault_of_yojson tree path)
      | _, "UnknownResourceFault" ->
          `UnknownResourceFault (Json_deserializers.unknown_resource_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : deprecate_domain_input) -> [])
      ~input_serializer:(fun (request : deprecate_domain_input) ->
        Json_serializers.deprecate_domain_input_to_yojson request)
      ~shape_name:"SimpleWorkflowService.DeprecateDomain" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : deprecate_domain_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : deprecate_domain_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeprecateWorkflowType = struct
  let error_to_string = function
    | `OperationNotPermittedFault _ -> "com.amazonaws.swf#OperationNotPermittedFault"
    | `TypeDeprecatedFault _ -> "com.amazonaws.swf#TypeDeprecatedFault"
    | `UnknownResourceFault _ -> "com.amazonaws.swf#UnknownResourceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "OperationNotPermittedFault" ->
          `OperationNotPermittedFault
            (Json_deserializers.operation_not_permitted_fault_of_yojson tree path)
      | _, "TypeDeprecatedFault" ->
          `TypeDeprecatedFault (Json_deserializers.type_deprecated_fault_of_yojson tree path)
      | _, "UnknownResourceFault" ->
          `UnknownResourceFault (Json_deserializers.unknown_resource_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : deprecate_workflow_type_input) -> [])
      ~input_serializer:(fun (request : deprecate_workflow_type_input) ->
        Json_serializers.deprecate_workflow_type_input_to_yojson request)
      ~shape_name:"SimpleWorkflowService.DeprecateWorkflowType" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : deprecate_workflow_type_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : deprecate_workflow_type_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeActivityType = struct
  let error_to_string = function
    | `OperationNotPermittedFault _ -> "com.amazonaws.swf#OperationNotPermittedFault"
    | `UnknownResourceFault _ -> "com.amazonaws.swf#UnknownResourceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "OperationNotPermittedFault" ->
          `OperationNotPermittedFault
            (Json_deserializers.operation_not_permitted_fault_of_yojson tree path)
      | _, "UnknownResourceFault" ->
          `UnknownResourceFault (Json_deserializers.unknown_resource_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_activity_type_input) -> [])
      ~input_serializer:(fun (request : describe_activity_type_input) ->
        Json_serializers.describe_activity_type_input_to_yojson request)
      ~shape_name:"SimpleWorkflowService.DescribeActivityType" ~service
      ~output_deserializer:Json_deserializers.activity_type_detail_of_yojson ~error_deserializer

  let request context (request : describe_activity_type_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_activity_type_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeDomain = struct
  let error_to_string = function
    | `OperationNotPermittedFault _ -> "com.amazonaws.swf#OperationNotPermittedFault"
    | `UnknownResourceFault _ -> "com.amazonaws.swf#UnknownResourceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "OperationNotPermittedFault" ->
          `OperationNotPermittedFault
            (Json_deserializers.operation_not_permitted_fault_of_yojson tree path)
      | _, "UnknownResourceFault" ->
          `UnknownResourceFault (Json_deserializers.unknown_resource_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_domain_input) -> [])
      ~input_serializer:(fun (request : describe_domain_input) ->
        Json_serializers.describe_domain_input_to_yojson request)
      ~shape_name:"SimpleWorkflowService.DescribeDomain" ~service
      ~output_deserializer:Json_deserializers.domain_detail_of_yojson ~error_deserializer

  let request context (request : describe_domain_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_domain_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeWorkflowExecution = struct
  let error_to_string = function
    | `OperationNotPermittedFault _ -> "com.amazonaws.swf#OperationNotPermittedFault"
    | `UnknownResourceFault _ -> "com.amazonaws.swf#UnknownResourceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "OperationNotPermittedFault" ->
          `OperationNotPermittedFault
            (Json_deserializers.operation_not_permitted_fault_of_yojson tree path)
      | _, "UnknownResourceFault" ->
          `UnknownResourceFault (Json_deserializers.unknown_resource_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_workflow_execution_input) -> [])
      ~input_serializer:(fun (request : describe_workflow_execution_input) ->
        Json_serializers.describe_workflow_execution_input_to_yojson request)
      ~shape_name:"SimpleWorkflowService.DescribeWorkflowExecution" ~service
      ~output_deserializer:Json_deserializers.workflow_execution_detail_of_yojson
      ~error_deserializer

  let request context (request : describe_workflow_execution_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_workflow_execution_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeWorkflowType = struct
  let error_to_string = function
    | `OperationNotPermittedFault _ -> "com.amazonaws.swf#OperationNotPermittedFault"
    | `UnknownResourceFault _ -> "com.amazonaws.swf#UnknownResourceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "OperationNotPermittedFault" ->
          `OperationNotPermittedFault
            (Json_deserializers.operation_not_permitted_fault_of_yojson tree path)
      | _, "UnknownResourceFault" ->
          `UnknownResourceFault (Json_deserializers.unknown_resource_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_workflow_type_input) -> [])
      ~input_serializer:(fun (request : describe_workflow_type_input) ->
        Json_serializers.describe_workflow_type_input_to_yojson request)
      ~shape_name:"SimpleWorkflowService.DescribeWorkflowType" ~service
      ~output_deserializer:Json_deserializers.workflow_type_detail_of_yojson ~error_deserializer

  let request context (request : describe_workflow_type_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_workflow_type_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetWorkflowExecutionHistory = struct
  let error_to_string = function
    | `OperationNotPermittedFault _ -> "com.amazonaws.swf#OperationNotPermittedFault"
    | `UnknownResourceFault _ -> "com.amazonaws.swf#UnknownResourceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "OperationNotPermittedFault" ->
          `OperationNotPermittedFault
            (Json_deserializers.operation_not_permitted_fault_of_yojson tree path)
      | _, "UnknownResourceFault" ->
          `UnknownResourceFault (Json_deserializers.unknown_resource_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_workflow_execution_history_input) -> [])
      ~input_serializer:(fun (request : get_workflow_execution_history_input) ->
        Json_serializers.get_workflow_execution_history_input_to_yojson request)
      ~shape_name:"SimpleWorkflowService.GetWorkflowExecutionHistory" ~service
      ~output_deserializer:Json_deserializers.history_of_yojson ~error_deserializer

  let request context (request : get_workflow_execution_history_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_workflow_execution_history_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_workflow_execution_history_input) (output : history) ->
          match output.next_page_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_page_token = Some token -> None
          | Some token -> Some { input with next_page_token = Some token });
    }

  let pages context (input : get_workflow_execution_history_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : history) = match Some output.events with Some items -> items | None -> []
end

module ListActivityTypes = struct
  let error_to_string = function
    | `OperationNotPermittedFault _ -> "com.amazonaws.swf#OperationNotPermittedFault"
    | `UnknownResourceFault _ -> "com.amazonaws.swf#UnknownResourceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "OperationNotPermittedFault" ->
          `OperationNotPermittedFault
            (Json_deserializers.operation_not_permitted_fault_of_yojson tree path)
      | _, "UnknownResourceFault" ->
          `UnknownResourceFault (Json_deserializers.unknown_resource_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_activity_types_input) -> [])
      ~input_serializer:(fun (request : list_activity_types_input) ->
        Json_serializers.list_activity_types_input_to_yojson request)
      ~shape_name:"SimpleWorkflowService.ListActivityTypes" ~service
      ~output_deserializer:Json_deserializers.activity_type_infos_of_yojson ~error_deserializer

  let request context (request : list_activity_types_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_activity_types_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_activity_types_input) (output : activity_type_infos) ->
          match output.next_page_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_page_token = Some token -> None
          | Some token -> Some { input with next_page_token = Some token });
    }

  let pages context (input : list_activity_types_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : activity_type_infos) =
    match Some output.type_infos with Some items -> items | None -> []
end

module ListClosedWorkflowExecutions = struct
  let error_to_string = function
    | `OperationNotPermittedFault _ -> "com.amazonaws.swf#OperationNotPermittedFault"
    | `UnknownResourceFault _ -> "com.amazonaws.swf#UnknownResourceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "OperationNotPermittedFault" ->
          `OperationNotPermittedFault
            (Json_deserializers.operation_not_permitted_fault_of_yojson tree path)
      | _, "UnknownResourceFault" ->
          `UnknownResourceFault (Json_deserializers.unknown_resource_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_closed_workflow_executions_input) -> [])
      ~input_serializer:(fun (request : list_closed_workflow_executions_input) ->
        Json_serializers.list_closed_workflow_executions_input_to_yojson request)
      ~shape_name:"SimpleWorkflowService.ListClosedWorkflowExecutions" ~service
      ~output_deserializer:Json_deserializers.workflow_execution_infos_of_yojson ~error_deserializer

  let request context (request : list_closed_workflow_executions_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_closed_workflow_executions_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_closed_workflow_executions_input) (output : workflow_execution_infos) ->
          match output.next_page_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_page_token = Some token -> None
          | Some token -> Some { input with next_page_token = Some token });
    }

  let pages context (input : list_closed_workflow_executions_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : workflow_execution_infos) =
    match Some output.execution_infos with Some items -> items | None -> []
end

module ListDomains = struct
  let error_to_string = function
    | `OperationNotPermittedFault _ -> "com.amazonaws.swf#OperationNotPermittedFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "OperationNotPermittedFault" ->
          `OperationNotPermittedFault
            (Json_deserializers.operation_not_permitted_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_domains_input) -> [])
      ~input_serializer:(fun (request : list_domains_input) ->
        Json_serializers.list_domains_input_to_yojson request)
      ~shape_name:"SimpleWorkflowService.ListDomains" ~service
      ~output_deserializer:Json_deserializers.domain_infos_of_yojson ~error_deserializer

  let request context (request : list_domains_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_domains_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_domains_input) (output : domain_infos) ->
          match output.next_page_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_page_token = Some token -> None
          | Some token -> Some { input with next_page_token = Some token });
    }

  let pages context (input : list_domains_input) = Smaws_Lib.Direct.pages context paginator input

  let items (output : domain_infos) =
    match Some output.domain_infos with Some items -> items | None -> []
end

module ListOpenWorkflowExecutions = struct
  let error_to_string = function
    | `OperationNotPermittedFault _ -> "com.amazonaws.swf#OperationNotPermittedFault"
    | `UnknownResourceFault _ -> "com.amazonaws.swf#UnknownResourceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "OperationNotPermittedFault" ->
          `OperationNotPermittedFault
            (Json_deserializers.operation_not_permitted_fault_of_yojson tree path)
      | _, "UnknownResourceFault" ->
          `UnknownResourceFault (Json_deserializers.unknown_resource_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_open_workflow_executions_input) -> [])
      ~input_serializer:(fun (request : list_open_workflow_executions_input) ->
        Json_serializers.list_open_workflow_executions_input_to_yojson request)
      ~shape_name:"SimpleWorkflowService.ListOpenWorkflowExecutions" ~service
      ~output_deserializer:Json_deserializers.workflow_execution_infos_of_yojson ~error_deserializer

  let request context (request : list_open_workflow_executions_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_open_workflow_executions_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_open_workflow_executions_input) (output : workflow_execution_infos) ->
          match output.next_page_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_page_token = Some token -> None
          | Some token -> Some { input with next_page_token = Some token });
    }

  let pages context (input : list_open_workflow_executions_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : workflow_execution_infos) =
    match Some output.execution_infos with Some items -> items | None -> []
end

module ListTagsForResource = struct
  let error_to_string = function
    | `LimitExceededFault _ -> "com.amazonaws.swf#LimitExceededFault"
    | `OperationNotPermittedFault _ -> "com.amazonaws.swf#OperationNotPermittedFault"
    | `UnknownResourceFault _ -> "com.amazonaws.swf#UnknownResourceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "LimitExceededFault" ->
          `LimitExceededFault (Json_deserializers.limit_exceeded_fault_of_yojson tree path)
      | _, "OperationNotPermittedFault" ->
          `OperationNotPermittedFault
            (Json_deserializers.operation_not_permitted_fault_of_yojson tree path)
      | _, "UnknownResourceFault" ->
          `UnknownResourceFault (Json_deserializers.unknown_resource_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_tags_for_resource_input) -> [])
      ~input_serializer:(fun (request : list_tags_for_resource_input) ->
        Json_serializers.list_tags_for_resource_input_to_yojson request)
      ~shape_name:"SimpleWorkflowService.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_output_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_input) =
    Smaws_Lib.Direct.call context operation request
end

module ListWorkflowTypes = struct
  let error_to_string = function
    | `OperationNotPermittedFault _ -> "com.amazonaws.swf#OperationNotPermittedFault"
    | `UnknownResourceFault _ -> "com.amazonaws.swf#UnknownResourceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "OperationNotPermittedFault" ->
          `OperationNotPermittedFault
            (Json_deserializers.operation_not_permitted_fault_of_yojson tree path)
      | _, "UnknownResourceFault" ->
          `UnknownResourceFault (Json_deserializers.unknown_resource_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_workflow_types_input) -> [])
      ~input_serializer:(fun (request : list_workflow_types_input) ->
        Json_serializers.list_workflow_types_input_to_yojson request)
      ~shape_name:"SimpleWorkflowService.ListWorkflowTypes" ~service
      ~output_deserializer:Json_deserializers.workflow_type_infos_of_yojson ~error_deserializer

  let request context (request : list_workflow_types_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_workflow_types_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_workflow_types_input) (output : workflow_type_infos) ->
          match output.next_page_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_page_token = Some token -> None
          | Some token -> Some { input with next_page_token = Some token });
    }

  let pages context (input : list_workflow_types_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : workflow_type_infos) =
    match Some output.type_infos with Some items -> items | None -> []
end

module PollForActivityTask = struct
  let error_to_string = function
    | `LimitExceededFault _ -> "com.amazonaws.swf#LimitExceededFault"
    | `OperationNotPermittedFault _ -> "com.amazonaws.swf#OperationNotPermittedFault"
    | `UnknownResourceFault _ -> "com.amazonaws.swf#UnknownResourceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "LimitExceededFault" ->
          `LimitExceededFault (Json_deserializers.limit_exceeded_fault_of_yojson tree path)
      | _, "OperationNotPermittedFault" ->
          `OperationNotPermittedFault
            (Json_deserializers.operation_not_permitted_fault_of_yojson tree path)
      | _, "UnknownResourceFault" ->
          `UnknownResourceFault (Json_deserializers.unknown_resource_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : poll_for_activity_task_input) -> [])
      ~input_serializer:(fun (request : poll_for_activity_task_input) ->
        Json_serializers.poll_for_activity_task_input_to_yojson request)
      ~shape_name:"SimpleWorkflowService.PollForActivityTask" ~service
      ~output_deserializer:Json_deserializers.activity_task_of_yojson ~error_deserializer

  let request context (request : poll_for_activity_task_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : poll_for_activity_task_input) =
    Smaws_Lib.Direct.call context operation request
end

module PollForDecisionTask = struct
  let error_to_string = function
    | `LimitExceededFault _ -> "com.amazonaws.swf#LimitExceededFault"
    | `OperationNotPermittedFault _ -> "com.amazonaws.swf#OperationNotPermittedFault"
    | `UnknownResourceFault _ -> "com.amazonaws.swf#UnknownResourceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "LimitExceededFault" ->
          `LimitExceededFault (Json_deserializers.limit_exceeded_fault_of_yojson tree path)
      | _, "OperationNotPermittedFault" ->
          `OperationNotPermittedFault
            (Json_deserializers.operation_not_permitted_fault_of_yojson tree path)
      | _, "UnknownResourceFault" ->
          `UnknownResourceFault (Json_deserializers.unknown_resource_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : poll_for_decision_task_input) -> [])
      ~input_serializer:(fun (request : poll_for_decision_task_input) ->
        Json_serializers.poll_for_decision_task_input_to_yojson request)
      ~shape_name:"SimpleWorkflowService.PollForDecisionTask" ~service
      ~output_deserializer:Json_deserializers.decision_task_of_yojson ~error_deserializer

  let request context (request : poll_for_decision_task_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : poll_for_decision_task_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : poll_for_decision_task_input) (output : decision_task) ->
          match output.next_page_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_page_token = Some token -> None
          | Some token -> Some { input with next_page_token = Some token });
    }

  let pages context (input : poll_for_decision_task_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : decision_task) =
    match Some output.events with Some items -> items | None -> []
end

module RecordActivityTaskHeartbeat = struct
  let error_to_string = function
    | `OperationNotPermittedFault _ -> "com.amazonaws.swf#OperationNotPermittedFault"
    | `UnknownResourceFault _ -> "com.amazonaws.swf#UnknownResourceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "OperationNotPermittedFault" ->
          `OperationNotPermittedFault
            (Json_deserializers.operation_not_permitted_fault_of_yojson tree path)
      | _, "UnknownResourceFault" ->
          `UnknownResourceFault (Json_deserializers.unknown_resource_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : record_activity_task_heartbeat_input) -> [])
      ~input_serializer:(fun (request : record_activity_task_heartbeat_input) ->
        Json_serializers.record_activity_task_heartbeat_input_to_yojson request)
      ~shape_name:"SimpleWorkflowService.RecordActivityTaskHeartbeat" ~service
      ~output_deserializer:Json_deserializers.activity_task_status_of_yojson ~error_deserializer

  let request context (request : record_activity_task_heartbeat_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : record_activity_task_heartbeat_input) =
    Smaws_Lib.Direct.call context operation request
end

module RegisterActivityType = struct
  let error_to_string = function
    | `LimitExceededFault _ -> "com.amazonaws.swf#LimitExceededFault"
    | `OperationNotPermittedFault _ -> "com.amazonaws.swf#OperationNotPermittedFault"
    | `TypeAlreadyExistsFault _ -> "com.amazonaws.swf#TypeAlreadyExistsFault"
    | `UnknownResourceFault _ -> "com.amazonaws.swf#UnknownResourceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "LimitExceededFault" ->
          `LimitExceededFault (Json_deserializers.limit_exceeded_fault_of_yojson tree path)
      | _, "OperationNotPermittedFault" ->
          `OperationNotPermittedFault
            (Json_deserializers.operation_not_permitted_fault_of_yojson tree path)
      | _, "TypeAlreadyExistsFault" ->
          `TypeAlreadyExistsFault (Json_deserializers.type_already_exists_fault_of_yojson tree path)
      | _, "UnknownResourceFault" ->
          `UnknownResourceFault (Json_deserializers.unknown_resource_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : register_activity_type_input) -> [])
      ~input_serializer:(fun (request : register_activity_type_input) ->
        Json_serializers.register_activity_type_input_to_yojson request)
      ~shape_name:"SimpleWorkflowService.RegisterActivityType" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : register_activity_type_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : register_activity_type_input) =
    Smaws_Lib.Direct.call context operation request
end

module RegisterDomain = struct
  let error_to_string = function
    | `DomainAlreadyExistsFault _ -> "com.amazonaws.swf#DomainAlreadyExistsFault"
    | `LimitExceededFault _ -> "com.amazonaws.swf#LimitExceededFault"
    | `OperationNotPermittedFault _ -> "com.amazonaws.swf#OperationNotPermittedFault"
    | `TooManyTagsFault _ -> "com.amazonaws.swf#TooManyTagsFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DomainAlreadyExistsFault" ->
          `DomainAlreadyExistsFault
            (Json_deserializers.domain_already_exists_fault_of_yojson tree path)
      | _, "LimitExceededFault" ->
          `LimitExceededFault (Json_deserializers.limit_exceeded_fault_of_yojson tree path)
      | _, "OperationNotPermittedFault" ->
          `OperationNotPermittedFault
            (Json_deserializers.operation_not_permitted_fault_of_yojson tree path)
      | _, "TooManyTagsFault" ->
          `TooManyTagsFault (Json_deserializers.too_many_tags_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : register_domain_input) -> [])
      ~input_serializer:(fun (request : register_domain_input) ->
        Json_serializers.register_domain_input_to_yojson request)
      ~shape_name:"SimpleWorkflowService.RegisterDomain" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : register_domain_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : register_domain_input) =
    Smaws_Lib.Direct.call context operation request
end

module RegisterWorkflowType = struct
  let error_to_string = function
    | `LimitExceededFault _ -> "com.amazonaws.swf#LimitExceededFault"
    | `OperationNotPermittedFault _ -> "com.amazonaws.swf#OperationNotPermittedFault"
    | `TypeAlreadyExistsFault _ -> "com.amazonaws.swf#TypeAlreadyExistsFault"
    | `UnknownResourceFault _ -> "com.amazonaws.swf#UnknownResourceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "LimitExceededFault" ->
          `LimitExceededFault (Json_deserializers.limit_exceeded_fault_of_yojson tree path)
      | _, "OperationNotPermittedFault" ->
          `OperationNotPermittedFault
            (Json_deserializers.operation_not_permitted_fault_of_yojson tree path)
      | _, "TypeAlreadyExistsFault" ->
          `TypeAlreadyExistsFault (Json_deserializers.type_already_exists_fault_of_yojson tree path)
      | _, "UnknownResourceFault" ->
          `UnknownResourceFault (Json_deserializers.unknown_resource_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : register_workflow_type_input) -> [])
      ~input_serializer:(fun (request : register_workflow_type_input) ->
        Json_serializers.register_workflow_type_input_to_yojson request)
      ~shape_name:"SimpleWorkflowService.RegisterWorkflowType" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : register_workflow_type_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : register_workflow_type_input) =
    Smaws_Lib.Direct.call context operation request
end

module RequestCancelWorkflowExecution = struct
  let error_to_string = function
    | `OperationNotPermittedFault _ -> "com.amazonaws.swf#OperationNotPermittedFault"
    | `UnknownResourceFault _ -> "com.amazonaws.swf#UnknownResourceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "OperationNotPermittedFault" ->
          `OperationNotPermittedFault
            (Json_deserializers.operation_not_permitted_fault_of_yojson tree path)
      | _, "UnknownResourceFault" ->
          `UnknownResourceFault (Json_deserializers.unknown_resource_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : request_cancel_workflow_execution_input) -> [])
      ~input_serializer:(fun (request : request_cancel_workflow_execution_input) ->
        Json_serializers.request_cancel_workflow_execution_input_to_yojson request)
      ~shape_name:"SimpleWorkflowService.RequestCancelWorkflowExecution" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : request_cancel_workflow_execution_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : request_cancel_workflow_execution_input) =
    Smaws_Lib.Direct.call context operation request
end

module RespondActivityTaskCanceled = struct
  let error_to_string = function
    | `OperationNotPermittedFault _ -> "com.amazonaws.swf#OperationNotPermittedFault"
    | `UnknownResourceFault _ -> "com.amazonaws.swf#UnknownResourceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "OperationNotPermittedFault" ->
          `OperationNotPermittedFault
            (Json_deserializers.operation_not_permitted_fault_of_yojson tree path)
      | _, "UnknownResourceFault" ->
          `UnknownResourceFault (Json_deserializers.unknown_resource_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : respond_activity_task_canceled_input) -> [])
      ~input_serializer:(fun (request : respond_activity_task_canceled_input) ->
        Json_serializers.respond_activity_task_canceled_input_to_yojson request)
      ~shape_name:"SimpleWorkflowService.RespondActivityTaskCanceled" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : respond_activity_task_canceled_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : respond_activity_task_canceled_input) =
    Smaws_Lib.Direct.call context operation request
end

module RespondActivityTaskCompleted = struct
  let error_to_string = function
    | `OperationNotPermittedFault _ -> "com.amazonaws.swf#OperationNotPermittedFault"
    | `UnknownResourceFault _ -> "com.amazonaws.swf#UnknownResourceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "OperationNotPermittedFault" ->
          `OperationNotPermittedFault
            (Json_deserializers.operation_not_permitted_fault_of_yojson tree path)
      | _, "UnknownResourceFault" ->
          `UnknownResourceFault (Json_deserializers.unknown_resource_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : respond_activity_task_completed_input) -> [])
      ~input_serializer:(fun (request : respond_activity_task_completed_input) ->
        Json_serializers.respond_activity_task_completed_input_to_yojson request)
      ~shape_name:"SimpleWorkflowService.RespondActivityTaskCompleted" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : respond_activity_task_completed_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : respond_activity_task_completed_input) =
    Smaws_Lib.Direct.call context operation request
end

module RespondActivityTaskFailed = struct
  let error_to_string = function
    | `OperationNotPermittedFault _ -> "com.amazonaws.swf#OperationNotPermittedFault"
    | `UnknownResourceFault _ -> "com.amazonaws.swf#UnknownResourceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "OperationNotPermittedFault" ->
          `OperationNotPermittedFault
            (Json_deserializers.operation_not_permitted_fault_of_yojson tree path)
      | _, "UnknownResourceFault" ->
          `UnknownResourceFault (Json_deserializers.unknown_resource_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : respond_activity_task_failed_input) -> [])
      ~input_serializer:(fun (request : respond_activity_task_failed_input) ->
        Json_serializers.respond_activity_task_failed_input_to_yojson request)
      ~shape_name:"SimpleWorkflowService.RespondActivityTaskFailed" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : respond_activity_task_failed_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : respond_activity_task_failed_input) =
    Smaws_Lib.Direct.call context operation request
end

module RespondDecisionTaskCompleted = struct
  let error_to_string = function
    | `OperationNotPermittedFault _ -> "com.amazonaws.swf#OperationNotPermittedFault"
    | `UnknownResourceFault _ -> "com.amazonaws.swf#UnknownResourceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "OperationNotPermittedFault" ->
          `OperationNotPermittedFault
            (Json_deserializers.operation_not_permitted_fault_of_yojson tree path)
      | _, "UnknownResourceFault" ->
          `UnknownResourceFault (Json_deserializers.unknown_resource_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : respond_decision_task_completed_input) -> [])
      ~input_serializer:(fun (request : respond_decision_task_completed_input) ->
        Json_serializers.respond_decision_task_completed_input_to_yojson request)
      ~shape_name:"SimpleWorkflowService.RespondDecisionTaskCompleted" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : respond_decision_task_completed_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : respond_decision_task_completed_input) =
    Smaws_Lib.Direct.call context operation request
end

module SignalWorkflowExecution = struct
  let error_to_string = function
    | `OperationNotPermittedFault _ -> "com.amazonaws.swf#OperationNotPermittedFault"
    | `UnknownResourceFault _ -> "com.amazonaws.swf#UnknownResourceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "OperationNotPermittedFault" ->
          `OperationNotPermittedFault
            (Json_deserializers.operation_not_permitted_fault_of_yojson tree path)
      | _, "UnknownResourceFault" ->
          `UnknownResourceFault (Json_deserializers.unknown_resource_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : signal_workflow_execution_input) -> [])
      ~input_serializer:(fun (request : signal_workflow_execution_input) ->
        Json_serializers.signal_workflow_execution_input_to_yojson request)
      ~shape_name:"SimpleWorkflowService.SignalWorkflowExecution" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : signal_workflow_execution_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : signal_workflow_execution_input) =
    Smaws_Lib.Direct.call context operation request
end

module StartWorkflowExecution = struct
  let error_to_string = function
    | `DefaultUndefinedFault _ -> "com.amazonaws.swf#DefaultUndefinedFault"
    | `LimitExceededFault _ -> "com.amazonaws.swf#LimitExceededFault"
    | `OperationNotPermittedFault _ -> "com.amazonaws.swf#OperationNotPermittedFault"
    | `TypeDeprecatedFault _ -> "com.amazonaws.swf#TypeDeprecatedFault"
    | `UnknownResourceFault _ -> "com.amazonaws.swf#UnknownResourceFault"
    | `WorkflowExecutionAlreadyStartedFault _ ->
        "com.amazonaws.swf#WorkflowExecutionAlreadyStartedFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DefaultUndefinedFault" ->
          `DefaultUndefinedFault (Json_deserializers.default_undefined_fault_of_yojson tree path)
      | _, "LimitExceededFault" ->
          `LimitExceededFault (Json_deserializers.limit_exceeded_fault_of_yojson tree path)
      | _, "OperationNotPermittedFault" ->
          `OperationNotPermittedFault
            (Json_deserializers.operation_not_permitted_fault_of_yojson tree path)
      | _, "TypeDeprecatedFault" ->
          `TypeDeprecatedFault (Json_deserializers.type_deprecated_fault_of_yojson tree path)
      | _, "UnknownResourceFault" ->
          `UnknownResourceFault (Json_deserializers.unknown_resource_fault_of_yojson tree path)
      | _, "WorkflowExecutionAlreadyStartedFault" ->
          `WorkflowExecutionAlreadyStartedFault
            (Json_deserializers.workflow_execution_already_started_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_workflow_execution_input) -> [])
      ~input_serializer:(fun (request : start_workflow_execution_input) ->
        Json_serializers.start_workflow_execution_input_to_yojson request)
      ~shape_name:"SimpleWorkflowService.StartWorkflowExecution" ~service
      ~output_deserializer:Json_deserializers.run_of_yojson ~error_deserializer

  let request context (request : start_workflow_execution_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_workflow_execution_input) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  let error_to_string = function
    | `LimitExceededFault _ -> "com.amazonaws.swf#LimitExceededFault"
    | `OperationNotPermittedFault _ -> "com.amazonaws.swf#OperationNotPermittedFault"
    | `TooManyTagsFault _ -> "com.amazonaws.swf#TooManyTagsFault"
    | `UnknownResourceFault _ -> "com.amazonaws.swf#UnknownResourceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "LimitExceededFault" ->
          `LimitExceededFault (Json_deserializers.limit_exceeded_fault_of_yojson tree path)
      | _, "OperationNotPermittedFault" ->
          `OperationNotPermittedFault
            (Json_deserializers.operation_not_permitted_fault_of_yojson tree path)
      | _, "TooManyTagsFault" ->
          `TooManyTagsFault (Json_deserializers.too_many_tags_fault_of_yojson tree path)
      | _, "UnknownResourceFault" ->
          `UnknownResourceFault (Json_deserializers.unknown_resource_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : tag_resource_input) -> [])
      ~input_serializer:(fun (request : tag_resource_input) ->
        Json_serializers.tag_resource_input_to_yojson request)
      ~shape_name:"SimpleWorkflowService.TagResource" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : tag_resource_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_input) =
    Smaws_Lib.Direct.call context operation request
end

module TerminateWorkflowExecution = struct
  let error_to_string = function
    | `OperationNotPermittedFault _ -> "com.amazonaws.swf#OperationNotPermittedFault"
    | `UnknownResourceFault _ -> "com.amazonaws.swf#UnknownResourceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "OperationNotPermittedFault" ->
          `OperationNotPermittedFault
            (Json_deserializers.operation_not_permitted_fault_of_yojson tree path)
      | _, "UnknownResourceFault" ->
          `UnknownResourceFault (Json_deserializers.unknown_resource_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : terminate_workflow_execution_input) -> [])
      ~input_serializer:(fun (request : terminate_workflow_execution_input) ->
        Json_serializers.terminate_workflow_execution_input_to_yojson request)
      ~shape_name:"SimpleWorkflowService.TerminateWorkflowExecution" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : terminate_workflow_execution_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : terminate_workflow_execution_input) =
    Smaws_Lib.Direct.call context operation request
end

module UndeprecateActivityType = struct
  let error_to_string = function
    | `OperationNotPermittedFault _ -> "com.amazonaws.swf#OperationNotPermittedFault"
    | `TypeAlreadyExistsFault _ -> "com.amazonaws.swf#TypeAlreadyExistsFault"
    | `UnknownResourceFault _ -> "com.amazonaws.swf#UnknownResourceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "OperationNotPermittedFault" ->
          `OperationNotPermittedFault
            (Json_deserializers.operation_not_permitted_fault_of_yojson tree path)
      | _, "TypeAlreadyExistsFault" ->
          `TypeAlreadyExistsFault (Json_deserializers.type_already_exists_fault_of_yojson tree path)
      | _, "UnknownResourceFault" ->
          `UnknownResourceFault (Json_deserializers.unknown_resource_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : undeprecate_activity_type_input) -> [])
      ~input_serializer:(fun (request : undeprecate_activity_type_input) ->
        Json_serializers.undeprecate_activity_type_input_to_yojson request)
      ~shape_name:"SimpleWorkflowService.UndeprecateActivityType" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : undeprecate_activity_type_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : undeprecate_activity_type_input) =
    Smaws_Lib.Direct.call context operation request
end

module UndeprecateDomain = struct
  let error_to_string = function
    | `DomainAlreadyExistsFault _ -> "com.amazonaws.swf#DomainAlreadyExistsFault"
    | `OperationNotPermittedFault _ -> "com.amazonaws.swf#OperationNotPermittedFault"
    | `UnknownResourceFault _ -> "com.amazonaws.swf#UnknownResourceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DomainAlreadyExistsFault" ->
          `DomainAlreadyExistsFault
            (Json_deserializers.domain_already_exists_fault_of_yojson tree path)
      | _, "OperationNotPermittedFault" ->
          `OperationNotPermittedFault
            (Json_deserializers.operation_not_permitted_fault_of_yojson tree path)
      | _, "UnknownResourceFault" ->
          `UnknownResourceFault (Json_deserializers.unknown_resource_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : undeprecate_domain_input) -> [])
      ~input_serializer:(fun (request : undeprecate_domain_input) ->
        Json_serializers.undeprecate_domain_input_to_yojson request)
      ~shape_name:"SimpleWorkflowService.UndeprecateDomain" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : undeprecate_domain_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : undeprecate_domain_input) =
    Smaws_Lib.Direct.call context operation request
end

module UndeprecateWorkflowType = struct
  let error_to_string = function
    | `OperationNotPermittedFault _ -> "com.amazonaws.swf#OperationNotPermittedFault"
    | `TypeAlreadyExistsFault _ -> "com.amazonaws.swf#TypeAlreadyExistsFault"
    | `UnknownResourceFault _ -> "com.amazonaws.swf#UnknownResourceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "OperationNotPermittedFault" ->
          `OperationNotPermittedFault
            (Json_deserializers.operation_not_permitted_fault_of_yojson tree path)
      | _, "TypeAlreadyExistsFault" ->
          `TypeAlreadyExistsFault (Json_deserializers.type_already_exists_fault_of_yojson tree path)
      | _, "UnknownResourceFault" ->
          `UnknownResourceFault (Json_deserializers.unknown_resource_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : undeprecate_workflow_type_input) -> [])
      ~input_serializer:(fun (request : undeprecate_workflow_type_input) ->
        Json_serializers.undeprecate_workflow_type_input_to_yojson request)
      ~shape_name:"SimpleWorkflowService.UndeprecateWorkflowType" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : undeprecate_workflow_type_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : undeprecate_workflow_type_input) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  let error_to_string = function
    | `LimitExceededFault _ -> "com.amazonaws.swf#LimitExceededFault"
    | `OperationNotPermittedFault _ -> "com.amazonaws.swf#OperationNotPermittedFault"
    | `UnknownResourceFault _ -> "com.amazonaws.swf#UnknownResourceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "LimitExceededFault" ->
          `LimitExceededFault (Json_deserializers.limit_exceeded_fault_of_yojson tree path)
      | _, "OperationNotPermittedFault" ->
          `OperationNotPermittedFault
            (Json_deserializers.operation_not_permitted_fault_of_yojson tree path)
      | _, "UnknownResourceFault" ->
          `UnknownResourceFault (Json_deserializers.unknown_resource_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : untag_resource_input) -> [])
      ~input_serializer:(fun (request : untag_resource_input) ->
        Json_serializers.untag_resource_input_to_yojson request)
      ~shape_name:"SimpleWorkflowService.UntagResource" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : untag_resource_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_input) =
    Smaws_Lib.Direct.call context operation request
end
