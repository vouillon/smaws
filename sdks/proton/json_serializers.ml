open Smaws_Lib.Json.SerializeHelpers
open Types

let resource_name_to_yojson = string_to_yojson

let template_type_to_yojson (x : template_type) =
  match x with
  | ENVIRONMENT -> `String "ENVIRONMENT"
  | SERVICE -> `String "SERVICE"
  | Unknown_value v -> `String v

let repository_provider_to_yojson (x : repository_provider) =
  match x with
  | GITHUB -> `String "GITHUB"
  | GITHUB_ENTERPRISE -> `String "GITHUB_ENTERPRISE"
  | BITBUCKET -> `String "BITBUCKET"
  | Unknown_value v -> `String v

let repository_name_to_yojson = string_to_yojson
let git_branch_name_to_yojson = string_to_yojson
let subdirectory_to_yojson = string_to_yojson

let update_template_sync_config_input_to_yojson (x : update_template_sync_config_input) =
  assoc_to_yojson
    [
      ("subdirectory", option_to_yojson subdirectory_to_yojson x.subdirectory);
      ("branch", Some (git_branch_name_to_yojson x.branch));
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
      ("repositoryProvider", Some (repository_provider_to_yojson x.repository_provider));
      ("templateType", Some (template_type_to_yojson x.template_type));
      ("templateName", Some (resource_name_to_yojson x.template_name));
    ]

let template_version_part_to_yojson = string_to_yojson

let template_version_status_to_yojson (x : template_version_status) =
  match x with
  | REGISTRATION_IN_PROGRESS -> `String "REGISTRATION_IN_PROGRESS"
  | REGISTRATION_FAILED -> `String "REGISTRATION_FAILED"
  | DRAFT -> `String "DRAFT"
  | PUBLISHED -> `String "PUBLISHED"
  | Unknown_value v -> `String v

let status_message_to_yojson = string_to_yojson
let description_to_yojson = string_to_yojson

let service_template_supported_component_source_type_to_yojson
    (x : service_template_supported_component_source_type) =
  match x with DIRECTLY_DEFINED -> `String "DIRECTLY_DEFINED" | Unknown_value v -> `String v

let service_template_supported_component_source_input_list_to_yojson tree =
  list_to_yojson service_template_supported_component_source_type_to_yojson tree

let compatible_environment_template_input_to_yojson (x : compatible_environment_template_input) =
  assoc_to_yojson
    [
      ("majorVersion", Some (template_version_part_to_yojson x.major_version));
      ("templateName", Some (resource_name_to_yojson x.template_name));
    ]

let compatible_environment_template_input_list_to_yojson tree =
  list_to_yojson compatible_environment_template_input_to_yojson tree

let update_service_template_version_input_to_yojson (x : update_service_template_version_input) =
  assoc_to_yojson
    [
      ( "supportedComponentSources",
        option_to_yojson service_template_supported_component_source_input_list_to_yojson
          x.supported_component_sources );
      ( "compatibleEnvironmentTemplates",
        option_to_yojson compatible_environment_template_input_list_to_yojson
          x.compatible_environment_templates );
      ("status", option_to_yojson template_version_status_to_yojson x.status);
      ("description", option_to_yojson description_to_yojson x.description);
      ("minorVersion", Some (template_version_part_to_yojson x.minor_version));
      ("majorVersion", Some (template_version_part_to_yojson x.major_version));
      ("templateName", Some (resource_name_to_yojson x.template_name));
    ]

let display_name_to_yojson = string_to_yojson
let arn_to_yojson = string_to_yojson

let provisioning_to_yojson (x : provisioning) =
  match x with CUSTOMER_MANAGED -> `String "CUSTOMER_MANAGED" | Unknown_value v -> `String v

let update_service_template_input_to_yojson (x : update_service_template_input) =
  assoc_to_yojson
    [
      ("description", option_to_yojson description_to_yojson x.description);
      ("displayName", option_to_yojson display_name_to_yojson x.display_name);
      ("name", Some (resource_name_to_yojson x.name));
    ]

let ops_file_path_to_yojson = string_to_yojson

let update_service_sync_config_input_to_yojson (x : update_service_sync_config_input) =
  assoc_to_yojson
    [
      ("filePath", Some (ops_file_path_to_yojson x.file_path));
      ("branch", Some (git_branch_name_to_yojson x.branch));
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
      ("repositoryProvider", Some (repository_provider_to_yojson x.repository_provider));
      ("serviceName", Some (resource_name_to_yojson x.service_name));
    ]

let update_service_sync_blocker_input_to_yojson (x : update_service_sync_blocker_input) =
  assoc_to_yojson
    [
      ( "resolvedReason",
        Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.resolved_reason) );
      ("id", Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.id));
    ]

let spec_contents_to_yojson = string_to_yojson
let deployment_id_to_yojson = string_to_yojson

