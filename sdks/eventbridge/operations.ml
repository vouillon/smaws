open Types
open Service_metadata

module ActivateEventSource = struct
  let error_to_string = function
    | `ConcurrentModificationException _ ->
        "com.amazonaws.eventbridge#ConcurrentModificationException"
    | `InternalException _ -> "com.amazonaws.eventbridge#InternalException"
    | `InvalidStateException _ -> "com.amazonaws.eventbridge#InvalidStateException"
    | `OperationDisabledException _ -> "com.amazonaws.eventbridge#OperationDisabledException"
    | `ResourceNotFoundException _ -> "com.amazonaws.eventbridge#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "InvalidStateException" ->
          `InvalidStateException (Json_deserializers.invalid_state_exception_of_yojson tree path)
      | _, "OperationDisabledException" ->
          `OperationDisabledException
            (Json_deserializers.operation_disabled_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : activate_event_source_request) -> [])
      ~input_serializer:(fun (request : activate_event_source_request) ->
        Json_serializers.activate_event_source_request_to_yojson request)
      ~shape_name:"AWSEvents.ActivateEventSource" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : activate_event_source_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : activate_event_source_request) =
    Smaws_Lib.Direct.call context operation request
end

module CancelReplay = struct
  let error_to_string = function
    | `ConcurrentModificationException _ ->
        "com.amazonaws.eventbridge#ConcurrentModificationException"
    | `IllegalStatusException _ -> "com.amazonaws.eventbridge#IllegalStatusException"
    | `InternalException _ -> "com.amazonaws.eventbridge#InternalException"
    | `ResourceNotFoundException _ -> "com.amazonaws.eventbridge#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "IllegalStatusException" ->
          `IllegalStatusException (Json_deserializers.illegal_status_exception_of_yojson tree path)
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : cancel_replay_request) -> [])
      ~input_serializer:(fun (request : cancel_replay_request) ->
        Json_serializers.cancel_replay_request_to_yojson request)
      ~shape_name:"AWSEvents.CancelReplay" ~service
      ~output_deserializer:Json_deserializers.cancel_replay_response_of_yojson ~error_deserializer

  let request context (request : cancel_replay_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : cancel_replay_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateApiDestination = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.eventbridge#InternalException"
    | `LimitExceededException _ -> "com.amazonaws.eventbridge#LimitExceededException"
    | `ResourceAlreadyExistsException _ ->
        "com.amazonaws.eventbridge#ResourceAlreadyExistsException"
    | `ResourceNotFoundException _ -> "com.amazonaws.eventbridge#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceAlreadyExistsException" ->
          `ResourceAlreadyExistsException
            (Json_deserializers.resource_already_exists_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_api_destination_request) -> [])
      ~input_serializer:(fun (request : create_api_destination_request) ->
        Json_serializers.create_api_destination_request_to_yojson request)
      ~shape_name:"AWSEvents.CreateApiDestination" ~service
      ~output_deserializer:Json_deserializers.create_api_destination_response_of_yojson
      ~error_deserializer

  let request context (request : create_api_destination_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_api_destination_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateArchive = struct
  let error_to_string = function
    | `ConcurrentModificationException _ ->
        "com.amazonaws.eventbridge#ConcurrentModificationException"
    | `InternalException _ -> "com.amazonaws.eventbridge#InternalException"
    | `InvalidEventPatternException _ -> "com.amazonaws.eventbridge#InvalidEventPatternException"
    | `LimitExceededException _ -> "com.amazonaws.eventbridge#LimitExceededException"
    | `ResourceAlreadyExistsException _ ->
        "com.amazonaws.eventbridge#ResourceAlreadyExistsException"
    | `ResourceNotFoundException _ -> "com.amazonaws.eventbridge#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "InvalidEventPatternException" ->
          `InvalidEventPatternException
            (Json_deserializers.invalid_event_pattern_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceAlreadyExistsException" ->
          `ResourceAlreadyExistsException
            (Json_deserializers.resource_already_exists_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_archive_request) -> [])
      ~input_serializer:(fun (request : create_archive_request) ->
        Json_serializers.create_archive_request_to_yojson request)
      ~shape_name:"AWSEvents.CreateArchive" ~service
      ~output_deserializer:Json_deserializers.create_archive_response_of_yojson ~error_deserializer

  let request context (request : create_archive_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_archive_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateConnection = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.eventbridge#AccessDeniedException"
    | `InternalException _ -> "com.amazonaws.eventbridge#InternalException"
    | `LimitExceededException _ -> "com.amazonaws.eventbridge#LimitExceededException"
    | `ResourceAlreadyExistsException _ ->
        "com.amazonaws.eventbridge#ResourceAlreadyExistsException"
    | `ResourceNotFoundException _ -> "com.amazonaws.eventbridge#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.eventbridge#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceAlreadyExistsException" ->
          `ResourceAlreadyExistsException
            (Json_deserializers.resource_already_exists_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_connection_request) -> [])
      ~input_serializer:(fun (request : create_connection_request) ->
        Json_serializers.create_connection_request_to_yojson request)
      ~shape_name:"AWSEvents.CreateConnection" ~service
      ~output_deserializer:Json_deserializers.create_connection_response_of_yojson
      ~error_deserializer

  let request context (request : create_connection_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_connection_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateEndpoint = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.eventbridge#InternalException"
    | `LimitExceededException _ -> "com.amazonaws.eventbridge#LimitExceededException"
    | `ResourceAlreadyExistsException _ ->
        "com.amazonaws.eventbridge#ResourceAlreadyExistsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceAlreadyExistsException" ->
          `ResourceAlreadyExistsException
            (Json_deserializers.resource_already_exists_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_endpoint_request) -> [])
      ~input_serializer:(fun (request : create_endpoint_request) ->
        Json_serializers.create_endpoint_request_to_yojson request)
      ~shape_name:"AWSEvents.CreateEndpoint" ~service
      ~output_deserializer:Json_deserializers.create_endpoint_response_of_yojson ~error_deserializer

  let request context (request : create_endpoint_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_endpoint_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateEventBus = struct
  let error_to_string = function
    | `ConcurrentModificationException _ ->
        "com.amazonaws.eventbridge#ConcurrentModificationException"
    | `InternalException _ -> "com.amazonaws.eventbridge#InternalException"
    | `InvalidStateException _ -> "com.amazonaws.eventbridge#InvalidStateException"
    | `LimitExceededException _ -> "com.amazonaws.eventbridge#LimitExceededException"
    | `OperationDisabledException _ -> "com.amazonaws.eventbridge#OperationDisabledException"
    | `ResourceAlreadyExistsException _ ->
        "com.amazonaws.eventbridge#ResourceAlreadyExistsException"
    | `ResourceNotFoundException _ -> "com.amazonaws.eventbridge#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "InvalidStateException" ->
          `InvalidStateException (Json_deserializers.invalid_state_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "OperationDisabledException" ->
          `OperationDisabledException
            (Json_deserializers.operation_disabled_exception_of_yojson tree path)
      | _, "ResourceAlreadyExistsException" ->
          `ResourceAlreadyExistsException
            (Json_deserializers.resource_already_exists_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_event_bus_request) -> [])
      ~input_serializer:(fun (request : create_event_bus_request) ->
        Json_serializers.create_event_bus_request_to_yojson request)
      ~shape_name:"AWSEvents.CreateEventBus" ~service
      ~output_deserializer:Json_deserializers.create_event_bus_response_of_yojson
      ~error_deserializer

  let request context (request : create_event_bus_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_event_bus_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreatePartnerEventSource = struct
  let error_to_string = function
    | `ConcurrentModificationException _ ->
        "com.amazonaws.eventbridge#ConcurrentModificationException"
    | `InternalException _ -> "com.amazonaws.eventbridge#InternalException"
    | `LimitExceededException _ -> "com.amazonaws.eventbridge#LimitExceededException"
    | `OperationDisabledException _ -> "com.amazonaws.eventbridge#OperationDisabledException"
    | `ResourceAlreadyExistsException _ ->
        "com.amazonaws.eventbridge#ResourceAlreadyExistsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "OperationDisabledException" ->
          `OperationDisabledException
            (Json_deserializers.operation_disabled_exception_of_yojson tree path)
      | _, "ResourceAlreadyExistsException" ->
          `ResourceAlreadyExistsException
            (Json_deserializers.resource_already_exists_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_partner_event_source_request) -> [])
      ~input_serializer:(fun (request : create_partner_event_source_request) ->
        Json_serializers.create_partner_event_source_request_to_yojson request)
      ~shape_name:"AWSEvents.CreatePartnerEventSource" ~service
      ~output_deserializer:Json_deserializers.create_partner_event_source_response_of_yojson
      ~error_deserializer

  let request context (request : create_partner_event_source_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_partner_event_source_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeactivateEventSource = struct
  let error_to_string = function
    | `ConcurrentModificationException _ ->
        "com.amazonaws.eventbridge#ConcurrentModificationException"
    | `InternalException _ -> "com.amazonaws.eventbridge#InternalException"
    | `InvalidStateException _ -> "com.amazonaws.eventbridge#InvalidStateException"
    | `OperationDisabledException _ -> "com.amazonaws.eventbridge#OperationDisabledException"
    | `ResourceNotFoundException _ -> "com.amazonaws.eventbridge#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "InvalidStateException" ->
          `InvalidStateException (Json_deserializers.invalid_state_exception_of_yojson tree path)
      | _, "OperationDisabledException" ->
          `OperationDisabledException
            (Json_deserializers.operation_disabled_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : deactivate_event_source_request) -> [])
      ~input_serializer:(fun (request : deactivate_event_source_request) ->
        Json_serializers.deactivate_event_source_request_to_yojson request)
      ~shape_name:"AWSEvents.DeactivateEventSource" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : deactivate_event_source_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : deactivate_event_source_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeauthorizeConnection = struct
  let error_to_string = function
    | `ConcurrentModificationException _ ->
        "com.amazonaws.eventbridge#ConcurrentModificationException"
    | `InternalException _ -> "com.amazonaws.eventbridge#InternalException"
    | `ResourceNotFoundException _ -> "com.amazonaws.eventbridge#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : deauthorize_connection_request) -> [])
      ~input_serializer:(fun (request : deauthorize_connection_request) ->
        Json_serializers.deauthorize_connection_request_to_yojson request)
      ~shape_name:"AWSEvents.DeauthorizeConnection" ~service
      ~output_deserializer:Json_deserializers.deauthorize_connection_response_of_yojson
      ~error_deserializer

  let request context (request : deauthorize_connection_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : deauthorize_connection_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteApiDestination = struct
  let error_to_string = function
    | `ConcurrentModificationException _ ->
        "com.amazonaws.eventbridge#ConcurrentModificationException"
    | `InternalException _ -> "com.amazonaws.eventbridge#InternalException"
    | `ResourceNotFoundException _ -> "com.amazonaws.eventbridge#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_api_destination_request) -> [])
      ~input_serializer:(fun (request : delete_api_destination_request) ->
        Json_serializers.delete_api_destination_request_to_yojson request)
      ~shape_name:"AWSEvents.DeleteApiDestination" ~service
      ~output_deserializer:Json_deserializers.delete_api_destination_response_of_yojson
      ~error_deserializer

  let request context (request : delete_api_destination_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_api_destination_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteArchive = struct
  let error_to_string = function
    | `ConcurrentModificationException _ ->
        "com.amazonaws.eventbridge#ConcurrentModificationException"
    | `InternalException _ -> "com.amazonaws.eventbridge#InternalException"
    | `ResourceNotFoundException _ -> "com.amazonaws.eventbridge#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_archive_request) -> [])
      ~input_serializer:(fun (request : delete_archive_request) ->
        Json_serializers.delete_archive_request_to_yojson request)
      ~shape_name:"AWSEvents.DeleteArchive" ~service
      ~output_deserializer:Json_deserializers.delete_archive_response_of_yojson ~error_deserializer

  let request context (request : delete_archive_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_archive_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteConnection = struct
  let error_to_string = function
    | `ConcurrentModificationException _ ->
        "com.amazonaws.eventbridge#ConcurrentModificationException"
    | `InternalException _ -> "com.amazonaws.eventbridge#InternalException"
    | `ResourceNotFoundException _ -> "com.amazonaws.eventbridge#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_connection_request) -> [])
      ~input_serializer:(fun (request : delete_connection_request) ->
        Json_serializers.delete_connection_request_to_yojson request)
      ~shape_name:"AWSEvents.DeleteConnection" ~service
      ~output_deserializer:Json_deserializers.delete_connection_response_of_yojson
      ~error_deserializer

  let request context (request : delete_connection_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_connection_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteEndpoint = struct
  let error_to_string = function
    | `ConcurrentModificationException _ ->
        "com.amazonaws.eventbridge#ConcurrentModificationException"
    | `InternalException _ -> "com.amazonaws.eventbridge#InternalException"
    | `ResourceNotFoundException _ -> "com.amazonaws.eventbridge#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_endpoint_request) -> [])
      ~input_serializer:(fun (request : delete_endpoint_request) ->
        Json_serializers.delete_endpoint_request_to_yojson request)
      ~shape_name:"AWSEvents.DeleteEndpoint" ~service
      ~output_deserializer:Json_deserializers.delete_endpoint_response_of_yojson ~error_deserializer

  let request context (request : delete_endpoint_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_endpoint_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteEventBus = struct
  let error_to_string = function
    | `ConcurrentModificationException _ ->
        "com.amazonaws.eventbridge#ConcurrentModificationException"
    | `InternalException _ -> "com.amazonaws.eventbridge#InternalException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_event_bus_request) -> [])
      ~input_serializer:(fun (request : delete_event_bus_request) ->
        Json_serializers.delete_event_bus_request_to_yojson request)
      ~shape_name:"AWSEvents.DeleteEventBus" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_event_bus_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_event_bus_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeletePartnerEventSource = struct
  let error_to_string = function
    | `ConcurrentModificationException _ ->
        "com.amazonaws.eventbridge#ConcurrentModificationException"
    | `InternalException _ -> "com.amazonaws.eventbridge#InternalException"
    | `OperationDisabledException _ -> "com.amazonaws.eventbridge#OperationDisabledException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "OperationDisabledException" ->
          `OperationDisabledException
            (Json_deserializers.operation_disabled_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_partner_event_source_request) -> [])
      ~input_serializer:(fun (request : delete_partner_event_source_request) ->
        Json_serializers.delete_partner_event_source_request_to_yojson request)
      ~shape_name:"AWSEvents.DeletePartnerEventSource" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_partner_event_source_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_partner_event_source_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteRule = struct
  let error_to_string = function
    | `ConcurrentModificationException _ ->
        "com.amazonaws.eventbridge#ConcurrentModificationException"
    | `InternalException _ -> "com.amazonaws.eventbridge#InternalException"
    | `ManagedRuleException _ -> "com.amazonaws.eventbridge#ManagedRuleException"
    | `ResourceNotFoundException _ -> "com.amazonaws.eventbridge#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "ManagedRuleException" ->
          `ManagedRuleException (Json_deserializers.managed_rule_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_rule_request) -> [])
      ~input_serializer:(fun (request : delete_rule_request) ->
        Json_serializers.delete_rule_request_to_yojson request)
      ~shape_name:"AWSEvents.DeleteRule" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_rule_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_rule_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeApiDestination = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.eventbridge#InternalException"
    | `ResourceNotFoundException _ -> "com.amazonaws.eventbridge#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_api_destination_request) -> [])
      ~input_serializer:(fun (request : describe_api_destination_request) ->
        Json_serializers.describe_api_destination_request_to_yojson request)
      ~shape_name:"AWSEvents.DescribeApiDestination" ~service
      ~output_deserializer:Json_deserializers.describe_api_destination_response_of_yojson
      ~error_deserializer

  let request context (request : describe_api_destination_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_api_destination_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeArchive = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.eventbridge#InternalException"
    | `ResourceAlreadyExistsException _ ->
        "com.amazonaws.eventbridge#ResourceAlreadyExistsException"
    | `ResourceNotFoundException _ -> "com.amazonaws.eventbridge#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "ResourceAlreadyExistsException" ->
          `ResourceAlreadyExistsException
            (Json_deserializers.resource_already_exists_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_archive_request) -> [])
      ~input_serializer:(fun (request : describe_archive_request) ->
        Json_serializers.describe_archive_request_to_yojson request)
      ~shape_name:"AWSEvents.DescribeArchive" ~service
      ~output_deserializer:Json_deserializers.describe_archive_response_of_yojson
      ~error_deserializer

  let request context (request : describe_archive_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_archive_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeConnection = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.eventbridge#InternalException"
    | `ResourceNotFoundException _ -> "com.amazonaws.eventbridge#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_connection_request) -> [])
      ~input_serializer:(fun (request : describe_connection_request) ->
        Json_serializers.describe_connection_request_to_yojson request)
      ~shape_name:"AWSEvents.DescribeConnection" ~service
      ~output_deserializer:Json_deserializers.describe_connection_response_of_yojson
      ~error_deserializer

  let request context (request : describe_connection_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_connection_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeEndpoint = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.eventbridge#InternalException"
    | `ResourceNotFoundException _ -> "com.amazonaws.eventbridge#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_endpoint_request) -> [])
      ~input_serializer:(fun (request : describe_endpoint_request) ->
        Json_serializers.describe_endpoint_request_to_yojson request)
      ~shape_name:"AWSEvents.DescribeEndpoint" ~service
      ~output_deserializer:Json_deserializers.describe_endpoint_response_of_yojson
      ~error_deserializer

  let request context (request : describe_endpoint_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_endpoint_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeEventBus = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.eventbridge#InternalException"
    | `ResourceNotFoundException _ -> "com.amazonaws.eventbridge#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_event_bus_request) -> [])
      ~input_serializer:(fun (request : describe_event_bus_request) ->
        Json_serializers.describe_event_bus_request_to_yojson request)
      ~shape_name:"AWSEvents.DescribeEventBus" ~service
      ~output_deserializer:Json_deserializers.describe_event_bus_response_of_yojson
      ~error_deserializer

  let request context (request : describe_event_bus_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_event_bus_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeEventSource = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.eventbridge#InternalException"
    | `OperationDisabledException _ -> "com.amazonaws.eventbridge#OperationDisabledException"
    | `ResourceNotFoundException _ -> "com.amazonaws.eventbridge#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "OperationDisabledException" ->
          `OperationDisabledException
            (Json_deserializers.operation_disabled_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_event_source_request) -> [])
      ~input_serializer:(fun (request : describe_event_source_request) ->
        Json_serializers.describe_event_source_request_to_yojson request)
      ~shape_name:"AWSEvents.DescribeEventSource" ~service
      ~output_deserializer:Json_deserializers.describe_event_source_response_of_yojson
      ~error_deserializer

  let request context (request : describe_event_source_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_event_source_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribePartnerEventSource = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.eventbridge#InternalException"
    | `OperationDisabledException _ -> "com.amazonaws.eventbridge#OperationDisabledException"
    | `ResourceNotFoundException _ -> "com.amazonaws.eventbridge#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "OperationDisabledException" ->
          `OperationDisabledException
            (Json_deserializers.operation_disabled_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_partner_event_source_request) -> [])
      ~input_serializer:(fun (request : describe_partner_event_source_request) ->
        Json_serializers.describe_partner_event_source_request_to_yojson request)
      ~shape_name:"AWSEvents.DescribePartnerEventSource" ~service
      ~output_deserializer:Json_deserializers.describe_partner_event_source_response_of_yojson
      ~error_deserializer

  let request context (request : describe_partner_event_source_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_partner_event_source_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeReplay = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.eventbridge#InternalException"
    | `ResourceNotFoundException _ -> "com.amazonaws.eventbridge#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_replay_request) -> [])
      ~input_serializer:(fun (request : describe_replay_request) ->
        Json_serializers.describe_replay_request_to_yojson request)
      ~shape_name:"AWSEvents.DescribeReplay" ~service
      ~output_deserializer:Json_deserializers.describe_replay_response_of_yojson ~error_deserializer

  let request context (request : describe_replay_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_replay_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeRule = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.eventbridge#InternalException"
    | `ResourceNotFoundException _ -> "com.amazonaws.eventbridge#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_rule_request) -> [])
      ~input_serializer:(fun (request : describe_rule_request) ->
        Json_serializers.describe_rule_request_to_yojson request)
      ~shape_name:"AWSEvents.DescribeRule" ~service
      ~output_deserializer:Json_deserializers.describe_rule_response_of_yojson ~error_deserializer

  let request context (request : describe_rule_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_rule_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisableRule = struct
  let error_to_string = function
    | `ConcurrentModificationException _ ->
        "com.amazonaws.eventbridge#ConcurrentModificationException"
    | `InternalException _ -> "com.amazonaws.eventbridge#InternalException"
    | `ManagedRuleException _ -> "com.amazonaws.eventbridge#ManagedRuleException"
    | `ResourceNotFoundException _ -> "com.amazonaws.eventbridge#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "ManagedRuleException" ->
          `ManagedRuleException (Json_deserializers.managed_rule_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : disable_rule_request) -> [])
      ~input_serializer:(fun (request : disable_rule_request) ->
        Json_serializers.disable_rule_request_to_yojson request)
      ~shape_name:"AWSEvents.DisableRule" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : disable_rule_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disable_rule_request) =
    Smaws_Lib.Direct.call context operation request
end

module EnableRule = struct
  let error_to_string = function
    | `ConcurrentModificationException _ ->
        "com.amazonaws.eventbridge#ConcurrentModificationException"
    | `InternalException _ -> "com.amazonaws.eventbridge#InternalException"
    | `ManagedRuleException _ -> "com.amazonaws.eventbridge#ManagedRuleException"
    | `ResourceNotFoundException _ -> "com.amazonaws.eventbridge#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "ManagedRuleException" ->
          `ManagedRuleException (Json_deserializers.managed_rule_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : enable_rule_request) -> [])
      ~input_serializer:(fun (request : enable_rule_request) ->
        Json_serializers.enable_rule_request_to_yojson request)
      ~shape_name:"AWSEvents.EnableRule" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : enable_rule_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : enable_rule_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListApiDestinations = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.eventbridge#InternalException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_api_destinations_request) -> [])
      ~input_serializer:(fun (request : list_api_destinations_request) ->
        Json_serializers.list_api_destinations_request_to_yojson request)
      ~shape_name:"AWSEvents.ListApiDestinations" ~service
      ~output_deserializer:Json_deserializers.list_api_destinations_response_of_yojson
      ~error_deserializer

  let request context (request : list_api_destinations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_api_destinations_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListArchives = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.eventbridge#InternalException"
    | `ResourceNotFoundException _ -> "com.amazonaws.eventbridge#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_archives_request) -> [])
      ~input_serializer:(fun (request : list_archives_request) ->
        Json_serializers.list_archives_request_to_yojson request)
      ~shape_name:"AWSEvents.ListArchives" ~service
      ~output_deserializer:Json_deserializers.list_archives_response_of_yojson ~error_deserializer

  let request context (request : list_archives_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_archives_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListConnections = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.eventbridge#InternalException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_connections_request) -> [])
      ~input_serializer:(fun (request : list_connections_request) ->
        Json_serializers.list_connections_request_to_yojson request)
      ~shape_name:"AWSEvents.ListConnections" ~service
      ~output_deserializer:Json_deserializers.list_connections_response_of_yojson
      ~error_deserializer

  let request context (request : list_connections_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_connections_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListEndpoints = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.eventbridge#InternalException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_endpoints_request) -> [])
      ~input_serializer:(fun (request : list_endpoints_request) ->
        Json_serializers.list_endpoints_request_to_yojson request)
      ~shape_name:"AWSEvents.ListEndpoints" ~service
      ~output_deserializer:Json_deserializers.list_endpoints_response_of_yojson ~error_deserializer

  let request context (request : list_endpoints_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_endpoints_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListEventBuses = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.eventbridge#InternalException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_event_buses_request) -> [])
      ~input_serializer:(fun (request : list_event_buses_request) ->
        Json_serializers.list_event_buses_request_to_yojson request)
      ~shape_name:"AWSEvents.ListEventBuses" ~service
      ~output_deserializer:Json_deserializers.list_event_buses_response_of_yojson
      ~error_deserializer

  let request context (request : list_event_buses_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_event_buses_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListEventSources = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.eventbridge#InternalException"
    | `OperationDisabledException _ -> "com.amazonaws.eventbridge#OperationDisabledException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "OperationDisabledException" ->
          `OperationDisabledException
            (Json_deserializers.operation_disabled_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_event_sources_request) -> [])
      ~input_serializer:(fun (request : list_event_sources_request) ->
        Json_serializers.list_event_sources_request_to_yojson request)
      ~shape_name:"AWSEvents.ListEventSources" ~service
      ~output_deserializer:Json_deserializers.list_event_sources_response_of_yojson
      ~error_deserializer

  let request context (request : list_event_sources_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_event_sources_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListPartnerEventSourceAccounts = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.eventbridge#InternalException"
    | `OperationDisabledException _ -> "com.amazonaws.eventbridge#OperationDisabledException"
    | `ResourceNotFoundException _ -> "com.amazonaws.eventbridge#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "OperationDisabledException" ->
          `OperationDisabledException
            (Json_deserializers.operation_disabled_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_partner_event_source_accounts_request) -> [])
      ~input_serializer:(fun (request : list_partner_event_source_accounts_request) ->
        Json_serializers.list_partner_event_source_accounts_request_to_yojson request)
      ~shape_name:"AWSEvents.ListPartnerEventSourceAccounts" ~service
      ~output_deserializer:Json_deserializers.list_partner_event_source_accounts_response_of_yojson
      ~error_deserializer

  let request context (request : list_partner_event_source_accounts_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_partner_event_source_accounts_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListPartnerEventSources = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.eventbridge#InternalException"
    | `OperationDisabledException _ -> "com.amazonaws.eventbridge#OperationDisabledException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "OperationDisabledException" ->
          `OperationDisabledException
            (Json_deserializers.operation_disabled_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_partner_event_sources_request) -> [])
      ~input_serializer:(fun (request : list_partner_event_sources_request) ->
        Json_serializers.list_partner_event_sources_request_to_yojson request)
      ~shape_name:"AWSEvents.ListPartnerEventSources" ~service
      ~output_deserializer:Json_deserializers.list_partner_event_sources_response_of_yojson
      ~error_deserializer

  let request context (request : list_partner_event_sources_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_partner_event_sources_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListReplays = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.eventbridge#InternalException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_replays_request) -> [])
      ~input_serializer:(fun (request : list_replays_request) ->
        Json_serializers.list_replays_request_to_yojson request)
      ~shape_name:"AWSEvents.ListReplays" ~service
      ~output_deserializer:Json_deserializers.list_replays_response_of_yojson ~error_deserializer

  let request context (request : list_replays_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_replays_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListRuleNamesByTarget = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.eventbridge#InternalException"
    | `ResourceNotFoundException _ -> "com.amazonaws.eventbridge#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_rule_names_by_target_request) -> [])
      ~input_serializer:(fun (request : list_rule_names_by_target_request) ->
        Json_serializers.list_rule_names_by_target_request_to_yojson request)
      ~shape_name:"AWSEvents.ListRuleNamesByTarget" ~service
      ~output_deserializer:Json_deserializers.list_rule_names_by_target_response_of_yojson
      ~error_deserializer

  let request context (request : list_rule_names_by_target_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_rule_names_by_target_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListRules = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.eventbridge#InternalException"
    | `ResourceNotFoundException _ -> "com.amazonaws.eventbridge#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_rules_request) -> [])
      ~input_serializer:(fun (request : list_rules_request) ->
        Json_serializers.list_rules_request_to_yojson request)
      ~shape_name:"AWSEvents.ListRules" ~service
      ~output_deserializer:Json_deserializers.list_rules_response_of_yojson ~error_deserializer

  let request context (request : list_rules_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_rules_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListTagsForResource = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.eventbridge#InternalException"
    | `ResourceNotFoundException _ -> "com.amazonaws.eventbridge#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_tags_for_resource_request) -> [])
      ~input_serializer:(fun (request : list_tags_for_resource_request) ->
        Json_serializers.list_tags_for_resource_request_to_yojson request)
      ~shape_name:"AWSEvents.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_response_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListTargetsByRule = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.eventbridge#InternalException"
    | `ResourceNotFoundException _ -> "com.amazonaws.eventbridge#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_targets_by_rule_request) -> [])
      ~input_serializer:(fun (request : list_targets_by_rule_request) ->
        Json_serializers.list_targets_by_rule_request_to_yojson request)
      ~shape_name:"AWSEvents.ListTargetsByRule" ~service
      ~output_deserializer:Json_deserializers.list_targets_by_rule_response_of_yojson
      ~error_deserializer

  let request context (request : list_targets_by_rule_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_targets_by_rule_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutEvents = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.eventbridge#InternalException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (request : put_events_request) ->
        List.filter_map Fun.id
          [ Option.map (fun v -> ("EndpointId", Smaws_Lib.Endpoints.String v)) request.endpoint_id ])
      ~input_serializer:(fun (request : put_events_request) ->
        Json_serializers.put_events_request_to_yojson request)
      ~shape_name:"AWSEvents.PutEvents" ~service
      ~output_deserializer:Json_deserializers.put_events_response_of_yojson ~error_deserializer

  let request context (request : put_events_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_events_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutPartnerEvents = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.eventbridge#InternalException"
    | `OperationDisabledException _ -> "com.amazonaws.eventbridge#OperationDisabledException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "OperationDisabledException" ->
          `OperationDisabledException
            (Json_deserializers.operation_disabled_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_partner_events_request) -> [])
      ~input_serializer:(fun (request : put_partner_events_request) ->
        Json_serializers.put_partner_events_request_to_yojson request)
      ~shape_name:"AWSEvents.PutPartnerEvents" ~service
      ~output_deserializer:Json_deserializers.put_partner_events_response_of_yojson
      ~error_deserializer

  let request context (request : put_partner_events_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_partner_events_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutPermission = struct
  let error_to_string = function
    | `ConcurrentModificationException _ ->
        "com.amazonaws.eventbridge#ConcurrentModificationException"
    | `InternalException _ -> "com.amazonaws.eventbridge#InternalException"
    | `OperationDisabledException _ -> "com.amazonaws.eventbridge#OperationDisabledException"
    | `PolicyLengthExceededException _ -> "com.amazonaws.eventbridge#PolicyLengthExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.eventbridge#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "OperationDisabledException" ->
          `OperationDisabledException
            (Json_deserializers.operation_disabled_exception_of_yojson tree path)
      | _, "PolicyLengthExceededException" ->
          `PolicyLengthExceededException
            (Json_deserializers.policy_length_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_permission_request) -> [])
      ~input_serializer:(fun (request : put_permission_request) ->
        Json_serializers.put_permission_request_to_yojson request)
      ~shape_name:"AWSEvents.PutPermission" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : put_permission_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_permission_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutRule = struct
  let error_to_string = function
    | `ConcurrentModificationException _ ->
        "com.amazonaws.eventbridge#ConcurrentModificationException"
    | `InternalException _ -> "com.amazonaws.eventbridge#InternalException"
    | `InvalidEventPatternException _ -> "com.amazonaws.eventbridge#InvalidEventPatternException"
    | `LimitExceededException _ -> "com.amazonaws.eventbridge#LimitExceededException"
    | `ManagedRuleException _ -> "com.amazonaws.eventbridge#ManagedRuleException"
    | `ResourceNotFoundException _ -> "com.amazonaws.eventbridge#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "InvalidEventPatternException" ->
          `InvalidEventPatternException
            (Json_deserializers.invalid_event_pattern_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ManagedRuleException" ->
          `ManagedRuleException (Json_deserializers.managed_rule_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_rule_request) -> [])
      ~input_serializer:(fun (request : put_rule_request) ->
        Json_serializers.put_rule_request_to_yojson request)
      ~shape_name:"AWSEvents.PutRule" ~service
      ~output_deserializer:Json_deserializers.put_rule_response_of_yojson ~error_deserializer

  let request context (request : put_rule_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_rule_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutTargets = struct
  let error_to_string = function
    | `ConcurrentModificationException _ ->
        "com.amazonaws.eventbridge#ConcurrentModificationException"
    | `InternalException _ -> "com.amazonaws.eventbridge#InternalException"
    | `LimitExceededException _ -> "com.amazonaws.eventbridge#LimitExceededException"
    | `ManagedRuleException _ -> "com.amazonaws.eventbridge#ManagedRuleException"
    | `ResourceNotFoundException _ -> "com.amazonaws.eventbridge#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ManagedRuleException" ->
          `ManagedRuleException (Json_deserializers.managed_rule_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_targets_request) -> [])
      ~input_serializer:(fun (request : put_targets_request) ->
        Json_serializers.put_targets_request_to_yojson request)
      ~shape_name:"AWSEvents.PutTargets" ~service
      ~output_deserializer:Json_deserializers.put_targets_response_of_yojson ~error_deserializer

  let request context (request : put_targets_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_targets_request) =
    Smaws_Lib.Direct.call context operation request
end

module RemovePermission = struct
  let error_to_string = function
    | `ConcurrentModificationException _ ->
        "com.amazonaws.eventbridge#ConcurrentModificationException"
    | `InternalException _ -> "com.amazonaws.eventbridge#InternalException"
    | `OperationDisabledException _ -> "com.amazonaws.eventbridge#OperationDisabledException"
    | `ResourceNotFoundException _ -> "com.amazonaws.eventbridge#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "OperationDisabledException" ->
          `OperationDisabledException
            (Json_deserializers.operation_disabled_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : remove_permission_request) -> [])
      ~input_serializer:(fun (request : remove_permission_request) ->
        Json_serializers.remove_permission_request_to_yojson request)
      ~shape_name:"AWSEvents.RemovePermission" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : remove_permission_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : remove_permission_request) =
    Smaws_Lib.Direct.call context operation request
end

module RemoveTargets = struct
  let error_to_string = function
    | `ConcurrentModificationException _ ->
        "com.amazonaws.eventbridge#ConcurrentModificationException"
    | `InternalException _ -> "com.amazonaws.eventbridge#InternalException"
    | `ManagedRuleException _ -> "com.amazonaws.eventbridge#ManagedRuleException"
    | `ResourceNotFoundException _ -> "com.amazonaws.eventbridge#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "ManagedRuleException" ->
          `ManagedRuleException (Json_deserializers.managed_rule_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : remove_targets_request) -> [])
      ~input_serializer:(fun (request : remove_targets_request) ->
        Json_serializers.remove_targets_request_to_yojson request)
      ~shape_name:"AWSEvents.RemoveTargets" ~service
      ~output_deserializer:Json_deserializers.remove_targets_response_of_yojson ~error_deserializer

  let request context (request : remove_targets_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : remove_targets_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartReplay = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.eventbridge#InternalException"
    | `InvalidEventPatternException _ -> "com.amazonaws.eventbridge#InvalidEventPatternException"
    | `LimitExceededException _ -> "com.amazonaws.eventbridge#LimitExceededException"
    | `ResourceAlreadyExistsException _ ->
        "com.amazonaws.eventbridge#ResourceAlreadyExistsException"
    | `ResourceNotFoundException _ -> "com.amazonaws.eventbridge#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "InvalidEventPatternException" ->
          `InvalidEventPatternException
            (Json_deserializers.invalid_event_pattern_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceAlreadyExistsException" ->
          `ResourceAlreadyExistsException
            (Json_deserializers.resource_already_exists_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_replay_request) -> [])
      ~input_serializer:(fun (request : start_replay_request) ->
        Json_serializers.start_replay_request_to_yojson request)
      ~shape_name:"AWSEvents.StartReplay" ~service
      ~output_deserializer:Json_deserializers.start_replay_response_of_yojson ~error_deserializer

  let request context (request : start_replay_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_replay_request) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  let error_to_string = function
    | `ConcurrentModificationException _ ->
        "com.amazonaws.eventbridge#ConcurrentModificationException"
    | `InternalException _ -> "com.amazonaws.eventbridge#InternalException"
    | `ManagedRuleException _ -> "com.amazonaws.eventbridge#ManagedRuleException"
    | `ResourceNotFoundException _ -> "com.amazonaws.eventbridge#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "ManagedRuleException" ->
          `ManagedRuleException (Json_deserializers.managed_rule_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : tag_resource_request) -> [])
      ~input_serializer:(fun (request : tag_resource_request) ->
        Json_serializers.tag_resource_request_to_yojson request)
      ~shape_name:"AWSEvents.TagResource" ~service
      ~output_deserializer:Json_deserializers.tag_resource_response_of_yojson ~error_deserializer

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module TestEventPattern = struct
  let error_to_string = function
    | `InternalException _ -> "com.amazonaws.eventbridge#InternalException"
    | `InvalidEventPatternException _ -> "com.amazonaws.eventbridge#InvalidEventPatternException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "InvalidEventPatternException" ->
          `InvalidEventPatternException
            (Json_deserializers.invalid_event_pattern_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : test_event_pattern_request) -> [])
      ~input_serializer:(fun (request : test_event_pattern_request) ->
        Json_serializers.test_event_pattern_request_to_yojson request)
      ~shape_name:"AWSEvents.TestEventPattern" ~service
      ~output_deserializer:Json_deserializers.test_event_pattern_response_of_yojson
      ~error_deserializer

  let request context (request : test_event_pattern_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : test_event_pattern_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  let error_to_string = function
    | `ConcurrentModificationException _ ->
        "com.amazonaws.eventbridge#ConcurrentModificationException"
    | `InternalException _ -> "com.amazonaws.eventbridge#InternalException"
    | `ManagedRuleException _ -> "com.amazonaws.eventbridge#ManagedRuleException"
    | `ResourceNotFoundException _ -> "com.amazonaws.eventbridge#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "ManagedRuleException" ->
          `ManagedRuleException (Json_deserializers.managed_rule_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : untag_resource_request) -> [])
      ~input_serializer:(fun (request : untag_resource_request) ->
        Json_serializers.untag_resource_request_to_yojson request)
      ~shape_name:"AWSEvents.UntagResource" ~service
      ~output_deserializer:Json_deserializers.untag_resource_response_of_yojson ~error_deserializer

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateApiDestination = struct
  let error_to_string = function
    | `ConcurrentModificationException _ ->
        "com.amazonaws.eventbridge#ConcurrentModificationException"
    | `InternalException _ -> "com.amazonaws.eventbridge#InternalException"
    | `LimitExceededException _ -> "com.amazonaws.eventbridge#LimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.eventbridge#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_api_destination_request) -> [])
      ~input_serializer:(fun (request : update_api_destination_request) ->
        Json_serializers.update_api_destination_request_to_yojson request)
      ~shape_name:"AWSEvents.UpdateApiDestination" ~service
      ~output_deserializer:Json_deserializers.update_api_destination_response_of_yojson
      ~error_deserializer

  let request context (request : update_api_destination_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_api_destination_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateArchive = struct
  let error_to_string = function
    | `ConcurrentModificationException _ ->
        "com.amazonaws.eventbridge#ConcurrentModificationException"
    | `InternalException _ -> "com.amazonaws.eventbridge#InternalException"
    | `InvalidEventPatternException _ -> "com.amazonaws.eventbridge#InvalidEventPatternException"
    | `LimitExceededException _ -> "com.amazonaws.eventbridge#LimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.eventbridge#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "InvalidEventPatternException" ->
          `InvalidEventPatternException
            (Json_deserializers.invalid_event_pattern_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_archive_request) -> [])
      ~input_serializer:(fun (request : update_archive_request) ->
        Json_serializers.update_archive_request_to_yojson request)
      ~shape_name:"AWSEvents.UpdateArchive" ~service
      ~output_deserializer:Json_deserializers.update_archive_response_of_yojson ~error_deserializer

  let request context (request : update_archive_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_archive_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateConnection = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.eventbridge#AccessDeniedException"
    | `ConcurrentModificationException _ ->
        "com.amazonaws.eventbridge#ConcurrentModificationException"
    | `InternalException _ -> "com.amazonaws.eventbridge#InternalException"
    | `LimitExceededException _ -> "com.amazonaws.eventbridge#LimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.eventbridge#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.eventbridge#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_connection_request) -> [])
      ~input_serializer:(fun (request : update_connection_request) ->
        Json_serializers.update_connection_request_to_yojson request)
      ~shape_name:"AWSEvents.UpdateConnection" ~service
      ~output_deserializer:Json_deserializers.update_connection_response_of_yojson
      ~error_deserializer

  let request context (request : update_connection_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_connection_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateEndpoint = struct
  let error_to_string = function
    | `ConcurrentModificationException _ ->
        "com.amazonaws.eventbridge#ConcurrentModificationException"
    | `InternalException _ -> "com.amazonaws.eventbridge#InternalException"
    | `ResourceNotFoundException _ -> "com.amazonaws.eventbridge#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_endpoint_request) -> [])
      ~input_serializer:(fun (request : update_endpoint_request) ->
        Json_serializers.update_endpoint_request_to_yojson request)
      ~shape_name:"AWSEvents.UpdateEndpoint" ~service
      ~output_deserializer:Json_deserializers.update_endpoint_response_of_yojson ~error_deserializer

  let request context (request : update_endpoint_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_endpoint_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateEventBus = struct
  let error_to_string = function
    | `ConcurrentModificationException _ ->
        "com.amazonaws.eventbridge#ConcurrentModificationException"
    | `InternalException _ -> "com.amazonaws.eventbridge#InternalException"
    | `OperationDisabledException _ -> "com.amazonaws.eventbridge#OperationDisabledException"
    | `ResourceNotFoundException _ -> "com.amazonaws.eventbridge#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "OperationDisabledException" ->
          `OperationDisabledException
            (Json_deserializers.operation_disabled_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_event_bus_request) -> [])
      ~input_serializer:(fun (request : update_event_bus_request) ->
        Json_serializers.update_event_bus_request_to_yojson request)
      ~shape_name:"AWSEvents.UpdateEventBus" ~service
      ~output_deserializer:Json_deserializers.update_event_bus_response_of_yojson
      ~error_deserializer

  let request context (request : update_event_bus_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_event_bus_request) =
    Smaws_Lib.Direct.call context operation request
end
