open Types
open Service_metadata

module Errors = struct
  type t =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `UnsupportedRegionException of unsupported_region_exception
    | `ConflictException of conflict_exception
    | `OutOfCapacityException of out_of_capacity_exception
    | `UnauthorizedException of unauthorized_exception
    | `LimitExceededException of limit_exceeded_exception
    | `TaggingFailedException of tagging_failed_exception
    | `NotReadyException of not_ready_exception
    | `InvalidFleetStatusException of invalid_fleet_status_exception
    | `FleetCapacityExceededException of fleet_capacity_exceeded_exception
    | `IdempotentParameterMismatchException of idempotent_parameter_mismatch_exception
    | `TerminalRoutingStrategyException of terminal_routing_strategy_exception
    | `GameSessionFullException of game_session_full_exception
    | `InvalidGameSessionStatusException of invalid_game_session_status_exception ]

  let error_to_string = function
    | `InternalServiceException _ -> "com.amazonaws.gamelift#InternalServiceException"
    | `InvalidRequestException _ -> "com.amazonaws.gamelift#InvalidRequestException"
    | `NotFoundException _ -> "com.amazonaws.gamelift#NotFoundException"
    | `UnsupportedRegionException _ -> "com.amazonaws.gamelift#UnsupportedRegionException"
    | `ConflictException _ -> "com.amazonaws.gamelift#ConflictException"
    | `OutOfCapacityException _ -> "com.amazonaws.gamelift#OutOfCapacityException"
    | `UnauthorizedException _ -> "com.amazonaws.gamelift#UnauthorizedException"
    | `LimitExceededException _ -> "com.amazonaws.gamelift#LimitExceededException"
    | `TaggingFailedException _ -> "com.amazonaws.gamelift#TaggingFailedException"
    | `NotReadyException _ -> "com.amazonaws.gamelift#NotReadyException"
    | `InvalidFleetStatusException _ -> "com.amazonaws.gamelift#InvalidFleetStatusException"
    | `FleetCapacityExceededException _ -> "com.amazonaws.gamelift#FleetCapacityExceededException"
    | `IdempotentParameterMismatchException _ ->
        "com.amazonaws.gamelift#IdempotentParameterMismatchException"
    | `TerminalRoutingStrategyException _ ->
        "com.amazonaws.gamelift#TerminalRoutingStrategyException"
    | `GameSessionFullException _ -> "com.amazonaws.gamelift#GameSessionFullException"
    | `InvalidGameSessionStatusException _ ->
        "com.amazonaws.gamelift#InvalidGameSessionStatusException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "UnsupportedRegionException" ->
          `UnsupportedRegionException
            (Json_deserializers.unsupported_region_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "OutOfCapacityException" ->
          `OutOfCapacityException (Json_deserializers.out_of_capacity_exception_of_yojson tree path)
      | _, "UnauthorizedException" ->
          `UnauthorizedException (Json_deserializers.unauthorized_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "TaggingFailedException" ->
          `TaggingFailedException (Json_deserializers.tagging_failed_exception_of_yojson tree path)
      | _, "NotReadyException" ->
          `NotReadyException (Json_deserializers.not_ready_exception_of_yojson tree path)
      | _, "InvalidFleetStatusException" ->
          `InvalidFleetStatusException
            (Json_deserializers.invalid_fleet_status_exception_of_yojson tree path)
      | _, "FleetCapacityExceededException" ->
          `FleetCapacityExceededException
            (Json_deserializers.fleet_capacity_exceeded_exception_of_yojson tree path)
      | _, "IdempotentParameterMismatchException" ->
          `IdempotentParameterMismatchException
            (Json_deserializers.idempotent_parameter_mismatch_exception_of_yojson tree path)
      | _, "TerminalRoutingStrategyException" ->
          `TerminalRoutingStrategyException
            (Json_deserializers.terminal_routing_strategy_exception_of_yojson tree path)
      | _, "GameSessionFullException" ->
          `GameSessionFullException
            (Json_deserializers.game_session_full_exception_of_yojson tree path)
      | _, "InvalidGameSessionStatusException" ->
          `InvalidGameSessionStatusException
            (Json_deserializers.invalid_game_session_status_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)
end

module AcceptMatch = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `UnsupportedRegionException of unsupported_region_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : accept_match_input) -> [])
      ~input_serializer:(fun (request : accept_match_input) ->
        Json_serializers.accept_match_input_to_yojson request)
      ~shape_name:"GameLift.AcceptMatch" ~service
      ~output_deserializer:Json_deserializers.accept_match_output_of_yojson ~error_deserializer

  let request context (request : accept_match_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : accept_match_input) =
    Smaws_Lib.Direct.call context operation request
end

module ClaimGameServer = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `OutOfCapacityException of out_of_capacity_exception
    | `UnauthorizedException of unauthorized_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : claim_game_server_input) -> [])
      ~input_serializer:(fun (request : claim_game_server_input) ->
        Json_serializers.claim_game_server_input_to_yojson request)
      ~shape_name:"GameLift.ClaimGameServer" ~service
      ~output_deserializer:Json_deserializers.claim_game_server_output_of_yojson ~error_deserializer

  let request context (request : claim_game_server_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : claim_game_server_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateAlias = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `LimitExceededException of limit_exceeded_exception
    | `TaggingFailedException of tagging_failed_exception
    | `UnauthorizedException of unauthorized_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_alias_input) -> [])
      ~input_serializer:(fun (request : create_alias_input) ->
        Json_serializers.create_alias_input_to_yojson request)
      ~shape_name:"GameLift.CreateAlias" ~service
      ~output_deserializer:Json_deserializers.create_alias_output_of_yojson ~error_deserializer

  let request context (request : create_alias_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_alias_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateBuild = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `TaggingFailedException of tagging_failed_exception
    | `UnauthorizedException of unauthorized_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_build_input) -> [])
      ~input_serializer:(fun (request : create_build_input) ->
        Json_serializers.create_build_input_to_yojson request)
      ~shape_name:"GameLift.CreateBuild" ~service
      ~output_deserializer:Json_deserializers.create_build_output_of_yojson ~error_deserializer

  let request context (request : create_build_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_build_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateContainerFleet = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `LimitExceededException of limit_exceeded_exception
    | `TaggingFailedException of tagging_failed_exception
    | `UnauthorizedException of unauthorized_exception
    | `UnsupportedRegionException of unsupported_region_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_container_fleet_input) -> [])
      ~input_serializer:(fun (request : create_container_fleet_input) ->
        Json_serializers.create_container_fleet_input_to_yojson request)
      ~shape_name:"GameLift.CreateContainerFleet" ~service
      ~output_deserializer:Json_deserializers.create_container_fleet_output_of_yojson
      ~error_deserializer

  let request context (request : create_container_fleet_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_container_fleet_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateContainerGroupDefinition = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `LimitExceededException of limit_exceeded_exception
    | `TaggingFailedException of tagging_failed_exception
    | `UnauthorizedException of unauthorized_exception
    | `UnsupportedRegionException of unsupported_region_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_container_group_definition_input) -> [])
      ~input_serializer:(fun (request : create_container_group_definition_input) ->
        Json_serializers.create_container_group_definition_input_to_yojson request)
      ~shape_name:"GameLift.CreateContainerGroupDefinition" ~service
      ~output_deserializer:Json_deserializers.create_container_group_definition_output_of_yojson
      ~error_deserializer

  let request context (request : create_container_group_definition_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_container_group_definition_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateFleet = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `LimitExceededException of limit_exceeded_exception
    | `NotFoundException of not_found_exception
    | `NotReadyException of not_ready_exception
    | `TaggingFailedException of tagging_failed_exception
    | `UnauthorizedException of unauthorized_exception
    | `UnsupportedRegionException of unsupported_region_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_fleet_input) -> [])
      ~input_serializer:(fun (request : create_fleet_input) ->
        Json_serializers.create_fleet_input_to_yojson request)
      ~shape_name:"GameLift.CreateFleet" ~service
      ~output_deserializer:Json_deserializers.create_fleet_output_of_yojson ~error_deserializer

  let request context (request : create_fleet_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_fleet_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateFleetLocations = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `InternalServiceException of internal_service_exception
    | `InvalidFleetStatusException of invalid_fleet_status_exception
    | `InvalidRequestException of invalid_request_exception
    | `LimitExceededException of limit_exceeded_exception
    | `NotFoundException of not_found_exception
    | `NotReadyException of not_ready_exception
    | `UnauthorizedException of unauthorized_exception
    | `UnsupportedRegionException of unsupported_region_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_fleet_locations_input) -> [])
      ~input_serializer:(fun (request : create_fleet_locations_input) ->
        Json_serializers.create_fleet_locations_input_to_yojson request)
      ~shape_name:"GameLift.CreateFleetLocations" ~service
      ~output_deserializer:Json_deserializers.create_fleet_locations_output_of_yojson
      ~error_deserializer

  let request context (request : create_fleet_locations_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_fleet_locations_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateGameServerGroup = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `LimitExceededException of limit_exceeded_exception
    | `UnauthorizedException of unauthorized_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_game_server_group_input) -> [])
      ~input_serializer:(fun (request : create_game_server_group_input) ->
        Json_serializers.create_game_server_group_input_to_yojson request)
      ~shape_name:"GameLift.CreateGameServerGroup" ~service
      ~output_deserializer:Json_deserializers.create_game_server_group_output_of_yojson
      ~error_deserializer

  let request context (request : create_game_server_group_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_game_server_group_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateGameSession = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `FleetCapacityExceededException of fleet_capacity_exceeded_exception
    | `IdempotentParameterMismatchException of idempotent_parameter_mismatch_exception
    | `InternalServiceException of internal_service_exception
    | `InvalidFleetStatusException of invalid_fleet_status_exception
    | `InvalidRequestException of invalid_request_exception
    | `LimitExceededException of limit_exceeded_exception
    | `NotFoundException of not_found_exception
    | `TerminalRoutingStrategyException of terminal_routing_strategy_exception
    | `UnauthorizedException of unauthorized_exception
    | `UnsupportedRegionException of unsupported_region_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_game_session_input) -> [])
      ~input_serializer:(fun (request : create_game_session_input) ->
        Json_serializers.create_game_session_input_to_yojson request)
      ~shape_name:"GameLift.CreateGameSession" ~service
      ~output_deserializer:Json_deserializers.create_game_session_output_of_yojson
      ~error_deserializer

  let request context (request : create_game_session_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_game_session_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateGameSessionQueue = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `LimitExceededException of limit_exceeded_exception
    | `NotFoundException of not_found_exception
    | `TaggingFailedException of tagging_failed_exception
    | `UnauthorizedException of unauthorized_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_game_session_queue_input) -> [])
      ~input_serializer:(fun (request : create_game_session_queue_input) ->
        Json_serializers.create_game_session_queue_input_to_yojson request)
      ~shape_name:"GameLift.CreateGameSessionQueue" ~service
      ~output_deserializer:Json_deserializers.create_game_session_queue_output_of_yojson
      ~error_deserializer

  let request context (request : create_game_session_queue_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_game_session_queue_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateLocation = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `LimitExceededException of limit_exceeded_exception
    | `TaggingFailedException of tagging_failed_exception
    | `UnauthorizedException of unauthorized_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_location_input) -> [])
      ~input_serializer:(fun (request : create_location_input) ->
        Json_serializers.create_location_input_to_yojson request)
      ~shape_name:"GameLift.CreateLocation" ~service
      ~output_deserializer:Json_deserializers.create_location_output_of_yojson ~error_deserializer

  let request context (request : create_location_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_location_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateMatchmakingConfiguration = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `LimitExceededException of limit_exceeded_exception
    | `NotFoundException of not_found_exception
    | `TaggingFailedException of tagging_failed_exception
    | `UnsupportedRegionException of unsupported_region_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_matchmaking_configuration_input) -> [])
      ~input_serializer:(fun (request : create_matchmaking_configuration_input) ->
        Json_serializers.create_matchmaking_configuration_input_to_yojson request)
      ~shape_name:"GameLift.CreateMatchmakingConfiguration" ~service
      ~output_deserializer:Json_deserializers.create_matchmaking_configuration_output_of_yojson
      ~error_deserializer

  let request context (request : create_matchmaking_configuration_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_matchmaking_configuration_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateMatchmakingRuleSet = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `LimitExceededException of limit_exceeded_exception
    | `TaggingFailedException of tagging_failed_exception
    | `UnsupportedRegionException of unsupported_region_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_matchmaking_rule_set_input) -> [])
      ~input_serializer:(fun (request : create_matchmaking_rule_set_input) ->
        Json_serializers.create_matchmaking_rule_set_input_to_yojson request)
      ~shape_name:"GameLift.CreateMatchmakingRuleSet" ~service
      ~output_deserializer:Json_deserializers.create_matchmaking_rule_set_output_of_yojson
      ~error_deserializer

  let request context (request : create_matchmaking_rule_set_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_matchmaking_rule_set_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreatePlayerSession = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `GameSessionFullException of game_session_full_exception
    | `InternalServiceException of internal_service_exception
    | `InvalidGameSessionStatusException of invalid_game_session_status_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `TerminalRoutingStrategyException of terminal_routing_strategy_exception
    | `UnauthorizedException of unauthorized_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_player_session_input) -> [])
      ~input_serializer:(fun (request : create_player_session_input) ->
        Json_serializers.create_player_session_input_to_yojson request)
      ~shape_name:"GameLift.CreatePlayerSession" ~service
      ~output_deserializer:Json_deserializers.create_player_session_output_of_yojson
      ~error_deserializer

  let request context (request : create_player_session_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_player_session_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreatePlayerSessions = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `GameSessionFullException of game_session_full_exception
    | `InternalServiceException of internal_service_exception
    | `InvalidGameSessionStatusException of invalid_game_session_status_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `TerminalRoutingStrategyException of terminal_routing_strategy_exception
    | `UnauthorizedException of unauthorized_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_player_sessions_input) -> [])
      ~input_serializer:(fun (request : create_player_sessions_input) ->
        Json_serializers.create_player_sessions_input_to_yojson request)
      ~shape_name:"GameLift.CreatePlayerSessions" ~service
      ~output_deserializer:Json_deserializers.create_player_sessions_output_of_yojson
      ~error_deserializer

  let request context (request : create_player_sessions_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_player_sessions_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateScript = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `TaggingFailedException of tagging_failed_exception
    | `UnauthorizedException of unauthorized_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_script_input) -> [])
      ~input_serializer:(fun (request : create_script_input) ->
        Json_serializers.create_script_input_to_yojson request)
      ~shape_name:"GameLift.CreateScript" ~service
      ~output_deserializer:Json_deserializers.create_script_output_of_yojson ~error_deserializer

  let request context (request : create_script_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_script_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateVpcPeeringAuthorization = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `UnauthorizedException of unauthorized_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_vpc_peering_authorization_input) -> [])
      ~input_serializer:(fun (request : create_vpc_peering_authorization_input) ->
        Json_serializers.create_vpc_peering_authorization_input_to_yojson request)
      ~shape_name:"GameLift.CreateVpcPeeringAuthorization" ~service
      ~output_deserializer:Json_deserializers.create_vpc_peering_authorization_output_of_yojson
      ~error_deserializer

  let request context (request : create_vpc_peering_authorization_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_vpc_peering_authorization_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateVpcPeeringConnection = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `UnauthorizedException of unauthorized_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_vpc_peering_connection_input) -> [])
      ~input_serializer:(fun (request : create_vpc_peering_connection_input) ->
        Json_serializers.create_vpc_peering_connection_input_to_yojson request)
      ~shape_name:"GameLift.CreateVpcPeeringConnection" ~service
      ~output_deserializer:Json_deserializers.create_vpc_peering_connection_output_of_yojson
      ~error_deserializer

  let request context (request : create_vpc_peering_connection_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_vpc_peering_connection_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteAlias = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `TaggingFailedException of tagging_failed_exception
    | `UnauthorizedException of unauthorized_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_alias_input) -> [])
      ~input_serializer:(fun (request : delete_alias_input) ->
        Json_serializers.delete_alias_input_to_yojson request)
      ~shape_name:"GameLift.DeleteAlias" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_alias_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_alias_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteBuild = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `TaggingFailedException of tagging_failed_exception
    | `UnauthorizedException of unauthorized_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_build_input) -> [])
      ~input_serializer:(fun (request : delete_build_input) ->
        Json_serializers.delete_build_input_to_yojson request)
      ~shape_name:"GameLift.DeleteBuild" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_build_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_build_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteContainerFleet = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `TaggingFailedException of tagging_failed_exception
    | `UnauthorizedException of unauthorized_exception
    | `UnsupportedRegionException of unsupported_region_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_container_fleet_input) -> [])
      ~input_serializer:(fun (request : delete_container_fleet_input) ->
        Json_serializers.delete_container_fleet_input_to_yojson request)
      ~shape_name:"GameLift.DeleteContainerFleet" ~service
      ~output_deserializer:Json_deserializers.delete_container_fleet_output_of_yojson
      ~error_deserializer

  let request context (request : delete_container_fleet_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_container_fleet_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteContainerGroupDefinition = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `TaggingFailedException of tagging_failed_exception
    | `UnauthorizedException of unauthorized_exception
    | `UnsupportedRegionException of unsupported_region_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_container_group_definition_input) -> [])
      ~input_serializer:(fun (request : delete_container_group_definition_input) ->
        Json_serializers.delete_container_group_definition_input_to_yojson request)
      ~shape_name:"GameLift.DeleteContainerGroupDefinition" ~service
      ~output_deserializer:Json_deserializers.delete_container_group_definition_output_of_yojson
      ~error_deserializer

  let request context (request : delete_container_group_definition_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_container_group_definition_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteFleet = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidFleetStatusException of invalid_fleet_status_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `TaggingFailedException of tagging_failed_exception
    | `UnauthorizedException of unauthorized_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_fleet_input) -> [])
      ~input_serializer:(fun (request : delete_fleet_input) ->
        Json_serializers.delete_fleet_input_to_yojson request)
      ~shape_name:"GameLift.DeleteFleet" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_fleet_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_fleet_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteFleetLocations = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `UnauthorizedException of unauthorized_exception
    | `UnsupportedRegionException of unsupported_region_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_fleet_locations_input) -> [])
      ~input_serializer:(fun (request : delete_fleet_locations_input) ->
        Json_serializers.delete_fleet_locations_input_to_yojson request)
      ~shape_name:"GameLift.DeleteFleetLocations" ~service
      ~output_deserializer:Json_deserializers.delete_fleet_locations_output_of_yojson
      ~error_deserializer

  let request context (request : delete_fleet_locations_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_fleet_locations_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteGameServerGroup = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `UnauthorizedException of unauthorized_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_game_server_group_input) -> [])
      ~input_serializer:(fun (request : delete_game_server_group_input) ->
        Json_serializers.delete_game_server_group_input_to_yojson request)
      ~shape_name:"GameLift.DeleteGameServerGroup" ~service
      ~output_deserializer:Json_deserializers.delete_game_server_group_output_of_yojson
      ~error_deserializer

  let request context (request : delete_game_server_group_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_game_server_group_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteGameSessionQueue = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `TaggingFailedException of tagging_failed_exception
    | `UnauthorizedException of unauthorized_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_game_session_queue_input) -> [])
      ~input_serializer:(fun (request : delete_game_session_queue_input) ->
        Json_serializers.delete_game_session_queue_input_to_yojson request)
      ~shape_name:"GameLift.DeleteGameSessionQueue" ~service
      ~output_deserializer:Json_deserializers.delete_game_session_queue_output_of_yojson
      ~error_deserializer

  let request context (request : delete_game_session_queue_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_game_session_queue_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteLocation = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `UnauthorizedException of unauthorized_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_location_input) -> [])
      ~input_serializer:(fun (request : delete_location_input) ->
        Json_serializers.delete_location_input_to_yojson request)
      ~shape_name:"GameLift.DeleteLocation" ~service
      ~output_deserializer:Json_deserializers.delete_location_output_of_yojson ~error_deserializer

  let request context (request : delete_location_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_location_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteMatchmakingConfiguration = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `TaggingFailedException of tagging_failed_exception
    | `UnsupportedRegionException of unsupported_region_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_matchmaking_configuration_input) -> [])
      ~input_serializer:(fun (request : delete_matchmaking_configuration_input) ->
        Json_serializers.delete_matchmaking_configuration_input_to_yojson request)
      ~shape_name:"GameLift.DeleteMatchmakingConfiguration" ~service
      ~output_deserializer:Json_deserializers.delete_matchmaking_configuration_output_of_yojson
      ~error_deserializer

  let request context (request : delete_matchmaking_configuration_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_matchmaking_configuration_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteMatchmakingRuleSet = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `TaggingFailedException of tagging_failed_exception
    | `UnsupportedRegionException of unsupported_region_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_matchmaking_rule_set_input) -> [])
      ~input_serializer:(fun (request : delete_matchmaking_rule_set_input) ->
        Json_serializers.delete_matchmaking_rule_set_input_to_yojson request)
      ~shape_name:"GameLift.DeleteMatchmakingRuleSet" ~service
      ~output_deserializer:Json_deserializers.delete_matchmaking_rule_set_output_of_yojson
      ~error_deserializer

  let request context (request : delete_matchmaking_rule_set_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_matchmaking_rule_set_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteScalingPolicy = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `UnauthorizedException of unauthorized_exception
    | `UnsupportedRegionException of unsupported_region_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_scaling_policy_input) -> [])
      ~input_serializer:(fun (request : delete_scaling_policy_input) ->
        Json_serializers.delete_scaling_policy_input_to_yojson request)
      ~shape_name:"GameLift.DeleteScalingPolicy" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_scaling_policy_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_scaling_policy_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteScript = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `TaggingFailedException of tagging_failed_exception
    | `UnauthorizedException of unauthorized_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_script_input) -> [])
      ~input_serializer:(fun (request : delete_script_input) ->
        Json_serializers.delete_script_input_to_yojson request)
      ~shape_name:"GameLift.DeleteScript" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_script_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_script_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteVpcPeeringAuthorization = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `UnauthorizedException of unauthorized_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_vpc_peering_authorization_input) -> [])
      ~input_serializer:(fun (request : delete_vpc_peering_authorization_input) ->
        Json_serializers.delete_vpc_peering_authorization_input_to_yojson request)
      ~shape_name:"GameLift.DeleteVpcPeeringAuthorization" ~service
      ~output_deserializer:Json_deserializers.delete_vpc_peering_authorization_output_of_yojson
      ~error_deserializer

  let request context (request : delete_vpc_peering_authorization_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_vpc_peering_authorization_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteVpcPeeringConnection = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `UnauthorizedException of unauthorized_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_vpc_peering_connection_input) -> [])
      ~input_serializer:(fun (request : delete_vpc_peering_connection_input) ->
        Json_serializers.delete_vpc_peering_connection_input_to_yojson request)
      ~shape_name:"GameLift.DeleteVpcPeeringConnection" ~service
      ~output_deserializer:Json_deserializers.delete_vpc_peering_connection_output_of_yojson
      ~error_deserializer

  let request context (request : delete_vpc_peering_connection_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_vpc_peering_connection_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeregisterCompute = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `UnauthorizedException of unauthorized_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : deregister_compute_input) -> [])
      ~input_serializer:(fun (request : deregister_compute_input) ->
        Json_serializers.deregister_compute_input_to_yojson request)
      ~shape_name:"GameLift.DeregisterCompute" ~service
      ~output_deserializer:Json_deserializers.deregister_compute_output_of_yojson
      ~error_deserializer

  let request context (request : deregister_compute_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : deregister_compute_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeregisterGameServer = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `UnauthorizedException of unauthorized_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : deregister_game_server_input) -> [])
      ~input_serializer:(fun (request : deregister_game_server_input) ->
        Json_serializers.deregister_game_server_input_to_yojson request)
      ~shape_name:"GameLift.DeregisterGameServer" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : deregister_game_server_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : deregister_game_server_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeAlias = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `UnauthorizedException of unauthorized_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_alias_input) -> [])
      ~input_serializer:(fun (request : describe_alias_input) ->
        Json_serializers.describe_alias_input_to_yojson request)
      ~shape_name:"GameLift.DescribeAlias" ~service
      ~output_deserializer:Json_deserializers.describe_alias_output_of_yojson ~error_deserializer

  let request context (request : describe_alias_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_alias_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeBuild = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `UnauthorizedException of unauthorized_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_build_input) -> [])
      ~input_serializer:(fun (request : describe_build_input) ->
        Json_serializers.describe_build_input_to_yojson request)
      ~shape_name:"GameLift.DescribeBuild" ~service
      ~output_deserializer:Json_deserializers.describe_build_output_of_yojson ~error_deserializer

  let request context (request : describe_build_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_build_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeCompute = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `UnauthorizedException of unauthorized_exception
    | `UnsupportedRegionException of unsupported_region_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_compute_input) -> [])
      ~input_serializer:(fun (request : describe_compute_input) ->
        Json_serializers.describe_compute_input_to_yojson request)
      ~shape_name:"GameLift.DescribeCompute" ~service
      ~output_deserializer:Json_deserializers.describe_compute_output_of_yojson ~error_deserializer

  let request context (request : describe_compute_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_compute_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeContainerFleet = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `UnauthorizedException of unauthorized_exception
    | `UnsupportedRegionException of unsupported_region_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_container_fleet_input) -> [])
      ~input_serializer:(fun (request : describe_container_fleet_input) ->
        Json_serializers.describe_container_fleet_input_to_yojson request)
      ~shape_name:"GameLift.DescribeContainerFleet" ~service
      ~output_deserializer:Json_deserializers.describe_container_fleet_output_of_yojson
      ~error_deserializer

  let request context (request : describe_container_fleet_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_container_fleet_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeContainerGroupDefinition = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `UnauthorizedException of unauthorized_exception
    | `UnsupportedRegionException of unsupported_region_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_container_group_definition_input) -> [])
      ~input_serializer:(fun (request : describe_container_group_definition_input) ->
        Json_serializers.describe_container_group_definition_input_to_yojson request)
      ~shape_name:"GameLift.DescribeContainerGroupDefinition" ~service
      ~output_deserializer:Json_deserializers.describe_container_group_definition_output_of_yojson
      ~error_deserializer

  let request context (request : describe_container_group_definition_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_container_group_definition_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeContainerGroupPortMappings = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `LimitExceededException of limit_exceeded_exception
    | `NotFoundException of not_found_exception
    | `UnauthorizedException of unauthorized_exception
    | `UnsupportedRegionException of unsupported_region_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_container_group_port_mappings_input) -> [])
      ~input_serializer:(fun (request : describe_container_group_port_mappings_input) ->
        Json_serializers.describe_container_group_port_mappings_input_to_yojson request)
      ~shape_name:"GameLift.DescribeContainerGroupPortMappings" ~service
      ~output_deserializer:
        Json_deserializers.describe_container_group_port_mappings_output_of_yojson
      ~error_deserializer

  let request context (request : describe_container_group_port_mappings_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_container_group_port_mappings_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeEC2InstanceLimits = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `UnauthorizedException of unauthorized_exception
    | `UnsupportedRegionException of unsupported_region_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_ec2_instance_limits_input) -> [])
      ~input_serializer:(fun (request : describe_ec2_instance_limits_input) ->
        Json_serializers.describe_ec2_instance_limits_input_to_yojson request)
      ~shape_name:"GameLift.DescribeEC2InstanceLimits" ~service
      ~output_deserializer:Json_deserializers.describe_ec2_instance_limits_output_of_yojson
      ~error_deserializer

  let request context (request : describe_ec2_instance_limits_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_ec2_instance_limits_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeFleetAttributes = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `UnauthorizedException of unauthorized_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_fleet_attributes_input) -> [])
      ~input_serializer:(fun (request : describe_fleet_attributes_input) ->
        Json_serializers.describe_fleet_attributes_input_to_yojson request)
      ~shape_name:"GameLift.DescribeFleetAttributes" ~service
      ~output_deserializer:Json_deserializers.describe_fleet_attributes_output_of_yojson
      ~error_deserializer

  let request context (request : describe_fleet_attributes_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_fleet_attributes_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_fleet_attributes_input)
          (output : describe_fleet_attributes_output)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_fleet_attributes_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_fleet_attributes_output) =
    match output.fleet_attributes with Some items -> items | None -> []
end

module DescribeFleetCapacity = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `UnauthorizedException of unauthorized_exception
    | `UnsupportedRegionException of unsupported_region_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_fleet_capacity_input) -> [])
      ~input_serializer:(fun (request : describe_fleet_capacity_input) ->
        Json_serializers.describe_fleet_capacity_input_to_yojson request)
      ~shape_name:"GameLift.DescribeFleetCapacity" ~service
      ~output_deserializer:Json_deserializers.describe_fleet_capacity_output_of_yojson
      ~error_deserializer

  let request context (request : describe_fleet_capacity_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_fleet_capacity_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_fleet_capacity_input) (output : describe_fleet_capacity_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_fleet_capacity_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_fleet_capacity_output) =
    match output.fleet_capacity with Some items -> items | None -> []
end

module DescribeFleetDeployment = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `UnauthorizedException of unauthorized_exception
    | `UnsupportedRegionException of unsupported_region_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_fleet_deployment_input) -> [])
      ~input_serializer:(fun (request : describe_fleet_deployment_input) ->
        Json_serializers.describe_fleet_deployment_input_to_yojson request)
      ~shape_name:"GameLift.DescribeFleetDeployment" ~service
      ~output_deserializer:Json_deserializers.describe_fleet_deployment_output_of_yojson
      ~error_deserializer

  let request context (request : describe_fleet_deployment_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_fleet_deployment_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeFleetEvents = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `UnauthorizedException of unauthorized_exception
    | `UnsupportedRegionException of unsupported_region_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_fleet_events_input) -> [])
      ~input_serializer:(fun (request : describe_fleet_events_input) ->
        Json_serializers.describe_fleet_events_input_to_yojson request)
      ~shape_name:"GameLift.DescribeFleetEvents" ~service
      ~output_deserializer:Json_deserializers.describe_fleet_events_output_of_yojson
      ~error_deserializer

  let request context (request : describe_fleet_events_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_fleet_events_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_fleet_events_input) (output : describe_fleet_events_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_fleet_events_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_fleet_events_output) =
    match output.events with Some items -> items | None -> []
end

module DescribeFleetLocationAttributes = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `UnauthorizedException of unauthorized_exception
    | `UnsupportedRegionException of unsupported_region_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_fleet_location_attributes_input) -> [])
      ~input_serializer:(fun (request : describe_fleet_location_attributes_input) ->
        Json_serializers.describe_fleet_location_attributes_input_to_yojson request)
      ~shape_name:"GameLift.DescribeFleetLocationAttributes" ~service
      ~output_deserializer:Json_deserializers.describe_fleet_location_attributes_output_of_yojson
      ~error_deserializer

  let request context (request : describe_fleet_location_attributes_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_fleet_location_attributes_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_fleet_location_attributes_input)
          (output : describe_fleet_location_attributes_output)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_fleet_location_attributes_input) =
    Smaws_Lib.Direct.pages context paginator input
end

module DescribeFleetLocationCapacity = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `UnauthorizedException of unauthorized_exception
    | `UnsupportedRegionException of unsupported_region_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_fleet_location_capacity_input) -> [])
      ~input_serializer:(fun (request : describe_fleet_location_capacity_input) ->
        Json_serializers.describe_fleet_location_capacity_input_to_yojson request)
      ~shape_name:"GameLift.DescribeFleetLocationCapacity" ~service
      ~output_deserializer:Json_deserializers.describe_fleet_location_capacity_output_of_yojson
      ~error_deserializer

  let request context (request : describe_fleet_location_capacity_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_fleet_location_capacity_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeFleetLocationUtilization = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `UnauthorizedException of unauthorized_exception
    | `UnsupportedRegionException of unsupported_region_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_fleet_location_utilization_input) -> [])
      ~input_serializer:(fun (request : describe_fleet_location_utilization_input) ->
        Json_serializers.describe_fleet_location_utilization_input_to_yojson request)
      ~shape_name:"GameLift.DescribeFleetLocationUtilization" ~service
      ~output_deserializer:Json_deserializers.describe_fleet_location_utilization_output_of_yojson
      ~error_deserializer

  let request context (request : describe_fleet_location_utilization_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_fleet_location_utilization_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeFleetPortSettings = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `UnauthorizedException of unauthorized_exception
    | `UnsupportedRegionException of unsupported_region_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_fleet_port_settings_input) -> [])
      ~input_serializer:(fun (request : describe_fleet_port_settings_input) ->
        Json_serializers.describe_fleet_port_settings_input_to_yojson request)
      ~shape_name:"GameLift.DescribeFleetPortSettings" ~service
      ~output_deserializer:Json_deserializers.describe_fleet_port_settings_output_of_yojson
      ~error_deserializer

  let request context (request : describe_fleet_port_settings_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_fleet_port_settings_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeFleetUtilization = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `UnauthorizedException of unauthorized_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_fleet_utilization_input) -> [])
      ~input_serializer:(fun (request : describe_fleet_utilization_input) ->
        Json_serializers.describe_fleet_utilization_input_to_yojson request)
      ~shape_name:"GameLift.DescribeFleetUtilization" ~service
      ~output_deserializer:Json_deserializers.describe_fleet_utilization_output_of_yojson
      ~error_deserializer

  let request context (request : describe_fleet_utilization_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_fleet_utilization_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_fleet_utilization_input)
          (output : describe_fleet_utilization_output)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_fleet_utilization_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_fleet_utilization_output) =
    match output.fleet_utilization with Some items -> items | None -> []