let deployment_update_type_to_yojson (x : deployment_update_type) =
  match x with
  | NONE -> `String "NONE"
  | CURRENT_VERSION -> `String "CURRENT_VERSION"
  | MINOR_VERSION -> `String "MINOR_VERSION"
  | MAJOR_VERSION -> `String "MAJOR_VERSION"
  | Unknown_value v -> `String v

let update_service_pipeline_input_to_yojson (x : update_service_pipeline_input) =
  assoc_to_yojson
    [
      ( "templateMinorVersion",
        option_to_yojson template_version_part_to_yojson x.template_minor_version );
      ( "templateMajorVersion",
        option_to_yojson template_version_part_to_yojson x.template_major_version );
      ("deploymentType", Some (deployment_update_type_to_yojson x.deployment_type));
      ("spec", Some (spec_contents_to_yojson x.spec));
      ("serviceName", Some (resource_name_to_yojson x.service_name));
    ]

let repository_id_to_yojson = string_to_yojson
let client_token_to_yojson = string_to_yojson

let update_service_instance_input_to_yojson (x : update_service_instance_input) =
  assoc_to_yojson
    [
      ( "clientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ( "templateMinorVersion",
        option_to_yojson template_version_part_to_yojson x.template_minor_version );
      ( "templateMajorVersion",
        option_to_yojson template_version_part_to_yojson x.template_major_version );
      ("spec", option_to_yojson spec_contents_to_yojson x.spec);
      ("deploymentType", Some (deployment_update_type_to_yojson x.deployment_type));
      ("serviceName", Some (resource_name_to_yojson x.service_name));
      ("name", Some (resource_name_to_yojson x.name));
    ]

let update_service_input_to_yojson (x : update_service_input) =
  assoc_to_yojson
    [
      ("spec", option_to_yojson spec_contents_to_yojson x.spec);
      ("description", option_to_yojson description_to_yojson x.description);
      ("name", Some (resource_name_to_yojson x.name));
    ]

let update_environment_template_version_input_to_yojson
    (x : update_environment_template_version_input) =
  assoc_to_yojson
    [
      ("status", option_to_yojson template_version_status_to_yojson x.status);
      ("description", option_to_yojson description_to_yojson x.description);
      ("minorVersion", Some (template_version_part_to_yojson x.minor_version));
      ("majorVersion", Some (template_version_part_to_yojson x.major_version));
      ("templateName", Some (resource_name_to_yojson x.template_name));
    ]

let update_environment_template_input_to_yojson (x : update_environment_template_input) =
  assoc_to_yojson
    [
      ("description", option_to_yojson description_to_yojson x.description);
      ("displayName", option_to_yojson display_name_to_yojson x.display_name);
      ("name", Some (resource_name_to_yojson x.name));
    ]

let environment_account_connection_id_to_yojson = string_to_yojson
let aws_account_id_to_yojson = string_to_yojson
let role_arn_to_yojson = string_to_yojson

let repository_branch_input_to_yojson (x : repository_branch_input) =
  assoc_to_yojson
    [
      ("branch", Some (git_branch_name_to_yojson x.branch));
      ("name", Some (repository_name_to_yojson x.name));
      ("provider", Some (repository_provider_to_yojson x.provider));
    ]

let update_environment_input_to_yojson (x : update_environment_input) =
  assoc_to_yojson
    [
      ("codebuildRoleArn", option_to_yojson role_arn_to_yojson x.codebuild_role_arn);
      ("componentRoleArn", option_to_yojson role_arn_to_yojson x.component_role_arn);
      ( "provisioningRepository",
        option_to_yojson repository_branch_input_to_yojson x.provisioning_repository );
      ( "environmentAccountConnectionId",
        option_to_yojson environment_account_connection_id_to_yojson
          x.environment_account_connection_id );
      ("deploymentType", Some (deployment_update_type_to_yojson x.deployment_type));
      ("protonServiceRoleArn", option_to_yojson arn_to_yojson x.proton_service_role_arn);
      ( "templateMinorVersion",
        option_to_yojson template_version_part_to_yojson x.template_minor_version );
      ( "templateMajorVersion",
        option_to_yojson template_version_part_to_yojson x.template_major_version );
      ("spec", option_to_yojson spec_contents_to_yojson x.spec);
      ("description", option_to_yojson description_to_yojson x.description);
      ("name", Some (resource_name_to_yojson x.name));
    ]

let environment_account_connection_status_to_yojson (x : environment_account_connection_status) =
  match x with
  | PENDING -> `String "PENDING"
  | CONNECTED -> `String "CONNECTED"
  | REJECTED -> `String "REJECTED"
  | Unknown_value v -> `String v

let update_environment_account_connection_input_to_yojson
    (x : update_environment_account_connection_input) =
  assoc_to_yojson
    [
      ("codebuildRoleArn", option_to_yojson role_arn_to_yojson x.codebuild_role_arn);
      ("componentRoleArn", option_to_yojson role_arn_to_yojson x.component_role_arn);
      ("roleArn", option_to_yojson role_arn_to_yojson x.role_arn);
      ("id", Some (environment_account_connection_id_to_yojson x.id));
    ]

let component_deployment_update_type_to_yojson (x : component_deployment_update_type) =
  match x with
  | NONE -> `String "NONE"
  | CURRENT_VERSION -> `String "CURRENT_VERSION"
  | Unknown_value v -> `String v

