open Smaws_Lib.Json.SerializeHelpers
open Types

let responsibility_transfer_name_to_yojson = string_to_yojson
let responsibility_transfer_id_to_yojson = string_to_yojson

let responsibility_transfer_type_to_yojson (x : responsibility_transfer_type) =
  match x with BILLING -> `String "BILLING" | Unknown_value v -> `String v

let account_id_to_yojson = string_to_yojson
let email_to_yojson = string_to_yojson
let timestamp_to_yojson = timestamp_epoch_seconds_to_yojson
let handshake_id_to_yojson = string_to_yojson

let update_responsibility_transfer_request_to_yojson (x : update_responsibility_transfer_request) =
  assoc_to_yojson
    [
      ("Name", Some (responsibility_transfer_name_to_yojson x.name));
      ("Id", Some (responsibility_transfer_id_to_yojson x.id));
    ]

let policy_id_to_yojson = string_to_yojson
let policy_name_to_yojson = string_to_yojson
let policy_description_to_yojson = string_to_yojson

let policy_type_to_yojson (x : policy_type) =
  match x with
  | NETWORK_SECURITY_DIRECTOR_POLICY -> `String "NETWORK_SECURITY_DIRECTOR_POLICY"
  | S3_POLICY -> `String "S3_POLICY"
  | BEDROCK_POLICY -> `String "BEDROCK_POLICY"
  | UPGRADE_ROLLOUT_POLICY -> `String "UPGRADE_ROLLOUT_POLICY"
  | INSPECTOR_POLICY -> `String "INSPECTOR_POLICY"
  | SECURITYHUB_POLICY -> `String "SECURITYHUB_POLICY"
  | DECLARATIVE_POLICY_EC2 -> `String "DECLARATIVE_POLICY_EC2"
  | CHATBOT_POLICY -> `String "CHATBOT_POLICY"
  | AISERVICES_OPT_OUT_POLICY -> `String "AISERVICES_OPT_OUT_POLICY"
  | BACKUP_POLICY -> `String "BACKUP_POLICY"
  | TAG_POLICY -> `String "TAG_POLICY"
  | RESOURCE_CONTROL_POLICY -> `String "RESOURCE_CONTROL_POLICY"
  | SERVICE_CONTROL_POLICY -> `String "SERVICE_CONTROL_POLICY"
  | Unknown_value v -> `String v

let policy_content_to_yojson = string_to_yojson

let update_policy_request_to_yojson (x : update_policy_request) =
  assoc_to_yojson
    [
      ("Content", option_to_yojson policy_content_to_yojson x.content);
      ("Description", option_to_yojson policy_description_to_yojson x.description);
      ("Name", option_to_yojson policy_name_to_yojson x.name);
      ("PolicyId", Some (policy_id_to_yojson x.policy_id));
    ]

let organizational_unit_id_to_yojson = string_to_yojson
let organizational_unit_name_to_yojson = string_to_yojson

let update_organizational_unit_request_to_yojson (x : update_organizational_unit_request) =
  assoc_to_yojson
    [
      ("Name", option_to_yojson organizational_unit_name_to_yojson x.name);
      ("OrganizationalUnitId", Some (organizational_unit_id_to_yojson x.organizational_unit_id));
    ]

let taggable_resource_id_to_yojson = string_to_yojson
let tag_key_to_yojson = string_to_yojson
let tag_keys_to_yojson tree = list_to_yojson tag_key_to_yojson tree

let untag_resource_request_to_yojson (x : untag_resource_request) =
  assoc_to_yojson
    [
      ("TagKeys", Some (tag_keys_to_yojson x.tag_keys));
      ("ResourceId", Some (taggable_resource_id_to_yojson x.resource_id));
    ]

let terminate_responsibility_transfer_request_to_yojson
    (x : terminate_responsibility_transfer_request) =
  assoc_to_yojson
    [
      ("EndTimestamp", option_to_yojson timestamp_to_yojson x.end_timestamp);
      ("Id", Some (responsibility_transfer_id_to_yojson x.id));
    ]

let tag_value_to_yojson = string_to_yojson