end

module DescribeGameServer = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `UnauthorizedException of unauthorized_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_game_server_input) -> [])
      ~input_serializer:(fun (request : describe_game_server_input) ->
        Json_serializers.describe_game_server_input_to_yojson request)
      ~shape_name:"GameLift.DescribeGameServer" ~service
      ~output_deserializer:Json_deserializers.describe_game_server_output_of_yojson
      ~error_deserializer

  let request context (request : describe_game_server_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_game_server_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeGameServerGroup = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `UnauthorizedException of unauthorized_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_game_server_group_input) -> [])
      ~input_serializer:(fun (request : describe_game_server_group_input) ->
        Json_serializers.describe_game_server_group_input_to_yojson request)
      ~shape_name:"GameLift.DescribeGameServerGroup" ~service
      ~output_deserializer:Json_deserializers.describe_game_server_group_output_of_yojson
      ~error_deserializer

  let request context (request : describe_game_server_group_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_game_server_group_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeGameServerInstances = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `UnauthorizedException of unauthorized_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_game_server_instances_input) -> [])
      ~input_serializer:(fun (request : describe_game_server_instances_input) ->
        Json_serializers.describe_game_server_instances_input_to_yojson request)
      ~shape_name:"GameLift.DescribeGameServerInstances" ~service
      ~output_deserializer:Json_deserializers.describe_game_server_instances_output_of_yojson
      ~error_deserializer

  let request context (request : describe_game_server_instances_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_game_server_instances_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_game_server_instances_input)
          (output : describe_game_server_instances_output)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_game_server_instances_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_game_server_instances_output) =
    match output.game_server_instances with Some items -> items | None -> []
end

module DescribeGameSessionDetails = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `TerminalRoutingStrategyException of terminal_routing_strategy_exception
    | `UnauthorizedException of unauthorized_exception
    | `UnsupportedRegionException of unsupported_region_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_game_session_details_input) -> [])
      ~input_serializer:(fun (request : describe_game_session_details_input) ->
        Json_serializers.describe_game_session_details_input_to_yojson request)
      ~shape_name:"GameLift.DescribeGameSessionDetails" ~service
      ~output_deserializer:Json_deserializers.describe_game_session_details_output_of_yojson
      ~error_deserializer

  let request context (request : describe_game_session_details_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_game_session_details_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_game_session_details_input)
          (output : describe_game_session_details_output)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_game_session_details_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_game_session_details_output) =
    match output.game_session_details with Some items -> items | None -> []
