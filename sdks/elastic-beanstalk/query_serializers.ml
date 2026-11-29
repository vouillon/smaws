open Types

let version_label_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let version_labels_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" version_label_to_query path xs

let version_labels_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" version_label_to_query path xs

let option_namespace_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let configuration_option_name_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let application_name_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let configuration_template_name_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let environment_name_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let resource_name_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let configuration_option_value_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let configuration_option_setting_to_query path (x : configuration_option_setting) =
  List.concat
    [
      (match x.value with
      | None -> []
      | Some v -> configuration_option_value_to_query (List.append path [ "Value" ]) v);
      (match x.option_name with
      | None -> []
      | Some v -> configuration_option_name_to_query (List.append path [ "OptionName" ]) v);
      (match x.namespace with
      | None -> []
      | Some v -> option_namespace_to_query (List.append path [ "Namespace" ]) v);
      (match x.resource_name with
      | None -> []
      | Some v -> resource_name_to_query (List.append path [ "ResourceName" ]) v);
    ]

let configuration_option_settings_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member"
    configuration_option_setting_to_query path xs

let validate_configuration_settings_message_to_query path
    (x : validate_configuration_settings_message) =
  List.concat
    [
      configuration_option_settings_list_to_query
        (List.append path [ "OptionSettings" ])
        x.option_settings;
      (match x.environment_name with
      | None -> []
      | Some v -> environment_name_to_query (List.append path [ "EnvironmentName" ]) v);
      (match x.template_name with
      | None -> []
      | Some v -> configuration_template_name_to_query (List.append path [ "TemplateName" ]) v);
      application_name_to_query (List.append path [ "ApplicationName" ]) x.application_name;
    ]

let resource_arn_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let tag_key_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let tag_value_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let tag_to_query path (x : tag) =
  List.concat
    [
      (match x.value with
      | None -> []
      | Some v -> tag_value_to_query (List.append path [ "Value" ]) v);
      (match x.key with None -> [] | Some v -> tag_key_to_query (List.append path [ "Key" ]) v);
    ]

let tag_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" tag_to_query path xs

let tag_key_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" tag_key_to_query path xs

let update_tags_for_resource_message_to_query path (x : update_tags_for_resource_message) =
  List.concat
    [
      (match x.tags_to_remove with
      | None -> []
      | Some v -> tag_key_list_to_query (List.append path [ "TagsToRemove" ]) v);
      (match x.tags_to_add with
      | None -> []
      | Some v -> tag_list_to_query (List.append path [ "TagsToAdd" ]) v);
      resource_arn_to_query (List.append path [ "ResourceArn" ]) x.resource_arn;
    ]

let environment_id_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let group_name_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let description_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let string__to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let environment_tier_to_query path (x : environment_tier) =
  List.concat
    [
      (match x.version with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Version" ]) v);
      (match x.type_ with None -> [] | Some v -> string__to_query (List.append path [ "Type" ]) v);
      (match x.name with None -> [] | Some v -> string__to_query (List.append path [ "Name" ]) v);
    ]

let solution_stack_name_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let platform_arn_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let option_specification_to_query path (x : option_specification) =
  List.concat
    [
      (match x.option_name with
      | None -> []
      | Some v -> configuration_option_name_to_query (List.append path [ "OptionName" ]) v);
      (match x.namespace with
      | None -> []
      | Some v -> option_namespace_to_query (List.append path [ "Namespace" ]) v);
      (match x.resource_name with
      | None -> []
      | Some v -> resource_name_to_query (List.append path [ "ResourceName" ]) v);
    ]

let options_specifier_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" option_specification_to_query path
    xs

let update_environment_message_to_query path (x : update_environment_message) =
  List.concat
    [
      (match x.options_to_remove with
      | None -> []
      | Some v -> options_specifier_list_to_query (List.append path [ "OptionsToRemove" ]) v);
      (match x.option_settings with
      | None -> []
      | Some v ->
          configuration_option_settings_list_to_query (List.append path [ "OptionSettings" ]) v);
      (match x.platform_arn with
      | None -> []
      | Some v -> platform_arn_to_query (List.append path [ "PlatformArn" ]) v);
      (match x.solution_stack_name with
      | None -> []
      | Some v -> solution_stack_name_to_query (List.append path [ "SolutionStackName" ]) v);
      (match x.template_name with
      | None -> []
      | Some v -> configuration_template_name_to_query (List.append path [ "TemplateName" ]) v);
      (match x.version_label with
      | None -> []
      | Some v -> version_label_to_query (List.append path [ "VersionLabel" ]) v);
      (match x.tier with
      | None -> []
      | Some v -> environment_tier_to_query (List.append path [ "Tier" ]) v);
      (match x.description with
      | None -> []
      | Some v -> description_to_query (List.append path [ "Description" ]) v);
      (match x.group_name with
      | None -> []
      | Some v -> group_name_to_query (List.append path [ "GroupName" ]) v);
      (match x.environment_name with
      | None -> []
      | Some v -> environment_name_to_query (List.append path [ "EnvironmentName" ]) v);
      (match x.environment_id with
      | None -> []
      | Some v -> environment_id_to_query (List.append path [ "EnvironmentId" ]) v);
      (match x.application_name with
      | None -> []
      | Some v -> application_name_to_query (List.append path [ "ApplicationName" ]) v);
    ]

let operations_role_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let update_configuration_template_message_to_query path (x : update_configuration_template_message)
    =
  List.concat
    [
      (match x.options_to_remove with
      | None -> []
      | Some v -> options_specifier_list_to_query (List.append path [ "OptionsToRemove" ]) v);
      (match x.option_settings with
      | None -> []
      | Some v ->
          configuration_option_settings_list_to_query (List.append path [ "OptionSettings" ]) v);
      (match x.description with
      | None -> []
      | Some v -> description_to_query (List.append path [ "Description" ]) v);
      configuration_template_name_to_query (List.append path [ "TemplateName" ]) x.template_name;
      application_name_to_query (List.append path [ "ApplicationName" ]) x.application_name;
    ]

let update_application_version_message_to_query path (x : update_application_version_message) =
  List.concat
    [
      (match x.description with
      | None -> []
      | Some v -> description_to_query (List.append path [ "Description" ]) v);
      version_label_to_query (List.append path [ "VersionLabel" ]) x.version_label;
      application_name_to_query (List.append path [ "ApplicationName" ]) x.application_name;
    ]

let source_type_to_query path (x : source_type) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with Zip -> "Zip" | Git -> "Git" | Unknown_value v -> v)