let tag_to_yojson (x : tag) =
  assoc_to_yojson
    [ ("Value", Some (tag_value_to_yojson x.value)); ("Key", Some (tag_key_to_yojson x.key)) ]

let tags_to_yojson tree = list_to_yojson tag_to_yojson tree

let tag_resource_request_to_yojson (x : tag_resource_request) =
  assoc_to_yojson
    [
      ("Tags", Some (tags_to_yojson x.tags));
      ("ResourceId", Some (taggable_resource_id_to_yojson x.resource_id));
    ]

let service_principal_to_yojson = string_to_yojson
let root_id_to_yojson = string_to_yojson
let role_name_to_yojson = string_to_yojson
let resource_policy_content_to_yojson = string_to_yojson

let remove_account_from_organization_request_to_yojson
    (x : remove_account_from_organization_request) =
  assoc_to_yojson [ ("AccountId", Some (account_id_to_yojson x.account_id)) ]

let register_delegated_administrator_request_to_yojson
    (x : register_delegated_administrator_request) =
  assoc_to_yojson
    [
      ("ServicePrincipal", Some (service_principal_to_yojson x.service_principal));
      ("AccountId", Some (account_id_to_yojson x.account_id));
    ]

let put_resource_policy_request_to_yojson (x : put_resource_policy_request) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tags_to_yojson x.tags);
      ("Content", Some (resource_policy_content_to_yojson x.content));
    ]

let policy_target_id_to_yojson = string_to_yojson
let parent_id_to_yojson = string_to_yojson