let resource_name_or_empty_to_yojson = string_to_yojson
let template_file_contents_to_yojson = string_to_yojson

let update_component_input_to_yojson (x : update_component_input) =
  assoc_to_yojson
    [
      ( "clientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("templateFile", option_to_yojson template_file_contents_to_yojson x.template_file);
      ("serviceSpec", option_to_yojson spec_contents_to_yojson x.service_spec);
      ( "serviceInstanceName",
        option_to_yojson resource_name_or_empty_to_yojson x.service_instance_name );
      ("serviceName", option_to_yojson resource_name_or_empty_to_yojson x.service_name);
      ("description", option_to_yojson description_to_yojson x.description);
      ("deploymentType", Some (component_deployment_update_type_to_yojson x.deployment_type));
      ("name", Some (resource_name_to_yojson x.name));
    ]

let role_arn_or_empty_string_to_yojson = string_to_yojson

let update_account_settings_input_to_yojson (x : update_account_settings_input) =
  assoc_to_yojson
    [
      ( "pipelineCodebuildRoleArn",
        option_to_yojson role_arn_or_empty_string_to_yojson x.pipeline_codebuild_role_arn );
      ( "deletePipelineProvisioningRepository",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.boolean__to_yojson
          x.delete_pipeline_provisioning_repository );
      ( "pipelineProvisioningRepository",
        option_to_yojson repository_branch_input_to_yojson x.pipeline_provisioning_repository );
      ( "pipelineServiceRoleArn",
        option_to_yojson role_arn_or_empty_string_to_yojson x.pipeline_service_role_arn );
    ]

let tag_key_to_yojson = string_to_yojson
let tag_key_list_to_yojson tree = list_to_yojson tag_key_to_yojson tree

let untag_resource_input_to_yojson (x : untag_resource_input) =
  assoc_to_yojson
    [
      ("tagKeys", Some (tag_key_list_to_yojson x.tag_keys));
      ("resourceArn", Some (arn_to_yojson x.resource_arn));
    ]

let s3_bucket_to_yojson = string_to_yojson
let s3_key_to_yojson = string_to_yojson

let s3_object_source_to_yojson (x : s3_object_source) =
  assoc_to_yojson
    [ ("key", Some (s3_key_to_yojson x.key)); ("bucket", Some (s3_bucket_to_yojson x.bucket)) ]

let template_version_source_input_to_yojson (x : template_version_source_input) =
  match x with
  | S3 arg -> assoc_to_yojson [ ("s3", Some (s3_object_source_to_yojson arg)) ]
  | Unknown_value _ ->
      Stdlib.invalid_arg "template_version_source_input: Unknown_value has no value to serialise"

let delete_template_sync_config_input_to_yojson (x : delete_template_sync_config_input) =
  assoc_to_yojson
    [
      ("templateType", Some (template_type_to_yojson x.template_type));
      ("templateName", Some (resource_name_to_yojson x.template_name));
    ]

let get_template_sync_config_input_to_yojson (x : get_template_sync_config_input) =
  assoc_to_yojson
    [
      ("templateType", Some (template_type_to_yojson x.template_type));
      ("templateName", Some (resource_name_to_yojson x.template_name));
    ]

let create_template_sync_config_input_to_yojson (x : create_template_sync_config_input) =
  assoc_to_yojson
    [
      ("subdirectory", option_to_yojson subdirectory_to_yojson x.subdirectory);
      ("branch", Some (git_branch_name_to_yojson x.branch));
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
      ("repositoryProvider", Some (repository_provider_to_yojson x.repository_provider));
      ("templateType", Some (template_type_to_yojson x.template_type));
      ("templateName", Some (resource_name_to_yojson x.template_name));
    ]

let template_manifest_contents_to_yojson = string_to_yojson
let tag_value_to_yojson = string_to_yojson

let tag_to_yojson (x : tag) =
  assoc_to_yojson
    [ ("value", Some (tag_value_to_yojson x.value)); ("key", Some (tag_key_to_yojson x.key)) ]

let tag_list_to_yojson tree = list_to_yojson tag_to_yojson tree

let tag_resource_input_to_yojson (x : tag_resource_input) =
  assoc_to_yojson
    [
      ("tags", Some (tag_list_to_yojson x.tags));
      ("resourceArn", Some (arn_to_yojson x.resource_arn));
    ]

let sync_type_to_yojson (x : sync_type) =
  match x with
  | TEMPLATE_SYNC -> `String "TEMPLATE_SYNC"
  | SERVICE_SYNC -> `String "SERVICE_SYNC"
  | Unknown_value v -> `String v

let sort_order_to_yojson (x : sort_order) =
  match x with
  | ASCENDING -> `String "ASCENDING"
  | DESCENDING -> `String "DESCENDING"
  | Unknown_value v -> `String v

let next_token_to_yojson = string_to_yojson
let max_page_results_to_yojson = int_to_yojson

let list_service_template_versions_input_to_yojson (x : list_service_template_versions_input) =
  assoc_to_yojson
    [
      ("majorVersion", option_to_yojson template_version_part_to_yojson x.major_version);
      ("templateName", Some (resource_name_to_yojson x.template_name));
      ("maxResults", option_to_yojson max_page_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
    ]

let delete_service_template_version_input_to_yojson (x : delete_service_template_version_input) =
  assoc_to_yojson
    [
      ("minorVersion", Some (template_version_part_to_yojson x.minor_version));
      ("majorVersion", Some (template_version_part_to_yojson x.major_version));
      ("templateName", Some (resource_name_to_yojson x.template_name));
    ]

let get_service_template_version_input_to_yojson (x : get_service_template_version_input) =
  assoc_to_yojson
    [
      ("minorVersion", Some (template_version_part_to_yojson x.minor_version));
      ("majorVersion", Some (template_version_part_to_yojson x.major_version));
      ("templateName", Some (resource_name_to_yojson x.template_name));
    ]

let create_service_template_version_input_to_yojson (x : create_service_template_version_input) =
  assoc_to_yojson
    [
      ( "supportedComponentSources",
        option_to_yojson service_template_supported_component_source_input_list_to_yojson
          x.supported_component_sources );
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ( "compatibleEnvironmentTemplates",
        Some
          (compatible_environment_template_input_list_to_yojson x.compatible_environment_templates)
      );
      ("source", Some (template_version_source_input_to_yojson x.source));
      ("majorVersion", option_to_yojson template_version_part_to_yojson x.major_version);
      ("description", option_to_yojson description_to_yojson x.description);
      ("templateName", Some (resource_name_to_yojson x.template_name));
      ( "clientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
    ]

let list_service_templates_input_to_yojson (x : list_service_templates_input) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson max_page_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
    ]

let delete_service_template_input_to_yojson (x : delete_service_template_input) =
  assoc_to_yojson [ ("name", Some (resource_name_to_yojson x.name)) ]

let get_service_template_input_to_yojson (x : get_service_template_input) =
  assoc_to_yojson [ ("name", Some (resource_name_to_yojson x.name)) ]

let create_service_template_input_to_yojson (x : create_service_template_input) =
  assoc_to_yojson
    [
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ("pipelineProvisioning", option_to_yojson provisioning_to_yojson x.pipeline_provisioning);
      ("encryptionKey", option_to_yojson arn_to_yojson x.encryption_key);
      ("description", option_to_yojson description_to_yojson x.description);
      ("displayName", option_to_yojson display_name_to_yojson x.display_name);
      ("name", Some (resource_name_to_yojson x.name));
    ]

let delete_service_sync_config_input_to_yojson (x : delete_service_sync_config_input) =
  assoc_to_yojson [ ("serviceName", Some (resource_name_to_yojson x.service_name)) ]

let get_service_sync_config_input_to_yojson (x : get_service_sync_config_input) =
  assoc_to_yojson [ ("serviceName", Some (resource_name_to_yojson x.service_name)) ]

let create_service_sync_config_input_to_yojson (x : create_service_sync_config_input) =
  assoc_to_yojson
    [
      ("filePath", Some (ops_file_path_to_yojson x.file_path));
      ("branch", Some (git_branch_name_to_yojson x.branch));
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
      ("repositoryProvider", Some (repository_provider_to_yojson x.repository_provider));
      ("serviceName", Some (resource_name_to_yojson x.service_name));
    ]

let get_service_sync_blocker_summary_input_to_yojson (x : get_service_sync_blocker_summary_input) =
  assoc_to_yojson
    [
      ("serviceInstanceName", option_to_yojson resource_name_to_yojson x.service_instance_name);
      ("serviceName", Some (resource_name_to_yojson x.service_name));
    ]

let list_services_input_to_yojson (x : list_services_input) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson max_page_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
    ]

let delete_service_input_to_yojson (x : delete_service_input) =
  assoc_to_yojson [ ("name", Some (resource_name_to_yojson x.name)) ]

let get_service_input_to_yojson (x : get_service_input) =
  assoc_to_yojson [ ("name", Some (resource_name_to_yojson x.name)) ]

let create_service_input_to_yojson (x : create_service_input) =
  assoc_to_yojson
    [
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ("branchName", option_to_yojson git_branch_name_to_yojson x.branch_name);
      ("repositoryId", option_to_yojson repository_id_to_yojson x.repository_id);
      ("repositoryConnectionArn", option_to_yojson arn_to_yojson x.repository_connection_arn);
      ("spec", Some (spec_contents_to_yojson x.spec));
      ( "templateMinorVersion",
        option_to_yojson template_version_part_to_yojson x.template_minor_version );
      ("templateMajorVersion", Some (template_version_part_to_yojson x.template_major_version));
      ("templateName", Some (resource_name_to_yojson x.template_name));
      ("description", option_to_yojson description_to_yojson x.description);
      ("name", Some (resource_name_to_yojson x.name));
    ]

let empty_next_token_to_yojson = string_to_yojson

let list_service_pipeline_provisioned_resources_input_to_yojson
    (x : list_service_pipeline_provisioned_resources_input) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson empty_next_token_to_yojson x.next_token);
      ("serviceName", Some (resource_name_to_yojson x.service_name));
    ]