end

module DescribeGameSessionPlacement = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `UnauthorizedException of unauthorized_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_game_session_placement_input) -> [])
      ~input_serializer:(fun (request : describe_game_session_placement_input) ->
        Json_serializers.describe_game_session_placement_input_to_yojson request)
      ~shape_name:"GameLift.DescribeGameSessionPlacement" ~service
      ~output_deserializer:Json_deserializers.describe_game_session_placement_output_of_yojson
      ~error_deserializer

  let request context (request : describe_game_session_placement_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_game_session_placement_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeGameSessionQueues = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `UnauthorizedException of unauthorized_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_game_session_queues_input) -> [])
      ~input_serializer:(fun (request : describe_game_session_queues_input) ->
        Json_serializers.describe_game_session_queues_input_to_yojson request)
      ~shape_name:"GameLift.DescribeGameSessionQueues" ~service
      ~output_deserializer:Json_deserializers.describe_game_session_queues_output_of_yojson
      ~error_deserializer

  let request context (request : describe_game_session_queues_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_game_session_queues_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_game_session_queues_input)
          (output : describe_game_session_queues_output)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_game_session_queues_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_game_session_queues_output) =
    match output.game_session_queues with Some items -> items | None -> []
end

module DescribeGameSessions = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `TerminalRoutingStrategyException of terminal_routing_strategy_exception
    | `UnauthorizedException of unauthorized_exception
    | `UnsupportedRegionException of unsupported_region_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_game_sessions_input) -> [])
      ~input_serializer:(fun (request : describe_game_sessions_input) ->
        Json_serializers.describe_game_sessions_input_to_yojson request)
      ~shape_name:"GameLift.DescribeGameSessions" ~service
      ~output_deserializer:Json_deserializers.describe_game_sessions_output_of_yojson
      ~error_deserializer

  let request context (request : describe_game_sessions_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_game_sessions_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_game_sessions_input) (output : describe_game_sessions_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_game_sessions_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_game_sessions_output) =
    match output.game_sessions with Some items -> items | None -> []
end

module DescribeInstances = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `UnauthorizedException of unauthorized_exception
    | `UnsupportedRegionException of unsupported_region_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_instances_input) -> [])
      ~input_serializer:(fun (request : describe_instances_input) ->
        Json_serializers.describe_instances_input_to_yojson request)
      ~shape_name:"GameLift.DescribeInstances" ~service
      ~output_deserializer:Json_deserializers.describe_instances_output_of_yojson
      ~error_deserializer

  let request context (request : describe_instances_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_instances_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_instances_input) (output : describe_instances_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_instances_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_instances_output) =
    match output.instances with Some items -> items | None -> []
end

module DescribeMatchmaking = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `UnsupportedRegionException of unsupported_region_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_matchmaking_input) -> [])
      ~input_serializer:(fun (request : describe_matchmaking_input) ->
        Json_serializers.describe_matchmaking_input_to_yojson request)
      ~shape_name:"GameLift.DescribeMatchmaking" ~service
      ~output_deserializer:Json_deserializers.describe_matchmaking_output_of_yojson
      ~error_deserializer

  let request context (request : describe_matchmaking_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_matchmaking_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeMatchmakingConfigurations = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `UnsupportedRegionException of unsupported_region_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_matchmaking_configurations_input) -> [])
      ~input_serializer:(fun (request : describe_matchmaking_configurations_input) ->
        Json_serializers.describe_matchmaking_configurations_input_to_yojson request)
      ~shape_name:"GameLift.DescribeMatchmakingConfigurations" ~service
      ~output_deserializer:Json_deserializers.describe_matchmaking_configurations_output_of_yojson
      ~error_deserializer

  let request context (request : describe_matchmaking_configurations_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_matchmaking_configurations_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_matchmaking_configurations_input)
          (output : describe_matchmaking_configurations_output)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_matchmaking_configurations_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_matchmaking_configurations_output) =
    match output.configurations with Some items -> items | None -> []
end

module DescribeMatchmakingRuleSets = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `UnsupportedRegionException of unsupported_region_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_matchmaking_rule_sets_input) -> [])
      ~input_serializer:(fun (request : describe_matchmaking_rule_sets_input) ->
        Json_serializers.describe_matchmaking_rule_sets_input_to_yojson request)
      ~shape_name:"GameLift.DescribeMatchmakingRuleSets" ~service
      ~output_deserializer:Json_deserializers.describe_matchmaking_rule_sets_output_of_yojson
      ~error_deserializer

  let request context (request : describe_matchmaking_rule_sets_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_matchmaking_rule_sets_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_matchmaking_rule_sets_input)
          (output : describe_matchmaking_rule_sets_output)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_matchmaking_rule_sets_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_matchmaking_rule_sets_output) =
    match Some output.rule_sets with Some items -> items | None -> []
