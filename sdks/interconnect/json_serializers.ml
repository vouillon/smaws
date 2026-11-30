open Smaws_Lib.Json.SerializeHelpers
open Types

let connection_id_to_yojson = string_to_yojson
let amazon_resource_name_to_yojson = string_to_yojson
let connection_description_to_yojson = string_to_yojson
let connection_bandwidth_to_yojson = string_to_yojson
let direct_connect_gateway_attach_point_to_yojson = string_to_yojson

let attach_point_to_yojson (x : attach_point) =
  match x with
  | Arn arg -> assoc_to_yojson [ ("arn", Some (amazon_resource_name_to_yojson arg)) ]
  | DirectConnectGateway arg ->
      assoc_to_yojson
        [ ("directConnectGateway", Some (direct_connect_gateway_attach_point_to_yojson arg)) ]
  | Unknown_value _ -> Stdlib.invalid_arg "attach_point: Unknown_value has no value to serialise"

let environment_id_to_yojson = string_to_yojson
let cloud_service_provider_to_yojson = string_to_yojson
let last_mile_provider_to_yojson = string_to_yojson

let provider_to_yojson (x : provider) =
  match x with
  | LastMileProvider arg ->
      assoc_to_yojson [ ("lastMileProvider", Some (last_mile_provider_to_yojson arg)) ]
  | CloudServiceProvider arg ->
      assoc_to_yojson [ ("cloudServiceProvider", Some (cloud_service_provider_to_yojson arg)) ]
  | Unknown_value _ -> Stdlib.invalid_arg "provider: Unknown_value has no value to serialise"

let location_to_yojson = string_to_yojson

let connection_state_to_yojson (x : connection_state) =
  match x with
  | UPDATING -> `String "updating"
  | FAILED -> `String "failed"
  | DELETED -> `String "deleted"
  | DELETING -> `String "deleting"
  | DOWN -> `String "down"
  | PENDING -> `String "pending"
  | REQUESTED -> `String "requested"
  | AVAILABLE -> `String "available"
  | Unknown_value v -> `String v

let activation_key_to_yojson = string_to_yojson
let tag_value_to_yojson = string_to_yojson
let tag_key_to_yojson = string_to_yojson
let tag_map_to_yojson tree = map_to_yojson tag_key_to_yojson tag_value_to_yojson tree

let update_connection_request_to_yojson (x : update_connection_request) =
  assoc_to_yojson
    [
      ( "clientToken",
        Some
          (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("bandwidth", option_to_yojson connection_bandwidth_to_yojson x.bandwidth);
      ("description", option_to_yojson connection_description_to_yojson x.description);
      ("identifier", Some (connection_id_to_yojson x.identifier));
    ]

let tag_key_list_to_yojson tree = list_to_yojson tag_key_to_yojson tree

let untag_resource_request_to_yojson (x : untag_resource_request) =
  assoc_to_yojson
    [
      ("tagKeys", Some (tag_key_list_to_yojson x.tag_keys));
      ("arn", Some (amazon_resource_name_to_yojson x.arn));
    ]

let tag_resource_request_to_yojson (x : tag_resource_request) =
  assoc_to_yojson
    [
      ("tags", Some (tag_map_to_yojson x.tags)); ("arn", Some (amazon_resource_name_to_yojson x.arn));
    ]

let remote_owner_account_to_yojson = string_to_yojson

let remote_account_identifier_to_yojson (x : remote_account_identifier) =
  match x with
  | Identifier arg -> assoc_to_yojson [ ("identifier", Some (remote_owner_account_to_yojson arg)) ]
  | Unknown_value _ ->
      Stdlib.invalid_arg "remote_account_identifier: Unknown_value has no value to serialise"

let next_token_to_yojson = string_to_yojson
let max_results_to_yojson = int_to_yojson

let list_tags_for_resource_request_to_yojson (x : list_tags_for_resource_request) =
  assoc_to_yojson [ ("arn", Some (amazon_resource_name_to_yojson x.arn)) ]

let list_environments_request_to_yojson (x : list_environments_request) =
  assoc_to_yojson
    [
      ("location", option_to_yojson location_to_yojson x.location);
      ("provider", option_to_yojson provider_to_yojson x.provider);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
    ]

let list_connections_request_to_yojson (x : list_connections_request) =
  assoc_to_yojson
    [
      ("attachPoint", option_to_yojson attach_point_to_yojson x.attach_point);
      ("provider", option_to_yojson provider_to_yojson x.provider);
      ("environmentId", option_to_yojson environment_id_to_yojson x.environment_id);
      ("state", option_to_yojson connection_state_to_yojson x.state);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
    ]

let list_attach_points_request_to_yojson (x : list_attach_points_request) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("environmentId", Some (environment_id_to_yojson x.environment_id));
    ]

let get_environment_request_to_yojson (x : get_environment_request) =
  assoc_to_yojson [ ("id", Some (environment_id_to_yojson x.id)) ]

let delete_connection_request_to_yojson (x : delete_connection_request) =
  assoc_to_yojson
    [
      ( "clientToken",
        Some
          (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("identifier", Some (connection_id_to_yojson x.identifier));
    ]

let get_connection_request_to_yojson (x : get_connection_request) =
  assoc_to_yojson [ ("identifier", Some (connection_id_to_yojson x.identifier)) ]

let create_connection_request_to_yojson (x : create_connection_request) =
  assoc_to_yojson
    [
      ( "clientToken",
        Some
          (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("tags", option_to_yojson tag_map_to_yojson x.tags);
      ("remoteAccount", option_to_yojson remote_account_identifier_to_yojson x.remote_account);
      ("environmentId", Some (environment_id_to_yojson x.environment_id));
      ("attachPoint", Some (attach_point_to_yojson x.attach_point));
      ("bandwidth", Some (connection_bandwidth_to_yojson x.bandwidth));
      ("description", option_to_yojson connection_description_to_yojson x.description);
    ]

let describe_connection_proposal_request_to_yojson (x : describe_connection_proposal_request) =
  assoc_to_yojson [ ("activationKey", Some (activation_key_to_yojson x.activation_key)) ]

let accept_connection_proposal_request_to_yojson (x : accept_connection_proposal_request) =
  assoc_to_yojson
    [
      ( "clientToken",
        Some
          (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("tags", option_to_yojson tag_map_to_yojson x.tags);
      ("description", option_to_yojson connection_description_to_yojson x.description);
      ("activationKey", Some (activation_key_to_yojson x.activation_key));
      ("attachPoint", Some (attach_point_to_yojson x.attach_point));
    ]
