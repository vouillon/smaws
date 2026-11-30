open Smaws_Lib.Json.SerializeHelpers
open Types

let type_name_to_yojson = string_to_yojson
let identifier_to_yojson = string_to_yojson
let request_token_to_yojson = string_to_yojson

let operation_to_yojson (x : operation) =
  match x with
  | CREATE -> `String "CREATE"
  | DELETE -> `String "DELETE"
  | UPDATE -> `String "UPDATE"
  | Unknown_value v -> `String v

let operation_status_to_yojson (x : operation_status) =
  match x with
  | PENDING -> `String "PENDING"
  | IN_PROGRESS -> `String "IN_PROGRESS"
  | SUCCESS -> `String "SUCCESS"
  | FAILED -> `String "FAILED"
  | CANCEL_IN_PROGRESS -> `String "CANCEL_IN_PROGRESS"
  | CANCEL_COMPLETE -> `String "CANCEL_COMPLETE"
  | Unknown_value v -> `String v

let properties_to_yojson = string_to_yojson
let type_version_id_to_yojson = string_to_yojson
let role_arn_to_yojson = string_to_yojson
let client_token_to_yojson = string_to_yojson
let patch_document_to_yojson = string_to_yojson

let update_resource_input_to_yojson (x : update_resource_input) =
  assoc_to_yojson
    [
      ("PatchDocument", Some (patch_document_to_yojson x.patch_document));
      ("Identifier", Some (identifier_to_yojson x.identifier));
      ( "ClientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("RoleArn", option_to_yojson role_arn_to_yojson x.role_arn);
      ("TypeVersionId", option_to_yojson type_version_id_to_yojson x.type_version_id);
      ("TypeName", Some (type_name_to_yojson x.type_name));
    ]

let operations_to_yojson tree = list_to_yojson operation_to_yojson tree
let operation_statuses_to_yojson tree = list_to_yojson operation_status_to_yojson tree

let resource_request_status_filter_to_yojson (x : resource_request_status_filter) =
  assoc_to_yojson
    [
      ("OperationStatuses", option_to_yojson operation_statuses_to_yojson x.operation_statuses);
      ("Operations", option_to_yojson operations_to_yojson x.operations);
    ]

let next_token_to_yojson = string_to_yojson
let max_results_to_yojson = int_to_yojson
let handler_next_token_to_yojson = string_to_yojson

let list_resources_input_to_yojson (x : list_resources_input) =
  assoc_to_yojson
    [
      ("ResourceModel", option_to_yojson properties_to_yojson x.resource_model);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson handler_next_token_to_yojson x.next_token);
      ("RoleArn", option_to_yojson role_arn_to_yojson x.role_arn);
      ("TypeVersionId", option_to_yojson type_version_id_to_yojson x.type_version_id);
      ("TypeName", Some (type_name_to_yojson x.type_name));
    ]

let list_resource_requests_input_to_yojson (x : list_resource_requests_input) =
  assoc_to_yojson
    [
      ( "ResourceRequestStatusFilter",
        option_to_yojson resource_request_status_filter_to_yojson x.resource_request_status_filter
      );
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
    ]

let get_resource_request_status_input_to_yojson (x : get_resource_request_status_input) =
  assoc_to_yojson [ ("RequestToken", Some (request_token_to_yojson x.request_token)) ]

let get_resource_input_to_yojson (x : get_resource_input) =
  assoc_to_yojson
    [
      ("Identifier", Some (identifier_to_yojson x.identifier));
      ("RoleArn", option_to_yojson role_arn_to_yojson x.role_arn);
      ("TypeVersionId", option_to_yojson type_version_id_to_yojson x.type_version_id);
      ("TypeName", Some (type_name_to_yojson x.type_name));
    ]

let delete_resource_input_to_yojson (x : delete_resource_input) =
  assoc_to_yojson
    [
      ("Identifier", Some (identifier_to_yojson x.identifier));
      ( "ClientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("RoleArn", option_to_yojson role_arn_to_yojson x.role_arn);
      ("TypeVersionId", option_to_yojson type_version_id_to_yojson x.type_version_id);
      ("TypeName", Some (type_name_to_yojson x.type_name));
    ]

let create_resource_input_to_yojson (x : create_resource_input) =
  assoc_to_yojson
    [
      ("DesiredState", Some (properties_to_yojson x.desired_state));
      ( "ClientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("RoleArn", option_to_yojson role_arn_to_yojson x.role_arn);
      ("TypeVersionId", option_to_yojson type_version_id_to_yojson x.type_version_id);
      ("TypeName", Some (type_name_to_yojson x.type_name));
    ]

let cancel_resource_request_input_to_yojson (x : cancel_resource_request_input) =
  assoc_to_yojson [ ("RequestToken", Some (request_token_to_yojson x.request_token)) ]