end

module DescribePlayerSessions = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `UnauthorizedException of unauthorized_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_player_sessions_input) -> [])
      ~input_serializer:(fun (request : describe_player_sessions_input) ->
        Json_serializers.describe_player_sessions_input_to_yojson request)
      ~shape_name:"GameLift.DescribePlayerSessions" ~service
      ~output_deserializer:Json_deserializers.describe_player_sessions_output_of_yojson
      ~error_deserializer

  let request context (request : describe_player_sessions_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_player_sessions_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_player_sessions_input) (output : describe_player_sessions_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_player_sessions_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_player_sessions_output) =
    match output.player_sessions with Some items -> items | None -> []
end

module DescribeRuntimeConfiguration = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `UnauthorizedException of unauthorized_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_runtime_configuration_input) -> [])
      ~input_serializer:(fun (request : describe_runtime_configuration_input) ->
        Json_serializers.describe_runtime_configuration_input_to_yojson request)
      ~shape_name:"GameLift.DescribeRuntimeConfiguration" ~service
      ~output_deserializer:Json_deserializers.describe_runtime_configuration_output_of_yojson
      ~error_deserializer

  let request context (request : describe_runtime_configuration_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_runtime_configuration_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeScalingPolicies = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `UnauthorizedException of unauthorized_exception
    | `UnsupportedRegionException of unsupported_region_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_scaling_policies_input) -> [])
      ~input_serializer:(fun (request : describe_scaling_policies_input) ->
        Json_serializers.describe_scaling_policies_input_to_yojson request)
      ~shape_name:"GameLift.DescribeScalingPolicies" ~service
      ~output_deserializer:Json_deserializers.describe_scaling_policies_output_of_yojson
      ~error_deserializer

  let request context (request : describe_scaling_policies_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_scaling_policies_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_scaling_policies_input)
          (output : describe_scaling_policies_output)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_scaling_policies_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_scaling_policies_output) =
    match output.scaling_policies with Some items -> items | None -> []