let source_repository_to_query path (x : source_repository) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with S3 -> "S3" | CodeCommit -> "CodeCommit" | Unknown_value v -> v)

let source_location_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let source_build_information_to_query path (x : source_build_information) =
  List.concat
    [
      source_location_to_query (List.append path [ "SourceLocation" ]) x.source_location;
      source_repository_to_query (List.append path [ "SourceRepository" ]) x.source_repository;
      source_type_to_query (List.append path [ "SourceType" ]) x.source_type;
    ]

let s3_bucket_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let s3_key_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let s3_location_to_query path (x : s3_location) =
  List.concat
    [
      (match x.s3_key with
      | None -> []
      | Some v -> s3_key_to_query (List.append path [ "S3Key" ]) v);
      (match x.s3_bucket with
      | None -> []
      | Some v -> s3_bucket_to_query (List.append path [ "S3Bucket" ]) v);
    ]

let boxed_boolean_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.bool_field path v
let boxed_int_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.int_field path v

let max_count_rule_to_query path (x : max_count_rule) =
  List.concat
    [
      (match x.delete_source_from_s3 with
      | None -> []
      | Some v -> boxed_boolean_to_query (List.append path [ "DeleteSourceFromS3" ]) v);
      (match x.max_count with
      | None -> []
      | Some v -> boxed_int_to_query (List.append path [ "MaxCount" ]) v);
      boxed_boolean_to_query (List.append path [ "Enabled" ]) x.enabled;
    ]

let max_age_rule_to_query path (x : max_age_rule) =
  List.concat
    [
      (match x.delete_source_from_s3 with
      | None -> []
      | Some v -> boxed_boolean_to_query (List.append path [ "DeleteSourceFromS3" ]) v);
      (match x.max_age_in_days with
      | None -> []
      | Some v -> boxed_int_to_query (List.append path [ "MaxAgeInDays" ]) v);
      boxed_boolean_to_query (List.append path [ "Enabled" ]) x.enabled;
    ]

let application_version_lifecycle_config_to_query path (x : application_version_lifecycle_config) =
  List.concat
    [
      (match x.max_age_rule with
      | None -> []
      | Some v -> max_age_rule_to_query (List.append path [ "MaxAgeRule" ]) v);
      (match x.max_count_rule with
      | None -> []
      | Some v -> max_count_rule_to_query (List.append path [ "MaxCountRule" ]) v);
    ]