let organization_feature_set_to_yojson (x : organization_feature_set) =
  match x with
  | CONSOLIDATED_BILLING -> `String "CONSOLIDATED_BILLING"
  | ALL -> `String "ALL"
  | Unknown_value v -> `String v

let next_token_to_yojson = string_to_yojson

let move_account_request_to_yojson (x : move_account_request) =
  assoc_to_yojson
    [
      ("DestinationParentId", Some (parent_id_to_yojson x.destination_parent_id));
      ("SourceParentId", Some (parent_id_to_yojson x.source_parent_id));
      ("AccountId", Some (account_id_to_yojson x.account_id));
    ]

let max_results_to_yojson = int_to_yojson

let list_targets_for_policy_request_to_yojson (x : list_targets_for_policy_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("PolicyId", Some (policy_id_to_yojson x.policy_id));
    ]

let list_tags_for_resource_request_to_yojson (x : list_tags_for_resource_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("ResourceId", Some (taggable_resource_id_to_yojson x.resource_id));
    ]

let list_roots_request_to_yojson (x : list_roots_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
    ]

let list_policies_request_to_yojson (x : list_policies_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("Filter", Some (policy_type_to_yojson x.filter));
    ]

let list_policies_for_target_request_to_yojson (x : list_policies_for_target_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("Filter", Some (policy_type_to_yojson x.filter));
      ("TargetId", Some (policy_target_id_to_yojson x.target_id));
    ]

let child_id_to_yojson = string_to_yojson

let list_parents_request_to_yojson (x : list_parents_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("ChildId", Some (child_id_to_yojson x.child_id));
    ]

let list_outbound_responsibility_transfers_request_to_yojson
    (x : list_outbound_responsibility_transfers_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("Type", Some (responsibility_transfer_type_to_yojson x.type_));
    ]

let list_organizational_units_for_parent_request_to_yojson
    (x : list_organizational_units_for_parent_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("ParentId", Some (parent_id_to_yojson x.parent_id));
    ]

let list_inbound_responsibility_transfers_request_to_yojson
    (x : list_inbound_responsibility_transfers_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("Id", option_to_yojson responsibility_transfer_id_to_yojson x.id);
      ("Type", Some (responsibility_transfer_type_to_yojson x.type_));
    ]

let handshake_party_id_to_yojson = string_to_yojson

let handshake_party_type_to_yojson (x : handshake_party_type) =
  match x with
  | EMAIL -> `String "EMAIL"
  | ORGANIZATION -> `String "ORGANIZATION"
  | ACCOUNT -> `String "ACCOUNT"
  | Unknown_value v -> `String v

let handshake_party_to_yojson (x : handshake_party) =
  assoc_to_yojson
    [
      ("Type", Some (handshake_party_type_to_yojson x.type_));
      ("Id", Some (handshake_party_id_to_yojson x.id));
    ]

let action_type_to_yojson (x : action_type) =
  match x with
  | TRANSFER_RESPONSIBILITY -> `String "TRANSFER_RESPONSIBILITY"
  | ADD_ORGANIZATIONS_SERVICE_LINKED_ROLE -> `String "ADD_ORGANIZATIONS_SERVICE_LINKED_ROLE"
  | APPROVE_ALL_FEATURES -> `String "APPROVE_ALL_FEATURES"
  | ENABLE_ALL_FEATURES -> `String "ENABLE_ALL_FEATURES"
  | INVITE_ACCOUNT_TO_ORGANIZATION -> `String "INVITE"
  | Unknown_value v -> `String v

let handshake_filter_to_yojson (x : handshake_filter) =
  assoc_to_yojson
    [
      ("ParentHandshakeId", option_to_yojson handshake_id_to_yojson x.parent_handshake_id);
      ("ActionType", option_to_yojson action_type_to_yojson x.action_type);
    ]

let list_handshakes_for_organization_request_to_yojson
    (x : list_handshakes_for_organization_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("Filter", option_to_yojson handshake_filter_to_yojson x.filter);
    ]

let list_handshakes_for_account_request_to_yojson (x : list_handshakes_for_account_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("Filter", option_to_yojson handshake_filter_to_yojson x.filter);
    ]

let effective_policy_type_to_yojson (x : effective_policy_type) =
  match x with
  | NETWORK_SECURITY_DIRECTOR_POLICY -> `String "NETWORK_SECURITY_DIRECTOR_POLICY"
  | S3_POLICY -> `String "S3_POLICY"
  | BEDROCK_POLICY -> `String "BEDROCK_POLICY"
  | UPGRADE_ROLLOUT_POLICY -> `String "UPGRADE_ROLLOUT_POLICY"
  | INSPECTOR_POLICY -> `String "INSPECTOR_POLICY"
  | SECURITYHUB_POLICY -> `String "SECURITYHUB_POLICY"
  | DECLARATIVE_POLICY_EC2 -> `String "DECLARATIVE_POLICY_EC2"
  | CHATBOT_POLICY -> `String "CHATBOT_POLICY"
  | AISERVICES_OPT_OUT_POLICY -> `String "AISERVICES_OPT_OUT_POLICY"
  | BACKUP_POLICY -> `String "BACKUP_POLICY"
  | TAG_POLICY -> `String "TAG_POLICY"
  | Unknown_value v -> `String v

let list_effective_policy_validation_errors_request_to_yojson
    (x : list_effective_policy_validation_errors_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("PolicyType", Some (effective_policy_type_to_yojson x.policy_type));
      ("AccountId", Some (account_id_to_yojson x.account_id));
    ]

let list_delegated_services_for_account_request_to_yojson
    (x : list_delegated_services_for_account_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("AccountId", Some (account_id_to_yojson x.account_id));
    ]

let list_delegated_administrators_request_to_yojson (x : list_delegated_administrators_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("ServicePrincipal", option_to_yojson service_principal_to_yojson x.service_principal);
    ]

let create_account_request_id_to_yojson = string_to_yojson
let create_account_name_to_yojson = string_to_yojson

let create_account_state_to_yojson (x : create_account_state) =
  match x with
  | FAILED -> `String "FAILED"
  | SUCCEEDED -> `String "SUCCEEDED"
  | IN_PROGRESS -> `String "IN_PROGRESS"
  | Unknown_value v -> `String v

let create_account_states_to_yojson tree = list_to_yojson create_account_state_to_yojson tree

let list_create_account_status_request_to_yojson (x : list_create_account_status_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("States", option_to_yojson create_account_states_to_yojson x.states);
    ]

let child_type_to_yojson (x : child_type) =
  match x with
  | ORGANIZATIONAL_UNIT -> `String "ORGANIZATIONAL_UNIT"
  | ACCOUNT -> `String "ACCOUNT"
  | Unknown_value v -> `String v

