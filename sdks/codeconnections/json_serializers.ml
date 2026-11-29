open Smaws_Lib.Json.SerializeHelpers
open Types

let vpc_id_to_yojson = string_to_yojson
let subnet_id_to_yojson = string_to_yojson
let subnet_ids_to_yojson tree = list_to_yojson subnet_id_to_yojson tree
let security_group_id_to_yojson = string_to_yojson
let security_group_ids_to_yojson tree = list_to_yojson security_group_id_to_yojson tree
let tls_certificate_to_yojson = string_to_yojson

let vpc_configuration_to_yojson (x : vpc_configuration) =
  assoc_to_yojson
    [
      ("TlsCertificate", option_to_yojson tls_certificate_to_yojson x.tls_certificate);
      ("SecurityGroupIds", Some (security_group_ids_to_yojson x.security_group_ids));
      ("SubnetIds", Some (subnet_ids_to_yojson x.subnet_ids));
      ("VpcId", Some (vpc_id_to_yojson x.vpc_id));
    ]

let url_to_yojson = string_to_yojson
let branch_name_to_yojson = string_to_yojson
let deployment_file_path_to_yojson = string_to_yojson
let owner_id_to_yojson = string_to_yojson

let provider_type_to_yojson (x : provider_type) =
  match x with
  | AZURE_DEV_OPS -> `String "AzureDevOps"
  | GITLAB_SELF_MANAGED -> `String "GitLabSelfManaged"
  | GITLAB -> `String "GitLab"
  | GITHUB_ENTERPRISE_SERVER -> `String "GitHubEnterpriseServer"
  | GITHUB -> `String "GitHub"
  | BITBUCKET -> `String "Bitbucket"
  | Unknown_value v -> `String v

let repository_link_id_to_yojson = string_to_yojson
let repository_name_to_yojson = string_to_yojson
let resource_name_to_yojson = string_to_yojson
let iam_role_arn_to_yojson = string_to_yojson

let sync_configuration_type_to_yojson (x : sync_configuration_type) =
  match x with CFN_STACK_SYNC -> `String "CFN_STACK_SYNC" | Unknown_value v -> `String v

let publish_deployment_status_to_yojson (x : publish_deployment_status) =
  match x with
  | DISABLED -> `String "DISABLED"
  | ENABLED -> `String "ENABLED"
  | Unknown_value v -> `String v

let trigger_resource_update_on_to_yojson (x : trigger_resource_update_on) =
  match x with
  | FILE_CHANGE -> `String "FILE_CHANGE"
  | ANY_CHANGE -> `String "ANY_CHANGE"
  | Unknown_value v -> `String v

let pull_request_comment_to_yojson (x : pull_request_comment) =
  match x with
  | DISABLED -> `String "DISABLED"
  | ENABLED -> `String "ENABLED"
  | Unknown_value v -> `String v

let update_sync_configuration_input_to_yojson (x : update_sync_configuration_input) =
  assoc_to_yojson
    [
      ("PullRequestComment", option_to_yojson pull_request_comment_to_yojson x.pull_request_comment);
      ( "TriggerResourceUpdateOn",
        option_to_yojson trigger_resource_update_on_to_yojson x.trigger_resource_update_on );
      ( "PublishDeploymentStatus",
        option_to_yojson publish_deployment_status_to_yojson x.publish_deployment_status );
      ("SyncType", Some (sync_configuration_type_to_yojson x.sync_type));
      ("RoleArn", option_to_yojson iam_role_arn_to_yojson x.role_arn);
      ("ResourceName", Some (resource_name_to_yojson x.resource_name));
      ("RepositoryLinkId", option_to_yojson repository_link_id_to_yojson x.repository_link_id);
      ("ConfigFile", option_to_yojson deployment_file_path_to_yojson x.config_file);
      ("Branch", option_to_yojson branch_name_to_yojson x.branch);
    ]

let id_to_yojson = string_to_yojson
let resolved_reason_to_yojson = string_to_yojson

let update_sync_blocker_input_to_yojson (x : update_sync_blocker_input) =
  assoc_to_yojson
    [
      ("ResolvedReason", Some (resolved_reason_to_yojson x.resolved_reason));
      ("ResourceName", Some (resource_name_to_yojson x.resource_name));
      ("SyncType", Some (sync_configuration_type_to_yojson x.sync_type));
      ("Id", Some (id_to_yojson x.id));
    ]

