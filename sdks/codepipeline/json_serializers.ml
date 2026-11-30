open Smaws_Lib.Json.SerializeHelpers
open Types

let webhook_name_to_yojson = string_to_yojson
let pipeline_name_to_yojson = string_to_yojson
let action_name_to_yojson = string_to_yojson
let json_path_to_yojson = string_to_yojson
let match_equals_to_yojson = string_to_yojson

let webhook_filter_rule_to_yojson (x : webhook_filter_rule) =
  assoc_to_yojson
    [
      ("matchEquals", option_to_yojson match_equals_to_yojson x.match_equals);
      ("jsonPath", Some (json_path_to_yojson x.json_path));
    ]

let webhook_filters_to_yojson tree = list_to_yojson webhook_filter_rule_to_yojson tree

let webhook_authentication_type_to_yojson (x : webhook_authentication_type) =
  match x with
  | UNAUTHENTICATED -> `String "UNAUTHENTICATED"
  | IP -> `String "IP"
  | GITHUB_HMAC -> `String "GITHUB_HMAC"
  | Unknown_value v -> `String v

let webhook_auth_configuration_allowed_ip_range_to_yojson = string_to_yojson
let webhook_auth_configuration_secret_token_to_yojson = string_to_yojson

let webhook_auth_configuration_to_yojson (x : webhook_auth_configuration) =
  assoc_to_yojson
    [
      ( "SecretToken",
        option_to_yojson webhook_auth_configuration_secret_token_to_yojson x.secret_token );
      ( "AllowedIPRange",
        option_to_yojson webhook_auth_configuration_allowed_ip_range_to_yojson x.allowed_ip_range );
    ]

let webhook_definition_to_yojson (x : webhook_definition) =
  assoc_to_yojson
    [
      ( "authenticationConfiguration",
        Some (webhook_auth_configuration_to_yojson x.authentication_configuration) );
      ("authentication", Some (webhook_authentication_type_to_yojson x.authentication));
      ("filters", Some (webhook_filters_to_yojson x.filters));
      ("targetAction", Some (action_name_to_yojson x.target_action));
      ("targetPipeline", Some (pipeline_name_to_yojson x.target_pipeline));
      ("name", Some (webhook_name_to_yojson x.name));
    ]

let tag_key_to_yojson = string_to_yojson
let tag_value_to_yojson = string_to_yojson

let tag_to_yojson (x : tag) =
  assoc_to_yojson
    [ ("value", Some (tag_value_to_yojson x.value)); ("key", Some (tag_key_to_yojson x.key)) ]

let tag_list_to_yojson tree = list_to_yojson tag_to_yojson tree
let version_to_yojson = string_to_yojson
let message_to_yojson = string_to_yojson
let url_template_to_yojson = string_to_yojson
let url_to_yojson = string_to_yojson
let role_arn_to_yojson = string_to_yojson

let artifact_store_type_to_yojson (x : artifact_store_type) =
  match x with S3 -> `String "S3" | Unknown_value v -> `String v

let artifact_store_location_to_yojson = string_to_yojson
let encryption_key_id_to_yojson = string_to_yojson

let encryption_key_type_to_yojson (x : encryption_key_type) =
  match x with KMS -> `String "KMS" | Unknown_value v -> `String v

let encryption_key_to_yojson (x : encryption_key) =
  assoc_to_yojson
    [
      ("type", Some (encryption_key_type_to_yojson x.type_));
      ("id", Some (encryption_key_id_to_yojson x.id));
    ]

let artifact_store_to_yojson (x : artifact_store) =
  assoc_to_yojson
    [
      ("encryptionKey", option_to_yojson encryption_key_to_yojson x.encryption_key);
      ("location", Some (artifact_store_location_to_yojson x.location));
      ("type", Some (artifact_store_type_to_yojson x.type_));
    ]

let aws_region_name_to_yojson = string_to_yojson

let artifact_store_map_to_yojson tree =
  map_to_yojson aws_region_name_to_yojson artifact_store_to_yojson tree

let stage_name_to_yojson = string_to_yojson
let blocker_name_to_yojson = string_to_yojson

let blocker_type_to_yojson (x : blocker_type) =
  match x with Schedule -> `String "Schedule" | Unknown_value v -> `String v

let blocker_declaration_to_yojson (x : blocker_declaration) =
  assoc_to_yojson
    [
      ("type", Some (blocker_type_to_yojson x.type_)); ("name", Some (blocker_name_to_yojson x.name));
    ]

let stage_blocker_declaration_list_to_yojson tree =
  list_to_yojson blocker_declaration_to_yojson tree

let action_category_to_yojson (x : action_category) =
  match x with
  | Compute -> `String "Compute"
  | Approval -> `String "Approval"
  | Invoke -> `String "Invoke"
  | Test -> `String "Test"
  | Deploy -> `String "Deploy"
  | Build -> `String "Build"
  | Source -> `String "Source"
  | Unknown_value v -> `String v

let action_owner_to_yojson (x : action_owner) =
  match x with
  | Custom -> `String "Custom"
  | ThirdParty -> `String "ThirdParty"
  | AWS -> `String "AWS"
  | Unknown_value v -> `String v

let action_provider_to_yojson = string_to_yojson

let action_type_id_to_yojson (x : action_type_id) =
  assoc_to_yojson
    [
      ("version", Some (version_to_yojson x.version));
      ("provider", Some (action_provider_to_yojson x.provider));
      ("owner", Some (action_owner_to_yojson x.owner));
      ("category", Some (action_category_to_yojson x.category));
    ]

let action_run_order_to_yojson = int_to_yojson
let action_configuration_value_to_yojson = string_to_yojson
let action_configuration_key_to_yojson = string_to_yojson

let action_configuration_map_to_yojson tree =
  map_to_yojson action_configuration_key_to_yojson action_configuration_value_to_yojson tree

let command_to_yojson = string_to_yojson
let command_list_to_yojson tree = list_to_yojson command_to_yojson tree
let artifact_name_to_yojson = string_to_yojson
let file_path_to_yojson = string_to_yojson
let file_path_list_to_yojson tree = list_to_yojson file_path_to_yojson tree

