open Types
open Service_metadata

module Errors = struct
  type t =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidPaginationToken of invalid_pagination_token
    | `UnsupportedLocale of unsupported_locale
    | `ConcurrentModificationException of concurrent_modification_exception ]

  let error_to_string = function
    | `InvalidPaginationToken _ -> "com.amazonaws.health#InvalidPaginationToken"
    | `UnsupportedLocale _ -> "com.amazonaws.health#UnsupportedLocale"
    | `ConcurrentModificationException _ -> "com.amazonaws.health#ConcurrentModificationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidPaginationToken" ->
          `InvalidPaginationToken (Json_deserializers.invalid_pagination_token_of_yojson tree path)
      | _, "UnsupportedLocale" ->
          `UnsupportedLocale (Json_deserializers.unsupported_locale_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)
end

module DescribeAffectedAccountsForOrganization = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error | `InvalidPaginationToken of invalid_pagination_token ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_affected_accounts_for_organization_request) -> [])
      ~input_serializer:(fun (request : describe_affected_accounts_for_organization_request) ->
        Json_serializers.describe_affected_accounts_for_organization_request_to_yojson request)
      ~shape_name:"AWSHealth_20160804.DescribeAffectedAccountsForOrganization" ~service
      ~output_deserializer:
        Json_deserializers.describe_affected_accounts_for_organization_response_of_yojson
      ~error_deserializer

  let request context (request : describe_affected_accounts_for_organization_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_affected_accounts_for_organization_request)
      =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_affected_accounts_for_organization_request)
          (output : describe_affected_accounts_for_organization_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_affected_accounts_for_organization_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_affected_accounts_for_organization_response) =
    match output.affected_accounts with Some items -> items | None -> []
end

module DescribeAffectedEntities = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidPaginationToken of invalid_pagination_token
    | `UnsupportedLocale of unsupported_locale ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_affected_entities_request) -> [])
      ~input_serializer:(fun (request : describe_affected_entities_request) ->
        Json_serializers.describe_affected_entities_request_to_yojson request)
      ~shape_name:"AWSHealth_20160804.DescribeAffectedEntities" ~service
      ~output_deserializer:Json_deserializers.describe_affected_entities_response_of_yojson
      ~error_deserializer

  let request context (request : describe_affected_entities_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_affected_entities_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_affected_entities_request)
          (output : describe_affected_entities_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_affected_entities_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_affected_entities_response) =
    match output.entities with Some items -> items | None -> []
end

module DescribeAffectedEntitiesForOrganization = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidPaginationToken of invalid_pagination_token
    | `UnsupportedLocale of unsupported_locale ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_affected_entities_for_organization_request) -> [])
      ~input_serializer:(fun (request : describe_affected_entities_for_organization_request) ->
        Json_serializers.describe_affected_entities_for_organization_request_to_yojson request)
      ~shape_name:"AWSHealth_20160804.DescribeAffectedEntitiesForOrganization" ~service
      ~output_deserializer:
        Json_deserializers.describe_affected_entities_for_organization_response_of_yojson
      ~error_deserializer

  let request context (request : describe_affected_entities_for_organization_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_affected_entities_for_organization_request)
      =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_affected_entities_for_organization_request)
          (output : describe_affected_entities_for_organization_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_affected_entities_for_organization_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_affected_entities_for_organization_response) =
    match output.entities with Some items -> items | None -> []
end

module DescribeEntityAggregates = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_entity_aggregates_request) -> [])
      ~input_serializer:(fun (request : describe_entity_aggregates_request) ->
        Json_serializers.describe_entity_aggregates_request_to_yojson request)
      ~shape_name:"AWSHealth_20160804.DescribeEntityAggregates" ~service
      ~output_deserializer:Json_deserializers.describe_entity_aggregates_response_of_yojson
      ~error_deserializer

  let request context (request : describe_entity_aggregates_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_entity_aggregates_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeEntityAggregatesForOrganization = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_entity_aggregates_for_organization_request) -> [])
      ~input_serializer:(fun (request : describe_entity_aggregates_for_organization_request) ->
        Json_serializers.describe_entity_aggregates_for_organization_request_to_yojson request)
      ~shape_name:"AWSHealth_20160804.DescribeEntityAggregatesForOrganization" ~service
      ~output_deserializer:
        Json_deserializers.describe_entity_aggregates_for_organization_response_of_yojson
      ~error_deserializer

  let request context (request : describe_entity_aggregates_for_organization_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_entity_aggregates_for_organization_request)
      =
    Smaws_Lib.Direct.call context operation request
end