end

module DescribeScript = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `UnauthorizedException of unauthorized_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_script_input) -> [])
      ~input_serializer:(fun (request : describe_script_input) ->
        Json_serializers.describe_script_input_to_yojson request)
      ~shape_name:"GameLift.DescribeScript" ~service
      ~output_deserializer:Json_deserializers.describe_script_output_of_yojson ~error_deserializer

  let request context (request : describe_script_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_script_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeVpcPeeringAuthorizations = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `UnauthorizedException of unauthorized_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_vpc_peering_authorizations_input) -> [])
      ~input_serializer:(fun (request : describe_vpc_peering_authorizations_input) ->
        Json_serializers.describe_vpc_peering_authorizations_input_to_yojson request)
      ~shape_name:"GameLift.DescribeVpcPeeringAuthorizations" ~service
      ~output_deserializer:Json_deserializers.describe_vpc_peering_authorizations_output_of_yojson
      ~error_deserializer

  let request context (request : describe_vpc_peering_authorizations_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_vpc_peering_authorizations_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeVpcPeeringConnections = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `UnauthorizedException of unauthorized_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_vpc_peering_connections_input) -> [])
      ~input_serializer:(fun (request : describe_vpc_peering_connections_input) ->
        Json_serializers.describe_vpc_peering_connections_input_to_yojson request)
      ~shape_name:"GameLift.DescribeVpcPeeringConnections" ~service
      ~output_deserializer:Json_deserializers.describe_vpc_peering_connections_output_of_yojson
      ~error_deserializer

  let request context (request : describe_vpc_peering_connections_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_vpc_peering_connections_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetComputeAccess = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `UnauthorizedException of unauthorized_exception
    | `UnsupportedRegionException of unsupported_region_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_compute_access_input) -> [])
      ~input_serializer:(fun (request : get_compute_access_input) ->
        Json_serializers.get_compute_access_input_to_yojson request)
      ~shape_name:"GameLift.GetComputeAccess" ~service
      ~output_deserializer:Json_deserializers.get_compute_access_output_of_yojson
      ~error_deserializer

  let request context (request : get_compute_access_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_compute_access_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetComputeAuthToken = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `UnauthorizedException of unauthorized_exception
    | `UnsupportedRegionException of unsupported_region_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_compute_auth_token_input) -> [])
      ~input_serializer:(fun (request : get_compute_auth_token_input) ->
        Json_serializers.get_compute_auth_token_input_to_yojson request)
      ~shape_name:"GameLift.GetComputeAuthToken" ~service
      ~output_deserializer:Json_deserializers.get_compute_auth_token_output_of_yojson
      ~error_deserializer

  let request context (request : get_compute_auth_token_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_compute_auth_token_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetGameSessionLogUrl = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `UnauthorizedException of unauthorized_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_game_session_log_url_input) -> [])
      ~input_serializer:(fun (request : get_game_session_log_url_input) ->
        Json_serializers.get_game_session_log_url_input_to_yojson request)
      ~shape_name:"GameLift.GetGameSessionLogUrl" ~service
      ~output_deserializer:Json_deserializers.get_game_session_log_url_output_of_yojson
      ~error_deserializer

  let request context (request : get_game_session_log_url_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_game_session_log_url_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetInstanceAccess = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `UnauthorizedException of unauthorized_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_instance_access_input) -> [])
      ~input_serializer:(fun (request : get_instance_access_input) ->
        Json_serializers.get_instance_access_input_to_yojson request)
      ~shape_name:"GameLift.GetInstanceAccess" ~service
      ~output_deserializer:Json_deserializers.get_instance_access_output_of_yojson
      ~error_deserializer

  let request context (request : get_instance_access_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_instance_access_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetPlayerConnectionDetails = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidGameSessionStatusException of invalid_game_session_status_exception
    | `InvalidRequestException of invalid_request_exception
    | `LimitExceededException of limit_exceeded_exception
    | `NotFoundException of not_found_exception
    | `UnauthorizedException of unauthorized_exception
    | `UnsupportedRegionException of unsupported_region_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_player_connection_details_input) -> [])
      ~input_serializer:(fun (request : get_player_connection_details_input) ->
        Json_serializers.get_player_connection_details_input_to_yojson request)
      ~shape_name:"GameLift.GetPlayerConnectionDetails" ~service
      ~output_deserializer:Json_deserializers.get_player_connection_details_output_of_yojson
      ~error_deserializer

  let request context (request : get_player_connection_details_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_player_connection_details_input) =
    Smaws_Lib.Direct.call context operation request