let output_artifact_to_yojson (x : output_artifact) =
  assoc_to_yojson
    [
      ("files", option_to_yojson file_path_list_to_yojson x.files);
      ("name", Some (artifact_name_to_yojson x.name));
    ]

let output_artifact_list_to_yojson tree = list_to_yojson output_artifact_to_yojson tree

let input_artifact_to_yojson (x : input_artifact) =
  assoc_to_yojson [ ("name", Some (artifact_name_to_yojson x.name)) ]

let input_artifact_list_to_yojson tree = list_to_yojson input_artifact_to_yojson tree
let output_variable_to_yojson = string_to_yojson
let output_variable_list_to_yojson tree = list_to_yojson output_variable_to_yojson tree
let action_namespace_to_yojson = string_to_yojson
let action_timeout_to_yojson = int_to_yojson
let environment_variable_name_to_yojson = string_to_yojson
let environment_variable_value_to_yojson = string_to_yojson

let environment_variable_type_to_yojson (x : environment_variable_type) =
  match x with
  | SECRETS_MANAGER -> `String "SECRETS_MANAGER"
  | PLAINTEXT -> `String "PLAINTEXT"
  | Unknown_value v -> `String v

let environment_variable_to_yojson (x : environment_variable) =
  assoc_to_yojson
    [
      ("type", option_to_yojson environment_variable_type_to_yojson x.type_);
      ("value", Some (environment_variable_value_to_yojson x.value));
      ("name", Some (environment_variable_name_to_yojson x.name));
    ]

let environment_variable_list_to_yojson tree = list_to_yojson environment_variable_to_yojson tree

let action_declaration_to_yojson (x : action_declaration) =
  assoc_to_yojson
    [
      ( "environmentVariables",
        option_to_yojson environment_variable_list_to_yojson x.environment_variables );
      ("timeoutInMinutes", option_to_yojson action_timeout_to_yojson x.timeout_in_minutes);
      ("namespace", option_to_yojson action_namespace_to_yojson x.namespace);
      ("region", option_to_yojson aws_region_name_to_yojson x.region);
      ("roleArn", option_to_yojson role_arn_to_yojson x.role_arn);
      ("outputVariables", option_to_yojson output_variable_list_to_yojson x.output_variables);
      ("inputArtifacts", option_to_yojson input_artifact_list_to_yojson x.input_artifacts);
      ("outputArtifacts", option_to_yojson output_artifact_list_to_yojson x.output_artifacts);
      ("commands", option_to_yojson command_list_to_yojson x.commands);
      ("configuration", option_to_yojson action_configuration_map_to_yojson x.configuration);
      ("runOrder", option_to_yojson action_run_order_to_yojson x.run_order);
      ("actionTypeId", Some (action_type_id_to_yojson x.action_type_id));
      ("name", Some (action_name_to_yojson x.name));
    ]

let stage_action_declaration_list_to_yojson tree = list_to_yojson action_declaration_to_yojson tree

let result__to_yojson (x : result_) =
  match x with
  | SKIP -> `String "SKIP"
  | RETRY -> `String "RETRY"
  | FAIL -> `String "FAIL"
  | ROLLBACK -> `String "ROLLBACK"
  | Unknown_value v -> `String v

let stage_retry_mode_to_yojson (x : stage_retry_mode) =
  match x with
  | ALL_ACTIONS -> `String "ALL_ACTIONS"
  | FAILED_ACTIONS -> `String "FAILED_ACTIONS"
  | Unknown_value v -> `String v

let retry_configuration_to_yojson (x : retry_configuration) =
  assoc_to_yojson [ ("retryMode", option_to_yojson stage_retry_mode_to_yojson x.retry_mode) ]

let rule_name_to_yojson = string_to_yojson

let rule_category_to_yojson (x : rule_category) =
  match x with Rule -> `String "Rule" | Unknown_value v -> `String v

let rule_owner_to_yojson (x : rule_owner) =
  match x with AWS -> `String "AWS" | Unknown_value v -> `String v

let rule_provider_to_yojson = string_to_yojson

let rule_type_id_to_yojson (x : rule_type_id) =
  assoc_to_yojson
    [
      ("version", option_to_yojson version_to_yojson x.version);
      ("provider", Some (rule_provider_to_yojson x.provider));
      ("owner", option_to_yojson rule_owner_to_yojson x.owner);
      ("category", Some (rule_category_to_yojson x.category));
    ]

let rule_configuration_value_to_yojson = string_to_yojson
let rule_configuration_key_to_yojson = string_to_yojson

let rule_configuration_map_to_yojson tree =
  map_to_yojson rule_configuration_key_to_yojson rule_configuration_value_to_yojson tree

let rule_timeout_to_yojson = int_to_yojson

let rule_declaration_to_yojson (x : rule_declaration) =
  assoc_to_yojson
    [
      ("timeoutInMinutes", option_to_yojson rule_timeout_to_yojson x.timeout_in_minutes);
      ("region", option_to_yojson aws_region_name_to_yojson x.region);
      ("roleArn", option_to_yojson role_arn_to_yojson x.role_arn);
      ("inputArtifacts", option_to_yojson input_artifact_list_to_yojson x.input_artifacts);
      ("commands", option_to_yojson command_list_to_yojson x.commands);
      ("configuration", option_to_yojson rule_configuration_map_to_yojson x.configuration);
      ("ruleTypeId", Some (rule_type_id_to_yojson x.rule_type_id));
      ("name", Some (rule_name_to_yojson x.name));
    ]

let rule_declaration_list_to_yojson tree = list_to_yojson rule_declaration_to_yojson tree

let condition_to_yojson (x : condition) =
  assoc_to_yojson
    [
      ("rules", option_to_yojson rule_declaration_list_to_yojson x.rules);
      ("result", option_to_yojson result__to_yojson x.result_);
    ]

let condition_list_to_yojson tree = list_to_yojson condition_to_yojson tree

let failure_conditions_to_yojson (x : failure_conditions) =
  assoc_to_yojson
    [
      ("conditions", option_to_yojson condition_list_to_yojson x.conditions);
      ("retryConfiguration", option_to_yojson retry_configuration_to_yojson x.retry_configuration);
      ("result", option_to_yojson result__to_yojson x.result_);
    ]

let success_conditions_to_yojson (x : success_conditions) =
  assoc_to_yojson [ ("conditions", Some (condition_list_to_yojson x.conditions)) ]

let before_entry_conditions_to_yojson (x : before_entry_conditions) =
  assoc_to_yojson [ ("conditions", Some (condition_list_to_yojson x.conditions)) ]

let stage_declaration_to_yojson (x : stage_declaration) =
  assoc_to_yojson
    [
      ("beforeEntry", option_to_yojson before_entry_conditions_to_yojson x.before_entry);
      ("onSuccess", option_to_yojson success_conditions_to_yojson x.on_success);
      ("onFailure", option_to_yojson failure_conditions_to_yojson x.on_failure);
      ("actions", Some (stage_action_declaration_list_to_yojson x.actions));
      ("blockers", option_to_yojson stage_blocker_declaration_list_to_yojson x.blockers);
      ("name", Some (stage_name_to_yojson x.name));
    ]

let pipeline_stage_declaration_list_to_yojson tree = list_to_yojson stage_declaration_to_yojson tree
let pipeline_version_to_yojson = int_to_yojson

let execution_mode_to_yojson (x : execution_mode) =
  match x with
  | PARALLEL -> `String "PARALLEL"
  | SUPERSEDED -> `String "SUPERSEDED"
  | QUEUED -> `String "QUEUED"
  | Unknown_value v -> `String v

let pipeline_type_to_yojson (x : pipeline_type) =
  match x with V2 -> `String "V2" | V1 -> `String "V1" | Unknown_value v -> `String v