module DescribeEventAggregates = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error | `InvalidPaginationToken of invalid_pagination_token ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_event_aggregates_request) -> [])
      ~input_serializer:(fun (request : describe_event_aggregates_request) ->
        Json_serializers.describe_event_aggregates_request_to_yojson request)
      ~shape_name:"AWSHealth_20160804.DescribeEventAggregates" ~service
      ~output_deserializer:Json_deserializers.describe_event_aggregates_response_of_yojson
      ~error_deserializer

  let request context (request : describe_event_aggregates_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_event_aggregates_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_event_aggregates_request)
          (output : describe_event_aggregates_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_event_aggregates_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_event_aggregates_response) =
    match output.event_aggregates with Some items -> items | None -> []
end

module DescribeEventDetails = struct
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `UnsupportedLocale of unsupported_locale ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_event_details_request) -> [])
      ~input_serializer:(fun (request : describe_event_details_request) ->
        Json_serializers.describe_event_details_request_to_yojson request)
      ~shape_name:"AWSHealth_20160804.DescribeEventDetails" ~service
      ~output_deserializer:Json_deserializers.describe_event_details_response_of_yojson
      ~error_deserializer

  let request context (request : describe_event_details_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_event_details_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeEventDetailsForOrganization = struct
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `UnsupportedLocale of unsupported_locale ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_event_details_for_organization_request) -> [])
      ~input_serializer:(fun (request : describe_event_details_for_organization_request) ->
        Json_serializers.describe_event_details_for_organization_request_to_yojson request)
      ~shape_name:"AWSHealth_20160804.DescribeEventDetailsForOrganization" ~service
      ~output_deserializer:
        Json_deserializers.describe_event_details_for_organization_response_of_yojson
      ~error_deserializer

  let request context (request : describe_event_details_for_organization_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_event_details_for_organization_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeEventTypes = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidPaginationToken of invalid_pagination_token
    | `UnsupportedLocale of unsupported_locale ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_event_types_request) -> [])
      ~input_serializer:(fun (request : describe_event_types_request) ->
        Json_serializers.describe_event_types_request_to_yojson request)
      ~shape_name:"AWSHealth_20160804.DescribeEventTypes" ~service
      ~output_deserializer:Json_deserializers.describe_event_types_response_of_yojson
      ~error_deserializer

  let request context (request : describe_event_types_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_event_types_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_event_types_request) (output : describe_event_types_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_event_types_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_event_types_response) =
    match output.event_types with Some items -> items | None -> []
end

module DescribeEvents = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidPaginationToken of invalid_pagination_token
    | `UnsupportedLocale of unsupported_locale ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_events_request) -> [])
      ~input_serializer:(fun (request : describe_events_request) ->
        Json_serializers.describe_events_request_to_yojson request)
      ~shape_name:"AWSHealth_20160804.DescribeEvents" ~service
      ~output_deserializer:Json_deserializers.describe_events_response_of_yojson ~error_deserializer

  let request context (request : describe_events_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_events_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_events_request) (output : describe_events_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_events_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_events_response) =
    match output.events with Some items -> items | None -> []
end

module DescribeEventsForOrganization = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidPaginationToken of invalid_pagination_token
    | `UnsupportedLocale of unsupported_locale ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_events_for_organization_request) -> [])
      ~input_serializer:(fun (request : describe_events_for_organization_request) ->
        Json_serializers.describe_events_for_organization_request_to_yojson request)
      ~shape_name:"AWSHealth_20160804.DescribeEventsForOrganization" ~service
      ~output_deserializer:Json_deserializers.describe_events_for_organization_response_of_yojson
      ~error_deserializer

  let request context (request : describe_events_for_organization_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_events_for_organization_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_events_for_organization_request)
          (output : describe_events_for_organization_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_events_for_organization_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_events_for_organization_response) =
    match output.events with Some items -> items | None -> []
end

module DescribeHealthServiceStatusForOrganization = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : Smaws_Lib.Smithy_api.Types.unit_) -> [])
      ~input_serializer:(fun (request : Smaws_Lib.Smithy_api.Types.unit_) ->
        Smaws_Lib.Smithy_api.Json_serializers.unit__to_yojson request)
      ~shape_name:"AWSHealth_20160804.DescribeHealthServiceStatusForOrganization" ~service
      ~output_deserializer:
        Json_deserializers.describe_health_service_status_for_organization_response_of_yojson
      ~error_deserializer

  let request context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.call context operation request
end

module DisableHealthServiceAccessForOrganization = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConcurrentModificationException of concurrent_modification_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : Smaws_Lib.Smithy_api.Types.unit_) -> [])
      ~input_serializer:(fun (request : Smaws_Lib.Smithy_api.Types.unit_) ->
        Smaws_Lib.Smithy_api.Json_serializers.unit__to_yojson request)
      ~shape_name:"AWSHealth_20160804.DisableHealthServiceAccessForOrganization" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.call context operation request
end

module EnableHealthServiceAccessForOrganization = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConcurrentModificationException of concurrent_modification_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : Smaws_Lib.Smithy_api.Types.unit_) -> [])
      ~input_serializer:(fun (request : Smaws_Lib.Smithy_api.Types.unit_) ->
        Smaws_Lib.Smithy_api.Json_serializers.unit__to_yojson request)
      ~shape_name:"AWSHealth_20160804.EnableHealthServiceAccessForOrganization" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.call context operation request
end