end

module ListAliases = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `UnauthorizedException of unauthorized_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_aliases_input) -> [])
      ~input_serializer:(fun (request : list_aliases_input) ->
        Json_serializers.list_aliases_input_to_yojson request)
      ~shape_name:"GameLift.ListAliases" ~service
      ~output_deserializer:Json_deserializers.list_aliases_output_of_yojson ~error_deserializer

  let request context (request : list_aliases_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_aliases_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_aliases_input) (output : list_aliases_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_aliases_input) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_aliases_output) =
    match output.aliases with Some items -> items | None -> []
end

module ListBuilds = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `UnauthorizedException of unauthorized_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_builds_input) -> [])
      ~input_serializer:(fun (request : list_builds_input) ->
        Json_serializers.list_builds_input_to_yojson request)
      ~shape_name:"GameLift.ListBuilds" ~service
      ~output_deserializer:Json_deserializers.list_builds_output_of_yojson ~error_deserializer

  let request context (request : list_builds_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_builds_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_builds_input) (output : list_builds_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_builds_input) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_builds_output) =
    match output.builds with Some items -> items | None -> []
end

module ListCompute = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `UnauthorizedException of unauthorized_exception
    | `UnsupportedRegionException of unsupported_region_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_compute_input) -> [])
      ~input_serializer:(fun (request : list_compute_input) ->
        Json_serializers.list_compute_input_to_yojson request)
      ~shape_name:"GameLift.ListCompute" ~service
      ~output_deserializer:Json_deserializers.list_compute_output_of_yojson ~error_deserializer

  let request context (request : list_compute_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_compute_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_compute_input) (output : list_compute_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_compute_input) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_compute_output) =
    match output.compute_list with Some items -> items | None -> []
end

module ListContainerFleets = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `UnauthorizedException of unauthorized_exception
    | `UnsupportedRegionException of unsupported_region_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_container_fleets_input) -> [])
      ~input_serializer:(fun (request : list_container_fleets_input) ->
        Json_serializers.list_container_fleets_input_to_yojson request)
      ~shape_name:"GameLift.ListContainerFleets" ~service
      ~output_deserializer:Json_deserializers.list_container_fleets_output_of_yojson
      ~error_deserializer

  let request context (request : list_container_fleets_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_container_fleets_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_container_fleets_input) (output : list_container_fleets_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_container_fleets_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_container_fleets_output) =
    match output.container_fleets with Some items -> items | None -> []
end

module ListContainerGroupDefinitionVersions = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `UnauthorizedException of unauthorized_exception
    | `UnsupportedRegionException of unsupported_region_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_container_group_definition_versions_input) -> [])
      ~input_serializer:(fun (request : list_container_group_definition_versions_input) ->
        Json_serializers.list_container_group_definition_versions_input_to_yojson request)
      ~shape_name:"GameLift.ListContainerGroupDefinitionVersions" ~service
      ~output_deserializer:
        Json_deserializers.list_container_group_definition_versions_output_of_yojson
      ~error_deserializer

  let request context (request : list_container_group_definition_versions_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_container_group_definition_versions_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_container_group_definition_versions_input)
          (output : list_container_group_definition_versions_output)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_container_group_definition_versions_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_container_group_definition_versions_output) =
    match output.container_group_definitions with Some items -> items | None -> []
end

module ListContainerGroupDefinitions = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `UnauthorizedException of unauthorized_exception
    | `UnsupportedRegionException of unsupported_region_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_container_group_definitions_input) -> [])
      ~input_serializer:(fun (request : list_container_group_definitions_input) ->
        Json_serializers.list_container_group_definitions_input_to_yojson request)
      ~shape_name:"GameLift.ListContainerGroupDefinitions" ~service
      ~output_deserializer:Json_deserializers.list_container_group_definitions_output_of_yojson
      ~error_deserializer

  let request context (request : list_container_group_definitions_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_container_group_definitions_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_container_group_definitions_input)
          (output : list_container_group_definitions_output)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_container_group_definitions_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_container_group_definitions_output) =
    match output.container_group_definitions with Some items -> items | None -> []
end

module ListFleetDeployments = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `UnauthorizedException of unauthorized_exception
    | `UnsupportedRegionException of unsupported_region_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_fleet_deployments_input) -> [])
      ~input_serializer:(fun (request : list_fleet_deployments_input) ->
        Json_serializers.list_fleet_deployments_input_to_yojson request)
      ~shape_name:"GameLift.ListFleetDeployments" ~service
      ~output_deserializer:Json_deserializers.list_fleet_deployments_output_of_yojson
      ~error_deserializer

  let request context (request : list_fleet_deployments_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_fleet_deployments_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_fleet_deployments_input) (output : list_fleet_deployments_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_fleet_deployments_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_fleet_deployments_output) =
    match output.fleet_deployments with Some items -> items | None -> []
end

module ListFleets = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `UnauthorizedException of unauthorized_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_fleets_input) -> [])
      ~input_serializer:(fun (request : list_fleets_input) ->
        Json_serializers.list_fleets_input_to_yojson request)
      ~shape_name:"GameLift.ListFleets" ~service
      ~output_deserializer:Json_deserializers.list_fleets_output_of_yojson ~error_deserializer

  let request context (request : list_fleets_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_fleets_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_fleets_input) (output : list_fleets_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_fleets_input) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_fleets_output) =
    match output.fleet_ids with Some items -> items | None -> []
end

module ListGameServerGroups = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `UnauthorizedException of unauthorized_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_game_server_groups_input) -> [])
      ~input_serializer:(fun (request : list_game_server_groups_input) ->
        Json_serializers.list_game_server_groups_input_to_yojson request)
      ~shape_name:"GameLift.ListGameServerGroups" ~service
      ~output_deserializer:Json_deserializers.list_game_server_groups_output_of_yojson
      ~error_deserializer

  let request context (request : list_game_server_groups_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_game_server_groups_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_game_server_groups_input) (output : list_game_server_groups_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_game_server_groups_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_game_server_groups_output) =
    match output.game_server_groups with Some items -> items | None -> []
end

module ListGameServers = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `UnauthorizedException of unauthorized_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_game_servers_input) -> [])
      ~input_serializer:(fun (request : list_game_servers_input) ->
        Json_serializers.list_game_servers_input_to_yojson request)
      ~shape_name:"GameLift.ListGameServers" ~service
      ~output_deserializer:Json_deserializers.list_game_servers_output_of_yojson ~error_deserializer

  let request context (request : list_game_servers_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_game_servers_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_game_servers_input) (output : list_game_servers_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_game_servers_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_game_servers_output) =
    match output.game_servers with Some items -> items | None -> []
end

module ListLocations = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `UnauthorizedException of unauthorized_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_locations_input) -> [])
      ~input_serializer:(fun (request : list_locations_input) ->
        Json_serializers.list_locations_input_to_yojson request)
      ~shape_name:"GameLift.ListLocations" ~service
      ~output_deserializer:Json_deserializers.list_locations_output_of_yojson ~error_deserializer

  let request context (request : list_locations_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_locations_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_locations_input) (output : list_locations_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_locations_input) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_locations_output) =
    match output.locations with Some items -> items | None -> []
end

module ListScripts = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `UnauthorizedException of unauthorized_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_scripts_input) -> [])
      ~input_serializer:(fun (request : list_scripts_input) ->
        Json_serializers.list_scripts_input_to_yojson request)
      ~shape_name:"GameLift.ListScripts" ~service
      ~output_deserializer:Json_deserializers.list_scripts_output_of_yojson ~error_deserializer

  let request context (request : list_scripts_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_scripts_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_scripts_input) (output : list_scripts_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_scripts_input) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_scripts_output) =
    match output.scripts with Some items -> items | None -> []
end

module ListTagsForResource = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `TaggingFailedException of tagging_failed_exception
    | `UnsupportedRegionException of unsupported_region_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_tags_for_resource_request) -> [])
      ~input_serializer:(fun (request : list_tags_for_resource_request) ->
        Json_serializers.list_tags_for_resource_request_to_yojson request)
      ~shape_name:"GameLift.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_response_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutScalingPolicy = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `UnauthorizedException of unauthorized_exception
    | `UnsupportedRegionException of unsupported_region_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_scaling_policy_input) -> [])
      ~input_serializer:(fun (request : put_scaling_policy_input) ->
        Json_serializers.put_scaling_policy_input_to_yojson request)
      ~shape_name:"GameLift.PutScalingPolicy" ~service
      ~output_deserializer:Json_deserializers.put_scaling_policy_output_of_yojson
      ~error_deserializer

  let request context (request : put_scaling_policy_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_scaling_policy_input) =
    Smaws_Lib.Direct.call context operation request
end

module RegisterCompute = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `LimitExceededException of limit_exceeded_exception
    | `NotReadyException of not_ready_exception
    | `UnauthorizedException of unauthorized_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : register_compute_input) -> [])
      ~input_serializer:(fun (request : register_compute_input) ->
        Json_serializers.register_compute_input_to_yojson request)
      ~shape_name:"GameLift.RegisterCompute" ~service
      ~output_deserializer:Json_deserializers.register_compute_output_of_yojson ~error_deserializer

  let request context (request : register_compute_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : register_compute_input) =
    Smaws_Lib.Direct.call context operation request