let pipeline_variable_name_to_yojson = string_to_yojson
let pipeline_variable_value_to_yojson = string_to_yojson
let pipeline_variable_description_to_yojson = string_to_yojson

let pipeline_variable_declaration_to_yojson (x : pipeline_variable_declaration) =
  assoc_to_yojson
    [
      ("description", option_to_yojson pipeline_variable_description_to_yojson x.description);
      ("defaultValue", option_to_yojson pipeline_variable_value_to_yojson x.default_value);
      ("name", Some (pipeline_variable_name_to_yojson x.name));
    ]

let pipeline_variable_declaration_list_to_yojson tree =
  list_to_yojson pipeline_variable_declaration_to_yojson tree

let pipeline_trigger_provider_type_to_yojson (x : pipeline_trigger_provider_type) =
  match x with
  | CodeStarSourceConnection -> `String "CodeStarSourceConnection"
  | Unknown_value v -> `String v

let git_tag_name_pattern_to_yojson = string_to_yojson
let git_tag_pattern_list_to_yojson tree = list_to_yojson git_tag_name_pattern_to_yojson tree

let git_tag_filter_criteria_to_yojson (x : git_tag_filter_criteria) =
  assoc_to_yojson
    [
      ("excludes", option_to_yojson git_tag_pattern_list_to_yojson x.excludes);
      ("includes", option_to_yojson git_tag_pattern_list_to_yojson x.includes);
    ]

let git_branch_name_pattern_to_yojson = string_to_yojson
let git_branch_pattern_list_to_yojson tree = list_to_yojson git_branch_name_pattern_to_yojson tree

let git_branch_filter_criteria_to_yojson (x : git_branch_filter_criteria) =
  assoc_to_yojson
    [
      ("excludes", option_to_yojson git_branch_pattern_list_to_yojson x.excludes);
      ("includes", option_to_yojson git_branch_pattern_list_to_yojson x.includes);
    ]

let git_file_path_pattern_to_yojson = string_to_yojson
let git_file_path_pattern_list_to_yojson tree = list_to_yojson git_file_path_pattern_to_yojson tree

let git_file_path_filter_criteria_to_yojson (x : git_file_path_filter_criteria) =
  assoc_to_yojson
    [
      ("excludes", option_to_yojson git_file_path_pattern_list_to_yojson x.excludes);
      ("includes", option_to_yojson git_file_path_pattern_list_to_yojson x.includes);
    ]

let git_push_filter_to_yojson (x : git_push_filter) =
  assoc_to_yojson
    [
      ("filePaths", option_to_yojson git_file_path_filter_criteria_to_yojson x.file_paths);
      ("branches", option_to_yojson git_branch_filter_criteria_to_yojson x.branches);
      ("tags", option_to_yojson git_tag_filter_criteria_to_yojson x.tags);
    ]

let git_push_filter_list_to_yojson tree = list_to_yojson git_push_filter_to_yojson tree

let git_pull_request_event_type_to_yojson (x : git_pull_request_event_type) =
  match x with
  | CLOSED -> `String "CLOSED"
  | UPDATED -> `String "UPDATED"
  | OPEN -> `String "OPEN"
  | Unknown_value v -> `String v

let git_pull_request_event_type_list_to_yojson tree =
  list_to_yojson git_pull_request_event_type_to_yojson tree

let git_pull_request_filter_to_yojson (x : git_pull_request_filter) =
  assoc_to_yojson
    [
      ("filePaths", option_to_yojson git_file_path_filter_criteria_to_yojson x.file_paths);
      ("branches", option_to_yojson git_branch_filter_criteria_to_yojson x.branches);
      ("events", option_to_yojson git_pull_request_event_type_list_to_yojson x.events);
    ]

let git_pull_request_filter_list_to_yojson tree =
  list_to_yojson git_pull_request_filter_to_yojson tree

let git_configuration_to_yojson (x : git_configuration) =
  assoc_to_yojson
    [
      ("pullRequest", option_to_yojson git_pull_request_filter_list_to_yojson x.pull_request);
      ("push", option_to_yojson git_push_filter_list_to_yojson x.push);
      ("sourceActionName", Some (action_name_to_yojson x.source_action_name));
    ]

let pipeline_trigger_declaration_to_yojson (x : pipeline_trigger_declaration) =
  assoc_to_yojson
    [
      ("gitConfiguration", Some (git_configuration_to_yojson x.git_configuration));
      ("providerType", Some (pipeline_trigger_provider_type_to_yojson x.provider_type));
    ]

