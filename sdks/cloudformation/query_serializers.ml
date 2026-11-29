open Types

let resource_type_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let resource_types_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" resource_type_to_query path xs

let visibility_to_query path (x : visibility) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with PRIVATE -> "PRIVATE" | PUBLIC -> "PUBLIC" | Unknown_value v -> v)

let version_bump_to_query path (x : version_bump) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with MINOR -> "MINOR" | MAJOR -> "MAJOR" | Unknown_value v -> v)

let parameter_key_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let parameter_value_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let description_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let capability_to_query path (x : capability) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | CAPABILITY_AUTO_EXPAND -> "CAPABILITY_AUTO_EXPAND"
    | CAPABILITY_NAMED_IAM -> "CAPABILITY_NAMED_IAM"
    | CAPABILITY_IAM -> "CAPABILITY_IAM"
    | Unknown_value v -> v)

let capabilities_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" capability_to_query path xs

let template_body_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let template_ur_l_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let validate_template_input_to_query path (x : validate_template_input) =
  List.concat
    [
      (match x.template_ur_l with
      | None -> []
      | Some v -> template_ur_l_to_query (List.append path [ "TemplateURL" ]) v);
      (match x.template_body with
      | None -> []
      | Some v -> template_body_to_query (List.append path [ "TemplateBody" ]) v);
    ]

let use_previous_value_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.bool_field path v
let use_previous_template_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.bool_field path v
let stack_id_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let enable_termination_protection_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.bool_field path v

let stack_name_or_id_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let update_termination_protection_input_to_query path (x : update_termination_protection_input) =
  List.concat
    [
      stack_name_or_id_to_query (List.append path [ "StackName" ]) x.stack_name;
      enable_termination_protection_to_query
        (List.append path [ "EnableTerminationProtection" ])
        x.enable_termination_protection;
    ]

let client_request_token_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let stack_set_name_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let parameter_to_query path (x : parameter) =
  List.concat
    [
      (match x.resolved_value with
      | None -> []
      | Some v -> parameter_value_to_query (List.append path [ "ResolvedValue" ]) v);
      (match x.use_previous_value with
      | None -> []
      | Some v -> use_previous_value_to_query (List.append path [ "UsePreviousValue" ]) v);
      (match x.parameter_value with
      | None -> []
      | Some v -> parameter_value_to_query (List.append path [ "ParameterValue" ]) v);
      (match x.parameter_key with
      | None -> []
      | Some v -> parameter_key_to_query (List.append path [ "ParameterKey" ]) v);
    ]

let parameters_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" parameter_to_query path xs

let tag_key_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let tag_value_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let tag_to_query path (x : tag) =
  List.concat
    [
      tag_value_to_query (List.append path [ "Value" ]) x.value;
      tag_key_to_query (List.append path [ "Key" ]) x.key;
    ]

let tags_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" tag_to_query path xs

let region_concurrency_type_to_query path (x : region_concurrency_type) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with PARALLEL -> "PARALLEL" | SEQUENTIAL -> "SEQUENTIAL" | Unknown_value v -> v)

let region_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let region_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" region_to_query path xs

let failure_tolerance_count_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.int_field path v

let failure_tolerance_percentage_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.int_field path v

let max_concurrent_count_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.int_field path v

let max_concurrent_percentage_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.int_field path v

let concurrency_mode_to_query path (x : concurrency_mode) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | SOFT_FAILURE_TOLERANCE -> "SOFT_FAILURE_TOLERANCE"
    | STRICT_FAILURE_TOLERANCE -> "STRICT_FAILURE_TOLERANCE"
    | Unknown_value v -> v)

let stack_set_operation_preferences_to_query path (x : stack_set_operation_preferences) =
  List.concat
    [
      (match x.concurrency_mode with
      | None -> []
      | Some v -> concurrency_mode_to_query (List.append path [ "ConcurrencyMode" ]) v);
      (match x.max_concurrent_percentage with
      | None -> []
      | Some v ->
          max_concurrent_percentage_to_query (List.append path [ "MaxConcurrentPercentage" ]) v);
      (match x.max_concurrent_count with
      | None -> []
      | Some v -> max_concurrent_count_to_query (List.append path [ "MaxConcurrentCount" ]) v);
      (match x.failure_tolerance_percentage with
      | None -> []
      | Some v ->
          failure_tolerance_percentage_to_query
            (List.append path [ "FailureTolerancePercentage" ])
            v);
      (match x.failure_tolerance_count with
      | None -> []
      | Some v -> failure_tolerance_count_to_query (List.append path [ "FailureToleranceCount" ]) v);
      (match x.region_order with
      | None -> []
      | Some v -> region_list_to_query (List.append path [ "RegionOrder" ]) v);
      (match x.region_concurrency_type with
      | None -> []
      | Some v -> region_concurrency_type_to_query (List.append path [ "RegionConcurrencyType" ]) v);
    ]

let role_ar_n_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let execution_role_name_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let account_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let account_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" account_to_query path xs

let accounts_url_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let organizational_unit_id_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let organizational_unit_id_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" organizational_unit_id_to_query path
    xs

let account_filter_type_to_query path (x : account_filter_type) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | UNION -> "UNION"
    | DIFFERENCE -> "DIFFERENCE"
    | INTERSECTION -> "INTERSECTION"
    | NONE -> "NONE"
    | Unknown_value v -> v)

let deployment_targets_to_query path (x : deployment_targets) =
  List.concat
    [
      (match x.account_filter_type with
      | None -> []
      | Some v -> account_filter_type_to_query (List.append path [ "AccountFilterType" ]) v);
      (match x.organizational_unit_ids with
      | None -> []
      | Some v ->
          organizational_unit_id_list_to_query (List.append path [ "OrganizationalUnitIds" ]) v);
      (match x.accounts_url with
      | None -> []
      | Some v -> accounts_url_to_query (List.append path [ "AccountsUrl" ]) v);
      (match x.accounts with
      | None -> []
      | Some v -> account_list_to_query (List.append path [ "Accounts" ]) v);
    ]

let permission_models_to_query path (x : permission_models) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | SELF_MANAGED -> "SELF_MANAGED"
    | SERVICE_MANAGED -> "SERVICE_MANAGED"
    | Unknown_value v -> v)

let auto_deployment_nullable_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.bool_field path v

let retain_stacks_on_account_removal_nullable_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.bool_field path v

let stack_set_ar_n_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let stack_set_arn_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" stack_set_ar_n_to_query path xs

let auto_deployment_to_query path (x : auto_deployment) =
  List.concat
    [
      (match x.depends_on with
      | None -> []
      | Some v -> stack_set_arn_list_to_query (List.append path [ "DependsOn" ]) v);
      (match x.retain_stacks_on_account_removal with
      | None -> []
      | Some v ->
          retain_stacks_on_account_removal_nullable_to_query
            (List.append path [ "RetainStacksOnAccountRemoval" ])
            v);
      (match x.enabled with
      | None -> []
      | Some v -> auto_deployment_nullable_to_query (List.append path [ "Enabled" ]) v);
    ]

let call_as_to_query path (x : call_as) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with DELEGATED_ADMIN -> "DELEGATED_ADMIN" | SELF -> "SELF" | Unknown_value v -> v)

let managed_execution_nullable_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.bool_field path v

let managed_execution_to_query path (x : managed_execution) =
  List.concat
    [
      (match x.active with
      | None -> []
      | Some v -> managed_execution_nullable_to_query (List.append path [ "Active" ]) v);
    ]

let update_stack_set_input_to_query path (x : update_stack_set_input) =
  List.concat
    [
      (match x.managed_execution with
      | None -> []
      | Some v -> managed_execution_to_query (List.append path [ "ManagedExecution" ]) v);
      (match x.call_as with
      | None -> []
      | Some v -> call_as_to_query (List.append path [ "CallAs" ]) v);
      (match x.regions with
      | None -> []
      | Some v -> region_list_to_query (List.append path [ "Regions" ]) v);
      (match x.accounts with
      | None -> []
      | Some v -> account_list_to_query (List.append path [ "Accounts" ]) v);
      (match x.operation_id with
      | None ->
          client_request_token_to_query
            (List.append path [ "OperationId" ])
            (Smaws_Lib.Uuid.generate ())
      | Some v -> client_request_token_to_query (List.append path [ "OperationId" ]) v);
      (match x.auto_deployment with
      | None -> []
      | Some v -> auto_deployment_to_query (List.append path [ "AutoDeployment" ]) v);
      (match x.permission_model with
      | None -> []
      | Some v -> permission_models_to_query (List.append path [ "PermissionModel" ]) v);
      (match x.deployment_targets with
      | None -> []
      | Some v -> deployment_targets_to_query (List.append path [ "DeploymentTargets" ]) v);
      (match x.execution_role_name with
      | None -> []
      | Some v -> execution_role_name_to_query (List.append path [ "ExecutionRoleName" ]) v);
      (match x.administration_role_ar_n with
      | None -> []
      | Some v -> role_ar_n_to_query (List.append path [ "AdministrationRoleARN" ]) v);
      (match x.operation_preferences with
      | None -> []
      | Some v ->
          stack_set_operation_preferences_to_query (List.append path [ "OperationPreferences" ]) v);
      (match x.tags with None -> [] | Some v -> tags_to_query (List.append path [ "Tags" ]) v);
      (match x.capabilities with
      | None -> []
      | Some v -> capabilities_to_query (List.append path [ "Capabilities" ]) v);
      (match x.parameters with
      | None -> []
      | Some v -> parameters_to_query (List.append path [ "Parameters" ]) v);
      (match x.use_previous_template with
      | None -> []
      | Some v -> use_previous_template_to_query (List.append path [ "UsePreviousTemplate" ]) v);
      (match x.template_ur_l with
      | None -> []
      | Some v -> template_ur_l_to_query (List.append path [ "TemplateURL" ]) v);
      (match x.template_body with
      | None -> []
      | Some v -> template_body_to_query (List.append path [ "TemplateBody" ]) v);
      (match x.description with
      | None -> []
      | Some v -> description_to_query (List.append path [ "Description" ]) v);
      stack_set_name_to_query (List.append path [ "StackSetName" ]) x.stack_set_name;
    ]