end

module RegisterGameServer = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `LimitExceededException of limit_exceeded_exception
    | `UnauthorizedException of unauthorized_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : register_game_server_input) -> [])
      ~input_serializer:(fun (request : register_game_server_input) ->
        Json_serializers.register_game_server_input_to_yojson request)
      ~shape_name:"GameLift.RegisterGameServer" ~service
      ~output_deserializer:Json_deserializers.register_game_server_output_of_yojson
      ~error_deserializer

  let request context (request : register_game_server_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : register_game_server_input) =
    Smaws_Lib.Direct.call context operation request
end

module RequestUploadCredentials = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `UnauthorizedException of unauthorized_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : request_upload_credentials_input) -> [])
      ~input_serializer:(fun (request : request_upload_credentials_input) ->
        Json_serializers.request_upload_credentials_input_to_yojson request)
      ~shape_name:"GameLift.RequestUploadCredentials" ~service
      ~output_deserializer:Json_deserializers.request_upload_credentials_output_of_yojson
      ~error_deserializer

  let request context (request : request_upload_credentials_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : request_upload_credentials_input) =
    Smaws_Lib.Direct.call context operation request
end

module ResolveAlias = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `TerminalRoutingStrategyException of terminal_routing_strategy_exception
    | `UnauthorizedException of unauthorized_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : resolve_alias_input) -> [])
      ~input_serializer:(fun (request : resolve_alias_input) ->
        Json_serializers.resolve_alias_input_to_yojson request)
      ~shape_name:"GameLift.ResolveAlias" ~service
      ~output_deserializer:Json_deserializers.resolve_alias_output_of_yojson ~error_deserializer

  let request context (request : resolve_alias_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : resolve_alias_input) =
    Smaws_Lib.Direct.call context operation request
end

module ResumeGameServerGroup = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `UnauthorizedException of unauthorized_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : resume_game_server_group_input) -> [])
      ~input_serializer:(fun (request : resume_game_server_group_input) ->
        Json_serializers.resume_game_server_group_input_to_yojson request)
      ~shape_name:"GameLift.ResumeGameServerGroup" ~service
      ~output_deserializer:Json_deserializers.resume_game_server_group_output_of_yojson
      ~error_deserializer

  let request context (request : resume_game_server_group_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : resume_game_server_group_input) =
    Smaws_Lib.Direct.call context operation request
end

module SearchGameSessions = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `TerminalRoutingStrategyException of terminal_routing_strategy_exception
    | `UnauthorizedException of unauthorized_exception
    | `UnsupportedRegionException of unsupported_region_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : search_game_sessions_input) -> [])
      ~input_serializer:(fun (request : search_game_sessions_input) ->
        Json_serializers.search_game_sessions_input_to_yojson request)
      ~shape_name:"GameLift.SearchGameSessions" ~service
      ~output_deserializer:Json_deserializers.search_game_sessions_output_of_yojson
      ~error_deserializer

  let request context (request : search_game_sessions_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : search_game_sessions_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : search_game_sessions_input) (output : search_game_sessions_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : search_game_sessions_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : search_game_sessions_output) =
    match output.game_sessions with Some items -> items | None -> []
end

module StartFleetActions = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `UnauthorizedException of unauthorized_exception
    | `UnsupportedRegionException of unsupported_region_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_fleet_actions_input) -> [])
      ~input_serializer:(fun (request : start_fleet_actions_input) ->
        Json_serializers.start_fleet_actions_input_to_yojson request)
      ~shape_name:"GameLift.StartFleetActions" ~service
      ~output_deserializer:Json_deserializers.start_fleet_actions_output_of_yojson
      ~error_deserializer

  let request context (request : start_fleet_actions_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_fleet_actions_input) =
    Smaws_Lib.Direct.call context operation request
end

module StartGameSessionPlacement = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `UnauthorizedException of unauthorized_exception
    | `UnsupportedRegionException of unsupported_region_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_game_session_placement_input) -> [])
      ~input_serializer:(fun (request : start_game_session_placement_input) ->
        Json_serializers.start_game_session_placement_input_to_yojson request)
      ~shape_name:"GameLift.StartGameSessionPlacement" ~service
      ~output_deserializer:Json_deserializers.start_game_session_placement_output_of_yojson
      ~error_deserializer

  let request context (request : start_game_session_placement_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_game_session_placement_input) =
    Smaws_Lib.Direct.call context operation request
end

module StartMatchBackfill = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `UnsupportedRegionException of unsupported_region_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_match_backfill_input) -> [])
      ~input_serializer:(fun (request : start_match_backfill_input) ->
        Json_serializers.start_match_backfill_input_to_yojson request)
      ~shape_name:"GameLift.StartMatchBackfill" ~service
      ~output_deserializer:Json_deserializers.start_match_backfill_output_of_yojson
      ~error_deserializer

  let request context (request : start_match_backfill_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_match_backfill_input) =
    Smaws_Lib.Direct.call context operation request
end

module StartMatchmaking = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `UnsupportedRegionException of unsupported_region_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_matchmaking_input) -> [])
      ~input_serializer:(fun (request : start_matchmaking_input) ->
        Json_serializers.start_matchmaking_input_to_yojson request)
      ~shape_name:"GameLift.StartMatchmaking" ~service
      ~output_deserializer:Json_deserializers.start_matchmaking_output_of_yojson ~error_deserializer

  let request context (request : start_matchmaking_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_matchmaking_input) =
    Smaws_Lib.Direct.call context operation request
end

module StopFleetActions = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `UnauthorizedException of unauthorized_exception
    | `UnsupportedRegionException of unsupported_region_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_fleet_actions_input) -> [])
      ~input_serializer:(fun (request : stop_fleet_actions_input) ->
        Json_serializers.stop_fleet_actions_input_to_yojson request)
      ~shape_name:"GameLift.StopFleetActions" ~service
      ~output_deserializer:Json_deserializers.stop_fleet_actions_output_of_yojson
      ~error_deserializer

  let request context (request : stop_fleet_actions_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_fleet_actions_input) =
    Smaws_Lib.Direct.call context operation request
end

module StopGameSessionPlacement = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `UnauthorizedException of unauthorized_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_game_session_placement_input) -> [])
      ~input_serializer:(fun (request : stop_game_session_placement_input) ->
        Json_serializers.stop_game_session_placement_input_to_yojson request)
      ~shape_name:"GameLift.StopGameSessionPlacement" ~service
      ~output_deserializer:Json_deserializers.stop_game_session_placement_output_of_yojson
      ~error_deserializer

  let request context (request : stop_game_session_placement_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_game_session_placement_input) =
    Smaws_Lib.Direct.call context operation request
end