let pipeline_trigger_declaration_list_to_yojson tree =
  list_to_yojson pipeline_trigger_declaration_to_yojson tree

let pipeline_declaration_to_yojson (x : pipeline_declaration) =
  assoc_to_yojson
    [
      ("triggers", option_to_yojson pipeline_trigger_declaration_list_to_yojson x.triggers);
      ("variables", option_to_yojson pipeline_variable_declaration_list_to_yojson x.variables);
      ("pipelineType", option_to_yojson pipeline_type_to_yojson x.pipeline_type);
      ("executionMode", option_to_yojson execution_mode_to_yojson x.execution_mode);
      ("version", option_to_yojson pipeline_version_to_yojson x.version);
      ("stages", Some (pipeline_stage_declaration_list_to_yojson x.stages));
      ("artifactStores", option_to_yojson artifact_store_map_to_yojson x.artifact_stores);
      ("artifactStore", option_to_yojson artifact_store_to_yojson x.artifact_store);
      ("roleArn", Some (role_arn_to_yojson x.role_arn));
      ("name", Some (pipeline_name_to_yojson x.name));
    ]

let update_pipeline_input_to_yojson (x : update_pipeline_input) =
  assoc_to_yojson [ ("pipeline", Some (pipeline_declaration_to_yojson x.pipeline)) ]

let action_type_description_to_yojson = string_to_yojson
let lambda_function_arn_to_yojson = string_to_yojson

let lambda_executor_configuration_to_yojson (x : lambda_executor_configuration) =
  assoc_to_yojson
    [ ("lambdaFunctionArn", Some (lambda_function_arn_to_yojson x.lambda_function_arn)) ]

let account_id_to_yojson = string_to_yojson
let polling_account_list_to_yojson tree = list_to_yojson account_id_to_yojson tree
let service_principal_to_yojson = string_to_yojson
let polling_service_principal_list_to_yojson tree = list_to_yojson service_principal_to_yojson tree

let job_worker_executor_configuration_to_yojson (x : job_worker_executor_configuration) =
  assoc_to_yojson
    [
      ( "pollingServicePrincipals",
        option_to_yojson polling_service_principal_list_to_yojson x.polling_service_principals );
      ("pollingAccounts", option_to_yojson polling_account_list_to_yojson x.polling_accounts);
    ]

let executor_configuration_to_yojson (x : executor_configuration) =
  assoc_to_yojson
    [
      ( "jobWorkerExecutorConfiguration",
        option_to_yojson job_worker_executor_configuration_to_yojson
          x.job_worker_executor_configuration );
      ( "lambdaExecutorConfiguration",
        option_to_yojson lambda_executor_configuration_to_yojson x.lambda_executor_configuration );
    ]