let output_key_to_yojson = string_to_yojson
let output_value_string_to_yojson = string_to_yojson

let output_to_yojson (x : output) =
  assoc_to_yojson
    [
      ("valueString", option_to_yojson output_value_string_to_yojson x.value_string);
      ("key", option_to_yojson output_key_to_yojson x.key);
    ]

let outputs_list_to_yojson tree = list_to_yojson output_to_yojson tree

let list_service_pipeline_outputs_input_to_yojson (x : list_service_pipeline_outputs_input) =
  assoc_to_yojson
    [
      ("deploymentId", option_to_yojson deployment_id_to_yojson x.deployment_id);
      ("nextToken", option_to_yojson empty_next_token_to_yojson x.next_token);
      ("serviceName", Some (resource_name_to_yojson x.service_name));
    ]

let list_service_instances_filter_by_to_yojson (x : list_service_instances_filter_by) =
  match x with
  | NAME -> `String "name"
  | DEPLOYMENT_STATUS -> `String "deploymentStatus"
  | TEMPLATE_NAME -> `String "templateName"
  | SERVICE_NAME -> `String "serviceName"
  | DEPLOYED_TEMPLATE_VERSION_STATUS -> `String "deployedTemplateVersionStatus"
  | ENVIRONMENT_NAME -> `String "environmentName"
  | LAST_DEPLOYMENT_ATTEMPTED_AT_BEFORE -> `String "lastDeploymentAttemptedAtBefore"
  | LAST_DEPLOYMENT_ATTEMPTED_AT_AFTER -> `String "lastDeploymentAttemptedAtAfter"
  | CREATED_AT_BEFORE -> `String "createdAtBefore"
  | CREATED_AT_AFTER -> `String "createdAtAfter"
  | Unknown_value v -> `String v

let list_service_instances_filter_value_to_yojson = string_to_yojson

let list_service_instances_filter_to_yojson (x : list_service_instances_filter) =
  assoc_to_yojson
    [
      ("value", option_to_yojson list_service_instances_filter_value_to_yojson x.value);
      ("key", option_to_yojson list_service_instances_filter_by_to_yojson x.key);
    ]

let list_service_instances_filter_list_to_yojson tree =
  list_to_yojson list_service_instances_filter_to_yojson tree

let list_service_instances_sort_by_to_yojson (x : list_service_instances_sort_by) =
  match x with
  | NAME -> `String "name"
  | DEPLOYMENT_STATUS -> `String "deploymentStatus"
  | TEMPLATE_NAME -> `String "templateName"
  | SERVICE_NAME -> `String "serviceName"
  | ENVIRONMENT_NAME -> `String "environmentName"
  | LAST_DEPLOYMENT_ATTEMPTED_AT -> `String "lastDeploymentAttemptedAt"
  | CREATED_AT -> `String "createdAt"
  | Unknown_value v -> `String v

let list_service_instances_input_to_yojson (x : list_service_instances_input) =
  assoc_to_yojson
    [
      ("sortOrder", option_to_yojson sort_order_to_yojson x.sort_order);
      ("sortBy", option_to_yojson list_service_instances_sort_by_to_yojson x.sort_by);
      ("filters", option_to_yojson list_service_instances_filter_list_to_yojson x.filters);
      ("maxResults", option_to_yojson max_page_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("serviceName", option_to_yojson resource_name_to_yojson x.service_name);
    ]

let get_service_instance_input_to_yojson (x : get_service_instance_input) =
  assoc_to_yojson
    [
      ("serviceName", Some (resource_name_to_yojson x.service_name));
      ("name", Some (resource_name_to_yojson x.name));
    ]

let create_service_instance_input_to_yojson (x : create_service_instance_input) =
  assoc_to_yojson
    [
      ( "clientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ( "templateMinorVersion",
        option_to_yojson template_version_part_to_yojson x.template_minor_version );
      ( "templateMajorVersion",
        option_to_yojson template_version_part_to_yojson x.template_major_version );
      ("spec", Some (spec_contents_to_yojson x.spec));
      ("serviceName", Some (resource_name_to_yojson x.service_name));
      ("name", Some (resource_name_to_yojson x.name));
    ]

let list_service_instance_provisioned_resources_input_to_yojson
    (x : list_service_instance_provisioned_resources_input) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson empty_next_token_to_yojson x.next_token);
      ("serviceInstanceName", Some (resource_name_to_yojson x.service_instance_name));
      ("serviceName", Some (resource_name_to_yojson x.service_name));
    ]

let list_service_instance_outputs_input_to_yojson (x : list_service_instance_outputs_input) =
  assoc_to_yojson
    [
      ("deploymentId", option_to_yojson deployment_id_to_yojson x.deployment_id);
      ("nextToken", option_to_yojson empty_next_token_to_yojson x.next_token);
      ("serviceName", Some (resource_name_to_yojson x.service_name));
      ("serviceInstanceName", Some (resource_name_to_yojson x.service_instance_name));
    ]

let resource_deployment_status_to_yojson (x : resource_deployment_status) =
  match x with
  | IN_PROGRESS -> `String "IN_PROGRESS"
  | FAILED -> `String "FAILED"
  | SUCCEEDED -> `String "SUCCEEDED"
  | Unknown_value v -> `String v

let list_repositories_input_to_yojson (x : list_repositories_input) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson max_page_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
    ]

let delete_repository_input_to_yojson (x : delete_repository_input) =
  assoc_to_yojson
    [
      ("name", Some (repository_name_to_yojson x.name));
      ("provider", Some (repository_provider_to_yojson x.provider));
    ]

let get_repository_input_to_yojson (x : get_repository_input) =
  assoc_to_yojson
    [
      ("name", Some (repository_name_to_yojson x.name));
      ("provider", Some (repository_provider_to_yojson x.provider));
    ]

let create_repository_input_to_yojson (x : create_repository_input) =
  assoc_to_yojson
    [
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ("encryptionKey", option_to_yojson arn_to_yojson x.encryption_key);
      ("connectionArn", Some (arn_to_yojson x.connection_arn));
      ("name", Some (repository_name_to_yojson x.name));
      ("provider", Some (repository_provider_to_yojson x.provider));
    ]

let reject_environment_account_connection_input_to_yojson
    (x : reject_environment_account_connection_input) =
  assoc_to_yojson [ ("id", Some (environment_account_connection_id_to_yojson x.id)) ]

let notify_resource_deployment_status_change_input_to_yojson
    (x : notify_resource_deployment_status_change_input) =
  assoc_to_yojson
    [
      ("statusMessage", option_to_yojson status_message_to_yojson x.status_message);
      ("deploymentId", option_to_yojson deployment_id_to_yojson x.deployment_id);
      ("outputs", option_to_yojson outputs_list_to_yojson x.outputs);
      ("status", option_to_yojson resource_deployment_status_to_yojson x.status);
      ("resourceArn", Some (arn_to_yojson x.resource_arn));
    ]

let list_tags_for_resource_input_to_yojson (x : list_tags_for_resource_input) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson max_page_results_to_yojson x.max_results);
      ( "nextToken",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.next_token );
      ("resourceArn", Some (arn_to_yojson x.resource_arn));
    ]

let list_repository_sync_definitions_input_to_yojson (x : list_repository_sync_definitions_input) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson empty_next_token_to_yojson x.next_token);
      ("syncType", Some (sync_type_to_yojson x.sync_type));
      ("repositoryProvider", Some (repository_provider_to_yojson x.repository_provider));
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
    ]

let environment_template_filter_to_yojson (x : environment_template_filter) =
  assoc_to_yojson
    [
      ("majorVersion", Some (template_version_part_to_yojson x.major_version));
      ("templateName", Some (resource_name_to_yojson x.template_name));
    ]

let environment_template_filter_list_to_yojson tree =
  list_to_yojson environment_template_filter_to_yojson tree

let list_environments_input_to_yojson (x : list_environments_input) =
  assoc_to_yojson
    [
      ( "environmentTemplates",
        option_to_yojson environment_template_filter_list_to_yojson x.environment_templates );
      ("maxResults", option_to_yojson max_page_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
    ]

let list_environment_templates_input_to_yojson (x : list_environment_templates_input) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson max_page_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
    ]

let list_environment_template_versions_input_to_yojson
    (x : list_environment_template_versions_input) =
  assoc_to_yojson
    [
      ("majorVersion", option_to_yojson template_version_part_to_yojson x.major_version);
      ("templateName", Some (resource_name_to_yojson x.template_name));
      ("maxResults", option_to_yojson max_page_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
    ]

let list_environment_provisioned_resources_input_to_yojson
    (x : list_environment_provisioned_resources_input) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson empty_next_token_to_yojson x.next_token);
      ("environmentName", Some (resource_name_to_yojson x.environment_name));
    ]

let list_environment_outputs_input_to_yojson (x : list_environment_outputs_input) =
  assoc_to_yojson
    [
      ("deploymentId", option_to_yojson deployment_id_to_yojson x.deployment_id);
      ("nextToken", option_to_yojson empty_next_token_to_yojson x.next_token);
      ("environmentName", Some (resource_name_to_yojson x.environment_name));
    ]

let environment_account_connection_requester_account_type_to_yojson
    (x : environment_account_connection_requester_account_type) =
  match x with
  | MANAGEMENT_ACCOUNT -> `String "MANAGEMENT_ACCOUNT"
  | ENVIRONMENT_ACCOUNT -> `String "ENVIRONMENT_ACCOUNT"
  | Unknown_value v -> `String v