let application_resource_lifecycle_config_to_query path (x : application_resource_lifecycle_config)
    =
  List.concat
    [
      (match x.version_lifecycle_config with
      | None -> []
      | Some v ->
          application_version_lifecycle_config_to_query
            (List.append path [ "VersionLifecycleConfig" ])
            v);
      (match x.service_role with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ServiceRole" ]) v);
    ]

let update_application_resource_lifecycle_message_to_query path
    (x : update_application_resource_lifecycle_message) =
  List.concat
    [
      application_resource_lifecycle_config_to_query
        (List.append path [ "ResourceLifecycleConfig" ])
        x.resource_lifecycle_config;
      application_name_to_query (List.append path [ "ApplicationName" ]) x.application_name;
    ]

let update_application_message_to_query path (x : update_application_message) =
  List.concat
    [
      (match x.description with
      | None -> []
      | Some v -> description_to_query (List.append path [ "Description" ]) v);
      application_name_to_query (List.append path [ "ApplicationName" ]) x.application_name;
    ]

let token_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let time_filter_start_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.timestamp_iso_field path v

let time_filter_end_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.timestamp_iso_field path v

let terminate_environment_resources_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.bool_field path v

let force_terminate_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.bool_field path v

let terminate_environment_message_to_query path (x : terminate_environment_message) =
  List.concat
    [
      (match x.force_terminate with
      | None -> []
      | Some v -> force_terminate_to_query (List.append path [ "ForceTerminate" ]) v);
      (match x.terminate_resources with
      | None -> []
      | Some v ->
          terminate_environment_resources_to_query (List.append path [ "TerminateResources" ]) v);
      (match x.environment_name with
      | None -> []
      | Some v -> environment_name_to_query (List.append path [ "EnvironmentName" ]) v);
      (match x.environment_id with
      | None -> []
      | Some v -> environment_id_to_query (List.append path [ "EnvironmentId" ]) v);
    ]

let terminate_env_force_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.bool_field path v

let tags_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" tag_to_query path xs

let swap_environment_cnam_es_message_to_query path (x : swap_environment_cnam_es_message) =
  List.concat
    [
      (match x.destination_environment_name with
      | None -> []
      | Some v -> environment_name_to_query (List.append path [ "DestinationEnvironmentName" ]) v);
      (match x.destination_environment_id with
      | None -> []
      | Some v -> environment_id_to_query (List.append path [ "DestinationEnvironmentId" ]) v);
      (match x.source_environment_name with
      | None -> []
      | Some v -> environment_name_to_query (List.append path [ "SourceEnvironmentName" ]) v);
      (match x.source_environment_id with
      | None -> []
      | Some v -> environment_id_to_query (List.append path [ "SourceEnvironmentId" ]) v);
    ]

let source_configuration_to_query path (x : source_configuration) =
  List.concat
    [
      (match x.template_name with
      | None -> []
      | Some v -> configuration_template_name_to_query (List.append path [ "TemplateName" ]) v);
      (match x.application_name with
      | None -> []
      | Some v -> application_name_to_query (List.append path [ "ApplicationName" ]) v);
    ]

let search_filter_attribute_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let search_filter_operator_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let search_filter_value_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let search_filter_values_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" search_filter_value_to_query path xs

let search_filter_to_query path (x : search_filter) =
  List.concat
    [
      (match x.values with
      | None -> []
      | Some v -> search_filter_values_to_query (List.append path [ "Values" ]) v);
      (match x.operator with
      | None -> []
      | Some v -> search_filter_operator_to_query (List.append path [ "Operator" ]) v);
      (match x.attribute with
      | None -> []
      | Some v -> search_filter_attribute_to_query (List.append path [ "Attribute" ]) v);
    ]

let search_filters_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" search_filter_to_query path xs

let environment_info_type_to_query path (x : environment_info_type) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | Analyze -> "analyze"
    | Bundle -> "bundle"
    | Tail -> "tail"
    | Unknown_value v -> v)

let retrieve_environment_info_message_to_query path (x : retrieve_environment_info_message) =
  List.concat
    [
      environment_info_type_to_query (List.append path [ "InfoType" ]) x.info_type;
      (match x.environment_name with
      | None -> []
      | Some v -> environment_name_to_query (List.append path [ "EnvironmentName" ]) v);
      (match x.environment_id with
      | None -> []
      | Some v -> environment_id_to_query (List.append path [ "EnvironmentId" ]) v);
    ]

let restart_app_server_message_to_query path (x : restart_app_server_message) =
  List.concat
    [
      (match x.environment_name with
      | None -> []
      | Some v -> environment_name_to_query (List.append path [ "EnvironmentName" ]) v);
      (match x.environment_id with
      | None -> []
      | Some v -> environment_id_to_query (List.append path [ "EnvironmentId" ]) v);
    ]