let executor_type_to_yojson (x : executor_type) =
  match x with
  | Lambda -> `String "Lambda"
  | JobWorker -> `String "JobWorker"
  | Unknown_value v -> `String v

let policy_statements_template_to_yojson = string_to_yojson
let job_timeout_to_yojson = int_to_yojson

let action_type_executor_to_yojson (x : action_type_executor) =
  assoc_to_yojson
    [
      ("jobTimeout", option_to_yojson job_timeout_to_yojson x.job_timeout);
      ( "policyStatementsTemplate",
        option_to_yojson policy_statements_template_to_yojson x.policy_statements_template );
      ("type", Some (executor_type_to_yojson x.type_));
      ("configuration", Some (executor_configuration_to_yojson x.configuration));
    ]

let action_type_owner_to_yojson = string_to_yojson

let action_type_identifier_to_yojson (x : action_type_identifier) =
  assoc_to_yojson
    [
      ("version", Some (version_to_yojson x.version));
      ("provider", Some (action_provider_to_yojson x.provider));
      ("owner", Some (action_type_owner_to_yojson x.owner));
      ("category", Some (action_category_to_yojson x.category));
    ]

let minimum_action_type_artifact_count_to_yojson = int_to_yojson
let maximum_action_type_artifact_count_to_yojson = int_to_yojson

let action_type_artifact_details_to_yojson (x : action_type_artifact_details) =
  assoc_to_yojson
    [
      ("maximumCount", Some (maximum_action_type_artifact_count_to_yojson x.maximum_count));
      ("minimumCount", Some (minimum_action_type_artifact_count_to_yojson x.minimum_count));
    ]

let allowed_account_to_yojson = string_to_yojson
let allowed_accounts_to_yojson tree = list_to_yojson allowed_account_to_yojson tree

let action_type_permissions_to_yojson (x : action_type_permissions) =
  assoc_to_yojson [ ("allowedAccounts", Some (allowed_accounts_to_yojson x.allowed_accounts)) ]

let boolean__to_yojson = bool_to_yojson
let property_description_to_yojson = string_to_yojson

let action_type_property_to_yojson (x : action_type_property) =
  assoc_to_yojson
    [
      ("description", option_to_yojson property_description_to_yojson x.description);
      ("queryable", option_to_yojson boolean__to_yojson x.queryable);
      ("noEcho", Some (boolean__to_yojson x.no_echo));
      ("key", Some (boolean__to_yojson x.key));
      ("optional", Some (boolean__to_yojson x.optional));
      ("name", Some (action_configuration_key_to_yojson x.name));
    ]

let action_type_properties_to_yojson tree = list_to_yojson action_type_property_to_yojson tree

let action_type_urls_to_yojson (x : action_type_urls) =
  assoc_to_yojson
    [
      ("revisionUrlTemplate", option_to_yojson url_template_to_yojson x.revision_url_template);
      ("executionUrlTemplate", option_to_yojson url_template_to_yojson x.execution_url_template);
      ("entityUrlTemplate", option_to_yojson url_template_to_yojson x.entity_url_template);
      ("configurationUrl", option_to_yojson url_to_yojson x.configuration_url);
    ]

let action_type_declaration_to_yojson (x : action_type_declaration) =
  assoc_to_yojson
    [
      ("urls", option_to_yojson action_type_urls_to_yojson x.urls);
      ("properties", option_to_yojson action_type_properties_to_yojson x.properties);
      ("permissions", option_to_yojson action_type_permissions_to_yojson x.permissions);
      ( "outputArtifactDetails",
        Some (action_type_artifact_details_to_yojson x.output_artifact_details) );
      ( "inputArtifactDetails",
        Some (action_type_artifact_details_to_yojson x.input_artifact_details) );
      ("id", Some (action_type_identifier_to_yojson x.id));
      ("executor", Some (action_type_executor_to_yojson x.executor));
      ("description", option_to_yojson action_type_description_to_yojson x.description);
    ]

let update_action_type_input_to_yojson (x : update_action_type_input) =
  assoc_to_yojson [ ("actionType", Some (action_type_declaration_to_yojson x.action_type)) ]

let resource_arn_to_yojson = string_to_yojson
let tag_key_list_to_yojson tree = list_to_yojson tag_key_to_yojson tree

let untag_resource_input_to_yojson (x : untag_resource_input) =
  assoc_to_yojson
    [
      ("tagKeys", Some (tag_key_list_to_yojson x.tag_keys));
      ("resourceArn", Some (resource_arn_to_yojson x.resource_arn));
    ]

let disabled_reason_to_yojson = string_to_yojson
let timestamp_to_yojson = timestamp_epoch_seconds_to_yojson
let time_to_yojson = timestamp_epoch_seconds_to_yojson
let job_id_to_yojson = string_to_yojson
let third_party_job_id_to_yojson = string_to_yojson
let action_execution_id_to_yojson = string_to_yojson
let pipeline_execution_id_to_yojson = string_to_yojson
let revision_to_yojson = string_to_yojson
let continuation_token_to_yojson = string_to_yojson
let nonce_to_yojson = string_to_yojson
let target_filter_value_to_yojson = string_to_yojson
let target_filter_value_list_to_yojson tree = list_to_yojson target_filter_value_to_yojson tree

let target_filter_name_to_yojson (x : target_filter_name) =
  match x with TARGET_STATUS -> `String "TARGET_STATUS" | Unknown_value v -> `String v

let target_filter_to_yojson (x : target_filter) =
  assoc_to_yojson
    [
      ("values", option_to_yojson target_filter_value_list_to_yojson x.values);
      ("name", option_to_yojson target_filter_name_to_yojson x.name);
    ]

let target_filter_list_to_yojson tree = list_to_yojson target_filter_to_yojson tree

let tag_resource_input_to_yojson (x : tag_resource_input) =
  assoc_to_yojson
    [
      ("tags", Some (tag_list_to_yojson x.tags));
      ("resourceArn", Some (resource_arn_to_yojson x.resource_arn));
    ]

let succeeded_in_stage_filter_to_yojson (x : succeeded_in_stage_filter) =
  assoc_to_yojson [ ("stageName", option_to_yojson stage_name_to_yojson x.stage_name) ]

let stop_pipeline_execution_reason_to_yojson = string_to_yojson

let stop_pipeline_execution_input_to_yojson (x : stop_pipeline_execution_input) =
  assoc_to_yojson
    [
      ("reason", option_to_yojson stop_pipeline_execution_reason_to_yojson x.reason);
      ("abandon", option_to_yojson boolean__to_yojson x.abandon);
      ("pipelineExecutionId", Some (pipeline_execution_id_to_yojson x.pipeline_execution_id));
      ("pipelineName", Some (pipeline_name_to_yojson x.pipeline_name));
    ]

let start_time_range_to_yojson (x : start_time_range) =
  match x with All -> `String "All" | Latest -> `String "Latest" | Unknown_value v -> `String v

let pipeline_variable_to_yojson (x : pipeline_variable) =
  assoc_to_yojson
    [
      ("value", Some (pipeline_variable_value_to_yojson x.value));
      ("name", Some (pipeline_variable_name_to_yojson x.name));
    ]

let pipeline_variable_list_to_yojson tree = list_to_yojson pipeline_variable_to_yojson tree
let client_request_token_to_yojson = string_to_yojson

let source_revision_type_to_yojson (x : source_revision_type) =
  match x with
  | S3_OBJECT_KEY -> `String "S3_OBJECT_KEY"
  | S3_OBJECT_VERSION_ID -> `String "S3_OBJECT_VERSION_ID"
  | IMAGE_DIGEST -> `String "IMAGE_DIGEST"
  | COMMIT_ID -> `String "COMMIT_ID"
  | Unknown_value v -> `String v

let source_revision_override_to_yojson (x : source_revision_override) =
  assoc_to_yojson
    [
      ("revisionValue", Some (revision_to_yojson x.revision_value));
      ("revisionType", Some (source_revision_type_to_yojson x.revision_type));
      ("actionName", Some (action_name_to_yojson x.action_name));
    ]

let source_revision_override_list_to_yojson tree =
  list_to_yojson source_revision_override_to_yojson tree

let start_pipeline_execution_input_to_yojson (x : start_pipeline_execution_input) =
  assoc_to_yojson
    [
      ( "sourceRevisions",
        option_to_yojson source_revision_override_list_to_yojson x.source_revisions );
      ( "clientRequestToken",
        Some
          (client_request_token_to_yojson
             (match x.client_request_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ()))
      );
      ("variables", option_to_yojson pipeline_variable_list_to_yojson x.variables);
      ("name", Some (pipeline_name_to_yojson x.name));
    ]

let stage_transition_type_to_yojson (x : stage_transition_type) =
  match x with
  | Outbound -> `String "Outbound"
  | Inbound -> `String "Inbound"
  | Unknown_value v -> `String v

let revision_change_identifier_to_yojson = string_to_yojson

let action_revision_to_yojson (x : action_revision) =
  assoc_to_yojson
    [
      ("created", Some (timestamp_to_yojson x.created));
      ("revisionChangeId", Some (revision_change_identifier_to_yojson x.revision_change_id));
      ("revisionId", Some (revision_to_yojson x.revision_id));
    ]