let list_children_request_to_yojson (x : list_children_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("ChildType", Some (child_type_to_yojson x.child_type));
      ("ParentId", Some (parent_id_to_yojson x.parent_id));
    ]

let list_accounts_with_invalid_effective_policy_request_to_yojson
    (x : list_accounts_with_invalid_effective_policy_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("PolicyType", Some (effective_policy_type_to_yojson x.policy_type));
    ]

let list_accounts_request_to_yojson (x : list_accounts_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
    ]

let list_accounts_for_parent_request_to_yojson (x : list_accounts_for_parent_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("ParentId", Some (parent_id_to_yojson x.parent_id));
    ]

let list_aws_service_access_for_organization_request_to_yojson
    (x : list_aws_service_access_for_organization_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
    ]

let handshake_notes_to_yojson = string_to_yojson

let invite_organization_to_transfer_responsibility_request_to_yojson
    (x : invite_organization_to_transfer_responsibility_request) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tags_to_yojson x.tags);
      ("SourceName", Some (responsibility_transfer_name_to_yojson x.source_name));
      ("StartTimestamp", Some (timestamp_to_yojson x.start_timestamp));
      ("Notes", option_to_yojson handshake_notes_to_yojson x.notes);
      ("Target", Some (handshake_party_to_yojson x.target));
      ("Type", Some (responsibility_transfer_type_to_yojson x.type_));
    ]

let invite_account_to_organization_request_to_yojson (x : invite_account_to_organization_request) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tags_to_yojson x.tags);
      ("Notes", option_to_yojson handshake_notes_to_yojson x.notes);
      ("Target", Some (handshake_party_to_yojson x.target));
    ]

