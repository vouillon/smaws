open Types
open Service_metadata

module Errors = struct
  type t =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `EndpointTemporarilyUnavailableException of endpoint_temporarily_unavailable_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception
    | `ConflictException of conflict_exception
    | `ServiceLimitExceededException of service_limit_exceeded_exception ]

  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.route53recoverycluster#AccessDeniedException"
    | `EndpointTemporarilyUnavailableException _ ->
        "com.amazonaws.route53recoverycluster#EndpointTemporarilyUnavailableException"
    | `InternalServerException _ -> "com.amazonaws.route53recoverycluster#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.route53recoverycluster#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.route53recoverycluster#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.route53recoverycluster#ValidationException"
    | `ConflictException _ -> "com.amazonaws.route53recoverycluster#ConflictException"
    | `ServiceLimitExceededException _ ->
        "com.amazonaws.route53recoverycluster#ServiceLimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "EndpointTemporarilyUnavailableException" ->
          `EndpointTemporarilyUnavailableException
            (Json_deserializers.endpoint_temporarily_unavailable_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ServiceLimitExceededException" ->
          `ServiceLimitExceededException
            (Json_deserializers.service_limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)
end

module GetRoutingControlState = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `EndpointTemporarilyUnavailableException of endpoint_temporarily_unavailable_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_routing_control_state_request) -> [])
      ~input_serializer:(fun (request : get_routing_control_state_request) ->
        Json_serializers.get_routing_control_state_request_to_yojson request)
      ~shape_name:"ToggleCustomerAPI.GetRoutingControlState" ~service
      ~output_deserializer:Json_deserializers.get_routing_control_state_response_of_yojson
      ~error_deserializer

  let request context (request : get_routing_control_state_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_routing_control_state_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListRoutingControls = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `EndpointTemporarilyUnavailableException of endpoint_temporarily_unavailable_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_routing_controls_request) -> [])
      ~input_serializer:(fun (request : list_routing_controls_request) ->
        Json_serializers.list_routing_controls_request_to_yojson request)
      ~shape_name:"ToggleCustomerAPI.ListRoutingControls" ~service
      ~output_deserializer:Json_deserializers.list_routing_controls_response_of_yojson
      ~error_deserializer

  let request context (request : list_routing_controls_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_routing_controls_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_routing_controls_request) (output : list_routing_controls_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_routing_controls_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_routing_controls_response) =
    match Some output.routing_controls with Some items -> items | None -> []
end

module UpdateRoutingControlState = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `EndpointTemporarilyUnavailableException of endpoint_temporarily_unavailable_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_routing_control_state_request) -> [])
      ~input_serializer:(fun (request : update_routing_control_state_request) ->
        Json_serializers.update_routing_control_state_request_to_yojson request)
      ~shape_name:"ToggleCustomerAPI.UpdateRoutingControlState" ~service
      ~output_deserializer:Json_deserializers.update_routing_control_state_response_of_yojson
      ~error_deserializer

  let request context (request : update_routing_control_state_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_routing_control_state_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateRoutingControlStates = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `EndpointTemporarilyUnavailableException of endpoint_temporarily_unavailable_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServiceLimitExceededException of service_limit_exceeded_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)
  let error_deserializer tree path = Errors.error_deserializer tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_routing_control_states_request) -> [])
      ~input_serializer:(fun (request : update_routing_control_states_request) ->
        Json_serializers.update_routing_control_states_request_to_yojson request)
      ~shape_name:"ToggleCustomerAPI.UpdateRoutingControlStates" ~service
      ~output_deserializer:Json_deserializers.update_routing_control_states_response_of_yojson
      ~error_deserializer

  let request context (request : update_routing_control_states_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_routing_control_states_request) =
    Smaws_Lib.Direct.call context operation request
end