let execution_summary_to_yojson = string_to_yojson
let execution_id_to_yojson = string_to_yojson
let percentage_to_yojson = int_to_yojson
let revision_summary_to_yojson = string_to_yojson
let description_to_yojson = string_to_yojson
let minimum_artifact_count_to_yojson = int_to_yojson
let maximum_artifact_count_to_yojson = int_to_yojson

let artifact_details_to_yojson (x : artifact_details) =
  assoc_to_yojson
    [
      ("maximumCount", Some (maximum_artifact_count_to_yojson x.maximum_count));
      ("minimumCount", Some (minimum_artifact_count_to_yojson x.minimum_count));
    ]

let latest_in_pipeline_execution_filter_to_yojson (x : latest_in_pipeline_execution_filter) =
  assoc_to_yojson
    [
      ("startTimeRange", Some (start_time_range_to_yojson x.start_time_range));
      ("pipelineExecutionId", Some (pipeline_execution_id_to_yojson x.pipeline_execution_id));
    ]

let rule_execution_filter_to_yojson (x : rule_execution_filter) =
  assoc_to_yojson
    [
      ( "latestInPipelineExecution",
        option_to_yojson latest_in_pipeline_execution_filter_to_yojson
          x.latest_in_pipeline_execution );
      ( "pipelineExecutionId",
        option_to_yojson pipeline_execution_id_to_yojson x.pipeline_execution_id );
    ]

let rollback_stage_input_to_yojson (x : rollback_stage_input) =
  assoc_to_yojson
    [
      ( "targetPipelineExecutionId",
        Some (pipeline_execution_id_to_yojson x.target_pipeline_execution_id) );
      ("stageName", Some (stage_name_to_yojson x.stage_name));
      ("pipelineName", Some (pipeline_name_to_yojson x.pipeline_name));
    ]

let retry_stage_execution_input_to_yojson (x : retry_stage_execution_input) =
  assoc_to_yojson
    [
      ("retryMode", Some (stage_retry_mode_to_yojson x.retry_mode));
      ("pipelineExecutionId", Some (pipeline_execution_id_to_yojson x.pipeline_execution_id));
      ("stageName", Some (stage_name_to_yojson x.stage_name));
      ("pipelineName", Some (pipeline_name_to_yojson x.pipeline_name));
    ]

let register_webhook_with_third_party_input_to_yojson (x : register_webhook_with_third_party_input)
    =
  assoc_to_yojson [ ("webhookName", option_to_yojson webhook_name_to_yojson x.webhook_name) ]

let action_configuration_queryable_value_to_yojson = string_to_yojson

let query_param_map_to_yojson tree =
  map_to_yojson action_configuration_key_to_yojson action_configuration_queryable_value_to_yojson
    tree

let put_webhook_input_to_yojson (x : put_webhook_input) =
  assoc_to_yojson
    [
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ("webhook", Some (webhook_definition_to_yojson x.webhook));
    ]

let client_token_to_yojson = string_to_yojson

let current_revision_to_yojson (x : current_revision) =
  assoc_to_yojson
    [
      ("revisionSummary", option_to_yojson revision_summary_to_yojson x.revision_summary);
      ("created", option_to_yojson time_to_yojson x.created);
      ("changeIdentifier", Some (revision_change_identifier_to_yojson x.change_identifier));
      ("revision", Some (revision_to_yojson x.revision));
    ]

let execution_details_to_yojson (x : execution_details) =
  assoc_to_yojson
    [
      ("percentComplete", option_to_yojson percentage_to_yojson x.percent_complete);
      ("externalExecutionId", option_to_yojson execution_id_to_yojson x.external_execution_id);
      ("summary", option_to_yojson execution_summary_to_yojson x.summary);
    ]

let put_third_party_job_success_result_input_to_yojson
    (x : put_third_party_job_success_result_input) =
  assoc_to_yojson
    [
      ("executionDetails", option_to_yojson execution_details_to_yojson x.execution_details);
      ("continuationToken", option_to_yojson continuation_token_to_yojson x.continuation_token);
      ("currentRevision", option_to_yojson current_revision_to_yojson x.current_revision);
      ("clientToken", Some (client_token_to_yojson x.client_token));
      ("jobId", Some (third_party_job_id_to_yojson x.job_id));
    ]

let failure_type_to_yojson (x : failure_type) =
  match x with
  | SystemUnavailable -> `String "SystemUnavailable"
  | RevisionUnavailable -> `String "RevisionUnavailable"
  | RevisionOutOfSync -> `String "RevisionOutOfSync"
  | PermissionError -> `String "PermissionError"
  | ConfigurationError -> `String "ConfigurationError"
  | JobFailed -> `String "JobFailed"
  | Unknown_value v -> `String v

let failure_details_to_yojson (x : failure_details) =
  assoc_to_yojson
    [
      ("externalExecutionId", option_to_yojson execution_id_to_yojson x.external_execution_id);
      ("message", Some (message_to_yojson x.message));
      ("type", Some (failure_type_to_yojson x.type_));
    ]

let put_third_party_job_failure_result_input_to_yojson
    (x : put_third_party_job_failure_result_input) =
  assoc_to_yojson
    [
      ("failureDetails", Some (failure_details_to_yojson x.failure_details));
      ("clientToken", Some (client_token_to_yojson x.client_token));
      ("jobId", Some (third_party_job_id_to_yojson x.job_id));
    ]

let output_variables_value_to_yojson = string_to_yojson
let output_variables_key_to_yojson = string_to_yojson

let output_variables_map_to_yojson tree =
  map_to_yojson output_variables_key_to_yojson output_variables_value_to_yojson tree

let put_job_success_result_input_to_yojson (x : put_job_success_result_input) =
  assoc_to_yojson
    [
      ("outputVariables", option_to_yojson output_variables_map_to_yojson x.output_variables);
      ("executionDetails", option_to_yojson execution_details_to_yojson x.execution_details);
      ("continuationToken", option_to_yojson continuation_token_to_yojson x.continuation_token);
      ("currentRevision", option_to_yojson current_revision_to_yojson x.current_revision);
      ("jobId", Some (job_id_to_yojson x.job_id));
    ]

let put_job_failure_result_input_to_yojson (x : put_job_failure_result_input) =
  assoc_to_yojson
    [
      ("failureDetails", Some (failure_details_to_yojson x.failure_details));
      ("jobId", Some (job_id_to_yojson x.job_id));
    ]

let approval_summary_to_yojson = string_to_yojson

let approval_status_to_yojson (x : approval_status) =
  match x with
  | Rejected -> `String "Rejected"
  | Approved -> `String "Approved"
  | Unknown_value v -> `String v