let request_id_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let request_environment_info_message_to_query path (x : request_environment_info_message) =
  List.concat
    [
      environment_info_type_to_query (List.append path [ "InfoType" ]) x.info_type;
      (match x.environment_name with
      | None -> []
      | Some v -> environment_name_to_query (List.append path [ "EnvironmentName" ]) v);
      (match x.environment_id with
      | None -> []
      | Some v -> environment_id_to_query (List.append path [ "EnvironmentId" ]) v);
    ]

let rebuild_environment_message_to_query path (x : rebuild_environment_message) =
  List.concat
    [
      (match x.environment_name with
      | None -> []
      | Some v -> environment_name_to_query (List.append path [ "EnvironmentName" ]) v);
      (match x.environment_id with
      | None -> []
      | Some v -> environment_id_to_query (List.append path [ "EnvironmentId" ]) v);
    ]

let platform_version_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let platform_name_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let platform_max_records_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.int_field path v

let platform_filter_type_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let platform_filter_operator_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let platform_filter_value_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let platform_filter_value_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" platform_filter_value_to_query path
    xs

let platform_filter_to_query path (x : platform_filter) =
  List.concat
    [
      (match x.values with
      | None -> []
      | Some v -> platform_filter_value_list_to_query (List.append path [ "Values" ]) v);
      (match x.operator with
      | None -> []
      | Some v -> platform_filter_operator_to_query (List.append path [ "Operator" ]) v);
      (match x.type_ with
      | None -> []
      | Some v -> platform_filter_type_to_query (List.append path [ "Type" ]) v);
    ]

let platform_filters_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" platform_filter_to_query path xs

let platform_branch_max_records_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.int_field path v

let non_empty_string_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let next_token_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let max_records_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.int_field path v

let action_status_to_query path (x : action_status) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | Unknown -> "Unknown"
    | Running -> "Running"
    | Pending -> "Pending"
    | Scheduled -> "Scheduled"
    | Unknown_value v -> v)

let managed_action_history_max_items_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.int_field path v

let list_tags_for_resource_message_to_query path (x : list_tags_for_resource_message) =
  List.concat [ resource_arn_to_query (List.append path [ "ResourceArn" ]) x.resource_arn ]

let list_platform_versions_request_to_query path (x : list_platform_versions_request) =
  List.concat
    [
      (match x.next_token with
      | None -> []
      | Some v -> token_to_query (List.append path [ "NextToken" ]) v);
      (match x.max_records with
      | None -> []
      | Some v -> platform_max_records_to_query (List.append path [ "MaxRecords" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> platform_filters_to_query (List.append path [ "Filters" ]) v);
    ]

let list_platform_branches_request_to_query path (x : list_platform_branches_request) =
  List.concat
    [
      (match x.next_token with
      | None -> []
      | Some v -> token_to_query (List.append path [ "NextToken" ]) v);
      (match x.max_records with
      | None -> []
      | Some v -> platform_branch_max_records_to_query (List.append path [ "MaxRecords" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> search_filters_to_query (List.append path [ "Filters" ]) v);
    ]

let instances_health_attribute_to_query path (x : instances_health_attribute) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | All -> "All"
    | InstanceType -> "InstanceType"
    | AvailabilityZone -> "AvailabilityZone"
    | Deployment -> "Deployment"
    | System -> "System"
    | LaunchedAt -> "LaunchedAt"
    | RefreshedAt -> "RefreshedAt"
    | ApplicationMetrics -> "ApplicationMetrics"
    | Causes -> "Causes"
    | Color -> "Color"
    | HealthStatus -> "HealthStatus"
    | Unknown_value v -> v)

let instances_health_attributes_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" instances_health_attribute_to_query
    path xs

let include_deleted_back_to_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.timestamp_iso_field path v

let include_deleted_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.bool_field path v

let event_severity_to_query path (x : event_severity) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | FATAL -> "FATAL"
    | ERROR -> "ERROR"
    | WARN -> "WARN"
    | INFO -> "INFO"
    | DEBUG -> "DEBUG"
    | TRACE -> "TRACE"
    | Unknown_value v -> v)

let environment_names_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" environment_name_to_query path xs

let environment_id_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" environment_id_to_query path xs

let environment_health_attribute_to_query path (x : environment_health_attribute) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | RefreshedAt -> "RefreshedAt"
    | HealthStatus -> "HealthStatus"
    | All -> "All"
    | InstancesHealth -> "InstancesHealth"
    | ApplicationMetrics -> "ApplicationMetrics"
    | Causes -> "Causes"
    | Color -> "Color"
    | Status -> "Status"
    | Unknown_value v -> v)

let environment_health_attributes_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member"
    environment_health_attribute_to_query path xs

let disassociate_environment_operations_role_message_to_query path
    (x : disassociate_environment_operations_role_message) =
  List.concat
    [ environment_name_to_query (List.append path [ "EnvironmentName" ]) x.environment_name ]

let describe_platform_version_request_to_query path (x : describe_platform_version_request) =
  List.concat
    [
      (match x.platform_arn with
      | None -> []
      | Some v -> platform_arn_to_query (List.append path [ "PlatformArn" ]) v);
    ]

let describe_instances_health_request_to_query path (x : describe_instances_health_request) =
  List.concat
    [
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.attribute_names with
      | None -> []
      | Some v -> instances_health_attributes_to_query (List.append path [ "AttributeNames" ]) v);
      (match x.environment_id with
      | None -> []
      | Some v -> environment_id_to_query (List.append path [ "EnvironmentId" ]) v);
      (match x.environment_name with
      | None -> []
      | Some v -> environment_name_to_query (List.append path [ "EnvironmentName" ]) v);
    ]

