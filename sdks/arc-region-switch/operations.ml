open Types
open Service_metadata

module ApprovePlanExecutionStep = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.arcregionswitch#AccessDeniedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.arcregionswitch#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : approve_plan_execution_step_request) -> [])
      ~input_serializer:(fun (request : approve_plan_execution_step_request) ->
        Json_serializers.approve_plan_execution_step_request_to_yojson request)
      ~shape_name:"ArcRegionSwitch.ApprovePlanExecutionStep" ~service
      ~output_deserializer:Json_deserializers.approve_plan_execution_step_response_of_yojson
      ~error_deserializer

  let request context (request : approve_plan_execution_step_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : approve_plan_execution_step_request) =
    Smaws_Lib.Direct.call context operation request
end

module CancelPlanExecution = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.arcregionswitch#AccessDeniedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.arcregionswitch#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : cancel_plan_execution_request) -> [])
      ~input_serializer:(fun (request : cancel_plan_execution_request) ->
        Json_serializers.cancel_plan_execution_request_to_yojson request)
      ~shape_name:"ArcRegionSwitch.CancelPlanExecution" ~service
      ~output_deserializer:Json_deserializers.cancel_plan_execution_response_of_yojson
      ~error_deserializer

  let request context (request : cancel_plan_execution_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : cancel_plan_execution_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreatePlan = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (request : create_plan_request) ->
        [ ("UseControlPlaneEndpoint", Smaws_Lib.Endpoints.Bool true) ])
      ~input_serializer:(fun (request : create_plan_request) ->
        Json_serializers.create_plan_request_to_yojson request)
      ~shape_name:"ArcRegionSwitch.CreatePlan" ~service
      ~output_deserializer:Json_deserializers.create_plan_response_of_yojson ~error_deserializer

  let request context (request : create_plan_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_plan_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeletePlan = struct
  let error_to_string = function
    | `IllegalStateException _ -> "com.amazonaws.arcregionswitch#IllegalStateException"
    | `ResourceNotFoundException _ -> "com.amazonaws.arcregionswitch#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "IllegalStateException" ->
          `IllegalStateException (Json_deserializers.illegal_state_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (request : delete_plan_request) ->
        [ ("UseControlPlaneEndpoint", Smaws_Lib.Endpoints.Bool true) ])
      ~input_serializer:(fun (request : delete_plan_request) ->
        Json_serializers.delete_plan_request_to_yojson request)
      ~shape_name:"ArcRegionSwitch.DeletePlan" ~service
      ~output_deserializer:Json_deserializers.delete_plan_response_of_yojson ~error_deserializer

  let request context (request : delete_plan_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_plan_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetPlan = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.arcregionswitch#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (request : get_plan_request) ->
        [ ("UseControlPlaneEndpoint", Smaws_Lib.Endpoints.Bool true) ])
      ~input_serializer:(fun (request : get_plan_request) ->
        Json_serializers.get_plan_request_to_yojson request)
      ~shape_name:"ArcRegionSwitch.GetPlan" ~service
      ~output_deserializer:Json_deserializers.get_plan_response_of_yojson ~error_deserializer

  let request context (request : get_plan_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_plan_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetPlanEvaluationStatus = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.arcregionswitch#AccessDeniedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.arcregionswitch#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_plan_evaluation_status_request) -> [])
      ~input_serializer:(fun (request : get_plan_evaluation_status_request) ->
        Json_serializers.get_plan_evaluation_status_request_to_yojson request)
      ~shape_name:"ArcRegionSwitch.GetPlanEvaluationStatus" ~service
      ~output_deserializer:Json_deserializers.get_plan_evaluation_status_response_of_yojson
      ~error_deserializer

  let request context (request : get_plan_evaluation_status_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_plan_evaluation_status_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_plan_evaluation_status_request)
          (output : get_plan_evaluation_status_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_plan_evaluation_status_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : get_plan_evaluation_status_response) =
    match output.warnings with Some items -> items | None -> []
end

module GetPlanExecution = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.arcregionswitch#AccessDeniedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.arcregionswitch#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_plan_execution_request) -> [])
      ~input_serializer:(fun (request : get_plan_execution_request) ->
        Json_serializers.get_plan_execution_request_to_yojson request)
      ~shape_name:"ArcRegionSwitch.GetPlanExecution" ~service
      ~output_deserializer:Json_deserializers.get_plan_execution_response_of_yojson
      ~error_deserializer

  let request context (request : get_plan_execution_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_plan_execution_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_plan_execution_request) (output : get_plan_execution_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_plan_execution_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : get_plan_execution_response) =
    match output.step_states with Some items -> items | None -> []
end

module GetPlanInRegion = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.arcregionswitch#AccessDeniedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.arcregionswitch#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_plan_in_region_request) -> [])
      ~input_serializer:(fun (request : get_plan_in_region_request) ->
        Json_serializers.get_plan_in_region_request_to_yojson request)
      ~shape_name:"ArcRegionSwitch.GetPlanInRegion" ~service
      ~output_deserializer:Json_deserializers.get_plan_in_region_response_of_yojson
      ~error_deserializer

  let request context (request : get_plan_in_region_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_plan_in_region_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListPlanExecutionEvents = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.arcregionswitch#AccessDeniedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.arcregionswitch#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_plan_execution_events_request) -> [])
      ~input_serializer:(fun (request : list_plan_execution_events_request) ->
        Json_serializers.list_plan_execution_events_request_to_yojson request)
      ~shape_name:"ArcRegionSwitch.ListPlanExecutionEvents" ~service
      ~output_deserializer:Json_deserializers.list_plan_execution_events_response_of_yojson
      ~error_deserializer

  let request context (request : list_plan_execution_events_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_plan_execution_events_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_plan_execution_events_request)
          (output : list_plan_execution_events_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_plan_execution_events_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_plan_execution_events_response) =
    match output.items with Some items -> items | None -> []
end

module ListPlanExecutions = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.arcregionswitch#AccessDeniedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.arcregionswitch#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_plan_executions_request) -> [])
      ~input_serializer:(fun (request : list_plan_executions_request) ->
        Json_serializers.list_plan_executions_request_to_yojson request)
      ~shape_name:"ArcRegionSwitch.ListPlanExecutions" ~service
      ~output_deserializer:Json_deserializers.list_plan_executions_response_of_yojson
      ~error_deserializer

  let request context (request : list_plan_executions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_plan_executions_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_plan_executions_request) (output : list_plan_executions_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_plan_executions_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_plan_executions_response) =
    match output.items with Some items -> items | None -> []
end

module ListPlans = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (request : list_plans_request) ->
        [ ("UseControlPlaneEndpoint", Smaws_Lib.Endpoints.Bool true) ])
      ~input_serializer:(fun (request : list_plans_request) ->
        Json_serializers.list_plans_request_to_yojson request)
      ~shape_name:"ArcRegionSwitch.ListPlans" ~service
      ~output_deserializer:Json_deserializers.list_plans_response_of_yojson ~error_deserializer

  let request context (request : list_plans_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_plans_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_plans_request) (output : list_plans_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_plans_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_plans_response) =
    match output.plans with Some items -> items | None -> []
end

module ListPlansInRegion = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.arcregionswitch#AccessDeniedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_plans_in_region_request) -> [])
      ~input_serializer:(fun (request : list_plans_in_region_request) ->
        Json_serializers.list_plans_in_region_request_to_yojson request)
      ~shape_name:"ArcRegionSwitch.ListPlansInRegion" ~service
      ~output_deserializer:Json_deserializers.list_plans_in_region_response_of_yojson
      ~error_deserializer

  let request context (request : list_plans_in_region_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_plans_in_region_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_plans_in_region_request) (output : list_plans_in_region_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_plans_in_region_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_plans_in_region_response) =
    match output.plans with Some items -> items | None -> []
end

module ListRoute53HealthChecks = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.arcregionswitch#AccessDeniedException"
    | `IllegalArgumentException _ -> "com.amazonaws.arcregionswitch#IllegalArgumentException"
    | `InternalServerException _ -> "com.amazonaws.arcregionswitch#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.arcregionswitch#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "IllegalArgumentException" ->
          `IllegalArgumentException
            (Json_deserializers.illegal_argument_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (request : list_route53_health_checks_request) ->
        [ ("UseControlPlaneEndpoint", Smaws_Lib.Endpoints.Bool true) ])
      ~input_serializer:(fun (request : list_route53_health_checks_request) ->
        Json_serializers.list_route53_health_checks_request_to_yojson request)
      ~shape_name:"ArcRegionSwitch.ListRoute53HealthChecks" ~service
      ~output_deserializer:Json_deserializers.list_route53_health_checks_response_of_yojson
      ~error_deserializer

  let request context (request : list_route53_health_checks_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_route53_health_checks_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_route53_health_checks_request)
          (output : list_route53_health_checks_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_route53_health_checks_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_route53_health_checks_response) =
    match output.health_checks with Some items -> items | None -> []
end

module ListRoute53HealthChecksInRegion = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.arcregionswitch#AccessDeniedException"
    | `IllegalArgumentException _ -> "com.amazonaws.arcregionswitch#IllegalArgumentException"
    | `InternalServerException _ -> "com.amazonaws.arcregionswitch#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.arcregionswitch#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "IllegalArgumentException" ->
          `IllegalArgumentException
            (Json_deserializers.illegal_argument_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_route53_health_checks_in_region_request) -> [])
      ~input_serializer:(fun (request : list_route53_health_checks_in_region_request) ->
        Json_serializers.list_route53_health_checks_in_region_request_to_yojson request)
      ~shape_name:"ArcRegionSwitch.ListRoute53HealthChecksInRegion" ~service
      ~output_deserializer:
        Json_deserializers.list_route53_health_checks_in_region_response_of_yojson
      ~error_deserializer

  let request context (request : list_route53_health_checks_in_region_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_route53_health_checks_in_region_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_route53_health_checks_in_region_request)
          (output : list_route53_health_checks_in_region_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_route53_health_checks_in_region_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_route53_health_checks_in_region_response) =
    match output.health_checks with Some items -> items | None -> []
end

module ListTagsForResource = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.arcregionswitch#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.arcregionswitch#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (request : list_tags_for_resource_request) ->
        [ ("UseControlPlaneEndpoint", Smaws_Lib.Endpoints.Bool true) ])
      ~input_serializer:(fun (request : list_tags_for_resource_request) ->
        Json_serializers.list_tags_for_resource_request_to_yojson request)
      ~shape_name:"ArcRegionSwitch.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_response_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartPlanExecution = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.arcregionswitch#AccessDeniedException"
    | `IllegalArgumentException _ -> "com.amazonaws.arcregionswitch#IllegalArgumentException"
    | `IllegalStateException _ -> "com.amazonaws.arcregionswitch#IllegalStateException"
    | `ResourceNotFoundException _ -> "com.amazonaws.arcregionswitch#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "IllegalArgumentException" ->
          `IllegalArgumentException
            (Json_deserializers.illegal_argument_exception_of_yojson tree path)
      | _, "IllegalStateException" ->
          `IllegalStateException (Json_deserializers.illegal_state_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_plan_execution_request) -> [])
      ~input_serializer:(fun (request : start_plan_execution_request) ->
        Json_serializers.start_plan_execution_request_to_yojson request)
      ~shape_name:"ArcRegionSwitch.StartPlanExecution" ~service
      ~output_deserializer:Json_deserializers.start_plan_execution_response_of_yojson
      ~error_deserializer

  let request context (request : start_plan_execution_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_plan_execution_request) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.arcregionswitch#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.arcregionswitch#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (request : tag_resource_request) ->
        [ ("UseControlPlaneEndpoint", Smaws_Lib.Endpoints.Bool true) ])
      ~input_serializer:(fun (request : tag_resource_request) ->
        Json_serializers.tag_resource_request_to_yojson request)
      ~shape_name:"ArcRegionSwitch.TagResource" ~service
      ~output_deserializer:Json_deserializers.tag_resource_response_of_yojson ~error_deserializer

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.arcregionswitch#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.arcregionswitch#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (request : untag_resource_request) ->
        [ ("UseControlPlaneEndpoint", Smaws_Lib.Endpoints.Bool true) ])
      ~input_serializer:(fun (request : untag_resource_request) ->
        Json_serializers.untag_resource_request_to_yojson request)
      ~shape_name:"ArcRegionSwitch.UntagResource" ~service
      ~output_deserializer:Json_deserializers.untag_resource_response_of_yojson ~error_deserializer

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdatePlan = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.arcregionswitch#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (request : update_plan_request) ->
        [ ("UseControlPlaneEndpoint", Smaws_Lib.Endpoints.Bool true) ])
      ~input_serializer:(fun (request : update_plan_request) ->
        Json_serializers.update_plan_request_to_yojson request)
      ~shape_name:"ArcRegionSwitch.UpdatePlan" ~service
      ~output_deserializer:Json_deserializers.update_plan_response_of_yojson ~error_deserializer

  let request context (request : update_plan_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_plan_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdatePlanExecution = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.arcregionswitch#AccessDeniedException"
    | `IllegalStateException _ -> "com.amazonaws.arcregionswitch#IllegalStateException"
    | `ResourceNotFoundException _ -> "com.amazonaws.arcregionswitch#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "IllegalStateException" ->
          `IllegalStateException (Json_deserializers.illegal_state_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_plan_execution_request) -> [])
      ~input_serializer:(fun (request : update_plan_execution_request) ->
        Json_serializers.update_plan_execution_request_to_yojson request)
      ~shape_name:"ArcRegionSwitch.UpdatePlanExecution" ~service
      ~output_deserializer:Json_deserializers.update_plan_execution_response_of_yojson
      ~error_deserializer

  let request context (request : update_plan_execution_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_plan_execution_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdatePlanExecutionStep = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.arcregionswitch#AccessDeniedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.arcregionswitch#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_plan_execution_step_request) -> [])
      ~input_serializer:(fun (request : update_plan_execution_step_request) ->
        Json_serializers.update_plan_execution_step_request_to_yojson request)
      ~shape_name:"ArcRegionSwitch.UpdatePlanExecutionStep" ~service
      ~output_deserializer:Json_deserializers.update_plan_execution_step_response_of_yojson
      ~error_deserializer

  let request context (request : update_plan_execution_step_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_plan_execution_step_request) =
    Smaws_Lib.Direct.call context operation request
end

module Waiters = struct
  let rec jmespath_of_get_plan_evaluation_status_response (x : get_plan_evaluation_status_response)
      =
    Smaws_Lib.Jmespath.Object
      [
        ( "nextToken",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.next_token );
        ( "warnings",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_plan_warnings v) x.warnings );
        ( "evaluationState",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_evaluation_status v)
            x.evaluation_state );
        ( "region",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.region );
        ( "lastEvaluatedVersion",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.last_evaluated_version );
        ( "lastEvaluationTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.last_evaluation_time );
        ("planArn", Smaws_Lib.Jmespath.String x.plan_arn);
      ]

  and jmespath_of_plan_warnings (x : plan_warnings) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_resource_warning v) x)

  and jmespath_of_resource_warning (x : resource_warning) =
    Smaws_Lib.Jmespath.Object
      [
        ("warningMessage", Smaws_Lib.Jmespath.String x.warning_message);
        ("warningUpdatedTime", Smaws_Lib.Waiter.Convert.of_timestamp x.warning_updated_time);
        ("warningStatus", jmespath_of_resource_warning_status x.warning_status);
        ( "resourceArn",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.resource_arn
        );
        ( "stepName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.step_name );
        ("version", Smaws_Lib.Jmespath.String x.version);
        ( "workflow",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_minimal_workflow v) x.workflow );
      ]

  and jmespath_of_resource_warning_status (x : resource_warning_status) =
    Smaws_Lib.Jmespath.String
      (match x with RESOLVED -> "resolved" | ACTIVE -> "active" | Unknown_value v -> v)

  and jmespath_of_minimal_workflow (x : minimal_workflow) =
    Smaws_Lib.Jmespath.Object
      [
        ("name", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.name);
        ( "action",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_execution_action v) x.action );
      ]

  and jmespath_of_execution_action (x : execution_action) =
    Smaws_Lib.Jmespath.String
      (match x with
      | POST_RECOVERY -> "postRecovery"
      | DEACTIVATE -> "deactivate"
      | ACTIVATE -> "activate"
      | Unknown_value v -> v)

  and jmespath_of_evaluation_status (x : evaluation_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | UNKNOWN -> "unknown"
      | PENDING_EVALUATION -> "pendingEvaluation"
      | ACTION_REQUIRED -> "actionRequired"
      | PASSED -> "passed"
      | Unknown_value v -> v)

  and jmespath_of_get_plan_execution_response (x : get_plan_execution_response) =
    Smaws_Lib.Jmespath.Object
      [
        ( "nextToken",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.next_token );
        ( "generatedReportDetails",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_generated_report_details v)
            x.generated_report_details );
        ( "actualRecoveryTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.actual_recovery_time );
        ("plan", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_plan v) x.plan);
        ( "stepStates",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_step_states v) x.step_states );
        ( "recoveryExecutionId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.recovery_execution_id );
        ("executionRegion", Smaws_Lib.Jmespath.String x.execution_region);
        ("executionAction", jmespath_of_execution_action x.execution_action);
        ("executionState", jmespath_of_execution_state x.execution_state);
        ("mode", jmespath_of_execution_mode x.mode);
        ( "endTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.end_time );
        ("startTime", Smaws_Lib.Waiter.Convert.of_timestamp x.start_time);
        ( "comment",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.comment );
        ( "updatedAt",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.updated_at );
        ( "version",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.version );
        ("executionId", Smaws_Lib.Jmespath.String x.execution_id);
        ("planArn", Smaws_Lib.Jmespath.String x.plan_arn);
      ]

  and jmespath_of_generated_report_details (x : generated_report_details) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_generated_report v) x)

  and jmespath_of_generated_report (x : generated_report) =
    Smaws_Lib.Jmespath.Object
      [
        ( "reportOutput",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_report_output v) x.report_output
        );
        ( "reportGenerationTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.report_generation_time );
      ]

  and jmespath_of_report_output (x : report_output) =
    match x with
    | FailedReportOutput v ->
        Smaws_Lib.Jmespath.Object [ ("failedReportOutput", jmespath_of_failed_report_output v) ]
    | S3ReportOutput v ->
        Smaws_Lib.Jmespath.Object [ ("s3ReportOutput", jmespath_of_s3_report_output v) ]
    | Unknown_value _ -> Smaws_Lib.Jmespath.Object []

  and jmespath_of_failed_report_output (x : failed_report_output) =
    Smaws_Lib.Jmespath.Object
      [
        ( "errorMessage",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.error_message
        );
        ( "errorCode",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_failed_report_error_code v)
            x.error_code );
      ]

  and jmespath_of_failed_report_error_code (x : failed_report_error_code) =
    Smaws_Lib.Jmespath.String
      (match x with
      | CONFIGURATION_ERROR -> "configurationError"
      | INVALID_RESOURCE -> "invalidResource"
      | INSUFFICIENT_PERMISSIONS -> "insufficientPermissions"
      | Unknown_value v -> v)

  and jmespath_of_s3_report_output (x : s3_report_output) =
    Smaws_Lib.Jmespath.Object
      [
        ( "s3ObjectKey",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.s3_object_key
        );
      ]

  and jmespath_of_plan (x : plan) =
    Smaws_Lib.Jmespath.Object
      [
        ( "updatedAt",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.updated_at );
        ( "version",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.version );
        ("owner", Smaws_Lib.Jmespath.String x.owner);
        ( "primaryRegion",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.primary_region
        );
        ("recoveryApproach", jmespath_of_recovery_approach x.recovery_approach);
        ("regions", jmespath_of_region_list x.regions);
        ("name", Smaws_Lib.Jmespath.String x.name);
        ( "reportConfiguration",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_report_configuration v)
            x.report_configuration );
        ( "triggers",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_trigger_list v) x.triggers );
        ( "associatedAlarms",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_associated_alarm_map v)
            x.associated_alarms );
        ( "recoveryTimeObjectiveMinutes",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.recovery_time_objective_minutes );
        ("executionRole", Smaws_Lib.Jmespath.String x.execution_role);
        ("workflows", jmespath_of_workflow_list x.workflows);
        ( "description",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.description );
        ("arn", Smaws_Lib.Jmespath.String x.arn);
      ]

  and jmespath_of_recovery_approach (x : recovery_approach) =
    Smaws_Lib.Jmespath.String
      (match x with
      | ACTIVE_PASSIVE -> "activePassive"
      | ACTIVE_ACTIVE -> "activeActive"
      | Unknown_value v -> v)

  and jmespath_of_region_list (x : region_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_report_configuration (x : report_configuration) =
    Smaws_Lib.Jmespath.Object
      [
        ( "reportOutput",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_report_output_list v)
            x.report_output );
      ]

  and jmespath_of_report_output_list (x : report_output_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_report_output_configuration v) x)

  and jmespath_of_report_output_configuration (x : report_output_configuration) =
    match x with
    | S3Configuration v ->
        Smaws_Lib.Jmespath.Object
          [ ("s3Configuration", jmespath_of_s3_report_output_configuration v) ]
    | Unknown_value _ -> Smaws_Lib.Jmespath.Object []

  and jmespath_of_s3_report_output_configuration (x : s3_report_output_configuration) =
    Smaws_Lib.Jmespath.Object
      [
        ( "bucketOwner",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.bucket_owner
        );
        ( "bucketPath",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.bucket_path );
      ]

  and jmespath_of_trigger_list (x : trigger_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_trigger v) x)

  and jmespath_of_trigger (x : trigger) =
    Smaws_Lib.Jmespath.Object
      [
        ( "minDelayMinutesBetweenExecutions",
          Smaws_Lib.Waiter.Convert.of_int x.min_delay_minutes_between_executions );
        ("conditions", jmespath_of_trigger_condition_list x.conditions);
        ("action", jmespath_of_workflow_target_action x.action);
        ("targetRegion", Smaws_Lib.Jmespath.String x.target_region);
        ( "description",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.description );
      ]

  and jmespath_of_trigger_condition_list (x : trigger_condition_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_trigger_condition v) x)

  and jmespath_of_trigger_condition (x : trigger_condition) =
    Smaws_Lib.Jmespath.Object
      [
        ("condition", jmespath_of_alarm_condition x.condition);
        ("associatedAlarmName", Smaws_Lib.Jmespath.String x.associated_alarm_name);
      ]

  and jmespath_of_alarm_condition (x : alarm_condition) =
    Smaws_Lib.Jmespath.String
      (match x with GREEN -> "green" | RED -> "red" | Unknown_value v -> v)

  and jmespath_of_workflow_target_action (x : workflow_target_action) =
    Smaws_Lib.Jmespath.String
      (match x with
      | POST_RECOVERY -> "postRecovery"
      | DEACTIVATE -> "deactivate"
      | ACTIVATE -> "activate"
      | Unknown_value v -> v)

  and jmespath_of_associated_alarm_map (x : associated_alarm_map) =
    Smaws_Lib.Jmespath.Object
      (List.map
         (fun (k, v) ->
           ( Smaws_Lib.Waiter.Convert.key (Smaws_Lib.Jmespath.String k),
             jmespath_of_associated_alarm v ))
         x)

  and jmespath_of_associated_alarm (x : associated_alarm) =
    Smaws_Lib.Jmespath.Object
      [
        ("alarmType", jmespath_of_alarm_type x.alarm_type);
        ("resourceIdentifier", Smaws_Lib.Jmespath.String x.resource_identifier);
        ( "externalId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.external_id );
        ( "crossAccountRole",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.cross_account_role );
      ]

  and jmespath_of_alarm_type (x : alarm_type) =
    Smaws_Lib.Jmespath.String
      (match x with
      | TRIGGER -> "trigger"
      | APPLICATION_HEALTH -> "applicationHealth"
      | Unknown_value v -> v)

  and jmespath_of_workflow_list (x : workflow_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_workflow v) x)

  and jmespath_of_workflow (x : workflow) =
    Smaws_Lib.Jmespath.Object
      [
        ( "workflowDescription",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.workflow_description );
        ( "workflowTargetRegion",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.workflow_target_region );
        ("workflowTargetAction", jmespath_of_workflow_target_action x.workflow_target_action);
        ("steps", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_steps v) x.steps);
      ]

  and jmespath_of_steps (x : steps) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_step v) x)

  and jmespath_of_step (x : step) =
    Smaws_Lib.Jmespath.Object
      [
        ("executionBlockType", jmespath_of_execution_block_type x.execution_block_type);
        ( "executionBlockConfiguration",
          jmespath_of_execution_block_configuration x.execution_block_configuration );
        ( "description",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.description );
        ("name", Smaws_Lib.Jmespath.String x.name);
      ]

  and jmespath_of_execution_block_type (x : execution_block_type) =
    Smaws_Lib.Jmespath.String
      (match x with
      | NEPTUNE -> "NeptuneGlobalDatabase"
      | AURORA_PROVISIONED_SCALING -> "AuroraProvisionedScaling"
      | AURORA_SERVERLESS_SCALING -> "AuroraServerlessScaling"
      | LAMBDA_EVENT_SOURCE_MAPPING -> "LambdaEventSourceMapping"
      | RDS_CREATE_CROSS_REGION_REPLICA -> "RdsCreateCrossRegionReplica"
      | RDS_PROMOTE_READ_REPLICA -> "RdsPromoteReadReplica"
      | DOCUMENTDB -> "DocumentDb"
      | ROUTE53_HEALTH_CHECK -> "Route53HealthCheck"
      | EKS_RESOURCE_SCALING -> "EKSResourceScaling"
      | ECS -> "ECSServiceScaling"
      | PARALLEL -> "Parallel"
      | REGION_SWITCH -> "ARCRegionSwitchPlan"
      | ROUTING_CONTROL -> "ARCRoutingControl"
      | EC2_ASG -> "EC2AutoScaling"
      | AURORA -> "AuroraGlobalDatabase"
      | EXECUTION_APPROVAL -> "ManualApproval"
      | CUSTOM_ACTION_LAMBDA -> "CustomActionLambda"
      | Unknown_value v -> v)

  and jmespath_of_execution_block_configuration (x : execution_block_configuration) =
    match x with
    | NeptuneGlobalDatabaseConfig v ->
        Smaws_Lib.Jmespath.Object
          [ ("neptuneGlobalDatabaseConfig", jmespath_of_neptune_global_database_configuration v) ]
    | AuroraProvisionedScalingConfig v ->
        Smaws_Lib.Jmespath.Object
          [
            ( "auroraProvisionedScalingConfig",
              jmespath_of_aurora_provisioned_scaling_configuration v );
          ]
    | AuroraServerlessScalingConfig v ->
        Smaws_Lib.Jmespath.Object
          [
            ("auroraServerlessScalingConfig", jmespath_of_aurora_serverless_scaling_configuration v);
          ]
    | LambdaEventSourceMappingConfig v ->
        Smaws_Lib.Jmespath.Object
          [
            ( "lambdaEventSourceMappingConfig",
              jmespath_of_lambda_event_source_mapping_configuration v );
          ]
    | RdsCreateCrossRegionReadReplicaConfig v ->
        Smaws_Lib.Jmespath.Object
          [
            ( "rdsCreateCrossRegionReadReplicaConfig",
              jmespath_of_rds_create_cross_region_replica_configuration v );
          ]
    | RdsPromoteReadReplicaConfig v ->
        Smaws_Lib.Jmespath.Object
          [ ("rdsPromoteReadReplicaConfig", jmespath_of_rds_promote_read_replica_configuration v) ]
    | DocumentDbConfig v ->
        Smaws_Lib.Jmespath.Object [ ("documentDbConfig", jmespath_of_document_db_configuration v) ]
    | Route53HealthCheckConfig v ->
        Smaws_Lib.Jmespath.Object
          [ ("route53HealthCheckConfig", jmespath_of_route53_health_check_configuration v) ]
    | EksResourceScalingConfig v ->
        Smaws_Lib.Jmespath.Object
          [ ("eksResourceScalingConfig", jmespath_of_eks_resource_scaling_configuration v) ]
    | EcsCapacityIncreaseConfig v ->
        Smaws_Lib.Jmespath.Object
          [ ("ecsCapacityIncreaseConfig", jmespath_of_ecs_capacity_increase_configuration v) ]
    | RegionSwitchPlanConfig v ->
        Smaws_Lib.Jmespath.Object
          [ ("regionSwitchPlanConfig", jmespath_of_region_switch_plan_configuration v) ]
    | ParallelConfig v ->
        Smaws_Lib.Jmespath.Object
          [ ("parallelConfig", jmespath_of_parallel_execution_block_configuration v) ]
    | GlobalAuroraConfig v ->
        Smaws_Lib.Jmespath.Object
          [ ("globalAuroraConfig", jmespath_of_global_aurora_configuration v) ]
    | ArcRoutingControlConfig v ->
        Smaws_Lib.Jmespath.Object
          [ ("arcRoutingControlConfig", jmespath_of_arc_routing_control_configuration v) ]
    | ExecutionApprovalConfig v ->
        Smaws_Lib.Jmespath.Object
          [ ("executionApprovalConfig", jmespath_of_execution_approval_configuration v) ]
    | Ec2AsgCapacityIncreaseConfig v ->
        Smaws_Lib.Jmespath.Object
          [
            ("ec2AsgCapacityIncreaseConfig", jmespath_of_ec2_asg_capacity_increase_configuration v);
          ]
    | CustomActionLambdaConfig v ->
        Smaws_Lib.Jmespath.Object
          [ ("customActionLambdaConfig", jmespath_of_custom_action_lambda_configuration v) ]
    | Unknown_value _ -> Smaws_Lib.Jmespath.Object []

  and jmespath_of_neptune_global_database_configuration (x : neptune_global_database_configuration)
      =
    Smaws_Lib.Jmespath.Object
      [
        ( "regionDatabaseClusterArns",
          jmespath_of_region_neptune_cluster_arn_map x.region_database_cluster_arns );
        ("globalClusterIdentifier", Smaws_Lib.Jmespath.String x.global_cluster_identifier);
        ( "ungraceful",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_neptune_ungraceful v)
            x.ungraceful );
        ("behavior", jmespath_of_neptune_default_behavior x.behavior);
        ( "externalId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.external_id );
        ( "crossAccountRole",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.cross_account_role );
        ( "timeoutMinutes",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.timeout_minutes );
      ]

  and jmespath_of_region_neptune_cluster_arn_map (x : region_neptune_cluster_arn_map) =
    Smaws_Lib.Jmespath.Object
      (List.map
         (fun (k, v) ->
           (Smaws_Lib.Waiter.Convert.key (Smaws_Lib.Jmespath.String k), Smaws_Lib.Jmespath.String v))
         x)

  and jmespath_of_neptune_ungraceful (x : neptune_ungraceful) =
    Smaws_Lib.Jmespath.Object
      [
        ( "ungraceful",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_neptune_ungraceful_behavior v)
            x.ungraceful );
      ]

  and jmespath_of_neptune_ungraceful_behavior (x : neptune_ungraceful_behavior) =
    Smaws_Lib.Jmespath.String (match x with FAILOVER -> "failover" | Unknown_value v -> v)

  and jmespath_of_neptune_default_behavior (x : neptune_default_behavior) =
    Smaws_Lib.Jmespath.String
      (match x with
      | FAILOVER -> "failover"
      | SWITCHOVER_ONLY -> "switchoverOnly"
      | Unknown_value v -> v)

  and jmespath_of_aurora_provisioned_scaling_configuration
      (x : aurora_provisioned_scaling_configuration) =
    Smaws_Lib.Jmespath.Object
      [
        ("instanceArns", jmespath_of_region_aurora_instance_arn_map x.instance_arns);
        ( "regionDatabaseClusterArns",
          jmespath_of_region_aurora_cluster_map x.region_database_cluster_arns );
        ("globalClusterIdentifier", Smaws_Lib.Jmespath.String x.global_cluster_identifier);
        ( "externalId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.external_id );
        ( "crossAccountRole",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.cross_account_role );
        ( "timeoutMinutes",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.timeout_minutes );
      ]

  and jmespath_of_region_aurora_instance_arn_map (x : region_aurora_instance_arn_map) =
    Smaws_Lib.Jmespath.Object
      (List.map
         (fun (k, v) ->
           (Smaws_Lib.Waiter.Convert.key (Smaws_Lib.Jmespath.String k), Smaws_Lib.Jmespath.String v))
         x)

  and jmespath_of_region_aurora_cluster_map (x : region_aurora_cluster_map) =
    Smaws_Lib.Jmespath.Object
      (List.map
         (fun (k, v) ->
           (Smaws_Lib.Waiter.Convert.key (Smaws_Lib.Jmespath.String k), Smaws_Lib.Jmespath.String v))
         x)

  and jmespath_of_aurora_serverless_scaling_configuration
      (x : aurora_serverless_scaling_configuration) =
    Smaws_Lib.Jmespath.Object
      [
        ( "targetPercent",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.target_percent );
        ( "regionDatabaseClusterArns",
          jmespath_of_region_aurora_cluster_map x.region_database_cluster_arns );
        ("globalClusterIdentifier", Smaws_Lib.Jmespath.String x.global_cluster_identifier);
        ( "externalId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.external_id );
        ( "crossAccountRole",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.cross_account_role );
        ( "timeoutMinutes",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.timeout_minutes );
      ]

  and jmespath_of_lambda_event_source_mapping_configuration
      (x : lambda_event_source_mapping_configuration) =
    Smaws_Lib.Jmespath.Object
      [
        ( "ungraceful",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_lambda_event_source_mapping_ungraceful v)
            x.ungraceful );
        ( "regionEventSourceMappings",
          jmespath_of_region_event_source_mapping_map x.region_event_source_mappings );
        ("action", jmespath_of_event_source_mapping_action x.action);
        ( "timeoutMinutes",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.timeout_minutes );
      ]

  and jmespath_of_lambda_event_source_mapping_ungraceful
      (x : lambda_event_source_mapping_ungraceful) =
    Smaws_Lib.Jmespath.Object
      [
        ( "behavior",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_lambda_event_source_mapping_ungraceful_behavior v)
            x.behavior );
      ]

  and jmespath_of_lambda_event_source_mapping_ungraceful_behavior
      (x : lambda_event_source_mapping_ungraceful_behavior) =
    Smaws_Lib.Jmespath.String (match x with SKIP -> "skip" | Unknown_value v -> v)

  and jmespath_of_region_event_source_mapping_map (x : region_event_source_mapping_map) =
    Smaws_Lib.Jmespath.Object
      (List.map
         (fun (k, v) ->
           ( Smaws_Lib.Waiter.Convert.key (Smaws_Lib.Jmespath.String k),
             jmespath_of_event_source_mapping v ))
         x)

  and jmespath_of_event_source_mapping (x : event_source_mapping) =
    Smaws_Lib.Jmespath.Object
      [
        ("arn", Smaws_Lib.Jmespath.String x.arn);
        ( "externalId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.external_id );
        ( "crossAccountRole",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.cross_account_role );
      ]

  and jmespath_of_event_source_mapping_action (x : event_source_mapping_action) =
    Smaws_Lib.Jmespath.String
      (match x with DISABLE -> "disable" | ENABLE -> "enable" | Unknown_value v -> v)

  and jmespath_of_rds_create_cross_region_replica_configuration
      (x : rds_create_cross_region_replica_configuration) =
    Smaws_Lib.Jmespath.Object
      [
        ("dbInstanceArnMap", jmespath_of_rds_db_instance_arn_map x.db_instance_arn_map);
        ( "externalId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.external_id );
        ( "crossAccountRole",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.cross_account_role );
        ( "timeoutMinutes",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.timeout_minutes );
      ]

  and jmespath_of_rds_db_instance_arn_map (x : rds_db_instance_arn_map) =
    Smaws_Lib.Jmespath.Object
      (List.map
         (fun (k, v) ->
           (Smaws_Lib.Waiter.Convert.key (Smaws_Lib.Jmespath.String k), Smaws_Lib.Jmespath.String v))
         x)

  and jmespath_of_rds_promote_read_replica_configuration
      (x : rds_promote_read_replica_configuration) =
    Smaws_Lib.Jmespath.Object
      [
        ("dbInstanceArnMap", jmespath_of_rds_db_instance_arn_map x.db_instance_arn_map);
        ( "externalId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.external_id );
        ( "crossAccountRole",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.cross_account_role );
        ( "timeoutMinutes",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.timeout_minutes );
      ]

  and jmespath_of_document_db_configuration (x : document_db_configuration) =
    Smaws_Lib.Jmespath.Object
      [
        ("databaseClusterArns", jmespath_of_document_db_cluster_arns x.database_cluster_arns);
        ("globalClusterIdentifier", Smaws_Lib.Jmespath.String x.global_cluster_identifier);
        ( "ungraceful",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_document_db_ungraceful v)
            x.ungraceful );
        ("behavior", jmespath_of_document_db_default_behavior x.behavior);
        ( "externalId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.external_id );
        ( "crossAccountRole",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.cross_account_role );
        ( "timeoutMinutes",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.timeout_minutes );
      ]

  and jmespath_of_document_db_cluster_arns (x : document_db_cluster_arns) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_document_db_ungraceful (x : document_db_ungraceful) =
    Smaws_Lib.Jmespath.Object
      [
        ( "ungraceful",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_document_db_ungraceful_behavior v)
            x.ungraceful );
      ]

  and jmespath_of_document_db_ungraceful_behavior (x : document_db_ungraceful_behavior) =
    Smaws_Lib.Jmespath.String (match x with FAILOVER -> "failover" | Unknown_value v -> v)

  and jmespath_of_document_db_default_behavior (x : document_db_default_behavior) =
    Smaws_Lib.Jmespath.String
      (match x with
      | FAILOVER -> "failover"
      | SWITCHOVER_ONLY -> "switchoverOnly"
      | Unknown_value v -> v)

  and jmespath_of_route53_health_check_configuration (x : route53_health_check_configuration) =
    Smaws_Lib.Jmespath.Object
      [
        ( "recordSets",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_route53_resource_record_set_list v)
            x.record_sets );
        ("recordName", Smaws_Lib.Jmespath.String x.record_name);
        ("hostedZoneId", Smaws_Lib.Jmespath.String x.hosted_zone_id);
        ( "externalId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.external_id );
        ( "crossAccountRole",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.cross_account_role );
        ( "timeoutMinutes",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.timeout_minutes );
      ]

  and jmespath_of_route53_resource_record_set_list (x : route53_resource_record_set_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_route53_resource_record_set v) x)

  and jmespath_of_route53_resource_record_set (x : route53_resource_record_set) =
    Smaws_Lib.Jmespath.Object
      [
        ( "region",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.region );
        ( "recordSetIdentifier",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.record_set_identifier );
      ]

  and jmespath_of_eks_resource_scaling_configuration (x : eks_resource_scaling_configuration) =
    Smaws_Lib.Jmespath.Object
      [
        ( "capacityMonitoringApproach",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_eks_capacity_monitoring_approach v)
            x.capacity_monitoring_approach );
        ( "targetPercent",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.target_percent );
        ( "ungraceful",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_eks_resource_scaling_ungraceful v)
            x.ungraceful );
        ( "eksClusters",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_eks_clusters v) x.eks_clusters );
        ( "scalingResources",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_kubernetes_scaling_apps v)
            x.scaling_resources );
        ("kubernetesResourceType", jmespath_of_kubernetes_resource_type x.kubernetes_resource_type);
        ( "timeoutMinutes",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.timeout_minutes );
      ]

  and jmespath_of_eks_capacity_monitoring_approach (x : eks_capacity_monitoring_approach) =
    Smaws_Lib.Jmespath.String
      (match x with
      | SAMPLED_MAX_IN_LAST_24_HOURS -> "sampledMaxInLast24Hours"
      | Unknown_value v -> v)

  and jmespath_of_eks_resource_scaling_ungraceful (x : eks_resource_scaling_ungraceful) =
    Smaws_Lib.Jmespath.Object
      [ ("minimumSuccessPercentage", Smaws_Lib.Waiter.Convert.of_int x.minimum_success_percentage) ]

  and jmespath_of_eks_clusters (x : eks_clusters) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_eks_cluster v) x)

  and jmespath_of_eks_cluster (x : eks_cluster) =
    Smaws_Lib.Jmespath.Object
      [
        ("clusterArn", Smaws_Lib.Jmespath.String x.cluster_arn);
        ( "externalId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.external_id );
        ( "crossAccountRole",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.cross_account_role );
      ]

  and jmespath_of_kubernetes_scaling_apps (x : kubernetes_scaling_apps) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_kubernetes_scaling_application v) x)

  and jmespath_of_kubernetes_scaling_application (x : kubernetes_scaling_application) =
    Smaws_Lib.Jmespath.Object
      (List.map
         (fun (k, v) ->
           ( Smaws_Lib.Waiter.Convert.key (Smaws_Lib.Jmespath.String k),
             jmespath_of_regional_scaling_resource v ))
         x)

  and jmespath_of_regional_scaling_resource (x : regional_scaling_resource) =
    Smaws_Lib.Jmespath.Object
      (List.map
         (fun (k, v) ->
           ( Smaws_Lib.Waiter.Convert.key (Smaws_Lib.Jmespath.String k),
             jmespath_of_kubernetes_scaling_resource v ))
         x)

  and jmespath_of_kubernetes_scaling_resource (x : kubernetes_scaling_resource) =
    Smaws_Lib.Jmespath.Object
      [
        ( "hpaName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.hpa_name );
        ("name", Smaws_Lib.Jmespath.String x.name);
        ("namespace", Smaws_Lib.Jmespath.String x.namespace);
      ]

  and jmespath_of_kubernetes_resource_type (x : kubernetes_resource_type) =
    Smaws_Lib.Jmespath.Object
      [
        ("kind", Smaws_Lib.Jmespath.String x.kind);
        ("apiVersion", Smaws_Lib.Jmespath.String x.api_version);
      ]

  and jmespath_of_ecs_capacity_increase_configuration (x : ecs_capacity_increase_configuration) =
    Smaws_Lib.Jmespath.Object
      [
        ( "capacityMonitoringApproach",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_ecs_capacity_monitoring_approach v)
            x.capacity_monitoring_approach );
        ( "targetPercent",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.target_percent );
        ( "ungraceful",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_ecs_ungraceful v) x.ungraceful );
        ("services", jmespath_of_service_list x.services);
        ( "timeoutMinutes",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.timeout_minutes );
      ]

  and jmespath_of_ecs_capacity_monitoring_approach (x : ecs_capacity_monitoring_approach) =
    Smaws_Lib.Jmespath.String
      (match x with
      | CONTAINER_INSIGHTS_MAX_IN_LAST_24_HOURS -> "containerInsightsMaxInLast24Hours"
      | SAMPLED_MAX_IN_LAST_24_HOURS -> "sampledMaxInLast24Hours"
      | Unknown_value v -> v)

  and jmespath_of_ecs_ungraceful (x : ecs_ungraceful) =
    Smaws_Lib.Jmespath.Object
      [ ("minimumSuccessPercentage", Smaws_Lib.Waiter.Convert.of_int x.minimum_success_percentage) ]

  and jmespath_of_service_list (x : service_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_service v) x)

  and jmespath_of_service (x : service) =
    Smaws_Lib.Jmespath.Object
      [
        ( "serviceArn",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.service_arn );
        ( "clusterArn",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.cluster_arn );
        ( "externalId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.external_id );
        ( "crossAccountRole",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.cross_account_role );
      ]

  and jmespath_of_region_switch_plan_configuration (x : region_switch_plan_configuration) =
    Smaws_Lib.Jmespath.Object
      [
        ("arn", Smaws_Lib.Jmespath.String x.arn);
        ( "externalId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.external_id );
        ( "crossAccountRole",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.cross_account_role );
      ]

  and jmespath_of_parallel_execution_block_configuration
      (x : parallel_execution_block_configuration) =
    Smaws_Lib.Jmespath.Object [ ("steps", jmespath_of_steps x.steps) ]

  and jmespath_of_global_aurora_configuration (x : global_aurora_configuration) =
    Smaws_Lib.Jmespath.Object
      [
        ("databaseClusterArns", jmespath_of_aurora_cluster_arns x.database_cluster_arns);
        ("globalClusterIdentifier", Smaws_Lib.Jmespath.String x.global_cluster_identifier);
        ( "ungraceful",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_global_aurora_ungraceful v)
            x.ungraceful );
        ("behavior", jmespath_of_global_aurora_default_behavior x.behavior);
        ( "externalId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.external_id );
        ( "crossAccountRole",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.cross_account_role );
        ( "timeoutMinutes",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.timeout_minutes );
      ]

  and jmespath_of_aurora_cluster_arns (x : aurora_cluster_arns) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_global_aurora_ungraceful (x : global_aurora_ungraceful) =
    Smaws_Lib.Jmespath.Object
      [
        ( "ungraceful",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_global_aurora_ungraceful_behavior v)
            x.ungraceful );
      ]

  and jmespath_of_global_aurora_ungraceful_behavior (x : global_aurora_ungraceful_behavior) =
    Smaws_Lib.Jmespath.String (match x with FAILOVER -> "failover" | Unknown_value v -> v)

  and jmespath_of_global_aurora_default_behavior (x : global_aurora_default_behavior) =
    Smaws_Lib.Jmespath.String
      (match x with
      | FAILOVER -> "failover"
      | SWITCHOVER_ONLY -> "switchoverOnly"
      | Unknown_value v -> v)

  and jmespath_of_arc_routing_control_configuration (x : arc_routing_control_configuration) =
    Smaws_Lib.Jmespath.Object
      [
        ( "regionAndRoutingControls",
          jmespath_of_region_and_routing_controls x.region_and_routing_controls );
        ( "externalId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.external_id );
        ( "crossAccountRole",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.cross_account_role );
        ( "timeoutMinutes",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.timeout_minutes );
      ]

  and jmespath_of_region_and_routing_controls (x : region_and_routing_controls) =
    Smaws_Lib.Jmespath.Object
      (List.map
         (fun (k, v) ->
           ( Smaws_Lib.Waiter.Convert.key (Smaws_Lib.Jmespath.String k),
             jmespath_of_arc_routing_control_states v ))
         x)

  and jmespath_of_arc_routing_control_states (x : arc_routing_control_states) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_arc_routing_control_state v) x)

  and jmespath_of_arc_routing_control_state (x : arc_routing_control_state) =
    Smaws_Lib.Jmespath.Object
      [
        ("state", jmespath_of_routing_control_state_change x.state);
        ("routingControlArn", Smaws_Lib.Jmespath.String x.routing_control_arn);
      ]

  and jmespath_of_routing_control_state_change (x : routing_control_state_change) =
    Smaws_Lib.Jmespath.String (match x with OFF -> "Off" | ON -> "On" | Unknown_value v -> v)

  and jmespath_of_execution_approval_configuration (x : execution_approval_configuration) =
    Smaws_Lib.Jmespath.Object
      [
        ("approvalRole", Smaws_Lib.Jmespath.String x.approval_role);
        ( "timeoutMinutes",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.timeout_minutes );
      ]

  and jmespath_of_ec2_asg_capacity_increase_configuration
      (x : ec2_asg_capacity_increase_configuration) =
    Smaws_Lib.Jmespath.Object
      [
        ( "capacityMonitoringApproach",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_ec2_asg_capacity_monitoring_approach v)
            x.capacity_monitoring_approach );
        ( "targetPercent",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.target_percent );
        ( "ungraceful",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_ec2_ungraceful v) x.ungraceful );
        ("asgs", jmespath_of_asg_list x.asgs);
        ( "timeoutMinutes",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.timeout_minutes );
      ]

  and jmespath_of_ec2_asg_capacity_monitoring_approach (x : ec2_asg_capacity_monitoring_approach) =
    Smaws_Lib.Jmespath.String
      (match x with
      | AUTOSCALING_MAX_IN_LAST_24_HOURS -> "autoscalingMaxInLast24Hours"
      | SAMPLED_MAX_IN_LAST_24_HOURS -> "sampledMaxInLast24Hours"
      | Unknown_value v -> v)

  and jmespath_of_ec2_ungraceful (x : ec2_ungraceful) =
    Smaws_Lib.Jmespath.Object
      [ ("minimumSuccessPercentage", Smaws_Lib.Waiter.Convert.of_int x.minimum_success_percentage) ]

  and jmespath_of_asg_list (x : asg_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_asg v) x)

  and jmespath_of_asg (x : asg) =
    Smaws_Lib.Jmespath.Object
      [
        ("arn", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.arn);
        ( "externalId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.external_id );
        ( "crossAccountRole",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.cross_account_role );
      ]

  and jmespath_of_custom_action_lambda_configuration (x : custom_action_lambda_configuration) =
    Smaws_Lib.Jmespath.Object
      [
        ( "ungraceful",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_lambda_ungraceful v) x.ungraceful
        );
        ("regionToRun", jmespath_of_region_to_run_in x.region_to_run);
        ("retryIntervalMinutes", Smaws_Lib.Jmespath.Number x.retry_interval_minutes);
        ("lambdas", jmespath_of_lambda_list x.lambdas);
        ( "timeoutMinutes",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.timeout_minutes );
      ]

  and jmespath_of_lambda_ungraceful (x : lambda_ungraceful) =
    Smaws_Lib.Jmespath.Object
      [
        ( "behavior",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_lambda_ungraceful_behavior v)
            x.behavior );
      ]

  and jmespath_of_lambda_ungraceful_behavior (x : lambda_ungraceful_behavior) =
    Smaws_Lib.Jmespath.String (match x with SKIP -> "skip" | Unknown_value v -> v)

  and jmespath_of_region_to_run_in (x : region_to_run_in) =
    Smaws_Lib.Jmespath.String
      (match x with
      | INACTIVE_REGION -> "inactiveRegion"
      | ACTIVE_REGION -> "activeRegion"
      | DEACTIVATING_REGION -> "deactivatingRegion"
      | ACTIVATING_REGION -> "activatingRegion"
      | Unknown_value v -> v)

  and jmespath_of_lambda_list (x : lambda_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_lambdas v) x)

  and jmespath_of_lambdas (x : lambdas) =
    Smaws_Lib.Jmespath.Object
      [
        ("arn", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.arn);
        ( "externalId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.external_id );
        ( "crossAccountRole",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.cross_account_role );
      ]

  and jmespath_of_step_states (x : step_states) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_step_state v) x)

  and jmespath_of_step_state (x : step_state) =
    Smaws_Lib.Jmespath.Object
      [
        ( "stepMode",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_execution_mode v) x.step_mode );
        ( "endTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.end_time );
        ( "startTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.start_time );
        ("status", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_step_status v) x.status);
        ("name", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.name);
      ]

  and jmespath_of_execution_mode (x : execution_mode) =
    Smaws_Lib.Jmespath.String
      (match x with UNGRACEFUL -> "ungraceful" | GRACEFUL -> "graceful" | Unknown_value v -> v)

  and jmespath_of_step_status (x : step_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | PENDING_APPROVAL -> "pendingApproval"
      | SKIPPED -> "skipped"
      | CANCELLED -> "canceled"
      | COMPLETED -> "completed"
      | FAILED -> "failed"
      | RUNNING -> "running"
      | NOT_STARTED -> "notStarted"
      | Unknown_value v -> v)

  and jmespath_of_execution_state (x : execution_state) =
    Smaws_Lib.Jmespath.String
      (match x with
      | COMPLETED_MONITORING_APPLICATION_HEALTH -> "completedMonitoringApplicationHealth"
      | PENDING -> "pending"
      | FAILED -> "failed"
      | PENDING_MANUAL_APPROVAL -> "pendingManualApproval"
      | PLAN_EXECUTION_TIMED_OUT -> "planExecutionTimedOut"
      | CANCELLED -> "canceled"
      | COMPLETED_WITH_EXCEPTIONS -> "completedWithExceptions"
      | COMPLETED -> "completed"
      | PAUSED_BY_OPERATOR -> "pausedByOperator"
      | PAUSED_BY_FAILED_STEP -> "pausedByFailedStep"
      | IN_PROGRESS -> "inProgress"
      | Unknown_value v -> v)

  let plan_evaluation_status_passed =
    {
      Smaws_Lib.Waiter.name = "PlanEvaluationStatusPassed";
      operation = GetPlanEvaluationStatus.operation;
      to_jmespath = jmespath_of_get_plan_evaluation_status_response;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "evaluationState";
                  expected = "passed";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "evaluationState";
                  expected = "actionRequired";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Retry;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "evaluationState";
                  expected = "pendingEvaluation";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
        ];
      min_delay = 30.;
      max_delay = 120.;
    }

  let wait_until_plan_evaluation_status_passed context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait plan_evaluation_status_passed input

  let plan_execution_completed =
    {
      Smaws_Lib.Waiter.name = "PlanExecutionCompleted";
      operation = GetPlanExecution.operation;
      to_jmespath = jmespath_of_get_plan_execution_response;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "executionState";
                  expected = "completed";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "executionState";
                  expected = "completedWithExceptions";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "executionState";
                  expected = "failed";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "executionState";
                  expected = "canceled";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "executionState";
                  expected = "planExecutionTimedOut";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
        ];
      min_delay = 30.;
      max_delay = 120.;
    }

  let wait_until_plan_execution_completed context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait plan_execution_completed input
end