let approval_result_to_yojson (x : approval_result) =
  assoc_to_yojson
    [
      ("status", Some (approval_status_to_yojson x.status));
      ("summary", Some (approval_summary_to_yojson x.summary));
    ]

let approval_token_to_yojson = string_to_yojson

let put_approval_result_input_to_yojson (x : put_approval_result_input) =
  assoc_to_yojson
    [
      ("token", Some (approval_token_to_yojson x.token));
      ("result", Some (approval_result_to_yojson x.result_));
      ("actionName", Some (action_name_to_yojson x.action_name));
      ("stageName", Some (stage_name_to_yojson x.stage_name));
      ("pipelineName", Some (pipeline_name_to_yojson x.pipeline_name));
    ]

let put_action_revision_input_to_yojson (x : put_action_revision_input) =
  assoc_to_yojson
    [
      ("actionRevision", Some (action_revision_to_yojson x.action_revision));
      ("actionName", Some (action_name_to_yojson x.action_name));
      ("stageName", Some (stage_name_to_yojson x.stage_name));
      ("pipelineName", Some (pipeline_name_to_yojson x.pipeline_name));
    ]

let max_batch_size_to_yojson = int_to_yojson

let poll_for_third_party_jobs_input_to_yojson (x : poll_for_third_party_jobs_input) =
  assoc_to_yojson
    [
      ("maxBatchSize", option_to_yojson max_batch_size_to_yojson x.max_batch_size);
      ("actionTypeId", Some (action_type_id_to_yojson x.action_type_id));
    ]

let poll_for_jobs_input_to_yojson (x : poll_for_jobs_input) =
  assoc_to_yojson
    [
      ("queryParam", option_to_yojson query_param_map_to_yojson x.query_param);
      ("maxBatchSize", option_to_yojson max_batch_size_to_yojson x.max_batch_size);
      ("actionTypeId", Some (action_type_id_to_yojson x.action_type_id));
    ]

let pipeline_execution_filter_to_yojson (x : pipeline_execution_filter) =
  assoc_to_yojson
    [
      ("succeededInStage", option_to_yojson succeeded_in_stage_filter_to_yojson x.succeeded_in_stage);
    ]