let describe_events_message_to_query path (x : describe_events_message) =
  List.concat
    [
      (match x.next_token with
      | None -> []
      | Some v -> token_to_query (List.append path [ "NextToken" ]) v);
      (match x.max_records with
      | None -> []
      | Some v -> max_records_to_query (List.append path [ "MaxRecords" ]) v);
      (match x.end_time with
      | None -> []
      | Some v -> time_filter_end_to_query (List.append path [ "EndTime" ]) v);
      (match x.start_time with
      | None -> []
      | Some v -> time_filter_start_to_query (List.append path [ "StartTime" ]) v);
      (match x.severity with
      | None -> []
      | Some v -> event_severity_to_query (List.append path [ "Severity" ]) v);
      (match x.request_id with
      | None -> []
      | Some v -> request_id_to_query (List.append path [ "RequestId" ]) v);
      (match x.platform_arn with
      | None -> []
      | Some v -> platform_arn_to_query (List.append path [ "PlatformArn" ]) v);
      (match x.environment_name with
      | None -> []
      | Some v -> environment_name_to_query (List.append path [ "EnvironmentName" ]) v);
      (match x.environment_id with
      | None -> []
      | Some v -> environment_id_to_query (List.append path [ "EnvironmentId" ]) v);
      (match x.template_name with
      | None -> []
      | Some v -> configuration_template_name_to_query (List.append path [ "TemplateName" ]) v);
      (match x.version_label with
      | None -> []
      | Some v -> version_label_to_query (List.append path [ "VersionLabel" ]) v);
      (match x.application_name with
      | None -> []
      | Some v -> application_name_to_query (List.append path [ "ApplicationName" ]) v);
    ]

let describe_environments_message_to_query path (x : describe_environments_message) =
  List.concat
    [
      (match x.next_token with
      | None -> []
      | Some v -> token_to_query (List.append path [ "NextToken" ]) v);
      (match x.max_records with
      | None -> []
      | Some v -> max_records_to_query (List.append path [ "MaxRecords" ]) v);
      (match x.included_deleted_back_to with
      | None -> []
      | Some v -> include_deleted_back_to_to_query (List.append path [ "IncludedDeletedBackTo" ]) v);
      (match x.include_deleted with
      | None -> []
      | Some v -> include_deleted_to_query (List.append path [ "IncludeDeleted" ]) v);
      (match x.environment_names with
      | None -> []
      | Some v -> environment_names_list_to_query (List.append path [ "EnvironmentNames" ]) v);
      (match x.environment_ids with
      | None -> []
      | Some v -> environment_id_list_to_query (List.append path [ "EnvironmentIds" ]) v);
      (match x.version_label with
      | None -> []
      | Some v -> version_label_to_query (List.append path [ "VersionLabel" ]) v);
      (match x.application_name with
      | None -> []
      | Some v -> application_name_to_query (List.append path [ "ApplicationName" ]) v);
    ]

let describe_environment_resources_message_to_query path
    (x : describe_environment_resources_message) =
  List.concat
    [
      (match x.environment_name with
      | None -> []
      | Some v -> environment_name_to_query (List.append path [ "EnvironmentName" ]) v);
      (match x.environment_id with
      | None -> []
      | Some v -> environment_id_to_query (List.append path [ "EnvironmentId" ]) v);
    ]

let describe_environment_managed_actions_request_to_query path
    (x : describe_environment_managed_actions_request) =
  List.concat
    [
      (match x.status with
      | None -> []
      | Some v -> action_status_to_query (List.append path [ "Status" ]) v);
      (match x.environment_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "EnvironmentId" ]) v);
      (match x.environment_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "EnvironmentName" ]) v);
    ]