let iam_user_access_to_billing_to_yojson (x : iam_user_access_to_billing) =
  match x with DENY -> `String "DENY" | ALLOW -> `String "ALLOW" | Unknown_value v -> `String v

let enable_policy_type_request_to_yojson (x : enable_policy_type_request) =
  assoc_to_yojson
    [
      ("PolicyType", Some (policy_type_to_yojson x.policy_type));
      ("RootId", Some (root_id_to_yojson x.root_id));
    ]

let enable_all_features_request_to_yojson = unit_to_yojson

let enable_aws_service_access_request_to_yojson (x : enable_aws_service_access_request) =
  assoc_to_yojson [ ("ServicePrincipal", Some (service_principal_to_yojson x.service_principal)) ]

let disable_policy_type_request_to_yojson (x : disable_policy_type_request) =
  assoc_to_yojson
    [
      ("PolicyType", Some (policy_type_to_yojson x.policy_type));
      ("RootId", Some (root_id_to_yojson x.root_id));
    ]

let disable_aws_service_access_request_to_yojson (x : disable_aws_service_access_request) =
  assoc_to_yojson [ ("ServicePrincipal", Some (service_principal_to_yojson x.service_principal)) ]

let detach_policy_request_to_yojson (x : detach_policy_request) =
  assoc_to_yojson
    [
      ("TargetId", Some (policy_target_id_to_yojson x.target_id));
      ("PolicyId", Some (policy_id_to_yojson x.policy_id));
    ]

let describe_responsibility_transfer_request_to_yojson
    (x : describe_responsibility_transfer_request) =
  assoc_to_yojson [ ("Id", Some (responsibility_transfer_id_to_yojson x.id)) ]

let describe_policy_request_to_yojson (x : describe_policy_request) =
  assoc_to_yojson [ ("PolicyId", Some (policy_id_to_yojson x.policy_id)) ]

let describe_organizational_unit_request_to_yojson (x : describe_organizational_unit_request) =
  assoc_to_yojson
    [ ("OrganizationalUnitId", Some (organizational_unit_id_to_yojson x.organizational_unit_id)) ]

let describe_handshake_request_to_yojson (x : describe_handshake_request) =
  assoc_to_yojson [ ("HandshakeId", Some (handshake_id_to_yojson x.handshake_id)) ]

let describe_effective_policy_request_to_yojson (x : describe_effective_policy_request) =
  assoc_to_yojson
    [
      ("TargetId", option_to_yojson policy_target_id_to_yojson x.target_id);
      ("PolicyType", Some (effective_policy_type_to_yojson x.policy_type));
    ]

let describe_create_account_status_request_to_yojson (x : describe_create_account_status_request) =
  assoc_to_yojson
    [
      ( "CreateAccountRequestId",
        Some (create_account_request_id_to_yojson x.create_account_request_id) );
    ]

let describe_account_request_to_yojson (x : describe_account_request) =
  assoc_to_yojson [ ("AccountId", Some (account_id_to_yojson x.account_id)) ]

let deregister_delegated_administrator_request_to_yojson
    (x : deregister_delegated_administrator_request) =
  assoc_to_yojson
    [
      ("ServicePrincipal", Some (service_principal_to_yojson x.service_principal));
      ("AccountId", Some (account_id_to_yojson x.account_id));
    ]

let delete_policy_request_to_yojson (x : delete_policy_request) =
  assoc_to_yojson [ ("PolicyId", Some (policy_id_to_yojson x.policy_id)) ]

let delete_organizational_unit_request_to_yojson (x : delete_organizational_unit_request) =
  assoc_to_yojson
    [ ("OrganizationalUnitId", Some (organizational_unit_id_to_yojson x.organizational_unit_id)) ]

let decline_handshake_request_to_yojson (x : decline_handshake_request) =
  assoc_to_yojson [ ("HandshakeId", Some (handshake_id_to_yojson x.handshake_id)) ]

let create_policy_request_to_yojson (x : create_policy_request) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tags_to_yojson x.tags);
      ("Type", Some (policy_type_to_yojson x.type_));
      ("Name", Some (policy_name_to_yojson x.name));
      ("Description", Some (policy_description_to_yojson x.description));
      ("Content", Some (policy_content_to_yojson x.content));
    ]

let create_organizational_unit_request_to_yojson (x : create_organizational_unit_request) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tags_to_yojson x.tags);
      ("Name", Some (organizational_unit_name_to_yojson x.name));
      ("ParentId", Some (parent_id_to_yojson x.parent_id));
    ]

let create_organization_request_to_yojson (x : create_organization_request) =
  assoc_to_yojson
    [ ("FeatureSet", option_to_yojson organization_feature_set_to_yojson x.feature_set) ]

let create_gov_cloud_account_request_to_yojson (x : create_gov_cloud_account_request) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tags_to_yojson x.tags);
      ( "IamUserAccessToBilling",
        option_to_yojson iam_user_access_to_billing_to_yojson x.iam_user_access_to_billing );
      ("RoleName", option_to_yojson role_name_to_yojson x.role_name);
      ("AccountName", Some (create_account_name_to_yojson x.account_name));
      ("Email", Some (email_to_yojson x.email));
    ]

let create_account_request_to_yojson (x : create_account_request) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tags_to_yojson x.tags);
      ( "IamUserAccessToBilling",
        option_to_yojson iam_user_access_to_billing_to_yojson x.iam_user_access_to_billing );
      ("RoleName", option_to_yojson role_name_to_yojson x.role_name);
      ("AccountName", Some (create_account_name_to_yojson x.account_name));
      ("Email", Some (email_to_yojson x.email));
    ]

let close_account_request_to_yojson (x : close_account_request) =
  assoc_to_yojson [ ("AccountId", Some (account_id_to_yojson x.account_id)) ]

let cancel_handshake_request_to_yojson (x : cancel_handshake_request) =
  assoc_to_yojson [ ("HandshakeId", Some (handshake_id_to_yojson x.handshake_id)) ]

let attach_policy_request_to_yojson (x : attach_policy_request) =
  assoc_to_yojson
    [
      ("TargetId", Some (policy_target_id_to_yojson x.target_id));
      ("PolicyId", Some (policy_id_to_yojson x.policy_id));
    ]

let accept_handshake_request_to_yojson (x : accept_handshake_request) =
  assoc_to_yojson [ ("HandshakeId", Some (handshake_id_to_yojson x.handshake_id)) ]