let condition_type_to_yojson (x : condition_type) =
  match x with
  | ON_SUCCESS -> `String "ON_SUCCESS"
  | BEFORE_ENTRY -> `String "BEFORE_ENTRY"
  | Unknown_value v -> `String v

let override_stage_condition_input_to_yojson (x : override_stage_condition_input) =
  assoc_to_yojson
    [
      ("conditionType", Some (condition_type_to_yojson x.condition_type));
      ("pipelineExecutionId", Some (pipeline_execution_id_to_yojson x.pipeline_execution_id));
      ("stageName", Some (stage_name_to_yojson x.stage_name));
      ("pipelineName", Some (pipeline_name_to_yojson x.pipeline_name));
    ]

let next_token_to_yojson = string_to_yojson
let max_results_to_yojson = int_to_yojson
let max_pipelines_to_yojson = int_to_yojson

let list_webhooks_input_to_yojson (x : list_webhooks_input) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
    ]

let list_tags_for_resource_input_to_yojson (x : list_tags_for_resource_input) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("resourceArn", Some (resource_arn_to_yojson x.resource_arn));
    ]

let list_rule_types_input_to_yojson (x : list_rule_types_input) =
  assoc_to_yojson
    [
      ("regionFilter", option_to_yojson aws_region_name_to_yojson x.region_filter);
      ("ruleOwnerFilter", option_to_yojson rule_owner_to_yojson x.rule_owner_filter);
    ]

let list_rule_executions_input_to_yojson (x : list_rule_executions_input) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("filter", option_to_yojson rule_execution_filter_to_yojson x.filter);
      ("pipelineName", Some (pipeline_name_to_yojson x.pipeline_name));
    ]

let list_pipelines_input_to_yojson (x : list_pipelines_input) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson max_pipelines_to_yojson x.max_results);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
    ]

let list_pipeline_executions_input_to_yojson (x : list_pipeline_executions_input) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("filter", option_to_yojson pipeline_execution_filter_to_yojson x.filter);
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("pipelineName", Some (pipeline_name_to_yojson x.pipeline_name));
    ]

let list_deploy_action_execution_targets_input_to_yojson
    (x : list_deploy_action_execution_targets_input) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("filters", option_to_yojson target_filter_list_to_yojson x.filters);
      ("actionExecutionId", Some (action_execution_id_to_yojson x.action_execution_id));
      ("pipelineName", option_to_yojson pipeline_name_to_yojson x.pipeline_name);
    ]

let action_type_settings_to_yojson (x : action_type_settings) =
  assoc_to_yojson
    [
      ("revisionUrlTemplate", option_to_yojson url_template_to_yojson x.revision_url_template);
      ("executionUrlTemplate", option_to_yojson url_template_to_yojson x.execution_url_template);
      ("entityUrlTemplate", option_to_yojson url_template_to_yojson x.entity_url_template);
      ("thirdPartyConfigurationUrl", option_to_yojson url_to_yojson x.third_party_configuration_url);
    ]

let action_configuration_property_type_to_yojson (x : action_configuration_property_type) =
  match x with
  | Boolean -> `String "Boolean"
  | Number -> `String "Number"
  | String -> `String "String"
  | Unknown_value v -> `String v

let action_configuration_property_to_yojson (x : action_configuration_property) =
  assoc_to_yojson
    [
      ("type", option_to_yojson action_configuration_property_type_to_yojson x.type_);
      ("description", option_to_yojson description_to_yojson x.description);
      ("queryable", option_to_yojson boolean__to_yojson x.queryable);
      ("secret", Some (boolean__to_yojson x.secret));
      ("key", Some (boolean__to_yojson x.key));
      ("required", Some (boolean__to_yojson x.required));
      ("name", Some (action_configuration_key_to_yojson x.name));
    ]

let action_configuration_property_list_to_yojson tree =
  list_to_yojson action_configuration_property_to_yojson tree

let list_action_types_input_to_yojson (x : list_action_types_input) =
  assoc_to_yojson
    [
      ("regionFilter", option_to_yojson aws_region_name_to_yojson x.region_filter);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("actionOwnerFilter", option_to_yojson action_owner_to_yojson x.action_owner_filter);
    ]

let action_execution_filter_to_yojson (x : action_execution_filter) =
  assoc_to_yojson
    [
      ( "latestInPipelineExecution",
        option_to_yojson latest_in_pipeline_execution_filter_to_yojson
          x.latest_in_pipeline_execution );
      ( "pipelineExecutionId",
        option_to_yojson pipeline_execution_id_to_yojson x.pipeline_execution_id );
    ]

let list_action_executions_input_to_yojson (x : list_action_executions_input) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("filter", option_to_yojson action_execution_filter_to_yojson x.filter);
      ("pipelineName", Some (pipeline_name_to_yojson x.pipeline_name));
    ]

let get_third_party_job_details_input_to_yojson (x : get_third_party_job_details_input) =
  assoc_to_yojson
    [
      ("clientToken", Some (client_token_to_yojson x.client_token));
      ("jobId", Some (third_party_job_id_to_yojson x.job_id));
    ]

let get_pipeline_state_input_to_yojson (x : get_pipeline_state_input) =
  assoc_to_yojson [ ("name", Some (pipeline_name_to_yojson x.name)) ]

let get_pipeline_input_to_yojson (x : get_pipeline_input) =
  assoc_to_yojson
    [
      ("version", option_to_yojson pipeline_version_to_yojson x.version);
      ("name", Some (pipeline_name_to_yojson x.name));
    ]

let get_pipeline_execution_input_to_yojson (x : get_pipeline_execution_input) =
  assoc_to_yojson
    [
      ("pipelineExecutionId", Some (pipeline_execution_id_to_yojson x.pipeline_execution_id));
      ("pipelineName", Some (pipeline_name_to_yojson x.pipeline_name));
    ]

let get_job_details_input_to_yojson (x : get_job_details_input) =
  assoc_to_yojson [ ("jobId", Some (job_id_to_yojson x.job_id)) ]

let get_action_type_input_to_yojson (x : get_action_type_input) =
  assoc_to_yojson
    [
      ("version", Some (version_to_yojson x.version));
      ("provider", Some (action_provider_to_yojson x.provider));
      ("owner", Some (action_type_owner_to_yojson x.owner));
      ("category", Some (action_category_to_yojson x.category));
    ]

let enable_stage_transition_input_to_yojson (x : enable_stage_transition_input) =
  assoc_to_yojson
    [
      ("transitionType", Some (stage_transition_type_to_yojson x.transition_type));
      ("stageName", Some (stage_name_to_yojson x.stage_name));
      ("pipelineName", Some (pipeline_name_to_yojson x.pipeline_name));
    ]

let disable_stage_transition_input_to_yojson (x : disable_stage_transition_input) =
  assoc_to_yojson
    [
      ("reason", Some (disabled_reason_to_yojson x.reason));
      ("transitionType", Some (stage_transition_type_to_yojson x.transition_type));
      ("stageName", Some (stage_name_to_yojson x.stage_name));
      ("pipelineName", Some (pipeline_name_to_yojson x.pipeline_name));
    ]

let deregister_webhook_with_third_party_input_to_yojson
    (x : deregister_webhook_with_third_party_input) =
  assoc_to_yojson [ ("webhookName", option_to_yojson webhook_name_to_yojson x.webhook_name) ]

let delete_webhook_input_to_yojson (x : delete_webhook_input) =
  assoc_to_yojson [ ("name", Some (webhook_name_to_yojson x.name)) ]

let delete_pipeline_input_to_yojson (x : delete_pipeline_input) =
  assoc_to_yojson [ ("name", Some (pipeline_name_to_yojson x.name)) ]

let delete_custom_action_type_input_to_yojson (x : delete_custom_action_type_input) =
  assoc_to_yojson
    [
      ("version", Some (version_to_yojson x.version));
      ("provider", Some (action_provider_to_yojson x.provider));
      ("category", Some (action_category_to_yojson x.category));
    ]

let create_pipeline_input_to_yojson (x : create_pipeline_input) =
  assoc_to_yojson
    [
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ("pipeline", Some (pipeline_declaration_to_yojson x.pipeline));
    ]

let create_custom_action_type_input_to_yojson (x : create_custom_action_type_input) =
  assoc_to_yojson
    [
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ("outputArtifactDetails", Some (artifact_details_to_yojson x.output_artifact_details));
      ("inputArtifactDetails", Some (artifact_details_to_yojson x.input_artifact_details));
      ( "configurationProperties",
        option_to_yojson action_configuration_property_list_to_yojson x.configuration_properties );
      ("settings", option_to_yojson action_type_settings_to_yojson x.settings);
      ("version", Some (version_to_yojson x.version));
      ("provider", Some (action_provider_to_yojson x.provider));
      ("category", Some (action_category_to_yojson x.category));
    ]

let acknowledge_third_party_job_input_to_yojson (x : acknowledge_third_party_job_input) =
  assoc_to_yojson
    [
      ("clientToken", Some (client_token_to_yojson x.client_token));
      ("nonce", Some (nonce_to_yojson x.nonce));
      ("jobId", Some (third_party_job_id_to_yojson x.job_id));
    ]

let acknowledge_job_input_to_yojson (x : acknowledge_job_input) =
  assoc_to_yojson
    [ ("nonce", Some (nonce_to_yojson x.nonce)); ("jobId", Some (job_id_to_yojson x.job_id)) ]