let operation_id_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let stack_set_name_or_id_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let update_stack_instances_input_to_query path (x : update_stack_instances_input) =
  List.concat
    [
      (match x.call_as with
      | None -> []
      | Some v -> call_as_to_query (List.append path [ "CallAs" ]) v);
      (match x.operation_id with
      | None ->
          client_request_token_to_query
            (List.append path [ "OperationId" ])
            (Smaws_Lib.Uuid.generate ())
      | Some v -> client_request_token_to_query (List.append path [ "OperationId" ]) v);
      (match x.operation_preferences with
      | None -> []
      | Some v ->
          stack_set_operation_preferences_to_query (List.append path [ "OperationPreferences" ]) v);
      (match x.parameter_overrides with
      | None -> []
      | Some v -> parameters_to_query (List.append path [ "ParameterOverrides" ]) v);
      region_list_to_query (List.append path [ "Regions" ]) x.regions;
      (match x.deployment_targets with
      | None -> []
      | Some v -> deployment_targets_to_query (List.append path [ "DeploymentTargets" ]) v);
      (match x.accounts with
      | None -> []
      | Some v -> account_list_to_query (List.append path [ "Accounts" ]) v);
      stack_set_name_or_id_to_query (List.append path [ "StackSetName" ]) x.stack_set_name;
    ]

let stack_name_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let stack_policy_during_update_body_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let stack_policy_during_update_ur_l_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let arn_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let type__to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let rollback_trigger_to_query path (x : rollback_trigger) =
  List.concat
    [
      type__to_query (List.append path [ "Type" ]) x.type_;
      arn_to_query (List.append path [ "Arn" ]) x.arn;
    ]

let rollback_triggers_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" rollback_trigger_to_query path xs

let monitoring_time_in_minutes_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.int_field path v

let rollback_configuration_to_query path (x : rollback_configuration) =
  List.concat
    [
      (match x.monitoring_time_in_minutes with
      | None -> []
      | Some v ->
          monitoring_time_in_minutes_to_query (List.append path [ "MonitoringTimeInMinutes" ]) v);
      (match x.rollback_triggers with
      | None -> []
      | Some v -> rollback_triggers_to_query (List.append path [ "RollbackTriggers" ]) v);
    ]

let stack_policy_body_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let stack_policy_ur_l_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let notification_ar_n_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let notification_ar_ns_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" notification_ar_n_to_query path xs

let disable_rollback_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.bool_field path v

let retain_except_on_create_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.bool_field path v

let deployment_config_mode_to_query path (x : deployment_config_mode) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with EXPRESS -> "EXPRESS" | STANDARD -> "STANDARD" | Unknown_value v -> v)

let deployment_config_to_query path (x : deployment_config) =
  List.concat
    [
      (match x.disable_rollback with
      | None -> []
      | Some v -> disable_rollback_to_query (List.append path [ "DisableRollback" ]) v);
      (match x.mode with
      | None -> []
      | Some v -> deployment_config_mode_to_query (List.append path [ "Mode" ]) v);
    ]

let disable_validation_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.bool_field path v

let update_stack_input_to_query path (x : update_stack_input) =
  List.concat
    [
      (match x.disable_validation with
      | None -> []
      | Some v -> disable_validation_to_query (List.append path [ "DisableValidation" ]) v);
      (match x.deployment_config with
      | None -> []
      | Some v -> deployment_config_to_query (List.append path [ "DeploymentConfig" ]) v);
      (match x.retain_except_on_create with
      | None -> []
      | Some v -> retain_except_on_create_to_query (List.append path [ "RetainExceptOnCreate" ]) v);
      (match x.client_request_token with
      | None -> []
      | Some v -> client_request_token_to_query (List.append path [ "ClientRequestToken" ]) v);
      (match x.disable_rollback with
      | None -> []
      | Some v -> disable_rollback_to_query (List.append path [ "DisableRollback" ]) v);
      (match x.tags with None -> [] | Some v -> tags_to_query (List.append path [ "Tags" ]) v);
      (match x.notification_ar_ns with
      | None -> []
      | Some v -> notification_ar_ns_to_query (List.append path [ "NotificationARNs" ]) v);
      (match x.stack_policy_ur_l with
      | None -> []
      | Some v -> stack_policy_ur_l_to_query (List.append path [ "StackPolicyURL" ]) v);
      (match x.stack_policy_body with
      | None -> []
      | Some v -> stack_policy_body_to_query (List.append path [ "StackPolicyBody" ]) v);
      (match x.rollback_configuration with
      | None -> []
      | Some v -> rollback_configuration_to_query (List.append path [ "RollbackConfiguration" ]) v);
      (match x.role_ar_n with
      | None -> []
      | Some v -> role_ar_n_to_query (List.append path [ "RoleARN" ]) v);
      (match x.resource_types with
      | None -> []
      | Some v -> resource_types_to_query (List.append path [ "ResourceTypes" ]) v);
      (match x.capabilities with
      | None -> []
      | Some v -> capabilities_to_query (List.append path [ "Capabilities" ]) v);
      (match x.parameters with
      | None -> []
      | Some v -> parameters_to_query (List.append path [ "Parameters" ]) v);
      (match x.stack_policy_during_update_ur_l with
      | None -> []
      | Some v ->
          stack_policy_during_update_ur_l_to_query
            (List.append path [ "StackPolicyDuringUpdateURL" ])
            v);
      (match x.stack_policy_during_update_body with
      | None -> []
      | Some v ->
          stack_policy_during_update_body_to_query
            (List.append path [ "StackPolicyDuringUpdateBody" ])
            v);
      (match x.use_previous_template with
      | None -> []
      | Some v -> use_previous_template_to_query (List.append path [ "UsePreviousTemplate" ]) v);
      (match x.template_ur_l with
      | None -> []
      | Some v -> template_ur_l_to_query (List.append path [ "TemplateURL" ]) v);
      (match x.template_body with
      | None -> []
      | Some v -> template_body_to_query (List.append path [ "TemplateBody" ]) v);
      stack_name_to_query (List.append path [ "StackName" ]) x.stack_name;
    ]

let generated_template_name_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let logical_resource_id_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let resource_identifier_property_value_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let resource_identifier_property_key_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let resource_identifier_properties_to_query path pairs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.map_to_query "key" "value"
    resource_identifier_property_key_to_query resource_identifier_property_value_to_query path pairs

let resource_definition_to_query path (x : resource_definition) =
  List.concat
    [
      resource_identifier_properties_to_query
        (List.append path [ "ResourceIdentifier" ])
        x.resource_identifier;
      (match x.logical_resource_id with
      | None -> []
      | Some v -> logical_resource_id_to_query (List.append path [ "LogicalResourceId" ]) v);
      resource_type_to_query (List.append path [ "ResourceType" ]) x.resource_type;
    ]

let resource_definitions_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" resource_definition_to_query path xs

let jazz_logical_resource_ids_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" logical_resource_id_to_query path xs

let refresh_all_resources_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.bool_field path v

let generated_template_deletion_policy_to_query path (x : generated_template_deletion_policy) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with RETAIN -> "RETAIN" | DELETE -> "DELETE" | Unknown_value v -> v)

let generated_template_update_replace_policy_to_query path
    (x : generated_template_update_replace_policy) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with RETAIN -> "RETAIN" | DELETE -> "DELETE" | Unknown_value v -> v)

let template_configuration_to_query path (x : template_configuration) =
  List.concat
    [
      (match x.update_replace_policy with
      | None -> []
      | Some v ->
          generated_template_update_replace_policy_to_query
            (List.append path [ "UpdateReplacePolicy" ])
            v);
      (match x.deletion_policy with
      | None -> []
      | Some v ->
          generated_template_deletion_policy_to_query (List.append path [ "DeletionPolicy" ]) v);
    ]

let update_generated_template_input_to_query path (x : update_generated_template_input) =
  List.concat
    [
      (match x.template_configuration with
      | None -> []
      | Some v -> template_configuration_to_query (List.append path [ "TemplateConfiguration" ]) v);
      (match x.refresh_all_resources with
      | None -> []
      | Some v -> refresh_all_resources_to_query (List.append path [ "RefreshAllResources" ]) v);
      (match x.remove_resources with
      | None -> []
      | Some v -> jazz_logical_resource_ids_to_query (List.append path [ "RemoveResources" ]) v);
      (match x.add_resources with
      | None -> []
      | Some v -> resource_definitions_to_query (List.append path [ "AddResources" ]) v);
      (match x.new_generated_template_name with
      | None -> []
      | Some v ->
          generated_template_name_to_query (List.append path [ "NewGeneratedTemplateName" ]) v);
      generated_template_name_to_query
        (List.append path [ "GeneratedTemplateName" ])
        x.generated_template_name;
    ]

let type_arn_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let type_configuration_alias_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let type_configuration_arn_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let third_party_type_to_query path (x : third_party_type) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | HOOK -> "HOOK"
    | MODULE -> "MODULE"
    | RESOURCE -> "RESOURCE"
    | Unknown_value v -> v)

let type_name_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let type_configuration_identifier_to_query path (x : type_configuration_identifier) =
  List.concat
    [
      (match x.type_name with
      | None -> []
      | Some v -> type_name_to_query (List.append path [ "TypeName" ]) v);
      (match x.type_ with
      | None -> []
      | Some v -> third_party_type_to_query (List.append path [ "Type" ]) v);
      (match x.type_configuration_arn with
      | None -> []
      | Some v -> type_configuration_arn_to_query (List.append path [ "TypeConfigurationArn" ]) v);
      (match x.type_configuration_alias with
      | None -> []
      | Some v ->
          type_configuration_alias_to_query (List.append path [ "TypeConfigurationAlias" ]) v);
      (match x.type_arn with
      | None -> []
      | Some v -> type_arn_to_query (List.append path [ "TypeArn" ]) v);
    ]

let registry_type_to_query path (x : registry_type) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | HOOK -> "HOOK"
    | MODULE -> "MODULE"
    | RESOURCE -> "RESOURCE"
    | Unknown_value v -> v)

let type_version_id_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let public_version_number_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let publisher_id_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let type_name_prefix_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let category_to_query path (x : category) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | AWS_TYPES -> "AWS_TYPES"
    | THIRD_PARTY -> "THIRD_PARTY"
    | ACTIVATED -> "ACTIVATED"
    | REGISTERED -> "REGISTERED"
    | Unknown_value v -> v)

let type_filters_to_query path (x : type_filters) =
  List.concat
    [
      (match x.type_name_prefix with
      | None -> []
      | Some v -> type_name_prefix_to_query (List.append path [ "TypeNamePrefix" ]) v);
      (match x.publisher_id with
      | None -> []
      | Some v -> publisher_id_to_query (List.append path [ "PublisherId" ]) v);
      (match x.category with
      | None -> []
      | Some v -> category_to_query (List.append path [ "Category" ]) v);
    ]

