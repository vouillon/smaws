open Types
open Service_metadata

module DescribeAffectedAccountsForOrganization = struct
  let error_to_string = function
    | `InvalidPaginationToken _ -> "com.amazonaws.health#InvalidPaginationToken"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidPaginationToken" ->
          `InvalidPaginationToken (Json_deserializers.invalid_pagination_token_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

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
end

module DescribeAffectedEntities = struct
  let error_to_string = function
    | `InvalidPaginationToken _ -> "com.amazonaws.health#InvalidPaginationToken"
    | `UnsupportedLocale _ -> "com.amazonaws.health#UnsupportedLocale"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidPaginationToken" ->
          `InvalidPaginationToken (Json_deserializers.invalid_pagination_token_of_yojson tree path)
      | _, "UnsupportedLocale" ->
          `UnsupportedLocale (Json_deserializers.unsupported_locale_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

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
end

module DescribeAffectedEntitiesForOrganization = struct
  let error_to_string = function
    | `InvalidPaginationToken _ -> "com.amazonaws.health#InvalidPaginationToken"
    | `UnsupportedLocale _ -> "com.amazonaws.health#UnsupportedLocale"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidPaginationToken" ->
          `InvalidPaginationToken (Json_deserializers.invalid_pagination_token_of_yojson tree path)
      | _, "UnsupportedLocale" ->
          `UnsupportedLocale (Json_deserializers.unsupported_locale_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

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
end

module DescribeEntityAggregates = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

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
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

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
  let error_to_string = function
    | `InvalidPaginationToken _ -> "com.amazonaws.health#InvalidPaginationToken"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidPaginationToken" ->
          `InvalidPaginationToken (Json_deserializers.invalid_pagination_token_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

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
end

module DescribeEventDetails = struct
  let error_to_string = function
    | `UnsupportedLocale _ -> "com.amazonaws.health#UnsupportedLocale"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "UnsupportedLocale" ->
          `UnsupportedLocale (Json_deserializers.unsupported_locale_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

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
  let error_to_string = function
    | `UnsupportedLocale _ -> "com.amazonaws.health#UnsupportedLocale"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "UnsupportedLocale" ->
          `UnsupportedLocale (Json_deserializers.unsupported_locale_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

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
  let error_to_string = function
    | `InvalidPaginationToken _ -> "com.amazonaws.health#InvalidPaginationToken"
    | `UnsupportedLocale _ -> "com.amazonaws.health#UnsupportedLocale"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidPaginationToken" ->
          `InvalidPaginationToken (Json_deserializers.invalid_pagination_token_of_yojson tree path)
      | _, "UnsupportedLocale" ->
          `UnsupportedLocale (Json_deserializers.unsupported_locale_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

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
end

module DescribeEvents = struct
  let error_to_string = function
    | `InvalidPaginationToken _ -> "com.amazonaws.health#InvalidPaginationToken"
    | `UnsupportedLocale _ -> "com.amazonaws.health#UnsupportedLocale"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidPaginationToken" ->
          `InvalidPaginationToken (Json_deserializers.invalid_pagination_token_of_yojson tree path)
      | _, "UnsupportedLocale" ->
          `UnsupportedLocale (Json_deserializers.unsupported_locale_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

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
end

module DescribeEventsForOrganization = struct
  let error_to_string = function
    | `InvalidPaginationToken _ -> "com.amazonaws.health#InvalidPaginationToken"
    | `UnsupportedLocale _ -> "com.amazonaws.health#UnsupportedLocale"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidPaginationToken" ->
          `InvalidPaginationToken (Json_deserializers.invalid_pagination_token_of_yojson tree path)
      | _, "UnsupportedLocale" ->
          `UnsupportedLocale (Json_deserializers.unsupported_locale_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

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
end

module DescribeHealthServiceStatusForOrganization = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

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
  let error_to_string = function
    | `ConcurrentModificationException _ -> "com.amazonaws.health#ConcurrentModificationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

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
  let error_to_string = function
    | `ConcurrentModificationException _ -> "com.amazonaws.health#ConcurrentModificationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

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