let connection_arn_to_yojson = string_to_yojson
let kms_key_arn_to_yojson = string_to_yojson

let update_repository_link_input_to_yojson (x : update_repository_link_input) =
  assoc_to_yojson
    [
      ("RepositoryLinkId", Some (repository_link_id_to_yojson x.repository_link_id));
      ("EncryptionKeyArn", option_to_yojson kms_key_arn_to_yojson x.encryption_key_arn);
      ("ConnectionArn", option_to_yojson connection_arn_to_yojson x.connection_arn);
    ]

let host_arn_to_yojson = string_to_yojson

let update_host_input_to_yojson (x : update_host_input) =
  assoc_to_yojson
    [
      ("VpcConfiguration", option_to_yojson vpc_configuration_to_yojson x.vpc_configuration);
      ("ProviderEndpoint", option_to_yojson url_to_yojson x.provider_endpoint);
      ("HostArn", Some (host_arn_to_yojson x.host_arn));
    ]

let amazon_resource_name_to_yojson = string_to_yojson
let tag_key_to_yojson = string_to_yojson
let tag_key_list_to_yojson tree = list_to_yojson tag_key_to_yojson tree

let untag_resource_input_to_yojson (x : untag_resource_input) =
  assoc_to_yojson
    [
      ("TagKeys", Some (tag_key_list_to_yojson x.tag_keys));
      ("ResourceArn", Some (amazon_resource_name_to_yojson x.resource_arn));
    ]

let tag_value_to_yojson = string_to_yojson

let tag_to_yojson (x : tag) =
  assoc_to_yojson
    [ ("Value", Some (tag_value_to_yojson x.value)); ("Key", Some (tag_key_to_yojson x.key)) ]

let tag_list_to_yojson tree = list_to_yojson tag_to_yojson tree

let tag_resource_input_to_yojson (x : tag_resource_input) =
  assoc_to_yojson
    [
      ("Tags", Some (tag_list_to_yojson x.tags));
      ("ResourceArn", Some (amazon_resource_name_to_yojson x.resource_arn));
    ]

let sharp_next_token_to_yojson = string_to_yojson
let next_token_to_yojson = string_to_yojson
let max_results_to_yojson = int_to_yojson

let list_tags_for_resource_input_to_yojson (x : list_tags_for_resource_input) =
  assoc_to_yojson [ ("ResourceArn", Some (amazon_resource_name_to_yojson x.resource_arn)) ]

let list_sync_configurations_input_to_yojson (x : list_sync_configurations_input) =
  assoc_to_yojson
    [
      ("SyncType", Some (sync_configuration_type_to_yojson x.sync_type));
      ("RepositoryLinkId", Some (repository_link_id_to_yojson x.repository_link_id));
      ("NextToken", option_to_yojson sharp_next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
    ]

let list_repository_sync_definitions_input_to_yojson (x : list_repository_sync_definitions_input) =
  assoc_to_yojson
    [
      ("SyncType", Some (sync_configuration_type_to_yojson x.sync_type));
      ("RepositoryLinkId", Some (repository_link_id_to_yojson x.repository_link_id));
    ]

let list_repository_links_input_to_yojson (x : list_repository_links_input) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson sharp_next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
    ]

let host_name_to_yojson = string_to_yojson

let list_hosts_input_to_yojson (x : list_hosts_input) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
    ]

let connection_name_to_yojson = string_to_yojson

let list_connections_input_to_yojson (x : list_connections_input) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("HostArnFilter", option_to_yojson host_arn_to_yojson x.host_arn_filter);
      ("ProviderTypeFilter", option_to_yojson provider_type_to_yojson x.provider_type_filter);
    ]

let get_sync_configuration_input_to_yojson (x : get_sync_configuration_input) =
  assoc_to_yojson
    [
      ("ResourceName", Some (resource_name_to_yojson x.resource_name));
      ("SyncType", Some (sync_configuration_type_to_yojson x.sync_type));
    ]

let get_sync_blocker_summary_input_to_yojson (x : get_sync_blocker_summary_input) =
  assoc_to_yojson
    [
      ("ResourceName", Some (resource_name_to_yojson x.resource_name));
      ("SyncType", Some (sync_configuration_type_to_yojson x.sync_type));
    ]