let type_configuration_identifiers_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member"
    type_configuration_identifier_to_query path xs

let type_configuration_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let treat_unrecognized_resource_types_as_warnings_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.bool_field path v

let timeout_minutes_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.int_field path v

let third_party_type_arn_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let s3_bucket_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let test_type_input_to_query path (x : test_type_input) =
  List.concat
    [
      (match x.log_delivery_bucket with
      | None -> []
      | Some v -> s3_bucket_to_query (List.append path [ "LogDeliveryBucket" ]) v);
      (match x.version_id with
      | None -> []
      | Some v -> type_version_id_to_query (List.append path [ "VersionId" ]) v);
      (match x.type_name with
      | None -> []
      | Some v -> type_name_to_query (List.append path [ "TypeName" ]) v);
      (match x.type_ with
      | None -> []
      | Some v -> third_party_type_to_query (List.append path [ "Type" ]) v);
      (match x.arn with None -> [] | Some v -> type_arn_to_query (List.append path [ "Arn" ]) v);
    ]

let template_summary_config_to_query path (x : template_summary_config) =
  List.concat
    [
      (match x.treat_unrecognized_resource_types_as_warnings with
      | None -> []
      | Some v ->
          treat_unrecognized_resource_types_as_warnings_to_query
            (List.append path [ "TreatUnrecognizedResourceTypesAsWarnings" ])
            v);
    ]

let template_stage_to_query path (x : template_stage) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with Processed -> "Processed" | Original -> "Original" | Unknown_value v -> v)

let template_format_to_query path (x : template_format) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with YAML -> "YAML" | JSON -> "JSON" | Unknown_value v -> v)

let stop_stack_set_operation_input_to_query path (x : stop_stack_set_operation_input) =
  List.concat
    [
      (match x.call_as with
      | None -> []
      | Some v -> call_as_to_query (List.append path [ "CallAs" ]) v);
      client_request_token_to_query (List.append path [ "OperationId" ]) x.operation_id;
      stack_set_name_to_query (List.append path [ "StackSetName" ]) x.stack_set_name;
    ]

let status_message_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let resource_scan_id_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let resource_type_filter_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let resource_type_filters_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" resource_type_filter_to_query path
    xs

let scan_filter_to_query path (x : scan_filter) =
  List.concat
    [
      (match x.types with
      | None -> []
      | Some v -> resource_type_filters_to_query (List.append path [ "Types" ]) v);
    ]

let scan_filters_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" scan_filter_to_query path xs

let start_resource_scan_input_to_query path (x : start_resource_scan_input) =
  List.concat
    [
      (match x.scan_filters with
      | None -> []
      | Some v -> scan_filters_to_query (List.append path [ "ScanFilters" ]) v);
      (match x.client_request_token with
      | None -> []
      | Some v -> client_request_token_to_query (List.append path [ "ClientRequestToken" ]) v);
    ]

let stack_status_to_query path (x : stack_status) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | IMPORT_ROLLBACK_COMPLETE -> "IMPORT_ROLLBACK_COMPLETE"
    | IMPORT_ROLLBACK_FAILED -> "IMPORT_ROLLBACK_FAILED"
    | IMPORT_ROLLBACK_IN_PROGRESS -> "IMPORT_ROLLBACK_IN_PROGRESS"
    | IMPORT_COMPLETE -> "IMPORT_COMPLETE"
    | IMPORT_IN_PROGRESS -> "IMPORT_IN_PROGRESS"
    | REVIEW_IN_PROGRESS -> "REVIEW_IN_PROGRESS"
    | UPDATE_ROLLBACK_COMPLETE -> "UPDATE_ROLLBACK_COMPLETE"
    | UPDATE_ROLLBACK_COMPLETE_CLEANUP_IN_PROGRESS -> "UPDATE_ROLLBACK_COMPLETE_CLEANUP_IN_PROGRESS"
    | UPDATE_ROLLBACK_FAILED -> "UPDATE_ROLLBACK_FAILED"
    | UPDATE_ROLLBACK_IN_PROGRESS -> "UPDATE_ROLLBACK_IN_PROGRESS"
    | UPDATE_FAILED -> "UPDATE_FAILED"
    | UPDATE_COMPLETE -> "UPDATE_COMPLETE"
    | UPDATE_COMPLETE_CLEANUP_IN_PROGRESS -> "UPDATE_COMPLETE_CLEANUP_IN_PROGRESS"
    | UPDATE_IN_PROGRESS -> "UPDATE_IN_PROGRESS"
    | DELETE_COMPLETE -> "DELETE_COMPLETE"
    | DELETE_FAILED -> "DELETE_FAILED"
    | DELETE_IN_PROGRESS -> "DELETE_IN_PROGRESS"
    | ROLLBACK_COMPLETE -> "ROLLBACK_COMPLETE"
    | ROLLBACK_FAILED -> "ROLLBACK_FAILED"
    | ROLLBACK_IN_PROGRESS -> "ROLLBACK_IN_PROGRESS"
    | CREATE_COMPLETE -> "CREATE_COMPLETE"
    | CREATE_FAILED -> "CREATE_FAILED"
    | CREATE_IN_PROGRESS -> "CREATE_IN_PROGRESS"
    | Unknown_value v -> v)

let export_name_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let deletion_mode_to_query path (x : deletion_mode) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | FORCE_DELETE_STACK -> "FORCE_DELETE_STACK"
    | STANDARD -> "STANDARD"
    | Unknown_value v -> v)

let stack_status_filter_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" stack_status_to_query path xs

let stack_set_status_to_query path (x : stack_set_status) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with DELETED -> "DELETED" | ACTIVE -> "ACTIVE" | Unknown_value v -> v)

let physical_resource_id_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let stack_resource_drift_status_to_query path (x : stack_resource_drift_status) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | UNSUPPORTED -> "UNSUPPORTED"
    | UNKNOWN -> "UNKNOWN"
    | NOT_CHECKED -> "NOT_CHECKED"
    | DELETED -> "DELETED"
    | MODIFIED -> "MODIFIED"
    | IN_SYNC -> "IN_SYNC"
    | Unknown_value v -> v)

let stack_resource_drift_status_filters_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" stack_resource_drift_status_to_query
    path xs

let stack_refactor_id_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let stack_refactor_execution_status_to_query path (x : stack_refactor_execution_status) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | ROLLBACK_FAILED -> "ROLLBACK_FAILED"
    | ROLLBACK_COMPLETE -> "ROLLBACK_COMPLETE"
    | ROLLBACK_IN_PROGRESS -> "ROLLBACK_IN_PROGRESS"
    | EXECUTE_FAILED -> "EXECUTE_FAILED"
    | EXECUTE_COMPLETE -> "EXECUTE_COMPLETE"
    | EXECUTE_IN_PROGRESS -> "EXECUTE_IN_PROGRESS"
    | OBSOLETE -> "OBSOLETE"
    | AVAILABLE -> "AVAILABLE"
    | UNAVAILABLE -> "UNAVAILABLE"
    | Unknown_value v -> v)

let stack_refactor_execution_status_filter_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member"
    stack_refactor_execution_status_to_query path xs

let resource_location_to_query path (x : resource_location) =
  List.concat
    [
      logical_resource_id_to_query (List.append path [ "LogicalResourceId" ]) x.logical_resource_id;
      stack_name_to_query (List.append path [ "StackName" ]) x.stack_name;
    ]

let resource_mapping_to_query path (x : resource_mapping) =
  List.concat
    [
      resource_location_to_query (List.append path [ "Destination" ]) x.destination;
      resource_location_to_query (List.append path [ "Source" ]) x.source;
    ]

let stack_instance_filter_name_to_query path (x : stack_instance_filter_name) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | DRIFT_STATUS -> "DRIFT_STATUS"
    | LAST_OPERATION_ID -> "LAST_OPERATION_ID"
    | DETAILED_STATUS -> "DETAILED_STATUS"
    | Unknown_value v -> v)

let stack_instance_filter_values_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let stack_instance_filter_to_query path (x : stack_instance_filter) =
  List.concat
    [
      (match x.values with
      | None -> []
      | Some v -> stack_instance_filter_values_to_query (List.append path [ "Values" ]) v);
      (match x.name with
      | None -> []
      | Some v -> stack_instance_filter_name_to_query (List.append path [ "Name" ]) v);
    ]

let stack_instance_filters_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" stack_instance_filter_to_query path
    xs

let stack_ids_url_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let stack_id_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" stack_id_to_query path xs

let hook_status_to_query path (x : hook_status) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | HOOK_FAILED -> "HOOK_FAILED"
    | HOOK_COMPLETE_FAILED -> "HOOK_COMPLETE_FAILED"
    | HOOK_COMPLETE_SUCCEEDED -> "HOOK_COMPLETE_SUCCEEDED"
    | HOOK_IN_PROGRESS -> "HOOK_IN_PROGRESS"
    | Unknown_value v -> v)

let hook_invocation_id_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let stack_drift_detection_id_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let stack_definition_to_query path (x : stack_definition) =
  List.concat
    [
      (match x.template_ur_l with
      | None -> []
      | Some v -> template_ur_l_to_query (List.append path [ "TemplateURL" ]) v);
      (match x.template_body with
      | None -> []
      | Some v -> template_body_to_query (List.append path [ "TemplateBody" ]) v);
      (match x.stack_name with
      | None -> []
      | Some v -> stack_name_to_query (List.append path [ "StackName" ]) v);
    ]

let stack_definitions_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" stack_definition_to_query path xs

let resource_signal_unique_id_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let resource_signal_status_to_query path (x : resource_signal_status) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with FAILURE -> "FAILURE" | SUCCESS -> "SUCCESS" | Unknown_value v -> v)

let signal_resource_input_to_query path (x : signal_resource_input) =
  List.concat
    [
      resource_signal_status_to_query (List.append path [ "Status" ]) x.status;
      resource_signal_unique_id_to_query (List.append path [ "UniqueId" ]) x.unique_id;
      logical_resource_id_to_query (List.append path [ "LogicalResourceId" ]) x.logical_resource_id;
      stack_name_or_id_to_query (List.append path [ "StackName" ]) x.stack_name;
    ]