let describe_environment_managed_action_history_request_to_query path
    (x : describe_environment_managed_action_history_request) =
  List.concat
    [
      (match x.max_items with
      | None -> []
      | Some v -> managed_action_history_max_items_to_query (List.append path [ "MaxItems" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.environment_name with
      | None -> []
      | Some v -> environment_name_to_query (List.append path [ "EnvironmentName" ]) v);
      (match x.environment_id with
      | None -> []
      | Some v -> environment_id_to_query (List.append path [ "EnvironmentId" ]) v);
    ]

let describe_environment_health_request_to_query path (x : describe_environment_health_request) =
  List.concat
    [
      (match x.attribute_names with
      | None -> []
      | Some v -> environment_health_attributes_to_query (List.append path [ "AttributeNames" ]) v);
      (match x.environment_id with
      | None -> []
      | Some v -> environment_id_to_query (List.append path [ "EnvironmentId" ]) v);
      (match x.environment_name with
      | None -> []
      | Some v -> environment_name_to_query (List.append path [ "EnvironmentName" ]) v);
    ]

let describe_configuration_settings_message_to_query path
    (x : describe_configuration_settings_message) =
  List.concat
    [
      (match x.environment_name with
      | None -> []
      | Some v -> environment_name_to_query (List.append path [ "EnvironmentName" ]) v);
      (match x.template_name with
      | None -> []
      | Some v -> configuration_template_name_to_query (List.append path [ "TemplateName" ]) v);
      application_name_to_query (List.append path [ "ApplicationName" ]) x.application_name;
    ]

let describe_configuration_options_message_to_query path
    (x : describe_configuration_options_message) =
  List.concat
    [
      (match x.options with
      | None -> []
      | Some v -> options_specifier_list_to_query (List.append path [ "Options" ]) v);
      (match x.platform_arn with
      | None -> []
      | Some v -> platform_arn_to_query (List.append path [ "PlatformArn" ]) v);
      (match x.solution_stack_name with
      | None -> []
      | Some v -> solution_stack_name_to_query (List.append path [ "SolutionStackName" ]) v);
      (match x.environment_name with
      | None -> []
      | Some v -> environment_name_to_query (List.append path [ "EnvironmentName" ]) v);
      (match x.template_name with
      | None -> []
      | Some v -> configuration_template_name_to_query (List.append path [ "TemplateName" ]) v);
      (match x.application_name with
      | None -> []
      | Some v -> application_name_to_query (List.append path [ "ApplicationName" ]) v);
    ]

let application_names_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" application_name_to_query path xs

let describe_applications_message_to_query path (x : describe_applications_message) =
  List.concat
    [
      (match x.application_names with
      | None -> []
      | Some v -> application_names_list_to_query (List.append path [ "ApplicationNames" ]) v);
    ]

let describe_application_versions_message_to_query path (x : describe_application_versions_message)
    =
  List.concat
    [
      (match x.next_token with
      | None -> []
      | Some v -> token_to_query (List.append path [ "NextToken" ]) v);
      (match x.max_records with
      | None -> []
      | Some v -> max_records_to_query (List.append path [ "MaxRecords" ]) v);
      (match x.version_labels with
      | None -> []
      | Some v -> version_labels_list_to_query (List.append path [ "VersionLabels" ]) v);
      (match x.application_name with
      | None -> []
      | Some v -> application_name_to_query (List.append path [ "ApplicationName" ]) v);
    ]

let delete_source_bundle_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.bool_field path v

let delete_platform_version_request_to_query path (x : delete_platform_version_request) =
  List.concat
    [
      (match x.platform_arn with
      | None -> []
      | Some v -> platform_arn_to_query (List.append path [ "PlatformArn" ]) v);
    ]

let delete_environment_configuration_message_to_query path
    (x : delete_environment_configuration_message) =
  List.concat
    [
      environment_name_to_query (List.append path [ "EnvironmentName" ]) x.environment_name;
      application_name_to_query (List.append path [ "ApplicationName" ]) x.application_name;
    ]

let delete_configuration_template_message_to_query path (x : delete_configuration_template_message)
    =
  List.concat
    [
      configuration_template_name_to_query (List.append path [ "TemplateName" ]) x.template_name;
      application_name_to_query (List.append path [ "ApplicationName" ]) x.application_name;
    ]

let delete_application_version_message_to_query path (x : delete_application_version_message) =
  List.concat
    [
      (match x.delete_source_bundle with
      | None -> []
      | Some v -> delete_source_bundle_to_query (List.append path [ "DeleteSourceBundle" ]) v);
      version_label_to_query (List.append path [ "VersionLabel" ]) x.version_label;
      application_name_to_query (List.append path [ "ApplicationName" ]) x.application_name;
    ]

let delete_application_message_to_query path (x : delete_application_message) =
  List.concat
    [
      (match x.terminate_env_by_force with
      | None -> []
      | Some v -> terminate_env_force_to_query (List.append path [ "TerminateEnvByForce" ]) v);
      application_name_to_query (List.append path [ "ApplicationName" ]) x.application_name;
    ]

let dns_cname_prefix_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let create_platform_version_request_to_query path (x : create_platform_version_request) =
  List.concat
    [
      (match x.tags with None -> [] | Some v -> tags_to_query (List.append path [ "Tags" ]) v);
      (match x.option_settings with
      | None -> []
      | Some v ->
          configuration_option_settings_list_to_query (List.append path [ "OptionSettings" ]) v);
      (match x.environment_name with
      | None -> []
      | Some v -> environment_name_to_query (List.append path [ "EnvironmentName" ]) v);
      s3_location_to_query
        (List.append path [ "PlatformDefinitionBundle" ])
        x.platform_definition_bundle;
      platform_version_to_query (List.append path [ "PlatformVersion" ]) x.platform_version;
      platform_name_to_query (List.append path [ "PlatformName" ]) x.platform_name;
    ]

let create_environment_message_to_query path (x : create_environment_message) =
  List.concat
    [
      (match x.operations_role with
      | None -> []
      | Some v -> operations_role_to_query (List.append path [ "OperationsRole" ]) v);
      (match x.options_to_remove with
      | None -> []
      | Some v -> options_specifier_list_to_query (List.append path [ "OptionsToRemove" ]) v);
      (match x.option_settings with
      | None -> []
      | Some v ->
          configuration_option_settings_list_to_query (List.append path [ "OptionSettings" ]) v);
      (match x.platform_arn with
      | None -> []
      | Some v -> platform_arn_to_query (List.append path [ "PlatformArn" ]) v);
      (match x.solution_stack_name with
      | None -> []
      | Some v -> solution_stack_name_to_query (List.append path [ "SolutionStackName" ]) v);
      (match x.template_name with
      | None -> []
      | Some v -> configuration_template_name_to_query (List.append path [ "TemplateName" ]) v);
      (match x.version_label with
      | None -> []
      | Some v -> version_label_to_query (List.append path [ "VersionLabel" ]) v);
      (match x.tags with None -> [] | Some v -> tags_to_query (List.append path [ "Tags" ]) v);
      (match x.tier with
      | None -> []
      | Some v -> environment_tier_to_query (List.append path [ "Tier" ]) v);
      (match x.cname_prefix with
      | None -> []
      | Some v -> dns_cname_prefix_to_query (List.append path [ "CNAMEPrefix" ]) v);
      (match x.description with
      | None -> []
      | Some v -> description_to_query (List.append path [ "Description" ]) v);
      (match x.group_name with
      | None -> []
      | Some v -> group_name_to_query (List.append path [ "GroupName" ]) v);
      (match x.environment_name with
      | None -> []
      | Some v -> environment_name_to_query (List.append path [ "EnvironmentName" ]) v);
      application_name_to_query (List.append path [ "ApplicationName" ]) x.application_name;
    ]

let create_configuration_template_message_to_query path (x : create_configuration_template_message)
    =
  List.concat
    [
      (match x.tags with None -> [] | Some v -> tags_to_query (List.append path [ "Tags" ]) v);
      (match x.option_settings with
      | None -> []
      | Some v ->
          configuration_option_settings_list_to_query (List.append path [ "OptionSettings" ]) v);
      (match x.description with
      | None -> []
      | Some v -> description_to_query (List.append path [ "Description" ]) v);
      (match x.environment_id with
      | None -> []
      | Some v -> environment_id_to_query (List.append path [ "EnvironmentId" ]) v);
      (match x.source_configuration with
      | None -> []
      | Some v -> source_configuration_to_query (List.append path [ "SourceConfiguration" ]) v);
      (match x.platform_arn with
      | None -> []
      | Some v -> platform_arn_to_query (List.append path [ "PlatformArn" ]) v);
      (match x.solution_stack_name with
      | None -> []
      | Some v -> solution_stack_name_to_query (List.append path [ "SolutionStackName" ]) v);
      configuration_template_name_to_query (List.append path [ "TemplateName" ]) x.template_name;
      application_name_to_query (List.append path [ "ApplicationName" ]) x.application_name;
    ]

let compute_type_to_query path (x : compute_type) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | BUILD_GENERAL1_LARGE -> "BUILD_GENERAL1_LARGE"
    | BUILD_GENERAL1_MEDIUM -> "BUILD_GENERAL1_MEDIUM"
    | BUILD_GENERAL1_SMALL -> "BUILD_GENERAL1_SMALL"
    | Unknown_value v -> v)

let build_configuration_to_query path (x : build_configuration) =
  List.concat
    [
      (match x.timeout_in_minutes with
      | None -> []
      | Some v -> boxed_int_to_query (List.append path [ "TimeoutInMinutes" ]) v);
      non_empty_string_to_query (List.append path [ "Image" ]) x.image;
      (match x.compute_type with
      | None -> []
      | Some v -> compute_type_to_query (List.append path [ "ComputeType" ]) v);
      non_empty_string_to_query
        (List.append path [ "CodeBuildServiceRole" ])
        x.code_build_service_role;
      (match x.artifact_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ArtifactName" ]) v);
    ]

let auto_create_application_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.bool_field path v

let application_version_proccess_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.bool_field path v

let create_application_version_message_to_query path (x : create_application_version_message) =
  List.concat
    [
      (match x.tags with None -> [] | Some v -> tags_to_query (List.append path [ "Tags" ]) v);
      (match x.process with
      | None -> []
      | Some v -> application_version_proccess_to_query (List.append path [ "Process" ]) v);
      (match x.auto_create_application with
      | None -> []
      | Some v -> auto_create_application_to_query (List.append path [ "AutoCreateApplication" ]) v);
      (match x.build_configuration with
      | None -> []
      | Some v -> build_configuration_to_query (List.append path [ "BuildConfiguration" ]) v);
      (match x.source_bundle with
      | None -> []
      | Some v -> s3_location_to_query (List.append path [ "SourceBundle" ]) v);
      (match x.source_build_information with
      | None -> []
      | Some v ->
          source_build_information_to_query (List.append path [ "SourceBuildInformation" ]) v);
      (match x.description with
      | None -> []
      | Some v -> description_to_query (List.append path [ "Description" ]) v);
      version_label_to_query (List.append path [ "VersionLabel" ]) x.version_label;
      application_name_to_query (List.append path [ "ApplicationName" ]) x.application_name;
    ]

let create_application_message_to_query path (x : create_application_message) =
  List.concat
    [
      (match x.tags with None -> [] | Some v -> tags_to_query (List.append path [ "Tags" ]) v);
      (match x.resource_lifecycle_config with
      | None -> []
      | Some v ->
          application_resource_lifecycle_config_to_query
            (List.append path [ "ResourceLifecycleConfig" ])
            v);
      (match x.description with
      | None -> []
      | Some v -> description_to_query (List.append path [ "Description" ]) v);
      application_name_to_query (List.append path [ "ApplicationName" ]) x.application_name;
    ]

let compose_environments_message_to_query path (x : compose_environments_message) =
  List.concat
    [
      (match x.version_labels with
      | None -> []
      | Some v -> version_labels_to_query (List.append path [ "VersionLabels" ]) v);
      (match x.group_name with
      | None -> []
      | Some v -> group_name_to_query (List.append path [ "GroupName" ]) v);
      (match x.application_name with
      | None -> []
      | Some v -> application_name_to_query (List.append path [ "ApplicationName" ]) v);
    ]

let check_dns_availability_message_to_query path (x : check_dns_availability_message) =
  List.concat [ dns_cname_prefix_to_query (List.append path [ "CNAMEPrefix" ]) x.cname_prefix ]

let associate_environment_operations_role_message_to_query path
    (x : associate_environment_operations_role_message) =
  List.concat
    [
      operations_role_to_query (List.append path [ "OperationsRole" ]) x.operations_role;
      environment_name_to_query (List.append path [ "EnvironmentName" ]) x.environment_name;
    ]

let apply_environment_managed_action_request_to_query path
    (x : apply_environment_managed_action_request) =
  List.concat
    [
      string__to_query (List.append path [ "ActionId" ]) x.action_id;
      (match x.environment_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "EnvironmentId" ]) v);
      (match x.environment_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "EnvironmentName" ]) v);
    ]

let abort_environment_update_message_to_query path (x : abort_environment_update_message) =
  List.concat
    [
      (match x.environment_name with
      | None -> []
      | Some v -> environment_name_to_query (List.append path [ "EnvironmentName" ]) v);
      (match x.environment_id with
      | None -> []
      | Some v -> environment_id_to_query (List.append path [ "EnvironmentId" ]) v);
    ]