let environment_account_connection_status_list_to_yojson tree =
  list_to_yojson environment_account_connection_status_to_yojson tree

let list_environment_account_connections_input_to_yojson
    (x : list_environment_account_connections_input) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson max_page_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("statuses", option_to_yojson environment_account_connection_status_list_to_yojson x.statuses);
      ("environmentName", option_to_yojson resource_name_to_yojson x.environment_name);
      ( "requestedBy",
        Some (environment_account_connection_requester_account_type_to_yojson x.requested_by) );
    ]

let list_deployments_input_to_yojson (x : list_deployments_input) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson max_page_results_to_yojson x.max_results);
      ("componentName", option_to_yojson resource_name_to_yojson x.component_name);
      ("serviceInstanceName", option_to_yojson resource_name_to_yojson x.service_instance_name);
      ("serviceName", option_to_yojson resource_name_to_yojson x.service_name);
      ("environmentName", option_to_yojson resource_name_to_yojson x.environment_name);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
    ]

let list_components_input_to_yojson (x : list_components_input) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson max_page_results_to_yojson x.max_results);
      ("serviceInstanceName", option_to_yojson resource_name_to_yojson x.service_instance_name);
      ("serviceName", option_to_yojson resource_name_to_yojson x.service_name);
      ("environmentName", option_to_yojson resource_name_to_yojson x.environment_name);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
    ]