module StopMatchmaking = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `UnsupportedRegionException of unsupported_region_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_matchmaking_input) -> [])
      ~input_serializer:(fun (request : stop_matchmaking_input) ->
        Json_serializers.stop_matchmaking_input_to_yojson request)
      ~shape_name:"GameLift.StopMatchmaking" ~service
      ~output_deserializer:Json_deserializers.stop_matchmaking_output_of_yojson ~error_deserializer

  let request context (request : stop_matchmaking_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_matchmaking_input) =
    Smaws_Lib.Direct.call context operation request
end

module SuspendGameServerGroup = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `UnauthorizedException of unauthorized_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : suspend_game_server_group_input) -> [])
      ~input_serializer:(fun (request : suspend_game_server_group_input) ->
        Json_serializers.suspend_game_server_group_input_to_yojson request)
      ~shape_name:"GameLift.SuspendGameServerGroup" ~service
      ~output_deserializer:Json_deserializers.suspend_game_server_group_output_of_yojson
      ~error_deserializer

  let request context (request : suspend_game_server_group_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : suspend_game_server_group_input) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `TaggingFailedException of tagging_failed_exception
    | `UnsupportedRegionException of unsupported_region_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : tag_resource_request) -> [])
      ~input_serializer:(fun (request : tag_resource_request) ->
        Json_serializers.tag_resource_request_to_yojson request)
      ~shape_name:"GameLift.TagResource" ~service
      ~output_deserializer:Json_deserializers.tag_resource_response_of_yojson ~error_deserializer

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module TerminateGameSession = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidGameSessionStatusException of invalid_game_session_status_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `NotReadyException of not_ready_exception
    | `UnauthorizedException of unauthorized_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : terminate_game_session_input) -> [])
      ~input_serializer:(fun (request : terminate_game_session_input) ->
        Json_serializers.terminate_game_session_input_to_yojson request)
      ~shape_name:"GameLift.TerminateGameSession" ~service
      ~output_deserializer:Json_deserializers.terminate_game_session_output_of_yojson
      ~error_deserializer

  let request context (request : terminate_game_session_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : terminate_game_session_input) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `TaggingFailedException of tagging_failed_exception
    | `UnsupportedRegionException of unsupported_region_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : untag_resource_request) -> [])
      ~input_serializer:(fun (request : untag_resource_request) ->
        Json_serializers.untag_resource_request_to_yojson request)
      ~shape_name:"GameLift.UntagResource" ~service
      ~output_deserializer:Json_deserializers.untag_resource_response_of_yojson ~error_deserializer

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateAlias = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `UnauthorizedException of unauthorized_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_alias_input) -> [])
      ~input_serializer:(fun (request : update_alias_input) ->
        Json_serializers.update_alias_input_to_yojson request)
      ~shape_name:"GameLift.UpdateAlias" ~service
      ~output_deserializer:Json_deserializers.update_alias_output_of_yojson ~error_deserializer

  let request context (request : update_alias_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_alias_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateBuild = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `UnauthorizedException of unauthorized_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_build_input) -> [])
      ~input_serializer:(fun (request : update_build_input) ->
        Json_serializers.update_build_input_to_yojson request)
      ~shape_name:"GameLift.UpdateBuild" ~service
      ~output_deserializer:Json_deserializers.update_build_output_of_yojson ~error_deserializer

  let request context (request : update_build_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_build_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateContainerFleet = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `LimitExceededException of limit_exceeded_exception
    | `NotFoundException of not_found_exception
    | `NotReadyException of not_ready_exception
    | `UnauthorizedException of unauthorized_exception
    | `UnsupportedRegionException of unsupported_region_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_container_fleet_input) -> [])
      ~input_serializer:(fun (request : update_container_fleet_input) ->
        Json_serializers.update_container_fleet_input_to_yojson request)
      ~shape_name:"GameLift.UpdateContainerFleet" ~service
      ~output_deserializer:Json_deserializers.update_container_fleet_output_of_yojson
      ~error_deserializer

  let request context (request : update_container_fleet_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_container_fleet_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateContainerGroupDefinition = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `LimitExceededException of limit_exceeded_exception
    | `NotFoundException of not_found_exception
    | `UnauthorizedException of unauthorized_exception
    | `UnsupportedRegionException of unsupported_region_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_container_group_definition_input) -> [])
      ~input_serializer:(fun (request : update_container_group_definition_input) ->
        Json_serializers.update_container_group_definition_input_to_yojson request)
      ~shape_name:"GameLift.UpdateContainerGroupDefinition" ~service
      ~output_deserializer:Json_deserializers.update_container_group_definition_output_of_yojson
      ~error_deserializer

  let request context (request : update_container_group_definition_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_container_group_definition_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateFleetAttributes = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `InternalServiceException of internal_service_exception
    | `InvalidFleetStatusException of invalid_fleet_status_exception
    | `InvalidRequestException of invalid_request_exception
    | `LimitExceededException of limit_exceeded_exception
    | `NotFoundException of not_found_exception
    | `UnauthorizedException of unauthorized_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_fleet_attributes_input) -> [])
      ~input_serializer:(fun (request : update_fleet_attributes_input) ->
        Json_serializers.update_fleet_attributes_input_to_yojson request)
      ~shape_name:"GameLift.UpdateFleetAttributes" ~service
      ~output_deserializer:Json_deserializers.update_fleet_attributes_output_of_yojson
      ~error_deserializer

  let request context (request : update_fleet_attributes_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_fleet_attributes_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateFleetCapacity = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `InternalServiceException of internal_service_exception
    | `InvalidFleetStatusException of invalid_fleet_status_exception
    | `InvalidRequestException of invalid_request_exception
    | `LimitExceededException of limit_exceeded_exception
    | `NotFoundException of not_found_exception
    | `UnauthorizedException of unauthorized_exception
    | `UnsupportedRegionException of unsupported_region_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_fleet_capacity_input) -> [])
      ~input_serializer:(fun (request : update_fleet_capacity_input) ->
        Json_serializers.update_fleet_capacity_input_to_yojson request)
      ~shape_name:"GameLift.UpdateFleetCapacity" ~service
      ~output_deserializer:Json_deserializers.update_fleet_capacity_output_of_yojson
      ~error_deserializer

  let request context (request : update_fleet_capacity_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_fleet_capacity_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateFleetPortSettings = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `InternalServiceException of internal_service_exception
    | `InvalidFleetStatusException of invalid_fleet_status_exception
    | `InvalidRequestException of invalid_request_exception
    | `LimitExceededException of limit_exceeded_exception
    | `NotFoundException of not_found_exception
    | `UnauthorizedException of unauthorized_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_fleet_port_settings_input) -> [])
      ~input_serializer:(fun (request : update_fleet_port_settings_input) ->
        Json_serializers.update_fleet_port_settings_input_to_yojson request)
      ~shape_name:"GameLift.UpdateFleetPortSettings" ~service
      ~output_deserializer:Json_deserializers.update_fleet_port_settings_output_of_yojson
      ~error_deserializer

  let request context (request : update_fleet_port_settings_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_fleet_port_settings_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateGameServer = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `UnauthorizedException of unauthorized_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_game_server_input) -> [])
      ~input_serializer:(fun (request : update_game_server_input) ->
        Json_serializers.update_game_server_input_to_yojson request)
      ~shape_name:"GameLift.UpdateGameServer" ~service
      ~output_deserializer:Json_deserializers.update_game_server_output_of_yojson
      ~error_deserializer

  let request context (request : update_game_server_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_game_server_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateGameServerGroup = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `UnauthorizedException of unauthorized_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_game_server_group_input) -> [])
      ~input_serializer:(fun (request : update_game_server_group_input) ->
        Json_serializers.update_game_server_group_input_to_yojson request)
      ~shape_name:"GameLift.UpdateGameServerGroup" ~service
      ~output_deserializer:Json_deserializers.update_game_server_group_output_of_yojson
      ~error_deserializer

  let request context (request : update_game_server_group_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_game_server_group_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateGameSession = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `InternalServiceException of internal_service_exception
    | `InvalidGameSessionStatusException of invalid_game_session_status_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `NotReadyException of not_ready_exception
    | `UnauthorizedException of unauthorized_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_game_session_input) -> [])
      ~input_serializer:(fun (request : update_game_session_input) ->
        Json_serializers.update_game_session_input_to_yojson request)
      ~shape_name:"GameLift.UpdateGameSession" ~service
      ~output_deserializer:Json_deserializers.update_game_session_output_of_yojson
      ~error_deserializer

  let request context (request : update_game_session_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_game_session_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateGameSessionQueue = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `UnauthorizedException of unauthorized_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_game_session_queue_input) -> [])
      ~input_serializer:(fun (request : update_game_session_queue_input) ->
        Json_serializers.update_game_session_queue_input_to_yojson request)
      ~shape_name:"GameLift.UpdateGameSessionQueue" ~service
      ~output_deserializer:Json_deserializers.update_game_session_queue_output_of_yojson
      ~error_deserializer

  let request context (request : update_game_session_queue_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_game_session_queue_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateMatchmakingConfiguration = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `UnsupportedRegionException of unsupported_region_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_matchmaking_configuration_input) -> [])
      ~input_serializer:(fun (request : update_matchmaking_configuration_input) ->
        Json_serializers.update_matchmaking_configuration_input_to_yojson request)
      ~shape_name:"GameLift.UpdateMatchmakingConfiguration" ~service
      ~output_deserializer:Json_deserializers.update_matchmaking_configuration_output_of_yojson
      ~error_deserializer

  let request context (request : update_matchmaking_configuration_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_matchmaking_configuration_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateRuntimeConfiguration = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidFleetStatusException of invalid_fleet_status_exception
    | `InvalidRequestException of invalid_request_exception
    | `LimitExceededException of limit_exceeded_exception
    | `NotFoundException of not_found_exception
    | `UnauthorizedException of unauthorized_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_runtime_configuration_input) -> [])
      ~input_serializer:(fun (request : update_runtime_configuration_input) ->
        Json_serializers.update_runtime_configuration_input_to_yojson request)
      ~shape_name:"GameLift.UpdateRuntimeConfiguration" ~service
      ~output_deserializer:Json_deserializers.update_runtime_configuration_output_of_yojson
      ~error_deserializer

  let request context (request : update_runtime_configuration_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_runtime_configuration_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateScript = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `NotFoundException of not_found_exception
    | `UnauthorizedException of unauthorized_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_script_input) -> [])
      ~input_serializer:(fun (request : update_script_input) ->
        Json_serializers.update_script_input_to_yojson request)
      ~shape_name:"GameLift.UpdateScript" ~service
      ~output_deserializer:Json_deserializers.update_script_output_of_yojson ~error_deserializer

  let request context (request : update_script_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_script_input) =
    Smaws_Lib.Direct.call context operation request
end

module ValidateMatchmakingRuleSet = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `InvalidRequestException of invalid_request_exception
    | `UnsupportedRegionException of unsupported_region_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : validate_matchmaking_rule_set_input) -> [])
      ~input_serializer:(fun (request : validate_matchmaking_rule_set_input) ->
        Json_serializers.validate_matchmaking_rule_set_input_to_yojson request)
      ~shape_name:"GameLift.ValidateMatchmakingRuleSet" ~service
      ~output_deserializer:Json_deserializers.validate_matchmaking_rule_set_output_of_yojson
      ~error_deserializer

  let request context (request : validate_matchmaking_rule_set_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : validate_matchmaking_rule_set_input) =
    Smaws_Lib.Direct.call context operation request
end
