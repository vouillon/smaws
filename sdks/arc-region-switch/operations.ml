open Types
open Service_metadata

module Errors = struct
  type t =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `IllegalArgumentException of illegal_argument_exception
    | `InternalServerException of internal_server_exception
    | `IllegalStateException of illegal_state_exception ]

  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.arcregionswitch#AccessDeniedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.arcregionswitch#ResourceNotFoundException"
    | `IllegalArgumentException _ -> "com.amazonaws.arcregionswitch#IllegalArgumentException"
    | `InternalServerException _ -> "com.amazonaws.arcregionswitch#InternalServerException"
    | `IllegalStateException _ -> "com.amazonaws.arcregionswitch#IllegalStateException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "IllegalArgumentException" ->
          `IllegalArgumentException
            (Json_deserializers.illegal_argument_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "IllegalStateException" ->
          `IllegalStateException (Json_deserializers.illegal_state_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)
end

module ApprovePlanExecutionStep = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ResourceNotFoundException of resource_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ResourceNotFoundException of resource_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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

module GetPlanEvaluationStatus = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ResourceNotFoundException of resource_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ResourceNotFoundException of resource_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ResourceNotFoundException of resource_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ResourceNotFoundException of resource_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ResourceNotFoundException of resource_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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

module ListPlansInRegion = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error | `AccessDeniedException of access_denied_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `IllegalArgumentException of illegal_argument_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `IllegalArgumentException of illegal_argument_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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

module CreatePlan = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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

module GetPlan = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceNotFoundException of resource_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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

module DeletePlan = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `IllegalStateException of illegal_state_exception
    | `ResourceNotFoundException of resource_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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

module ListPlans = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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

module ListTagsForResource = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `IllegalArgumentException of illegal_argument_exception
    | `IllegalStateException of illegal_state_exception
    | `ResourceNotFoundException of resource_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceNotFoundException of resource_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `IllegalStateException of illegal_state_exception
    | `ResourceNotFoundException of resource_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ResourceNotFoundException of resource_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "nextToken"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.next_token;
        Smaws_Lib.Waiter.Convert.optional "warnings"
          (fun v -> jmespath_of_plan_warnings v)
          x.warnings;
        Smaws_Lib.Waiter.Convert.optional "evaluationState"
          (fun v -> jmespath_of_evaluation_status v)
          x.evaluation_state;
        Smaws_Lib.Waiter.Convert.optional "region" (fun v -> Smaws_Lib.Jmespath.String v) x.region;
        Smaws_Lib.Waiter.Convert.optional "lastEvaluatedVersion"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.last_evaluated_version;
        Smaws_Lib.Waiter.Convert.optional "lastEvaluationTime"
          (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
          x.last_evaluation_time;
        Smaws_Lib.Waiter.Convert.required "planArn" (Smaws_Lib.Jmespath.String x.plan_arn);
      ]

  and jmespath_of_plan_warnings (x : plan_warnings) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_resource_warning v) x)

  and jmespath_of_resource_warning (x : resource_warning) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.required "warningMessage"
          (Smaws_Lib.Jmespath.String x.warning_message);
        Smaws_Lib.Waiter.Convert.required "warningUpdatedTime"
          (Smaws_Lib.Waiter.Convert.of_timestamp x.warning_updated_time);
        Smaws_Lib.Waiter.Convert.required "warningStatus"
          (jmespath_of_resource_warning_status x.warning_status);
        Smaws_Lib.Waiter.Convert.optional "resourceArn"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.resource_arn;
        Smaws_Lib.Waiter.Convert.optional "stepName"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.step_name;
        Smaws_Lib.Waiter.Convert.required "version" (Smaws_Lib.Jmespath.String x.version);
        Smaws_Lib.Waiter.Convert.optional "workflow"
          (fun v -> jmespath_of_minimal_workflow v)
          x.workflow;
      ]

  and jmespath_of_resource_warning_status (x : resource_warning_status) =
    Smaws_Lib.Jmespath.String
      (match x with RESOLVED -> "resolved" | ACTIVE -> "active" | Unknown_value v -> v)

  and jmespath_of_minimal_workflow (x : minimal_workflow) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "name" (fun v -> Smaws_Lib.Jmespath.String v) x.name;
        Smaws_Lib.Waiter.Convert.optional "action"
          (fun v -> jmespath_of_execution_action v)
          x.action;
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
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "nextToken"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.next_token;
        Smaws_Lib.Waiter.Convert.optional "generatedReportDetails"
          (fun v -> jmespath_of_generated_report_details v)
          x.generated_report_details;
        Smaws_Lib.Waiter.Convert.optional "actualRecoveryTime"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.actual_recovery_time;
        Smaws_Lib.Waiter.Convert.optional "plan" (fun v -> jmespath_of_plan v) x.plan;
        Smaws_Lib.Waiter.Convert.optional "stepStates"
          (fun v -> jmespath_of_step_states v)
          x.step_states;
        Smaws_Lib.Waiter.Convert.optional "recoveryExecutionId"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.recovery_execution_id;
        Smaws_Lib.Waiter.Convert.required "executionRegion"
          (Smaws_Lib.Jmespath.String x.execution_region);
        Smaws_Lib.Waiter.Convert.required "executionAction"
          (jmespath_of_execution_action x.execution_action);
        Smaws_Lib.Waiter.Convert.required "executionState"
          (jmespath_of_execution_state x.execution_state);
        Smaws_Lib.Waiter.Convert.required "mode" (jmespath_of_execution_mode x.mode);
        Smaws_Lib.Waiter.Convert.optional "endTime"
          (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
          x.end_time;
        Smaws_Lib.Waiter.Convert.required "startTime"
          (Smaws_Lib.Waiter.Convert.of_timestamp x.start_time);
        Smaws_Lib.Waiter.Convert.optional "comment" (fun v -> Smaws_Lib.Jmespath.String v) x.comment;
        Smaws_Lib.Waiter.Convert.optional "updatedAt"
          (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
          x.updated_at;
        Smaws_Lib.Waiter.Convert.optional "version" (fun v -> Smaws_Lib.Jmespath.String v) x.version;
        Smaws_Lib.Waiter.Convert.required "executionId" (Smaws_Lib.Jmespath.String x.execution_id);
        Smaws_Lib.Waiter.Convert.required "planArn" (Smaws_Lib.Jmespath.String x.plan_arn);
      ]

  and jmespath_of_generated_report_details (x : generated_report_details) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_generated_report v) x)

  and jmespath_of_generated_report (x : generated_report) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "reportOutput"
          (fun v -> jmespath_of_report_output v)
          x.report_output;
        Smaws_Lib.Waiter.Convert.optional "reportGenerationTime"
          (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
          x.report_generation_time;
      ]

  and jmespath_of_report_output (x : report_output) =
    match x with
    | FailedReportOutput v ->
        Smaws_Lib.Jmespath.Object [ ("failedReportOutput", jmespath_of_failed_report_output v) ]
    | S3ReportOutput v ->
        Smaws_Lib.Jmespath.Object [ ("s3ReportOutput", jmespath_of_s3_report_output v) ]
    | Unknown_value _ -> Smaws_Lib.Jmespath.Object []

  and jmespath_of_failed_report_output (x : failed_report_output) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "errorMessage"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.error_message;
        Smaws_Lib.Waiter.Convert.optional "errorCode"
          (fun v -> jmespath_of_failed_report_error_code v)
          x.error_code;
      ]

  and jmespath_of_failed_report_error_code (x : failed_report_error_code) =
    Smaws_Lib.Jmespath.String
      (match x with
      | CONFIGURATION_ERROR -> "configurationError"
      | INVALID_RESOURCE -> "invalidResource"
      | INSUFFICIENT_PERMISSIONS -> "insufficientPermissions"
      | Unknown_value v -> v)

  and jmespath_of_s3_report_output (x : s3_report_output) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "s3ObjectKey"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.s3_object_key;
      ]

  and jmespath_of_plan (x : plan) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "updatedAt"
          (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
          x.updated_at;
        Smaws_Lib.Waiter.Convert.optional "version" (fun v -> Smaws_Lib.Jmespath.String v) x.version;
        Smaws_Lib.Waiter.Convert.required "owner" (Smaws_Lib.Jmespath.String x.owner);
        Smaws_Lib.Waiter.Convert.optional "primaryRegion"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.primary_region;
        Smaws_Lib.Waiter.Convert.required "recoveryApproach"
          (jmespath_of_recovery_approach x.recovery_approach);
        Smaws_Lib.Waiter.Convert.required "regions" (jmespath_of_region_list x.regions);
        Smaws_Lib.Waiter.Convert.required "name" (Smaws_Lib.Jmespath.String x.name);
        Smaws_Lib.Waiter.Convert.optional "reportConfiguration"
          (fun v -> jmespath_of_report_configuration v)
          x.report_configuration;
        Smaws_Lib.Waiter.Convert.optional "triggers"
          (fun v -> jmespath_of_trigger_list v)
          x.triggers;
        Smaws_Lib.Waiter.Convert.optional "associatedAlarms"
          (fun v -> jmespath_of_associated_alarm_map v)
          x.associated_alarms;
        Smaws_Lib.Waiter.Convert.optional "recoveryTimeObjectiveMinutes"
          (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
          x.recovery_time_objective_minutes;
        Smaws_Lib.Waiter.Convert.required "executionRole"
          (Smaws_Lib.Jmespath.String x.execution_role);
        Smaws_Lib.Waiter.Convert.required "workflows" (jmespath_of_workflow_list x.workflows);
        Smaws_Lib.Waiter.Convert.optional "description"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.description;
        Smaws_Lib.Waiter.Convert.required "arn" (Smaws_Lib.Jmespath.String x.arn);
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
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "reportOutput"
          (fun v -> jmespath_of_report_output_list v)
          x.report_output;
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
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "bucketOwner"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.bucket_owner;
        Smaws_Lib.Waiter.Convert.optional "bucketPath"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.bucket_path;
      ]

  and jmespath_of_trigger_list (x : trigger_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_trigger v) x)

  and jmespath_of_trigger (x : trigger) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.required "minDelayMinutesBetweenExecutions"
          (Smaws_Lib.Waiter.Convert.of_int x.min_delay_minutes_between_executions);
        Smaws_Lib.Waiter.Convert.required "conditions"
          (jmespath_of_trigger_condition_list x.conditions);
        Smaws_Lib.Waiter.Convert.required "action" (jmespath_of_workflow_target_action x.action);
        Smaws_Lib.Waiter.Convert.required "targetRegion" (Smaws_Lib.Jmespath.String x.target_region);
        Smaws_Lib.Waiter.Convert.optional "description"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.description;
      ]

  and jmespath_of_trigger_condition_list (x : trigger_condition_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_trigger_condition v) x)

  and jmespath_of_trigger_condition (x : trigger_condition) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.required "condition" (jmespath_of_alarm_condition x.condition);
        Smaws_Lib.Waiter.Convert.required "associatedAlarmName"
          (Smaws_Lib.Jmespath.String x.associated_alarm_name);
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
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.required "alarmType" (jmespath_of_alarm_type x.alarm_type);
        Smaws_Lib.Waiter.Convert.required "resourceIdentifier"
          (Smaws_Lib.Jmespath.String x.resource_identifier);
        Smaws_Lib.Waiter.Convert.optional "externalId"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.external_id;
        Smaws_Lib.Waiter.Convert.optional "crossAccountRole"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.cross_account_role;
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
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "workflowDescription"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.workflow_description;
        Smaws_Lib.Waiter.Convert.optional "workflowTargetRegion"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.workflow_target_region;
        Smaws_Lib.Waiter.Convert.required "workflowTargetAction"
          (jmespath_of_workflow_target_action x.workflow_target_action);
        Smaws_Lib.Waiter.Convert.optional "steps" (fun v -> jmespath_of_steps v) x.steps;
      ]

  and jmespath_of_steps (x : steps) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_step v) x)

  and jmespath_of_step (x : step) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.required "executionBlockType"
          (jmespath_of_execution_block_type x.execution_block_type);
        Smaws_Lib.Waiter.Convert.required "executionBlockConfiguration"
          (jmespath_of_execution_block_configuration x.execution_block_configuration);
        Smaws_Lib.Waiter.Convert.optional "description"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.description;
        Smaws_Lib.Waiter.Convert.required "name" (Smaws_Lib.Jmespath.String x.name);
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
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.required "regionDatabaseClusterArns"
          (jmespath_of_region_neptune_cluster_arn_map x.region_database_cluster_arns);
        Smaws_Lib.Waiter.Convert.required "globalClusterIdentifier"
          (Smaws_Lib.Jmespath.String x.global_cluster_identifier);
        Smaws_Lib.Waiter.Convert.optional "ungraceful"
          (fun v -> jmespath_of_neptune_ungraceful v)
          x.ungraceful;
        Smaws_Lib.Waiter.Convert.required "behavior"
          (jmespath_of_neptune_default_behavior x.behavior);
        Smaws_Lib.Waiter.Convert.optional "externalId"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.external_id;
        Smaws_Lib.Waiter.Convert.optional "crossAccountRole"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.cross_account_role;
        Smaws_Lib.Waiter.Convert.optional "timeoutMinutes"
          (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
          x.timeout_minutes;
      ]

  and jmespath_of_region_neptune_cluster_arn_map (x : region_neptune_cluster_arn_map) =
    Smaws_Lib.Jmespath.Object
      (List.map
         (fun (k, v) ->
           (Smaws_Lib.Waiter.Convert.key (Smaws_Lib.Jmespath.String k), Smaws_Lib.Jmespath.String v))
         x)

  and jmespath_of_neptune_ungraceful (x : neptune_ungraceful) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "ungraceful"
          (fun v -> jmespath_of_neptune_ungraceful_behavior v)
          x.ungraceful;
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
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.required "instanceArns"
          (jmespath_of_region_aurora_instance_arn_map x.instance_arns);
        Smaws_Lib.Waiter.Convert.required "regionDatabaseClusterArns"
          (jmespath_of_region_aurora_cluster_map x.region_database_cluster_arns);
        Smaws_Lib.Waiter.Convert.required "globalClusterIdentifier"
          (Smaws_Lib.Jmespath.String x.global_cluster_identifier);
        Smaws_Lib.Waiter.Convert.optional "externalId"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.external_id;
        Smaws_Lib.Waiter.Convert.optional "crossAccountRole"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.cross_account_role;
        Smaws_Lib.Waiter.Convert.optional "timeoutMinutes"
          (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
          x.timeout_minutes;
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
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "targetPercent"
          (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
          x.target_percent;
        Smaws_Lib.Waiter.Convert.required "regionDatabaseClusterArns"
          (jmespath_of_region_aurora_cluster_map x.region_database_cluster_arns);
        Smaws_Lib.Waiter.Convert.required "globalClusterIdentifier"
          (Smaws_Lib.Jmespath.String x.global_cluster_identifier);
        Smaws_Lib.Waiter.Convert.optional "externalId"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.external_id;
        Smaws_Lib.Waiter.Convert.optional "crossAccountRole"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.cross_account_role;
        Smaws_Lib.Waiter.Convert.optional "timeoutMinutes"
          (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
          x.timeout_minutes;
      ]

  and jmespath_of_lambda_event_source_mapping_configuration
      (x : lambda_event_source_mapping_configuration) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "ungraceful"
          (fun v -> jmespath_of_lambda_event_source_mapping_ungraceful v)
          x.ungraceful;
        Smaws_Lib.Waiter.Convert.required "regionEventSourceMappings"
          (jmespath_of_region_event_source_mapping_map x.region_event_source_mappings);
        Smaws_Lib.Waiter.Convert.required "action"
          (jmespath_of_event_source_mapping_action x.action);
        Smaws_Lib.Waiter.Convert.optional "timeoutMinutes"
          (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
          x.timeout_minutes;
      ]

  and jmespath_of_lambda_event_source_mapping_ungraceful
      (x : lambda_event_source_mapping_ungraceful) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "behavior"
          (fun v -> jmespath_of_lambda_event_source_mapping_ungraceful_behavior v)
          x.behavior;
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
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.required "arn" (Smaws_Lib.Jmespath.String x.arn);
        Smaws_Lib.Waiter.Convert.optional "externalId"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.external_id;
        Smaws_Lib.Waiter.Convert.optional "crossAccountRole"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.cross_account_role;
      ]

  and jmespath_of_event_source_mapping_action (x : event_source_mapping_action) =
    Smaws_Lib.Jmespath.String
      (match x with DISABLE -> "disable" | ENABLE -> "enable" | Unknown_value v -> v)

  and jmespath_of_rds_create_cross_region_replica_configuration
      (x : rds_create_cross_region_replica_configuration) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.required "dbInstanceArnMap"
          (jmespath_of_rds_db_instance_arn_map x.db_instance_arn_map);
        Smaws_Lib.Waiter.Convert.optional "externalId"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.external_id;
        Smaws_Lib.Waiter.Convert.optional "crossAccountRole"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.cross_account_role;
        Smaws_Lib.Waiter.Convert.optional "timeoutMinutes"
          (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
          x.timeout_minutes;
      ]

  and jmespath_of_rds_db_instance_arn_map (x : rds_db_instance_arn_map) =
    Smaws_Lib.Jmespath.Object
      (List.map
         (fun (k, v) ->
           (Smaws_Lib.Waiter.Convert.key (Smaws_Lib.Jmespath.String k), Smaws_Lib.Jmespath.String v))
         x)

  and jmespath_of_rds_promote_read_replica_configuration
      (x : rds_promote_read_replica_configuration) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.required "dbInstanceArnMap"
          (jmespath_of_rds_db_instance_arn_map x.db_instance_arn_map);
        Smaws_Lib.Waiter.Convert.optional "externalId"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.external_id;
        Smaws_Lib.Waiter.Convert.optional "crossAccountRole"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.cross_account_role;
        Smaws_Lib.Waiter.Convert.optional "timeoutMinutes"
          (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
          x.timeout_minutes;
      ]

  and jmespath_of_document_db_configuration (x : document_db_configuration) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.required "databaseClusterArns"
          (jmespath_of_document_db_cluster_arns x.database_cluster_arns);
        Smaws_Lib.Waiter.Convert.required "globalClusterIdentifier"
          (Smaws_Lib.Jmespath.String x.global_cluster_identifier);
        Smaws_Lib.Waiter.Convert.optional "ungraceful"
          (fun v -> jmespath_of_document_db_ungraceful v)
          x.ungraceful;
        Smaws_Lib.Waiter.Convert.required "behavior"
          (jmespath_of_document_db_default_behavior x.behavior);
        Smaws_Lib.Waiter.Convert.optional "externalId"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.external_id;
        Smaws_Lib.Waiter.Convert.optional "crossAccountRole"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.cross_account_role;
        Smaws_Lib.Waiter.Convert.optional "timeoutMinutes"
          (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
          x.timeout_minutes;
      ]

  and jmespath_of_document_db_cluster_arns (x : document_db_cluster_arns) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_document_db_ungraceful (x : document_db_ungraceful) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "ungraceful"
          (fun v -> jmespath_of_document_db_ungraceful_behavior v)
          x.ungraceful;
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
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "recordSets"
          (fun v -> jmespath_of_route53_resource_record_set_list v)
          x.record_sets;
        Smaws_Lib.Waiter.Convert.required "recordName" (Smaws_Lib.Jmespath.String x.record_name);
        Smaws_Lib.Waiter.Convert.required "hostedZoneId"
          (Smaws_Lib.Jmespath.String x.hosted_zone_id);
        Smaws_Lib.Waiter.Convert.optional "externalId"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.external_id;
        Smaws_Lib.Waiter.Convert.optional "crossAccountRole"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.cross_account_role;
        Smaws_Lib.Waiter.Convert.optional "timeoutMinutes"
          (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
          x.timeout_minutes;
      ]

  and jmespath_of_route53_resource_record_set_list (x : route53_resource_record_set_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_route53_resource_record_set v) x)

  and jmespath_of_route53_resource_record_set (x : route53_resource_record_set) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "region" (fun v -> Smaws_Lib.Jmespath.String v) x.region;
        Smaws_Lib.Waiter.Convert.optional "recordSetIdentifier"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.record_set_identifier;
      ]

  and jmespath_of_eks_resource_scaling_configuration (x : eks_resource_scaling_configuration) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "capacityMonitoringApproach"
          (fun v -> jmespath_of_eks_capacity_monitoring_approach v)
          x.capacity_monitoring_approach;
        Smaws_Lib.Waiter.Convert.optional "targetPercent"
          (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
          x.target_percent;
        Smaws_Lib.Waiter.Convert.optional "ungraceful"
          (fun v -> jmespath_of_eks_resource_scaling_ungraceful v)
          x.ungraceful;
        Smaws_Lib.Waiter.Convert.optional "eksClusters"
          (fun v -> jmespath_of_eks_clusters v)
          x.eks_clusters;
        Smaws_Lib.Waiter.Convert.optional "scalingResources"
          (fun v -> jmespath_of_kubernetes_scaling_apps v)
          x.scaling_resources;
        Smaws_Lib.Waiter.Convert.required "kubernetesResourceType"
          (jmespath_of_kubernetes_resource_type x.kubernetes_resource_type);
        Smaws_Lib.Waiter.Convert.optional "timeoutMinutes"
          (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
          x.timeout_minutes;
      ]

  and jmespath_of_eks_capacity_monitoring_approach (x : eks_capacity_monitoring_approach) =
    Smaws_Lib.Jmespath.String
      (match x with
      | SAMPLED_MAX_IN_LAST_24_HOURS -> "sampledMaxInLast24Hours"
      | Unknown_value v -> v)

  and jmespath_of_eks_resource_scaling_ungraceful (x : eks_resource_scaling_ungraceful) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.required "minimumSuccessPercentage"
          (Smaws_Lib.Waiter.Convert.of_int x.minimum_success_percentage);
      ]

  and jmespath_of_eks_clusters (x : eks_clusters) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_eks_cluster v) x)

  and jmespath_of_eks_cluster (x : eks_cluster) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.required "clusterArn" (Smaws_Lib.Jmespath.String x.cluster_arn);
        Smaws_Lib.Waiter.Convert.optional "externalId"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.external_id;
        Smaws_Lib.Waiter.Convert.optional "crossAccountRole"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.cross_account_role;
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
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "hpaName"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.hpa_name;
        Smaws_Lib.Waiter.Convert.required "name" (Smaws_Lib.Jmespath.String x.name);
        Smaws_Lib.Waiter.Convert.required "namespace" (Smaws_Lib.Jmespath.String x.namespace);
      ]

  and jmespath_of_kubernetes_resource_type (x : kubernetes_resource_type) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.required "kind" (Smaws_Lib.Jmespath.String x.kind);
        Smaws_Lib.Waiter.Convert.required "apiVersion" (Smaws_Lib.Jmespath.String x.api_version);
      ]

  and jmespath_of_ecs_capacity_increase_configuration (x : ecs_capacity_increase_configuration) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "capacityMonitoringApproach"
          (fun v -> jmespath_of_ecs_capacity_monitoring_approach v)
          x.capacity_monitoring_approach;
        Smaws_Lib.Waiter.Convert.optional "targetPercent"
          (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
          x.target_percent;
        Smaws_Lib.Waiter.Convert.optional "ungraceful"
          (fun v -> jmespath_of_ecs_ungraceful v)
          x.ungraceful;
        Smaws_Lib.Waiter.Convert.required "services" (jmespath_of_service_list x.services);
        Smaws_Lib.Waiter.Convert.optional "timeoutMinutes"
          (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
          x.timeout_minutes;
      ]

  and jmespath_of_ecs_capacity_monitoring_approach (x : ecs_capacity_monitoring_approach) =
    Smaws_Lib.Jmespath.String
      (match x with
      | CONTAINER_INSIGHTS_MAX_IN_LAST_24_HOURS -> "containerInsightsMaxInLast24Hours"
      | SAMPLED_MAX_IN_LAST_24_HOURS -> "sampledMaxInLast24Hours"
      | Unknown_value v -> v)

  and jmespath_of_ecs_ungraceful (x : ecs_ungraceful) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.required "minimumSuccessPercentage"
          (Smaws_Lib.Waiter.Convert.of_int x.minimum_success_percentage);
      ]

  and jmespath_of_service_list (x : service_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_service v) x)

  and jmespath_of_service (x : service) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "serviceArn"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.service_arn;
        Smaws_Lib.Waiter.Convert.optional "clusterArn"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.cluster_arn;
        Smaws_Lib.Waiter.Convert.optional "externalId"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.external_id;
        Smaws_Lib.Waiter.Convert.optional "crossAccountRole"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.cross_account_role;
      ]

  and jmespath_of_region_switch_plan_configuration (x : region_switch_plan_configuration) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.required "arn" (Smaws_Lib.Jmespath.String x.arn);
        Smaws_Lib.Waiter.Convert.optional "externalId"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.external_id;
        Smaws_Lib.Waiter.Convert.optional "crossAccountRole"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.cross_account_role;
      ]

  and jmespath_of_parallel_execution_block_configuration
      (x : parallel_execution_block_configuration) =
    Smaws_Lib.Waiter.Convert.object_
      [ Smaws_Lib.Waiter.Convert.required "steps" (jmespath_of_steps x.steps) ]

  and jmespath_of_global_aurora_configuration (x : global_aurora_configuration) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.required "databaseClusterArns"
          (jmespath_of_aurora_cluster_arns x.database_cluster_arns);
        Smaws_Lib.Waiter.Convert.required "globalClusterIdentifier"
          (Smaws_Lib.Jmespath.String x.global_cluster_identifier);
        Smaws_Lib.Waiter.Convert.optional "ungraceful"
          (fun v -> jmespath_of_global_aurora_ungraceful v)
          x.ungraceful;
        Smaws_Lib.Waiter.Convert.required "behavior"
          (jmespath_of_global_aurora_default_behavior x.behavior);
        Smaws_Lib.Waiter.Convert.optional "externalId"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.external_id;
        Smaws_Lib.Waiter.Convert.optional "crossAccountRole"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.cross_account_role;
        Smaws_Lib.Waiter.Convert.optional "timeoutMinutes"
          (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
          x.timeout_minutes;
      ]

  and jmespath_of_aurora_cluster_arns (x : aurora_cluster_arns) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_global_aurora_ungraceful (x : global_aurora_ungraceful) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "ungraceful"
          (fun v -> jmespath_of_global_aurora_ungraceful_behavior v)
          x.ungraceful;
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
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.required "regionAndRoutingControls"
          (jmespath_of_region_and_routing_controls x.region_and_routing_controls);
        Smaws_Lib.Waiter.Convert.optional "externalId"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.external_id;
        Smaws_Lib.Waiter.Convert.optional "crossAccountRole"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.cross_account_role;
        Smaws_Lib.Waiter.Convert.optional "timeoutMinutes"
          (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
          x.timeout_minutes;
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
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.required "state" (jmespath_of_routing_control_state_change x.state);
        Smaws_Lib.Waiter.Convert.required "routingControlArn"
          (Smaws_Lib.Jmespath.String x.routing_control_arn);
      ]

  and jmespath_of_routing_control_state_change (x : routing_control_state_change) =
    Smaws_Lib.Jmespath.String (match x with OFF -> "Off" | ON -> "On" | Unknown_value v -> v)

  and jmespath_of_execution_approval_configuration (x : execution_approval_configuration) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.required "approvalRole" (Smaws_Lib.Jmespath.String x.approval_role);
        Smaws_Lib.Waiter.Convert.optional "timeoutMinutes"
          (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
          x.timeout_minutes;
      ]

  and jmespath_of_ec2_asg_capacity_increase_configuration
      (x : ec2_asg_capacity_increase_configuration) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "capacityMonitoringApproach"
          (fun v -> jmespath_of_ec2_asg_capacity_monitoring_approach v)
          x.capacity_monitoring_approach;
        Smaws_Lib.Waiter.Convert.optional "targetPercent"
          (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
          x.target_percent;
        Smaws_Lib.Waiter.Convert.optional "ungraceful"
          (fun v -> jmespath_of_ec2_ungraceful v)
          x.ungraceful;
        Smaws_Lib.Waiter.Convert.required "asgs" (jmespath_of_asg_list x.asgs);
        Smaws_Lib.Waiter.Convert.optional "timeoutMinutes"
          (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
          x.timeout_minutes;
      ]

  and jmespath_of_ec2_asg_capacity_monitoring_approach (x : ec2_asg_capacity_monitoring_approach) =
    Smaws_Lib.Jmespath.String
      (match x with
      | AUTOSCALING_MAX_IN_LAST_24_HOURS -> "autoscalingMaxInLast24Hours"
      | SAMPLED_MAX_IN_LAST_24_HOURS -> "sampledMaxInLast24Hours"
      | Unknown_value v -> v)

  and jmespath_of_ec2_ungraceful (x : ec2_ungraceful) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.required "minimumSuccessPercentage"
          (Smaws_Lib.Waiter.Convert.of_int x.minimum_success_percentage);
      ]

  and jmespath_of_asg_list (x : asg_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_asg v) x)

  and jmespath_of_asg (x : asg) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "arn" (fun v -> Smaws_Lib.Jmespath.String v) x.arn;
        Smaws_Lib.Waiter.Convert.optional "externalId"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.external_id;
        Smaws_Lib.Waiter.Convert.optional "crossAccountRole"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.cross_account_role;
      ]

  and jmespath_of_custom_action_lambda_configuration (x : custom_action_lambda_configuration) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "ungraceful"
          (fun v -> jmespath_of_lambda_ungraceful v)
          x.ungraceful;
        Smaws_Lib.Waiter.Convert.required "regionToRun"
          (jmespath_of_region_to_run_in x.region_to_run);
        Smaws_Lib.Waiter.Convert.required "retryIntervalMinutes"
          (Smaws_Lib.Jmespath.Number x.retry_interval_minutes);
        Smaws_Lib.Waiter.Convert.required "lambdas" (jmespath_of_lambda_list x.lambdas);
        Smaws_Lib.Waiter.Convert.optional "timeoutMinutes"
          (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
          x.timeout_minutes;
      ]

  and jmespath_of_lambda_ungraceful (x : lambda_ungraceful) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "behavior"
          (fun v -> jmespath_of_lambda_ungraceful_behavior v)
          x.behavior;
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
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "arn" (fun v -> Smaws_Lib.Jmespath.String v) x.arn;
        Smaws_Lib.Waiter.Convert.optional "externalId"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.external_id;
        Smaws_Lib.Waiter.Convert.optional "crossAccountRole"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.cross_account_role;
      ]

  and jmespath_of_step_states (x : step_states) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_step_state v) x)

  and jmespath_of_step_state (x : step_state) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "stepMode"
          (fun v -> jmespath_of_execution_mode v)
          x.step_mode;
        Smaws_Lib.Waiter.Convert.optional "endTime"
          (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
          x.end_time;
        Smaws_Lib.Waiter.Convert.optional "startTime"
          (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
          x.start_time;
        Smaws_Lib.Waiter.Convert.optional "status" (fun v -> jmespath_of_step_status v) x.status;
        Smaws_Lib.Waiter.Convert.optional "name" (fun v -> Smaws_Lib.Jmespath.String v) x.name;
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