let list_component_provisioned_resources_input_to_yojson
    (x : list_component_provisioned_resources_input) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson empty_next_token_to_yojson x.next_token);
      ("componentName", Some (resource_name_to_yojson x.component_name));
    ]

let list_component_outputs_input_to_yojson (x : list_component_outputs_input) =
  assoc_to_yojson
    [
      ("deploymentId", option_to_yojson deployment_id_to_yojson x.deployment_id);
      ("nextToken", option_to_yojson empty_next_token_to_yojson x.next_token);
      ("componentName", Some (resource_name_to_yojson x.component_name));
    ]

let get_template_sync_status_input_to_yojson (x : get_template_sync_status_input) =
  assoc_to_yojson
    [
      ("templateVersion", Some (template_version_part_to_yojson x.template_version));
      ("templateType", Some (template_type_to_yojson x.template_type));
      ("templateName", Some (resource_name_to_yojson x.template_name));
    ]

let get_service_instance_sync_status_input_to_yojson (x : get_service_instance_sync_status_input) =
  assoc_to_yojson
    [
      ("serviceInstanceName", Some (resource_name_to_yojson x.service_instance_name));
      ("serviceName", Some (resource_name_to_yojson x.service_name));
    ]

let get_resources_summary_input_to_yojson = unit_to_yojson