let private_type_arn_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let set_type_default_version_input_to_query path (x : set_type_default_version_input) =
  List.concat
    [
      (match x.version_id with
      | None -> []
      | Some v -> type_version_id_to_query (List.append path [ "VersionId" ]) v);
      (match x.type_name with
      | None -> []
      | Some v -> type_name_to_query (List.append path [ "TypeName" ]) v);
      (match x.type_ with
      | None -> []
      | Some v -> registry_type_to_query (List.append path [ "Type" ]) v);
      (match x.arn with
      | None -> []
      | Some v -> private_type_arn_to_query (List.append path [ "Arn" ]) v);
    ]

let set_type_configuration_input_to_query path (x : set_type_configuration_input) =
  List.concat
    [
      (match x.type_ with
      | None -> []
      | Some v -> third_party_type_to_query (List.append path [ "Type" ]) v);
      (match x.type_name with
      | None -> []
      | Some v -> type_name_to_query (List.append path [ "TypeName" ]) v);
      (match x.configuration_alias with
      | None -> []
      | Some v -> type_configuration_alias_to_query (List.append path [ "ConfigurationAlias" ]) v);
      type_configuration_to_query (List.append path [ "Configuration" ]) x.configuration;
      (match x.type_arn with
      | None -> []
      | Some v -> type_arn_to_query (List.append path [ "TypeArn" ]) v);
    ]

let set_stack_policy_input_to_query path (x : set_stack_policy_input) =
  List.concat
    [
      (match x.stack_policy_ur_l with
      | None -> []
      | Some v -> stack_policy_ur_l_to_query (List.append path [ "StackPolicyURL" ]) v);
      (match x.stack_policy_body with
      | None -> []
      | Some v -> stack_policy_body_to_query (List.append path [ "StackPolicyBody" ]) v);
      stack_name_to_query (List.append path [ "StackName" ]) x.stack_name;
    ]

let jazz_resource_identifier_property_value_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let jazz_resource_identifier_property_key_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let jazz_resource_identifier_properties_to_query path pairs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.map_to_query "key" "value"
    jazz_resource_identifier_property_key_to_query jazz_resource_identifier_property_value_to_query
    path pairs

let scanned_resource_identifier_to_query path (x : scanned_resource_identifier) =
  List.concat
    [
      jazz_resource_identifier_properties_to_query
        (List.append path [ "ResourceIdentifier" ])
        x.resource_identifier;
      resource_type_to_query (List.append path [ "ResourceType" ]) x.resource_type;
    ]

let scanned_resource_identifiers_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" scanned_resource_identifier_to_query
    path xs

let scan_type_to_query path (x : scan_type) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with PARTIAL -> "PARTIAL" | FULL -> "FULL" | Unknown_value v -> v)

let s3_url_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let rollback_stack_input_to_query path (x : rollback_stack_input) =
  List.concat
    [
      (match x.deployment_config with
      | None -> []
      | Some v -> deployment_config_to_query (List.append path [ "DeploymentConfig" ]) v);
      (match x.retain_except_on_create with
      | None -> []
      | Some v -> retain_except_on_create_to_query (List.append path [ "RetainExceptOnCreate" ]) v);
      (match x.client_request_token with
      | None -> []
      | Some v -> client_request_token_to_query (List.append path [ "ClientRequestToken" ]) v);
      (match x.role_ar_n with
      | None -> []
      | Some v -> role_ar_n_to_query (List.append path [ "RoleARN" ]) v);
      stack_name_or_id_to_query (List.append path [ "StackName" ]) x.stack_name;
    ]

let role_ar_n2_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let retain_stacks_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.bool_field path v

let retain_resources_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" logical_resource_id_to_query path xs

let resource_to_skip_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let resources_to_skip_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" resource_to_skip_to_query path xs

let resource_to_import_to_query path (x : resource_to_import) =
  List.concat
    [
      resource_identifier_properties_to_query
        (List.append path [ "ResourceIdentifier" ])
        x.resource_identifier;
      logical_resource_id_to_query (List.append path [ "LogicalResourceId" ]) x.logical_resource_id;
      resource_type_to_query (List.append path [ "ResourceType" ]) x.resource_type;
    ]

let resources_to_import_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" resource_to_import_to_query path xs

let resource_type_prefix_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let resource_scanner_max_results_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.int_field path v

let resource_model_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let resource_mappings_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" resource_mapping_to_query path xs

let logical_resource_ids_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" logical_resource_id_to_query path xs

let resource_identifier_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let request_token_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let registration_token_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let registration_status_to_query path (x : registration_status) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | FAILED -> "FAILED"
    | IN_PROGRESS -> "IN_PROGRESS"
    | COMPLETE -> "COMPLETE"
    | Unknown_value v -> v)

let log_group_name_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let logging_config_to_query path (x : logging_config) =
  List.concat
    [
      log_group_name_to_query (List.append path [ "LogGroupName" ]) x.log_group_name;
      role_ar_n2_to_query (List.append path [ "LogRoleArn" ]) x.log_role_arn;
    ]

let register_type_input_to_query path (x : register_type_input) =
  List.concat
    [
      (match x.client_request_token with
      | None -> []
      | Some v -> request_token_to_query (List.append path [ "ClientRequestToken" ]) v);
      (match x.execution_role_arn with
      | None -> []
      | Some v -> role_ar_n2_to_query (List.append path [ "ExecutionRoleArn" ]) v);
      (match x.logging_config with
      | None -> []
      | Some v -> logging_config_to_query (List.append path [ "LoggingConfig" ]) v);
      s3_url_to_query (List.append path [ "SchemaHandlerPackage" ]) x.schema_handler_package;
      type_name_to_query (List.append path [ "TypeName" ]) x.type_name;
      (match x.type_ with
      | None -> []
      | Some v -> registry_type_to_query (List.append path [ "Type" ]) v);
    ]

let accept_terms_and_conditions_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.bool_field path v

let connection_arn_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let register_publisher_input_to_query path (x : register_publisher_input) =
  List.concat
    [
      (match x.connection_arn with
      | None -> []
      | Some v -> connection_arn_to_query (List.append path [ "ConnectionArn" ]) v);
      (match x.accept_terms_and_conditions with
      | None -> []
      | Some v ->
          accept_terms_and_conditions_to_query (List.append path [ "AcceptTermsAndConditions" ]) v);
    ]

let client_token_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let operation_status_to_query path (x : operation_status) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | FAILED -> "FAILED"
    | SUCCESS -> "SUCCESS"
    | IN_PROGRESS -> "IN_PROGRESS"
    | PENDING -> "PENDING"
    | Unknown_value v -> v)

let handler_error_code_to_query path (x : handler_error_code) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | UnsupportedTarget -> "UnsupportedTarget"
    | Unknown -> "Unknown"
    | NonCompliant -> "NonCompliant"
    | HandlerInternalFailure -> "HandlerInternalFailure"
    | InvalidTypeConfiguration -> "InvalidTypeConfiguration"
    | InternalFailure -> "InternalFailure"
    | NetworkFailure -> "NetworkFailure"
    | ServiceInternalError -> "ServiceInternalError"
    | GeneralServiceException -> "GeneralServiceException"
    | ServiceTimeout -> "NotStabilized"
    | ServiceLimitExceeded -> "ServiceLimitExceeded"
    | Throttling -> "Throttling"
    | ResourceConflict -> "ResourceConflict"
    | NotFound -> "NotFound"
    | AlreadyExists -> "AlreadyExists"
    | InvalidCredentials -> "InvalidCredentials"
    | AccessDenied -> "AccessDenied"
    | InvalidRequest -> "InvalidRequest"
    | NotUpdatable -> "NotUpdatable"
    | Unknown_value v -> v)

let record_handler_progress_input_to_query path (x : record_handler_progress_input) =
  List.concat
    [
      (match x.client_request_token with
      | None -> []
      | Some v -> client_request_token_to_query (List.append path [ "ClientRequestToken" ]) v);
      (match x.resource_model with
      | None -> []
      | Some v -> resource_model_to_query (List.append path [ "ResourceModel" ]) v);
      (match x.error_code with
      | None -> []
      | Some v -> handler_error_code_to_query (List.append path [ "ErrorCode" ]) v);
      (match x.status_message with
      | None -> []
      | Some v -> status_message_to_query (List.append path [ "StatusMessage" ]) v);
      (match x.current_operation_status with
      | None -> []
      | Some v -> operation_status_to_query (List.append path [ "CurrentOperationStatus" ]) v);
      operation_status_to_query (List.append path [ "OperationStatus" ]) x.operation_status;
      client_token_to_query (List.append path [ "BearerToken" ]) x.bearer_token;
    ]

let publish_type_input_to_query path (x : publish_type_input) =
  List.concat
    [
      (match x.public_version_number with
      | None -> []
      | Some v -> public_version_number_to_query (List.append path [ "PublicVersionNumber" ]) v);
      (match x.type_name with
      | None -> []
      | Some v -> type_name_to_query (List.append path [ "TypeName" ]) v);
      (match x.arn with
      | None -> []
      | Some v -> private_type_arn_to_query (List.append path [ "Arn" ]) v);
      (match x.type_ with
      | None -> []
      | Some v -> third_party_type_to_query (List.append path [ "Type" ]) v);
    ]

let provisioning_type_to_query path (x : provisioning_type) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | FULLY_MUTABLE -> "FULLY_MUTABLE"
    | IMMUTABLE -> "IMMUTABLE"
    | NON_PROVISIONABLE -> "NON_PROVISIONABLE"
    | Unknown_value v -> v)

let operation_result_filter_name_to_query path (x : operation_result_filter_name) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with OPERATION_RESULT_STATUS -> "OPERATION_RESULT_STATUS" | Unknown_value v -> v)

let operation_result_filter_values_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let operation_result_filter_to_query path (x : operation_result_filter) =
  List.concat
    [
      (match x.values with
      | None -> []
      | Some v -> operation_result_filter_values_to_query (List.append path [ "Values" ]) v);
      (match x.name with
      | None -> []
      | Some v -> operation_result_filter_name_to_query (List.append path [ "Name" ]) v);
    ]

let operation_result_filters_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" operation_result_filter_to_query
    path xs

let on_stack_failure_to_query path (x : on_stack_failure) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | DELETE -> "DELETE"
    | ROLLBACK -> "ROLLBACK"
    | DO_NOTHING -> "DO_NOTHING"
    | Unknown_value v -> v)

