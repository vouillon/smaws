open Smaws_Lib.Json.SerializeHelpers
open Types

let user_arn_to_yojson = string_to_yojson
let environment_id_to_yojson = string_to_yojson
let environment_name_to_yojson = string_to_yojson
let environment_description_to_yojson = string_to_yojson

let managed_credentials_action_to_yojson (x : managed_credentials_action) =
  match x with
  | DISABLE -> `String "DISABLE"
  | ENABLE -> `String "ENABLE"
  | Unknown_value v -> `String v

let update_environment_request_to_yojson (x : update_environment_request) =
  assoc_to_yojson
    [
      ( "managedCredentialsAction",
        option_to_yojson managed_credentials_action_to_yojson x.managed_credentials_action );
      ("description", option_to_yojson environment_description_to_yojson x.description);
      ("name", option_to_yojson environment_name_to_yojson x.name);
      ("environmentId", Some (environment_id_to_yojson x.environment_id));
    ]

let permissions_to_yojson (x : permissions) =
  match x with
  | READ_ONLY -> `String "read-only"
  | READ_WRITE -> `String "read-write"
  | OWNER -> `String "owner"
  | Unknown_value v -> `String v

let string__to_yojson = string_to_yojson

let member_permissions_to_yojson (x : member_permissions) =
  match x with
  | READ_ONLY -> `String "read-only"
  | READ_WRITE -> `String "read-write"
  | Unknown_value v -> `String v

let update_environment_membership_request_to_yojson (x : update_environment_membership_request) =
  assoc_to_yojson
    [
      ("permissions", Some (member_permissions_to_yojson x.permissions));
      ("userArn", Some (user_arn_to_yojson x.user_arn));
      ("environmentId", Some (environment_id_to_yojson x.environment_id));
    ]

let environment_arn_to_yojson = string_to_yojson
let tag_key_to_yojson = string_to_yojson
let tag_key_list_to_yojson tree = list_to_yojson tag_key_to_yojson tree

let untag_resource_request_to_yojson (x : untag_resource_request) =
  assoc_to_yojson
    [
      ("TagKeys", Some (tag_key_list_to_yojson x.tag_keys));
      ("ResourceARN", Some (environment_arn_to_yojson x.resource_ar_n));
    ]

let tag_value_to_yojson = string_to_yojson

let tag_to_yojson (x : tag) =
  assoc_to_yojson
    [ ("Value", Some (tag_value_to_yojson x.value)); ("Key", Some (tag_key_to_yojson x.key)) ]

let tag_list_to_yojson tree = list_to_yojson tag_to_yojson tree

let tag_resource_request_to_yojson (x : tag_resource_request) =
  assoc_to_yojson
    [
      ("Tags", Some (tag_list_to_yojson x.tags));
      ("ResourceARN", Some (environment_arn_to_yojson x.resource_ar_n));
    ]

let subnet_id_to_yojson = string_to_yojson
let permissions_list_to_yojson tree = list_to_yojson permissions_to_yojson tree
let nullable_boolean_to_yojson = bool_to_yojson
let max_results_to_yojson = int_to_yojson

let list_tags_for_resource_request_to_yojson (x : list_tags_for_resource_request) =
  assoc_to_yojson [ ("ResourceARN", Some (environment_arn_to_yojson x.resource_ar_n)) ]

let list_environments_request_to_yojson (x : list_environments_request) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson string__to_yojson x.next_token);
    ]

let instance_type_to_yojson = string_to_yojson
let image_id_to_yojson = string_to_yojson

let connection_type_to_yojson (x : connection_type) =
  match x with
  | CONNECT_SSM -> `String "CONNECT_SSM"
  | CONNECT_SSH -> `String "CONNECT_SSH"
  | Unknown_value v -> `String v

let bounded_environment_id_list_to_yojson tree = list_to_yojson environment_id_to_yojson tree

let describe_environments_request_to_yojson (x : describe_environments_request) =
  assoc_to_yojson
    [ ("environmentIds", Some (bounded_environment_id_list_to_yojson x.environment_ids)) ]

let describe_environment_status_request_to_yojson (x : describe_environment_status_request) =
  assoc_to_yojson [ ("environmentId", Some (environment_id_to_yojson x.environment_id)) ]

let describe_environment_memberships_request_to_yojson
    (x : describe_environment_memberships_request) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson string__to_yojson x.next_token);
      ("permissions", option_to_yojson permissions_list_to_yojson x.permissions);
      ("environmentId", option_to_yojson environment_id_to_yojson x.environment_id);
      ("userArn", option_to_yojson user_arn_to_yojson x.user_arn);
    ]

let delete_environment_request_to_yojson (x : delete_environment_request) =
  assoc_to_yojson [ ("environmentId", Some (environment_id_to_yojson x.environment_id)) ]

let delete_environment_membership_request_to_yojson (x : delete_environment_membership_request) =
  assoc_to_yojson
    [
      ("userArn", Some (user_arn_to_yojson x.user_arn));
      ("environmentId", Some (environment_id_to_yojson x.environment_id));
    ]

let create_environment_membership_request_to_yojson (x : create_environment_membership_request) =
  assoc_to_yojson
    [
      ("permissions", Some (member_permissions_to_yojson x.permissions));
      ("userArn", Some (user_arn_to_yojson x.user_arn));
      ("environmentId", Some (environment_id_to_yojson x.environment_id));
    ]

let client_request_token_to_yojson = string_to_yojson
let automatic_stop_time_minutes_to_yojson = int_to_yojson

let create_environment_ec2_request_to_yojson (x : create_environment_ec2_request) =
  assoc_to_yojson
    [
      ("dryRun", option_to_yojson nullable_boolean_to_yojson x.dry_run);
      ("connectionType", option_to_yojson connection_type_to_yojson x.connection_type);
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ("ownerArn", option_to_yojson user_arn_to_yojson x.owner_arn);
      ( "automaticStopTimeMinutes",
        option_to_yojson automatic_stop_time_minutes_to_yojson x.automatic_stop_time_minutes );
      ("imageId", Some (image_id_to_yojson x.image_id));
      ("subnetId", option_to_yojson subnet_id_to_yojson x.subnet_id);
      ("instanceType", Some (instance_type_to_yojson x.instance_type));
      ("clientRequestToken", option_to_yojson client_request_token_to_yojson x.client_request_token);
      ("description", option_to_yojson environment_description_to_yojson x.description);
      ("name", Some (environment_name_to_yojson x.name));
    ]