let get_repository_sync_status_input_to_yojson (x : get_repository_sync_status_input) =
  assoc_to_yojson
    [
      ("syncType", Some (sync_type_to_yojson x.sync_type));
      ("branch", Some (git_branch_name_to_yojson x.branch));
      ("repositoryProvider", Some (repository_provider_to_yojson x.repository_provider));
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
    ]

let get_environment_template_version_input_to_yojson (x : get_environment_template_version_input) =
  assoc_to_yojson
    [
      ("minorVersion", Some (template_version_part_to_yojson x.minor_version));
      ("majorVersion", Some (template_version_part_to_yojson x.major_version));
      ("templateName", Some (resource_name_to_yojson x.template_name));
    ]

let get_environment_template_input_to_yojson (x : get_environment_template_input) =
  assoc_to_yojson [ ("name", Some (resource_name_to_yojson x.name)) ]

let get_environment_input_to_yojson (x : get_environment_input) =
  assoc_to_yojson [ ("name", Some (resource_name_to_yojson x.name)) ]

let get_environment_account_connection_input_to_yojson
    (x : get_environment_account_connection_input) =
  assoc_to_yojson [ ("id", Some (environment_account_connection_id_to_yojson x.id)) ]

let get_deployment_input_to_yojson (x : get_deployment_input) =
  assoc_to_yojson
    [
      ("componentName", option_to_yojson resource_name_to_yojson x.component_name);
      ("serviceInstanceName", option_to_yojson resource_name_to_yojson x.service_instance_name);
      ("serviceName", option_to_yojson resource_name_to_yojson x.service_name);
      ("environmentName", option_to_yojson resource_name_to_yojson x.environment_name);
      ("id", Some (deployment_id_to_yojson x.id));
    ]

let get_component_input_to_yojson (x : get_component_input) =
  assoc_to_yojson [ ("name", Some (resource_name_to_yojson x.name)) ]

let get_account_settings_input_to_yojson = unit_to_yojson

let delete_environment_template_version_input_to_yojson
    (x : delete_environment_template_version_input) =
  assoc_to_yojson
    [
      ("minorVersion", Some (template_version_part_to_yojson x.minor_version));
      ("majorVersion", Some (template_version_part_to_yojson x.major_version));
      ("templateName", Some (resource_name_to_yojson x.template_name));
    ]