let on_failure_to_query path (x : on_failure) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | DELETE -> "DELETE"
    | ROLLBACK -> "ROLLBACK"
    | DO_NOTHING -> "DO_NOTHING"
    | Unknown_value v -> v)

let next_token_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let max_results_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.int_field path v
let major_version_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.long_field path v

let deprecated_status_to_query path (x : deprecated_status) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with DEPRECATED -> "DEPRECATED" | LIVE -> "LIVE" | Unknown_value v -> v)

let list_types_input_to_query path (x : list_types_input) =
  List.concat
    [
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> type_filters_to_query (List.append path [ "Filters" ]) v);
      (match x.type_ with
      | None -> []
      | Some v -> registry_type_to_query (List.append path [ "Type" ]) v);
      (match x.deprecated_status with
      | None -> []
      | Some v -> deprecated_status_to_query (List.append path [ "DeprecatedStatus" ]) v);
      (match x.provisioning_type with
      | None -> []
      | Some v -> provisioning_type_to_query (List.append path [ "ProvisioningType" ]) v);
      (match x.visibility with
      | None -> []
      | Some v -> visibility_to_query (List.append path [ "Visibility" ]) v);
    ]

let list_type_versions_input_to_query path (x : list_type_versions_input) =
  List.concat
    [
      (match x.publisher_id with
      | None -> []
      | Some v -> publisher_id_to_query (List.append path [ "PublisherId" ]) v);
      (match x.deprecated_status with
      | None -> []
      | Some v -> deprecated_status_to_query (List.append path [ "DeprecatedStatus" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.arn with None -> [] | Some v -> type_arn_to_query (List.append path [ "Arn" ]) v);
      (match x.type_name with
      | None -> []
      | Some v -> type_name_to_query (List.append path [ "TypeName" ]) v);
      (match x.type_ with
      | None -> []
      | Some v -> registry_type_to_query (List.append path [ "Type" ]) v);
    ]

let list_type_registrations_input_to_query path (x : list_type_registrations_input) =
  List.concat
    [
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.registration_status_filter with
      | None -> []
      | Some v -> registration_status_to_query (List.append path [ "RegistrationStatusFilter" ]) v);
      (match x.type_arn with
      | None -> []
      | Some v -> type_arn_to_query (List.append path [ "TypeArn" ]) v);
      (match x.type_name with
      | None -> []
      | Some v -> type_name_to_query (List.append path [ "TypeName" ]) v);
      (match x.type_ with
      | None -> []
      | Some v -> registry_type_to_query (List.append path [ "Type" ]) v);
    ]

let list_stacks_input_to_query path (x : list_stacks_input) =
  List.concat
    [
      (match x.stack_status_filter with
      | None -> []
      | Some v -> stack_status_filter_to_query (List.append path [ "StackStatusFilter" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
    ]

let list_stack_sets_input_to_query path (x : list_stack_sets_input) =
  List.concat
    [
      (match x.call_as with
      | None -> []
      | Some v -> call_as_to_query (List.append path [ "CallAs" ]) v);
      (match x.status with
      | None -> []
      | Some v -> stack_set_status_to_query (List.append path [ "Status" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
    ]

let list_stack_set_operations_input_to_query path (x : list_stack_set_operations_input) =
  List.concat
    [
      (match x.call_as with
      | None -> []
      | Some v -> call_as_to_query (List.append path [ "CallAs" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      stack_set_name_to_query (List.append path [ "StackSetName" ]) x.stack_set_name;
    ]

let list_stack_set_operation_results_input_to_query path
    (x : list_stack_set_operation_results_input) =
  List.concat
    [
      (match x.filters with
      | None -> []
      | Some v -> operation_result_filters_to_query (List.append path [ "Filters" ]) v);
      (match x.call_as with
      | None -> []
      | Some v -> call_as_to_query (List.append path [ "CallAs" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      client_request_token_to_query (List.append path [ "OperationId" ]) x.operation_id;
      stack_set_name_to_query (List.append path [ "StackSetName" ]) x.stack_set_name;
    ]

let list_stack_set_auto_deployment_targets_input_to_query path
    (x : list_stack_set_auto_deployment_targets_input) =
  List.concat
    [
      (match x.call_as with
      | None -> []
      | Some v -> call_as_to_query (List.append path [ "CallAs" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      stack_set_name_or_id_to_query (List.append path [ "StackSetName" ]) x.stack_set_name;
    ]

let list_stack_resources_input_to_query path (x : list_stack_resources_input) =
  List.concat
    [
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      stack_name_to_query (List.append path [ "StackName" ]) x.stack_name;
    ]

let list_stack_refactors_input_to_query path (x : list_stack_refactors_input) =
  List.concat
    [
      (match x.max_results with
      | None -> []
      | Some v -> max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.execution_status_filter with
      | None -> []
      | Some v ->
          stack_refactor_execution_status_filter_to_query
            (List.append path [ "ExecutionStatusFilter" ])
            v);
    ]

let list_stack_refactor_actions_input_to_query path (x : list_stack_refactor_actions_input) =
  List.concat
    [
      (match x.max_results with
      | None -> []
      | Some v -> max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      stack_refactor_id_to_query (List.append path [ "StackRefactorId" ]) x.stack_refactor_id;
    ]

let list_stack_instances_input_to_query path (x : list_stack_instances_input) =
  List.concat
    [
      (match x.call_as with
      | None -> []
      | Some v -> call_as_to_query (List.append path [ "CallAs" ]) v);
      (match x.stack_instance_region with
      | None -> []
      | Some v -> region_to_query (List.append path [ "StackInstanceRegion" ]) v);
      (match x.stack_instance_account with
      | None -> []
      | Some v -> account_to_query (List.append path [ "StackInstanceAccount" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> stack_instance_filters_to_query (List.append path [ "Filters" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      stack_set_name_to_query (List.append path [ "StackSetName" ]) x.stack_set_name;
    ]

let list_stack_instance_resource_drifts_input_to_query path
    (x : list_stack_instance_resource_drifts_input) =
  List.concat
    [
      (match x.call_as with
      | None -> []
      | Some v -> call_as_to_query (List.append path [ "CallAs" ]) v);
      client_request_token_to_query (List.append path [ "OperationId" ]) x.operation_id;
      region_to_query (List.append path [ "StackInstanceRegion" ]) x.stack_instance_region;
      account_to_query (List.append path [ "StackInstanceAccount" ]) x.stack_instance_account;
      (match x.stack_instance_resource_drift_statuses with
      | None -> []
      | Some v ->
          stack_resource_drift_status_filters_to_query
            (List.append path [ "StackInstanceResourceDriftStatuses" ])
            v);
      (match x.max_results with
      | None -> []
      | Some v -> max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      stack_set_name_or_id_to_query (List.append path [ "StackSetName" ]) x.stack_set_name;
    ]

let list_resource_scans_input_to_query path (x : list_resource_scans_input) =
  List.concat
    [
      (match x.scan_type_filter with
      | None -> []
      | Some v -> scan_type_to_query (List.append path [ "ScanTypeFilter" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> resource_scanner_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
    ]

let list_resource_scan_resources_input_to_query path (x : list_resource_scan_resources_input) =
  List.concat
    [
      (match x.max_results with
      | None -> []
      | Some v -> resource_scanner_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.tag_value with
      | None -> []
      | Some v -> tag_value_to_query (List.append path [ "TagValue" ]) v);
      (match x.tag_key with
      | None -> []
      | Some v -> tag_key_to_query (List.append path [ "TagKey" ]) v);
      (match x.resource_type_prefix with
      | None -> []
      | Some v -> resource_type_prefix_to_query (List.append path [ "ResourceTypePrefix" ]) v);
      (match x.resource_identifier with
      | None -> []
      | Some v -> resource_identifier_to_query (List.append path [ "ResourceIdentifier" ]) v);
      resource_scan_id_to_query (List.append path [ "ResourceScanId" ]) x.resource_scan_id;
    ]

let boxed_max_results_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.int_field path v

let list_resource_scan_related_resources_input_to_query path
    (x : list_resource_scan_related_resources_input) =
  List.concat
    [
      (match x.max_results with
      | None -> []
      | Some v -> boxed_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      scanned_resource_identifiers_to_query (List.append path [ "Resources" ]) x.resources;
      resource_scan_id_to_query (List.append path [ "ResourceScanId" ]) x.resource_scan_id;
    ]

let list_imports_input_to_query path (x : list_imports_input) =
  List.concat
    [
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      export_name_to_query (List.append path [ "ExportName" ]) x.export_name;
    ]

let list_hook_results_target_type_to_query path (x : list_hook_results_target_type) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | CLOUD_CONTROL -> "CLOUD_CONTROL"
    | RESOURCE -> "RESOURCE"
    | STACK -> "STACK"
    | CHANGE_SET -> "CHANGE_SET"
    | Unknown_value v -> v)

let hook_result_id_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let hook_type_arn_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let list_hook_results_input_to_query path (x : list_hook_results_input) =
  List.concat
    [
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.status with
      | None -> []
      | Some v -> hook_status_to_query (List.append path [ "Status" ]) v);
      (match x.type_arn with
      | None -> []
      | Some v -> hook_type_arn_to_query (List.append path [ "TypeArn" ]) v);
      (match x.target_id with
      | None -> []
      | Some v -> hook_result_id_to_query (List.append path [ "TargetId" ]) v);
      (match x.target_type with
      | None -> []
      | Some v -> list_hook_results_target_type_to_query (List.append path [ "TargetType" ]) v);
    ]

let list_generated_templates_input_to_query path (x : list_generated_templates_input) =
  List.concat
    [
      (match x.max_results with
      | None -> []
      | Some v -> max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
    ]

let list_exports_input_to_query path (x : list_exports_input) =
  List.concat
    [
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
    ]

let change_set_name_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let include_nested_stacks_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.bool_field path v

let import_existing_resources_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.bool_field path v

let list_change_sets_input_to_query path (x : list_change_sets_input) =
  List.concat
    [
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      stack_name_or_id_to_query (List.append path [ "StackName" ]) x.stack_name;
    ]

let include_property_values_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.bool_field path v

let import_stacks_to_stack_set_input_to_query path (x : import_stacks_to_stack_set_input) =
  List.concat
    [
      (match x.call_as with
      | None -> []
      | Some v -> call_as_to_query (List.append path [ "CallAs" ]) v);
      (match x.operation_id with
      | None ->
          client_request_token_to_query
            (List.append path [ "OperationId" ])
            (Smaws_Lib.Uuid.generate ())
      | Some v -> client_request_token_to_query (List.append path [ "OperationId" ]) v);
      (match x.operation_preferences with
      | None -> []
      | Some v ->
          stack_set_operation_preferences_to_query (List.append path [ "OperationPreferences" ]) v);
      (match x.organizational_unit_ids with
      | None -> []
      | Some v ->
          organizational_unit_id_list_to_query (List.append path [ "OrganizationalUnitIds" ]) v);
      (match x.stack_ids_url with
      | None -> []
      | Some v -> stack_ids_url_to_query (List.append path [ "StackIdsUrl" ]) v);
      (match x.stack_ids with
      | None -> []
      | Some v -> stack_id_list_to_query (List.append path [ "StackIds" ]) v);
      stack_set_name_or_id_to_query (List.append path [ "StackSetName" ]) x.stack_set_name;
    ]

let get_template_summary_input_to_query path (x : get_template_summary_input) =
  List.concat
    [
      (match x.template_summary_config with
      | None -> []
      | Some v -> template_summary_config_to_query (List.append path [ "TemplateSummaryConfig" ]) v);
      (match x.call_as with
      | None -> []
      | Some v -> call_as_to_query (List.append path [ "CallAs" ]) v);
      (match x.stack_set_name with
      | None -> []
      | Some v -> stack_set_name_or_id_to_query (List.append path [ "StackSetName" ]) v);
      (match x.stack_name with
      | None -> []
      | Some v -> stack_name_or_id_to_query (List.append path [ "StackName" ]) v);
      (match x.template_ur_l with
      | None -> []
      | Some v -> template_ur_l_to_query (List.append path [ "TemplateURL" ]) v);
      (match x.template_body with
      | None -> []
      | Some v -> template_body_to_query (List.append path [ "TemplateBody" ]) v);
    ]

let change_set_name_or_id_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let get_template_input_to_query path (x : get_template_input) =
  List.concat
    [
      (match x.template_stage with
      | None -> []
      | Some v -> template_stage_to_query (List.append path [ "TemplateStage" ]) v);
      (match x.change_set_name with
      | None -> []
      | Some v -> change_set_name_or_id_to_query (List.append path [ "ChangeSetName" ]) v);
      (match x.stack_name with
      | None -> []
      | Some v -> stack_name_to_query (List.append path [ "StackName" ]) v);
    ]

let get_stack_policy_input_to_query path (x : get_stack_policy_input) =
  List.concat [ stack_name_to_query (List.append path [ "StackName" ]) x.stack_name ]

let get_hook_result_input_to_query path (x : get_hook_result_input) =
  List.concat
    [
      (match x.hook_result_id with
      | None -> []
      | Some v -> hook_invocation_id_to_query (List.append path [ "HookResultId" ]) v);
    ]

let get_generated_template_input_to_query path (x : get_generated_template_input) =
  List.concat
    [
      generated_template_name_to_query
        (List.append path [ "GeneratedTemplateName" ])
        x.generated_template_name;
      (match x.format with
      | None -> []
      | Some v -> template_format_to_query (List.append path [ "Format" ]) v);
    ]

let failed_events_filter_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.bool_field path v

let execute_stack_refactor_input_to_query path (x : execute_stack_refactor_input) =
  List.concat
    [ stack_refactor_id_to_query (List.append path [ "StackRefactorId" ]) x.stack_refactor_id ]

let execute_change_set_input_to_query path (x : execute_change_set_input) =
  List.concat
    [
      (match x.retain_except_on_create with
      | None -> []
      | Some v -> retain_except_on_create_to_query (List.append path [ "RetainExceptOnCreate" ]) v);
      (match x.disable_rollback with
      | None -> []
      | Some v -> disable_rollback_to_query (List.append path [ "DisableRollback" ]) v);
      (match x.client_request_token with
      | None -> []
      | Some v -> client_request_token_to_query (List.append path [ "ClientRequestToken" ]) v);
      (match x.stack_name with
      | None -> []
      | Some v -> stack_name_or_id_to_query (List.append path [ "StackName" ]) v);
      change_set_name_or_id_to_query (List.append path [ "ChangeSetName" ]) x.change_set_name;
    ]

let event_filter_to_query path (x : event_filter) =
  List.concat
    [
      (match x.failed_events with
      | None -> []
      | Some v -> failed_events_filter_to_query (List.append path [ "FailedEvents" ]) v);
    ]

let estimate_template_cost_input_to_query path (x : estimate_template_cost_input) =
  List.concat
    [
      (match x.parameters with
      | None -> []
      | Some v -> parameters_to_query (List.append path [ "Parameters" ]) v);
      (match x.template_ur_l with
      | None -> []
      | Some v -> template_ur_l_to_query (List.append path [ "TemplateURL" ]) v);
      (match x.template_body with
      | None -> []
      | Some v -> template_body_to_query (List.append path [ "TemplateBody" ]) v);
    ]

let enable_stack_creation_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.bool_field path v

let detect_stack_set_drift_input_to_query path (x : detect_stack_set_drift_input) =
  List.concat
    [
      (match x.call_as with
      | None -> []
      | Some v -> call_as_to_query (List.append path [ "CallAs" ]) v);
      (match x.operation_id with
      | None ->
          client_request_token_to_query
            (List.append path [ "OperationId" ])
            (Smaws_Lib.Uuid.generate ())
      | Some v -> client_request_token_to_query (List.append path [ "OperationId" ]) v);
      (match x.operation_preferences with
      | None -> []
      | Some v ->
          stack_set_operation_preferences_to_query (List.append path [ "OperationPreferences" ]) v);
      stack_set_name_or_id_to_query (List.append path [ "StackSetName" ]) x.stack_set_name;
    ]

let detect_stack_resource_drift_input_to_query path (x : detect_stack_resource_drift_input) =
  List.concat
    [
      logical_resource_id_to_query (List.append path [ "LogicalResourceId" ]) x.logical_resource_id;
      stack_name_or_id_to_query (List.append path [ "StackName" ]) x.stack_name;
    ]

let detect_stack_drift_input_to_query path (x : detect_stack_drift_input) =
  List.concat
    [
      (match x.logical_resource_ids with
      | None -> []
      | Some v -> logical_resource_ids_to_query (List.append path [ "LogicalResourceIds" ]) v);
      stack_name_or_id_to_query (List.append path [ "StackName" ]) x.stack_name;
    ]

let describe_type_registration_input_to_query path (x : describe_type_registration_input) =
  List.concat
    [ registration_token_to_query (List.append path [ "RegistrationToken" ]) x.registration_token ]

let auto_update_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.bool_field path v

let describe_type_input_to_query path (x : describe_type_input) =
  List.concat
    [
      (match x.public_version_number with
      | None -> []
      | Some v -> public_version_number_to_query (List.append path [ "PublicVersionNumber" ]) v);
      (match x.publisher_id with
      | None -> []
      | Some v -> publisher_id_to_query (List.append path [ "PublisherId" ]) v);
      (match x.version_id with
      | None -> []
      | Some v -> type_version_id_to_query (List.append path [ "VersionId" ]) v);
      (match x.arn with None -> [] | Some v -> type_arn_to_query (List.append path [ "Arn" ]) v);
      (match x.type_name with
      | None -> []
      | Some v -> type_name_to_query (List.append path [ "TypeName" ]) v);
      (match x.type_ with
      | None -> []
      | Some v -> registry_type_to_query (List.append path [ "Type" ]) v);
    ]

let describe_stacks_input_to_query path (x : describe_stacks_input) =
  List.concat
    [
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.stack_name with
      | None -> []
      | Some v -> stack_name_to_query (List.append path [ "StackName" ]) v);
    ]

let describe_stack_set_operation_input_to_query path (x : describe_stack_set_operation_input) =
  List.concat
    [
      (match x.call_as with
      | None -> []
      | Some v -> call_as_to_query (List.append path [ "CallAs" ]) v);
      client_request_token_to_query (List.append path [ "OperationId" ]) x.operation_id;
      stack_set_name_to_query (List.append path [ "StackSetName" ]) x.stack_set_name;
    ]

let describe_stack_set_input_to_query path (x : describe_stack_set_input) =
  List.concat
    [
      (match x.call_as with
      | None -> []
      | Some v -> call_as_to_query (List.append path [ "CallAs" ]) v);
      stack_set_name_to_query (List.append path [ "StackSetName" ]) x.stack_set_name;
    ]

let describe_stack_resources_input_to_query path (x : describe_stack_resources_input) =
  List.concat
    [
      (match x.physical_resource_id with
      | None -> []
      | Some v -> physical_resource_id_to_query (List.append path [ "PhysicalResourceId" ]) v);
      (match x.logical_resource_id with
      | None -> []
      | Some v -> logical_resource_id_to_query (List.append path [ "LogicalResourceId" ]) v);
      (match x.stack_name with
      | None -> []
      | Some v -> stack_name_to_query (List.append path [ "StackName" ]) v);
    ]

let describe_stack_resource_input_to_query path (x : describe_stack_resource_input) =
  List.concat
    [
      logical_resource_id_to_query (List.append path [ "LogicalResourceId" ]) x.logical_resource_id;
      stack_name_to_query (List.append path [ "StackName" ]) x.stack_name;
    ]

let describe_stack_resource_drifts_input_to_query path (x : describe_stack_resource_drifts_input) =
  List.concat
    [
      (match x.max_results with
      | None -> []
      | Some v -> boxed_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.stack_resource_drift_status_filters with
      | None -> []
      | Some v ->
          stack_resource_drift_status_filters_to_query
            (List.append path [ "StackResourceDriftStatusFilters" ])
            v);
      stack_name_or_id_to_query (List.append path [ "StackName" ]) x.stack_name;
    ]

let describe_stack_refactor_input_to_query path (x : describe_stack_refactor_input) =
  List.concat
    [ stack_refactor_id_to_query (List.append path [ "StackRefactorId" ]) x.stack_refactor_id ]

let describe_stack_instance_input_to_query path (x : describe_stack_instance_input) =
  List.concat
    [
      (match x.call_as with
      | None -> []
      | Some v -> call_as_to_query (List.append path [ "CallAs" ]) v);
      region_to_query (List.append path [ "StackInstanceRegion" ]) x.stack_instance_region;
      account_to_query (List.append path [ "StackInstanceAccount" ]) x.stack_instance_account;
      stack_set_name_to_query (List.append path [ "StackSetName" ]) x.stack_set_name;
    ]

let describe_stack_events_input_to_query path (x : describe_stack_events_input) =
  List.concat
    [
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      stack_name_to_query (List.append path [ "StackName" ]) x.stack_name;
    ]

let describe_stack_drift_detection_status_input_to_query path
    (x : describe_stack_drift_detection_status_input) =
  List.concat
    [
      stack_drift_detection_id_to_query
        (List.append path [ "StackDriftDetectionId" ])
        x.stack_drift_detection_id;
    ]

let describe_resource_scan_input_to_query path (x : describe_resource_scan_input) =
  List.concat
    [ resource_scan_id_to_query (List.append path [ "ResourceScanId" ]) x.resource_scan_id ]

let describe_publisher_input_to_query path (x : describe_publisher_input) =
  List.concat
    [
      (match x.publisher_id with
      | None -> []
      | Some v -> publisher_id_to_query (List.append path [ "PublisherId" ]) v);
    ]

let describe_organizations_access_input_to_query path (x : describe_organizations_access_input) =
  List.concat
    [
      (match x.call_as with
      | None -> []
      | Some v -> call_as_to_query (List.append path [ "CallAs" ]) v);
    ]

let describe_generated_template_input_to_query path (x : describe_generated_template_input) =
  List.concat
    [
      generated_template_name_to_query
        (List.append path [ "GeneratedTemplateName" ])
        x.generated_template_name;
    ]

let describe_events_input_to_query path (x : describe_events_input) =
  List.concat
    [
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> event_filter_to_query (List.append path [ "Filters" ]) v);
      (match x.operation_id with
      | None -> []
      | Some v -> operation_id_to_query (List.append path [ "OperationId" ]) v);
      (match x.change_set_name with
      | None -> []
      | Some v -> change_set_name_or_id_to_query (List.append path [ "ChangeSetName" ]) v);
      (match x.stack_name with
      | None -> []
      | Some v -> stack_name_or_id_to_query (List.append path [ "StackName" ]) v);
    ]

let deployment_mode_to_query path (x : deployment_mode) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with REVERT_DRIFT -> "REVERT_DRIFT" | Unknown_value v -> v)

let describe_change_set_input_to_query path (x : describe_change_set_input) =
  List.concat
    [
      (match x.include_property_values with
      | None -> []
      | Some v -> include_property_values_to_query (List.append path [ "IncludePropertyValues" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.stack_name with
      | None -> []
      | Some v -> stack_name_or_id_to_query (List.append path [ "StackName" ]) v);
      change_set_name_or_id_to_query (List.append path [ "ChangeSetName" ]) x.change_set_name;
    ]

let describe_change_set_hooks_input_to_query path (x : describe_change_set_hooks_input) =
  List.concat
    [
      (match x.logical_resource_id with
      | None -> []
      | Some v -> logical_resource_id_to_query (List.append path [ "LogicalResourceId" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.stack_name with
      | None -> []
      | Some v -> stack_name_or_id_to_query (List.append path [ "StackName" ]) v);
      change_set_name_or_id_to_query (List.append path [ "ChangeSetName" ]) x.change_set_name;
    ]

let describe_account_limits_input_to_query path (x : describe_account_limits_input) =
  List.concat
    [
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
    ]

let deregister_type_input_to_query path (x : deregister_type_input) =
  List.concat
    [
      (match x.version_id with
      | None -> []
      | Some v -> type_version_id_to_query (List.append path [ "VersionId" ]) v);
      (match x.type_name with
      | None -> []
      | Some v -> type_name_to_query (List.append path [ "TypeName" ]) v);
      (match x.type_ with
      | None -> []
      | Some v -> registry_type_to_query (List.append path [ "Type" ]) v);
      (match x.arn with
      | None -> []
      | Some v -> private_type_arn_to_query (List.append path [ "Arn" ]) v);
    ]

let delete_stack_set_input_to_query path (x : delete_stack_set_input) =
  List.concat
    [
      (match x.call_as with
      | None -> []
      | Some v -> call_as_to_query (List.append path [ "CallAs" ]) v);
      stack_set_name_to_query (List.append path [ "StackSetName" ]) x.stack_set_name;
    ]

let delete_stack_instances_input_to_query path (x : delete_stack_instances_input) =
  List.concat
    [
      (match x.call_as with
      | None -> []
      | Some v -> call_as_to_query (List.append path [ "CallAs" ]) v);
      (match x.operation_id with
      | None ->
          client_request_token_to_query
            (List.append path [ "OperationId" ])
            (Smaws_Lib.Uuid.generate ())
      | Some v -> client_request_token_to_query (List.append path [ "OperationId" ]) v);
      retain_stacks_to_query (List.append path [ "RetainStacks" ]) x.retain_stacks;
      (match x.operation_preferences with
      | None -> []
      | Some v ->
          stack_set_operation_preferences_to_query (List.append path [ "OperationPreferences" ]) v);
      region_list_to_query (List.append path [ "Regions" ]) x.regions;
      (match x.deployment_targets with
      | None -> []
      | Some v -> deployment_targets_to_query (List.append path [ "DeploymentTargets" ]) v);
      (match x.accounts with
      | None -> []
      | Some v -> account_list_to_query (List.append path [ "Accounts" ]) v);
      stack_set_name_to_query (List.append path [ "StackSetName" ]) x.stack_set_name;
    ]

let delete_stack_input_to_query path (x : delete_stack_input) =
  List.concat
    [
      (match x.deployment_config with
      | None -> []
      | Some v -> deployment_config_to_query (List.append path [ "DeploymentConfig" ]) v);
      (match x.deletion_mode with
      | None -> []
      | Some v -> deletion_mode_to_query (List.append path [ "DeletionMode" ]) v);
      (match x.client_request_token with
      | None -> []
      | Some v -> client_request_token_to_query (List.append path [ "ClientRequestToken" ]) v);
      (match x.role_ar_n with
      | None -> []
      | Some v -> role_ar_n_to_query (List.append path [ "RoleARN" ]) v);
      (match x.retain_resources with
      | None -> []
      | Some v -> retain_resources_to_query (List.append path [ "RetainResources" ]) v);
      stack_name_to_query (List.append path [ "StackName" ]) x.stack_name;
    ]

let delete_generated_template_input_to_query path (x : delete_generated_template_input) =
  List.concat
    [
      generated_template_name_to_query
        (List.append path [ "GeneratedTemplateName" ])
        x.generated_template_name;
    ]

let delete_change_set_input_to_query path (x : delete_change_set_input) =
  List.concat
    [
      (match x.stack_name with
      | None -> []
      | Some v -> stack_name_or_id_to_query (List.append path [ "StackName" ]) v);
      change_set_name_or_id_to_query (List.append path [ "ChangeSetName" ]) x.change_set_name;
    ]

let deactivate_type_input_to_query path (x : deactivate_type_input) =
  List.concat
    [
      (match x.arn with
      | None -> []
      | Some v -> private_type_arn_to_query (List.append path [ "Arn" ]) v);
      (match x.type_ with
      | None -> []
      | Some v -> third_party_type_to_query (List.append path [ "Type" ]) v);
      (match x.type_name with
      | None -> []
      | Some v -> type_name_to_query (List.append path [ "TypeName" ]) v);
    ]

let deactivate_organizations_access_input_to_query path _x = []

let create_stack_set_input_to_query path (x : create_stack_set_input) =
  List.concat
    [
      (match x.managed_execution with
      | None -> []
      | Some v -> managed_execution_to_query (List.append path [ "ManagedExecution" ]) v);
      (match x.client_request_token with
      | None ->
          client_request_token_to_query
            (List.append path [ "ClientRequestToken" ])
            (Smaws_Lib.Uuid.generate ())
      | Some v -> client_request_token_to_query (List.append path [ "ClientRequestToken" ]) v);
      (match x.call_as with
      | None -> []
      | Some v -> call_as_to_query (List.append path [ "CallAs" ]) v);
      (match x.auto_deployment with
      | None -> []
      | Some v -> auto_deployment_to_query (List.append path [ "AutoDeployment" ]) v);
      (match x.permission_model with
      | None -> []
      | Some v -> permission_models_to_query (List.append path [ "PermissionModel" ]) v);
      (match x.execution_role_name with
      | None -> []
      | Some v -> execution_role_name_to_query (List.append path [ "ExecutionRoleName" ]) v);
      (match x.administration_role_ar_n with
      | None -> []
      | Some v -> role_ar_n_to_query (List.append path [ "AdministrationRoleARN" ]) v);
      (match x.tags with None -> [] | Some v -> tags_to_query (List.append path [ "Tags" ]) v);
      (match x.capabilities with
      | None -> []
      | Some v -> capabilities_to_query (List.append path [ "Capabilities" ]) v);
      (match x.parameters with
      | None -> []
      | Some v -> parameters_to_query (List.append path [ "Parameters" ]) v);
      (match x.stack_id with
      | None -> []
      | Some v -> stack_id_to_query (List.append path [ "StackId" ]) v);
      (match x.template_ur_l with
      | None -> []
      | Some v -> template_ur_l_to_query (List.append path [ "TemplateURL" ]) v);
      (match x.template_body with
      | None -> []
      | Some v -> template_body_to_query (List.append path [ "TemplateBody" ]) v);
      (match x.description with
      | None -> []
      | Some v -> description_to_query (List.append path [ "Description" ]) v);
      stack_set_name_to_query (List.append path [ "StackSetName" ]) x.stack_set_name;
    ]

let create_stack_refactor_input_to_query path (x : create_stack_refactor_input) =
  List.concat
    [
      stack_definitions_to_query (List.append path [ "StackDefinitions" ]) x.stack_definitions;
      (match x.resource_mappings with
      | None -> []
      | Some v -> resource_mappings_to_query (List.append path [ "ResourceMappings" ]) v);
      (match x.enable_stack_creation with
      | None -> []
      | Some v -> enable_stack_creation_to_query (List.append path [ "EnableStackCreation" ]) v);
      (match x.description with
      | None -> []
      | Some v -> description_to_query (List.append path [ "Description" ]) v);
    ]

let create_stack_instances_input_to_query path (x : create_stack_instances_input) =
  List.concat
    [
      (match x.call_as with
      | None -> []
      | Some v -> call_as_to_query (List.append path [ "CallAs" ]) v);
      (match x.operation_id with
      | None ->
          client_request_token_to_query
            (List.append path [ "OperationId" ])
            (Smaws_Lib.Uuid.generate ())
      | Some v -> client_request_token_to_query (List.append path [ "OperationId" ]) v);
      (match x.operation_preferences with
      | None -> []
      | Some v ->
          stack_set_operation_preferences_to_query (List.append path [ "OperationPreferences" ]) v);
      (match x.parameter_overrides with
      | None -> []
      | Some v -> parameters_to_query (List.append path [ "ParameterOverrides" ]) v);
      region_list_to_query (List.append path [ "Regions" ]) x.regions;
      (match x.deployment_targets with
      | None -> []
      | Some v -> deployment_targets_to_query (List.append path [ "DeploymentTargets" ]) v);
      (match x.accounts with
      | None -> []
      | Some v -> account_list_to_query (List.append path [ "Accounts" ]) v);
      stack_set_name_to_query (List.append path [ "StackSetName" ]) x.stack_set_name;
    ]

let create_stack_input_to_query path (x : create_stack_input) =
  List.concat
    [
      (match x.disable_validation with
      | None -> []
      | Some v -> disable_validation_to_query (List.append path [ "DisableValidation" ]) v);
      (match x.deployment_config with
      | None -> []
      | Some v -> deployment_config_to_query (List.append path [ "DeploymentConfig" ]) v);
      (match x.retain_except_on_create with
      | None -> []
      | Some v -> retain_except_on_create_to_query (List.append path [ "RetainExceptOnCreate" ]) v);
      (match x.enable_termination_protection with
      | None -> []
      | Some v ->
          enable_termination_protection_to_query
            (List.append path [ "EnableTerminationProtection" ])
            v);
      (match x.client_request_token with
      | None -> []
      | Some v -> client_request_token_to_query (List.append path [ "ClientRequestToken" ]) v);
      (match x.tags with None -> [] | Some v -> tags_to_query (List.append path [ "Tags" ]) v);
      (match x.stack_policy_ur_l with
      | None -> []
      | Some v -> stack_policy_ur_l_to_query (List.append path [ "StackPolicyURL" ]) v);
      (match x.stack_policy_body with
      | None -> []
      | Some v -> stack_policy_body_to_query (List.append path [ "StackPolicyBody" ]) v);
      (match x.on_failure with
      | None -> []
      | Some v -> on_failure_to_query (List.append path [ "OnFailure" ]) v);
      (match x.role_ar_n with
      | None -> []
      | Some v -> role_ar_n_to_query (List.append path [ "RoleARN" ]) v);
      (match x.resource_types with
      | None -> []
      | Some v -> resource_types_to_query (List.append path [ "ResourceTypes" ]) v);
      (match x.capabilities with
      | None -> []
      | Some v -> capabilities_to_query (List.append path [ "Capabilities" ]) v);
      (match x.notification_ar_ns with
      | None -> []
      | Some v -> notification_ar_ns_to_query (List.append path [ "NotificationARNs" ]) v);
      (match x.timeout_in_minutes with
      | None -> []
      | Some v -> timeout_minutes_to_query (List.append path [ "TimeoutInMinutes" ]) v);
      (match x.rollback_configuration with
      | None -> []
      | Some v -> rollback_configuration_to_query (List.append path [ "RollbackConfiguration" ]) v);
      (match x.disable_rollback with
      | None -> []
      | Some v -> disable_rollback_to_query (List.append path [ "DisableRollback" ]) v);
      (match x.parameters with
      | None -> []
      | Some v -> parameters_to_query (List.append path [ "Parameters" ]) v);
      (match x.template_ur_l with
      | None -> []
      | Some v -> template_ur_l_to_query (List.append path [ "TemplateURL" ]) v);
      (match x.template_body with
      | None -> []
      | Some v -> template_body_to_query (List.append path [ "TemplateBody" ]) v);
      stack_name_to_query (List.append path [ "StackName" ]) x.stack_name;
    ]

let create_generated_template_input_to_query path (x : create_generated_template_input) =
  List.concat
    [
      (match x.template_configuration with
      | None -> []
      | Some v -> template_configuration_to_query (List.append path [ "TemplateConfiguration" ]) v);
      (match x.stack_name with
      | None -> []
      | Some v -> stack_name_to_query (List.append path [ "StackName" ]) v);
      generated_template_name_to_query
        (List.append path [ "GeneratedTemplateName" ])
        x.generated_template_name;
      (match x.resources with
      | None -> []
      | Some v -> resource_definitions_to_query (List.append path [ "Resources" ]) v);
    ]

let change_set_type_to_query path (x : change_set_type) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | IMPORT -> "IMPORT"
    | UPDATE -> "UPDATE"
    | CREATE -> "CREATE"
    | Unknown_value v -> v)

let create_change_set_input_to_query path (x : create_change_set_input) =
  List.concat
    [
      (match x.disable_validation with
      | None -> []
      | Some v -> disable_validation_to_query (List.append path [ "DisableValidation" ]) v);
      (match x.deployment_config with
      | None -> []
      | Some v -> deployment_config_to_query (List.append path [ "DeploymentConfig" ]) v);
      (match x.deployment_mode with
      | None -> []
      | Some v -> deployment_mode_to_query (List.append path [ "DeploymentMode" ]) v);
      (match x.import_existing_resources with
      | None -> []
      | Some v ->
          import_existing_resources_to_query (List.append path [ "ImportExistingResources" ]) v);
      (match x.on_stack_failure with
      | None -> []
      | Some v -> on_stack_failure_to_query (List.append path [ "OnStackFailure" ]) v);
      (match x.include_nested_stacks with
      | None -> []
      | Some v -> include_nested_stacks_to_query (List.append path [ "IncludeNestedStacks" ]) v);
      (match x.resources_to_import with
      | None -> []
      | Some v -> resources_to_import_to_query (List.append path [ "ResourcesToImport" ]) v);
      (match x.change_set_type with
      | None -> []
      | Some v -> change_set_type_to_query (List.append path [ "ChangeSetType" ]) v);
      (match x.description with
      | None -> []
      | Some v -> description_to_query (List.append path [ "Description" ]) v);
      (match x.client_token with
      | None -> []
      | Some v -> client_token_to_query (List.append path [ "ClientToken" ]) v);
      change_set_name_to_query (List.append path [ "ChangeSetName" ]) x.change_set_name;
      (match x.tags with None -> [] | Some v -> tags_to_query (List.append path [ "Tags" ]) v);
      (match x.notification_ar_ns with
      | None -> []
      | Some v -> notification_ar_ns_to_query (List.append path [ "NotificationARNs" ]) v);
      (match x.rollback_configuration with
      | None -> []
      | Some v -> rollback_configuration_to_query (List.append path [ "RollbackConfiguration" ]) v);
      (match x.role_ar_n with
      | None -> []
      | Some v -> role_ar_n_to_query (List.append path [ "RoleARN" ]) v);
      (match x.resource_types with
      | None -> []
      | Some v -> resource_types_to_query (List.append path [ "ResourceTypes" ]) v);
      (match x.capabilities with
      | None -> []
      | Some v -> capabilities_to_query (List.append path [ "Capabilities" ]) v);
      (match x.parameters with
      | None -> []
      | Some v -> parameters_to_query (List.append path [ "Parameters" ]) v);
      (match x.use_previous_template with
      | None -> []
      | Some v -> use_previous_template_to_query (List.append path [ "UsePreviousTemplate" ]) v);
      (match x.template_ur_l with
      | None -> []
      | Some v -> template_ur_l_to_query (List.append path [ "TemplateURL" ]) v);
      (match x.template_body with
      | None -> []
      | Some v -> template_body_to_query (List.append path [ "TemplateBody" ]) v);
      stack_name_or_id_to_query (List.append path [ "StackName" ]) x.stack_name;
    ]

let continue_update_rollback_input_to_query path (x : continue_update_rollback_input) =
  List.concat
    [
      (match x.client_request_token with
      | None -> []
      | Some v -> client_request_token_to_query (List.append path [ "ClientRequestToken" ]) v);
      (match x.resources_to_skip with
      | None -> []
      | Some v -> resources_to_skip_to_query (List.append path [ "ResourcesToSkip" ]) v);
      (match x.role_ar_n with
      | None -> []
      | Some v -> role_ar_n_to_query (List.append path [ "RoleARN" ]) v);
      stack_name_or_id_to_query (List.append path [ "StackName" ]) x.stack_name;
    ]

let cancel_update_stack_input_to_query path (x : cancel_update_stack_input) =
  List.concat
    [
      (match x.client_request_token with
      | None -> []
      | Some v -> client_request_token_to_query (List.append path [ "ClientRequestToken" ]) v);
      stack_name_to_query (List.append path [ "StackName" ]) x.stack_name;
    ]

let batch_describe_type_configurations_input_to_query path
    (x : batch_describe_type_configurations_input) =
  List.concat
    [
      type_configuration_identifiers_to_query
        (List.append path [ "TypeConfigurationIdentifiers" ])
        x.type_configuration_identifiers;
    ]

let activate_type_input_to_query path (x : activate_type_input) =
  List.concat
    [
      (match x.major_version with
      | None -> []
      | Some v -> major_version_to_query (List.append path [ "MajorVersion" ]) v);
      (match x.version_bump with
      | None -> []
      | Some v -> version_bump_to_query (List.append path [ "VersionBump" ]) v);
      (match x.execution_role_arn with
      | None -> []
      | Some v -> role_ar_n2_to_query (List.append path [ "ExecutionRoleArn" ]) v);
      (match x.logging_config with
      | None -> []
      | Some v -> logging_config_to_query (List.append path [ "LoggingConfig" ]) v);
      (match x.auto_update with
      | None -> []
      | Some v -> auto_update_to_query (List.append path [ "AutoUpdate" ]) v);
      (match x.type_name_alias with
      | None -> []
      | Some v -> type_name_to_query (List.append path [ "TypeNameAlias" ]) v);
      (match x.type_name with
      | None -> []
      | Some v -> type_name_to_query (List.append path [ "TypeName" ]) v);
      (match x.publisher_id with
      | None -> []
      | Some v -> publisher_id_to_query (List.append path [ "PublisherId" ]) v);
      (match x.public_type_arn with
      | None -> []
      | Some v -> third_party_type_arn_to_query (List.append path [ "PublicTypeArn" ]) v);
      (match x.type_ with
      | None -> []
      | Some v -> third_party_type_to_query (List.append path [ "Type" ]) v);
    ]

let activate_organizations_access_input_to_query path _x = []