let get_resource_sync_status_input_to_yojson (x : get_resource_sync_status_input) =
  assoc_to_yojson
    [
      ("SyncType", Some (sync_configuration_type_to_yojson x.sync_type));
      ("ResourceName", Some (resource_name_to_yojson x.resource_name));
    ]

let get_repository_sync_status_input_to_yojson (x : get_repository_sync_status_input) =
  assoc_to_yojson
    [
      ("SyncType", Some (sync_configuration_type_to_yojson x.sync_type));
      ("RepositoryLinkId", Some (repository_link_id_to_yojson x.repository_link_id));
      ("Branch", Some (branch_name_to_yojson x.branch));
    ]

let get_repository_link_input_to_yojson (x : get_repository_link_input) =
  assoc_to_yojson [ ("RepositoryLinkId", Some (repository_link_id_to_yojson x.repository_link_id)) ]

let get_host_input_to_yojson (x : get_host_input) =
  assoc_to_yojson [ ("HostArn", Some (host_arn_to_yojson x.host_arn)) ]

let get_connection_input_to_yojson (x : get_connection_input) =
  assoc_to_yojson [ ("ConnectionArn", Some (connection_arn_to_yojson x.connection_arn)) ]

let delete_sync_configuration_input_to_yojson (x : delete_sync_configuration_input) =
  assoc_to_yojson
    [
      ("ResourceName", Some (resource_name_to_yojson x.resource_name));
      ("SyncType", Some (sync_configuration_type_to_yojson x.sync_type));
    ]

let delete_repository_link_input_to_yojson (x : delete_repository_link_input) =
  assoc_to_yojson [ ("RepositoryLinkId", Some (repository_link_id_to_yojson x.repository_link_id)) ]

let delete_host_input_to_yojson (x : delete_host_input) =
  assoc_to_yojson [ ("HostArn", Some (host_arn_to_yojson x.host_arn)) ]

let delete_connection_input_to_yojson (x : delete_connection_input) =
  assoc_to_yojson [ ("ConnectionArn", Some (connection_arn_to_yojson x.connection_arn)) ]

let create_sync_configuration_input_to_yojson (x : create_sync_configuration_input) =
  assoc_to_yojson
    [
      ("PullRequestComment", option_to_yojson pull_request_comment_to_yojson x.pull_request_comment);
      ( "TriggerResourceUpdateOn",
        option_to_yojson trigger_resource_update_on_to_yojson x.trigger_resource_update_on );
      ( "PublishDeploymentStatus",
        option_to_yojson publish_deployment_status_to_yojson x.publish_deployment_status );
      ("SyncType", Some (sync_configuration_type_to_yojson x.sync_type));
      ("RoleArn", Some (iam_role_arn_to_yojson x.role_arn));
      ("ResourceName", Some (resource_name_to_yojson x.resource_name));
      ("RepositoryLinkId", Some (repository_link_id_to_yojson x.repository_link_id));
      ("ConfigFile", Some (deployment_file_path_to_yojson x.config_file));
      ("Branch", Some (branch_name_to_yojson x.branch));
    ]

let create_repository_link_input_to_yojson (x : create_repository_link_input) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ("EncryptionKeyArn", option_to_yojson kms_key_arn_to_yojson x.encryption_key_arn);
      ("RepositoryName", Some (repository_name_to_yojson x.repository_name));
      ("OwnerId", Some (owner_id_to_yojson x.owner_id));
      ("ConnectionArn", Some (connection_arn_to_yojson x.connection_arn));
    ]

let create_host_input_to_yojson (x : create_host_input) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ("VpcConfiguration", option_to_yojson vpc_configuration_to_yojson x.vpc_configuration);
      ("ProviderEndpoint", Some (url_to_yojson x.provider_endpoint));
      ("ProviderType", Some (provider_type_to_yojson x.provider_type));
      ("Name", Some (host_name_to_yojson x.name));
    ]

let create_connection_input_to_yojson (x : create_connection_input) =
  assoc_to_yojson
    [
      ("HostArn", option_to_yojson host_arn_to_yojson x.host_arn);
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ("ConnectionName", Some (connection_name_to_yojson x.connection_name));
      ("ProviderType", option_to_yojson provider_type_to_yojson x.provider_type);
    ]