let create_environment_template_version_input_to_yojson
    (x : create_environment_template_version_input) =
  assoc_to_yojson
    [
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ("source", Some (template_version_source_input_to_yojson x.source));
      ("majorVersion", option_to_yojson template_version_part_to_yojson x.major_version);
      ("description", option_to_yojson description_to_yojson x.description);
      ("templateName", Some (resource_name_to_yojson x.template_name));
      ( "clientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
    ]

let delete_environment_template_input_to_yojson (x : delete_environment_template_input) =
  assoc_to_yojson [ ("name", Some (resource_name_to_yojson x.name)) ]

let create_environment_template_input_to_yojson (x : create_environment_template_input) =
  assoc_to_yojson
    [
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ("provisioning", option_to_yojson provisioning_to_yojson x.provisioning);
      ("encryptionKey", option_to_yojson arn_to_yojson x.encryption_key);
      ("description", option_to_yojson description_to_yojson x.description);
      ("displayName", option_to_yojson display_name_to_yojson x.display_name);
      ("name", Some (resource_name_to_yojson x.name));
    ]

let delete_environment_input_to_yojson (x : delete_environment_input) =
  assoc_to_yojson [ ("name", Some (resource_name_to_yojson x.name)) ]

let create_environment_input_to_yojson (x : create_environment_input) =
  assoc_to_yojson
    [
      ("codebuildRoleArn", option_to_yojson role_arn_to_yojson x.codebuild_role_arn);
      ("componentRoleArn", option_to_yojson role_arn_to_yojson x.component_role_arn);
      ( "provisioningRepository",
        option_to_yojson repository_branch_input_to_yojson x.provisioning_repository );
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ( "environmentAccountConnectionId",
        option_to_yojson environment_account_connection_id_to_yojson
          x.environment_account_connection_id );
      ("protonServiceRoleArn", option_to_yojson arn_to_yojson x.proton_service_role_arn);
      ("spec", Some (spec_contents_to_yojson x.spec));
      ("description", option_to_yojson description_to_yojson x.description);
      ( "templateMinorVersion",
        option_to_yojson template_version_part_to_yojson x.template_minor_version );
      ("templateMajorVersion", Some (template_version_part_to_yojson x.template_major_version));
      ("templateName", Some (resource_name_to_yojson x.template_name));
      ("name", Some (resource_name_to_yojson x.name));
    ]

let accept_environment_account_connection_input_to_yojson
    (x : accept_environment_account_connection_input) =
  assoc_to_yojson [ ("id", Some (environment_account_connection_id_to_yojson x.id)) ]

let delete_environment_account_connection_input_to_yojson
    (x : delete_environment_account_connection_input) =
  assoc_to_yojson [ ("id", Some (environment_account_connection_id_to_yojson x.id)) ]

let create_environment_account_connection_input_to_yojson
    (x : create_environment_account_connection_input) =
  assoc_to_yojson
    [
      ("codebuildRoleArn", option_to_yojson role_arn_to_yojson x.codebuild_role_arn);
      ("componentRoleArn", option_to_yojson role_arn_to_yojson x.component_role_arn);
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ("environmentName", Some (resource_name_to_yojson x.environment_name));
      ("roleArn", option_to_yojson role_arn_to_yojson x.role_arn);
      ("managementAccountId", Some (aws_account_id_to_yojson x.management_account_id));
      ( "clientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
    ]

let delete_deployment_input_to_yojson (x : delete_deployment_input) =
  assoc_to_yojson [ ("id", Some (deployment_id_to_yojson x.id)) ]

let delete_component_input_to_yojson (x : delete_component_input) =
  assoc_to_yojson [ ("name", Some (resource_name_to_yojson x.name)) ]

let create_component_input_to_yojson (x : create_component_input) =
  assoc_to_yojson
    [
      ( "clientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ("serviceSpec", option_to_yojson spec_contents_to_yojson x.service_spec);
      ("manifest", Some (template_manifest_contents_to_yojson x.manifest));
      ("templateFile", Some (template_file_contents_to_yojson x.template_file));
      ("environmentName", option_to_yojson resource_name_to_yojson x.environment_name);
      ("serviceInstanceName", option_to_yojson resource_name_to_yojson x.service_instance_name);
      ("serviceName", option_to_yojson resource_name_to_yojson x.service_name);
      ("description", option_to_yojson description_to_yojson x.description);
      ("name", Some (resource_name_to_yojson x.name));
    ]

let cancel_service_pipeline_deployment_input_to_yojson
    (x : cancel_service_pipeline_deployment_input) =
  assoc_to_yojson [ ("serviceName", Some (resource_name_to_yojson x.service_name)) ]

let cancel_service_instance_deployment_input_to_yojson
    (x : cancel_service_instance_deployment_input) =
  assoc_to_yojson
    [
      ("serviceName", Some (resource_name_to_yojson x.service_name));
      ("serviceInstanceName", Some (resource_name_to_yojson x.service_instance_name));
    ]

let cancel_environment_deployment_input_to_yojson (x : cancel_environment_deployment_input) =
  assoc_to_yojson [ ("environmentName", Some (resource_name_to_yojson x.environment_name)) ]

let cancel_component_deployment_input_to_yojson (x : cancel_component_deployment_input) =
  assoc_to_yojson [ ("componentName", Some (resource_name_to_yojson x.component_name)) ]
