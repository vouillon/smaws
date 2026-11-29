open Smaws_Lib.Json.SerializeHelpers
open Types

let app_runner_resource_arn_to_yojson = string_to_yojson
let vpc_ingress_connection_name_to_yojson = string_to_yojson
let domain_name_to_yojson = string_to_yojson
let string__to_yojson = string_to_yojson

let ingress_vpc_configuration_to_yojson (x : ingress_vpc_configuration) =
  assoc_to_yojson
    [
      ("VpcEndpointId", option_to_yojson string__to_yojson x.vpc_endpoint_id);
      ("VpcId", option_to_yojson string__to_yojson x.vpc_id);
    ]

let vpc_connector_name_to_yojson = string_to_yojson
let string_list_to_yojson tree = list_to_yojson string__to_yojson tree

let update_vpc_ingress_connection_request_to_yojson (x : update_vpc_ingress_connection_request) =
  assoc_to_yojson
    [
      ( "IngressVpcConfiguration",
        Some (ingress_vpc_configuration_to_yojson x.ingress_vpc_configuration) );
      ( "VpcIngressConnectionArn",
        Some (app_runner_resource_arn_to_yojson x.vpc_ingress_connection_arn) );
    ]

let service_name_to_yojson = string_to_yojson

let source_code_version_type_to_yojson (x : source_code_version_type) =
  match x with BRANCH -> `String "BRANCH" | Unknown_value v -> `String v

let source_code_version_to_yojson (x : source_code_version) =
  assoc_to_yojson
    [
      ("Value", Some (string__to_yojson x.value));
      ("Type", Some (source_code_version_type_to_yojson x.type_));
    ]

let configuration_source_to_yojson (x : configuration_source) =
  match x with
  | API -> `String "API"
  | REPOSITORY -> `String "REPOSITORY"
  | Unknown_value v -> `String v

let runtime_to_yojson (x : runtime) =
  match x with
  | NODEJS_22 -> `String "NODEJS_22"
  | NODEJS_18 -> `String "NODEJS_18"
  | PYTHON_311 -> `String "PYTHON_311"
  | RUBY_31 -> `String "RUBY_31"
  | PHP_81 -> `String "PHP_81"
  | DOTNET_6 -> `String "DOTNET_6"
  | GO_1 -> `String "GO_1"
  | NODEJS_16 -> `String "NODEJS_16"
  | CORRETTO_11 -> `String "CORRETTO_11"
  | CORRETTO_8 -> `String "CORRETTO_8"
  | NODEJS_14 -> `String "NODEJS_14"
  | NODEJS_12 -> `String "NODEJS_12"
  | PYTHON_3 -> `String "PYTHON_3"
  | Unknown_value v -> `String v

let build_command_to_yojson = string_to_yojson
let start_command_to_yojson = string_to_yojson
let runtime_environment_variables_value_to_yojson = string_to_yojson
let runtime_environment_variables_key_to_yojson = string_to_yojson

let runtime_environment_variables_to_yojson tree =
  map_to_yojson runtime_environment_variables_key_to_yojson
    runtime_environment_variables_value_to_yojson tree

let runtime_environment_secrets_value_to_yojson = string_to_yojson
let runtime_environment_secrets_name_to_yojson = string_to_yojson

let runtime_environment_secrets_to_yojson tree =
  map_to_yojson runtime_environment_secrets_name_to_yojson
    runtime_environment_secrets_value_to_yojson tree

let code_configuration_values_to_yojson (x : code_configuration_values) =
  assoc_to_yojson
    [
      ( "RuntimeEnvironmentSecrets",
        option_to_yojson runtime_environment_secrets_to_yojson x.runtime_environment_secrets );
      ( "RuntimeEnvironmentVariables",
        option_to_yojson runtime_environment_variables_to_yojson x.runtime_environment_variables );
      ("Port", option_to_yojson string__to_yojson x.port);
      ("StartCommand", option_to_yojson start_command_to_yojson x.start_command);
      ("BuildCommand", option_to_yojson build_command_to_yojson x.build_command);
      ("Runtime", Some (runtime_to_yojson x.runtime));
    ]

let code_configuration_to_yojson (x : code_configuration) =
  assoc_to_yojson
    [
      ( "CodeConfigurationValues",
        option_to_yojson code_configuration_values_to_yojson x.code_configuration_values );
      ("ConfigurationSource", Some (configuration_source_to_yojson x.configuration_source));
    ]

let source_directory_to_yojson = string_to_yojson

let code_repository_to_yojson (x : code_repository) =
  assoc_to_yojson
    [
      ("SourceDirectory", option_to_yojson source_directory_to_yojson x.source_directory);
      ("CodeConfiguration", option_to_yojson code_configuration_to_yojson x.code_configuration);
      ("SourceCodeVersion", Some (source_code_version_to_yojson x.source_code_version));
      ("RepositoryUrl", Some (string__to_yojson x.repository_url));
    ]

let image_identifier_to_yojson = string_to_yojson

let image_configuration_to_yojson (x : image_configuration) =
  assoc_to_yojson
    [
      ( "RuntimeEnvironmentSecrets",
        option_to_yojson runtime_environment_secrets_to_yojson x.runtime_environment_secrets );
      ("Port", option_to_yojson string__to_yojson x.port);
      ("StartCommand", option_to_yojson start_command_to_yojson x.start_command);
      ( "RuntimeEnvironmentVariables",
        option_to_yojson runtime_environment_variables_to_yojson x.runtime_environment_variables );
    ]

let image_repository_type_to_yojson (x : image_repository_type) =
  match x with
  | ECR_PUBLIC -> `String "ECR_PUBLIC"
  | ECR -> `String "ECR"
  | Unknown_value v -> `String v

let image_repository_to_yojson (x : image_repository) =
  assoc_to_yojson
    [
      ("ImageRepositoryType", Some (image_repository_type_to_yojson x.image_repository_type));
      ("ImageConfiguration", option_to_yojson image_configuration_to_yojson x.image_configuration);
      ("ImageIdentifier", Some (image_identifier_to_yojson x.image_identifier));
    ]

let nullable_boolean_to_yojson = bool_to_yojson
let role_arn_to_yojson = string_to_yojson

let authentication_configuration_to_yojson (x : authentication_configuration) =
  assoc_to_yojson
    [
      ("AccessRoleArn", option_to_yojson role_arn_to_yojson x.access_role_arn);
      ("ConnectionArn", option_to_yojson app_runner_resource_arn_to_yojson x.connection_arn);
    ]

let source_configuration_to_yojson (x : source_configuration) =
  assoc_to_yojson
    [
      ( "AuthenticationConfiguration",
        option_to_yojson authentication_configuration_to_yojson x.authentication_configuration );
      ( "AutoDeploymentsEnabled",
        option_to_yojson nullable_boolean_to_yojson x.auto_deployments_enabled );
      ("ImageRepository", option_to_yojson image_repository_to_yojson x.image_repository);
      ("CodeRepository", option_to_yojson code_repository_to_yojson x.code_repository);
    ]

let cpu_to_yojson = string_to_yojson
let memory_to_yojson = string_to_yojson

let instance_configuration_to_yojson (x : instance_configuration) =
  assoc_to_yojson
    [
      ("InstanceRoleArn", option_to_yojson role_arn_to_yojson x.instance_role_arn);
      ("Memory", option_to_yojson memory_to_yojson x.memory);
      ("Cpu", option_to_yojson cpu_to_yojson x.cpu);
    ]

let kms_key_arn_to_yojson = string_to_yojson

let encryption_configuration_to_yojson (x : encryption_configuration) =
  assoc_to_yojson [ ("KmsKey", Some (kms_key_arn_to_yojson x.kms_key)) ]

let health_check_protocol_to_yojson (x : health_check_protocol) =
  match x with HTTP -> `String "HTTP" | TCP -> `String "TCP" | Unknown_value v -> `String v

let health_check_path_to_yojson = string_to_yojson
let health_check_interval_to_yojson = int_to_yojson
let health_check_timeout_to_yojson = int_to_yojson
let health_check_healthy_threshold_to_yojson = int_to_yojson
let health_check_unhealthy_threshold_to_yojson = int_to_yojson

let health_check_configuration_to_yojson (x : health_check_configuration) =
  assoc_to_yojson
    [
      ( "UnhealthyThreshold",
        option_to_yojson health_check_unhealthy_threshold_to_yojson x.unhealthy_threshold );
      ( "HealthyThreshold",
        option_to_yojson health_check_healthy_threshold_to_yojson x.healthy_threshold );
      ("Timeout", option_to_yojson health_check_timeout_to_yojson x.timeout);
      ("Interval", option_to_yojson health_check_interval_to_yojson x.interval);
      ("Path", option_to_yojson health_check_path_to_yojson x.path);
      ("Protocol", option_to_yojson health_check_protocol_to_yojson x.protocol);
    ]

let auto_scaling_configuration_name_to_yojson = string_to_yojson

let egress_type_to_yojson (x : egress_type) =
  match x with VPC -> `String "VPC" | DEFAULT -> `String "DEFAULT" | Unknown_value v -> `String v

let egress_configuration_to_yojson (x : egress_configuration) =
  assoc_to_yojson
    [
      ("VpcConnectorArn", option_to_yojson app_runner_resource_arn_to_yojson x.vpc_connector_arn);
      ("EgressType", option_to_yojson egress_type_to_yojson x.egress_type);
    ]

let boolean__to_yojson = bool_to_yojson

let ingress_configuration_to_yojson (x : ingress_configuration) =
  assoc_to_yojson
    [ ("IsPubliclyAccessible", option_to_yojson boolean__to_yojson x.is_publicly_accessible) ]

let ip_address_type_to_yojson (x : ip_address_type) =
  match x with
  | DUAL_STACK -> `String "DUAL_STACK"
  | IPV4 -> `String "IPV4"
  | Unknown_value v -> `String v

let network_configuration_to_yojson (x : network_configuration) =
  assoc_to_yojson
    [
      ("IpAddressType", option_to_yojson ip_address_type_to_yojson x.ip_address_type);
      ( "IngressConfiguration",
        option_to_yojson ingress_configuration_to_yojson x.ingress_configuration );
      ("EgressConfiguration", option_to_yojson egress_configuration_to_yojson x.egress_configuration);
    ]

let service_observability_configuration_to_yojson (x : service_observability_configuration) =
  assoc_to_yojson
    [
      ( "ObservabilityConfigurationArn",
        option_to_yojson app_runner_resource_arn_to_yojson x.observability_configuration_arn );
      ("ObservabilityEnabled", Some (boolean__to_yojson x.observability_enabled));
    ]

let update_service_request_to_yojson (x : update_service_request) =
  assoc_to_yojson
    [
      ( "ObservabilityConfiguration",
        option_to_yojson service_observability_configuration_to_yojson x.observability_configuration
      );
      ( "NetworkConfiguration",
        option_to_yojson network_configuration_to_yojson x.network_configuration );
      ( "HealthCheckConfiguration",
        option_to_yojson health_check_configuration_to_yojson x.health_check_configuration );
      ( "AutoScalingConfigurationArn",
        option_to_yojson app_runner_resource_arn_to_yojson x.auto_scaling_configuration_arn );
      ( "InstanceConfiguration",
        option_to_yojson instance_configuration_to_yojson x.instance_configuration );
      ("SourceConfiguration", option_to_yojson source_configuration_to_yojson x.source_configuration);
      ("ServiceArn", Some (app_runner_resource_arn_to_yojson x.service_arn));
    ]

let update_default_auto_scaling_configuration_request_to_yojson
    (x : update_default_auto_scaling_configuration_request) =
  assoc_to_yojson
    [
      ( "AutoScalingConfigurationArn",
        Some (app_runner_resource_arn_to_yojson x.auto_scaling_configuration_arn) );
    ]

let tag_key_to_yojson = string_to_yojson
let tag_key_list_to_yojson tree = list_to_yojson tag_key_to_yojson tree

let untag_resource_request_to_yojson (x : untag_resource_request) =
  assoc_to_yojson
    [
      ("TagKeys", Some (tag_key_list_to_yojson x.tag_keys));
      ("ResourceArn", Some (app_runner_resource_arn_to_yojson x.resource_arn));
    ]

let tracing_vendor_to_yojson (x : tracing_vendor) =
  match x with AWSXRAY -> `String "AWSXRAY" | Unknown_value v -> `String v

let trace_configuration_to_yojson (x : trace_configuration) =
  assoc_to_yojson [ ("Vendor", Some (tracing_vendor_to_yojson x.vendor)) ]

let tag_value_to_yojson = string_to_yojson

let tag_to_yojson (x : tag) =
  assoc_to_yojson
    [
      ("Value", option_to_yojson tag_value_to_yojson x.value);
      ("Key", option_to_yojson tag_key_to_yojson x.key);
    ]

let tag_list_to_yojson tree = list_to_yojson tag_to_yojson tree

let tag_resource_request_to_yojson (x : tag_resource_request) =
  assoc_to_yojson
    [
      ("Tags", Some (tag_list_to_yojson x.tags));
      ("ResourceArn", Some (app_runner_resource_arn_to_yojson x.resource_arn));
    ]

let start_deployment_request_to_yojson (x : start_deployment_request) =
  assoc_to_yojson [ ("ServiceArn", Some (app_runner_resource_arn_to_yojson x.service_arn)) ]

let service_max_results_to_yojson = int_to_yojson

let resume_service_request_to_yojson (x : resume_service_request) =
  assoc_to_yojson [ ("ServiceArn", Some (app_runner_resource_arn_to_yojson x.service_arn)) ]

let provider_type_to_yojson (x : provider_type) =
  match x with
  | BITBUCKET -> `String "BITBUCKET"
  | GITHUB -> `String "GITHUB"
  | Unknown_value v -> `String v

let pause_service_request_to_yojson (x : pause_service_request) =
  assoc_to_yojson [ ("ServiceArn", Some (app_runner_resource_arn_to_yojson x.service_arn)) ]

let observability_configuration_name_to_yojson = string_to_yojson
let next_token_to_yojson = string_to_yojson
let max_results_to_yojson = int_to_yojson

let list_vpc_ingress_connections_filter_to_yojson (x : list_vpc_ingress_connections_filter) =
  assoc_to_yojson
    [
      ("VpcEndpointId", option_to_yojson string__to_yojson x.vpc_endpoint_id);
      ("ServiceArn", option_to_yojson app_runner_resource_arn_to_yojson x.service_arn);
    ]

let list_vpc_ingress_connections_request_to_yojson (x : list_vpc_ingress_connections_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("Filter", option_to_yojson list_vpc_ingress_connections_filter_to_yojson x.filter);
    ]

let list_vpc_connectors_request_to_yojson (x : list_vpc_connectors_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
    ]

let list_tags_for_resource_request_to_yojson (x : list_tags_for_resource_request) =
  assoc_to_yojson [ ("ResourceArn", Some (app_runner_resource_arn_to_yojson x.resource_arn)) ]

let list_services_request_to_yojson (x : list_services_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson service_max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson string__to_yojson x.next_token);
    ]

let list_services_for_auto_scaling_configuration_request_to_yojson
    (x : list_services_for_auto_scaling_configuration_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ( "AutoScalingConfigurationArn",
        Some (app_runner_resource_arn_to_yojson x.auto_scaling_configuration_arn) );
    ]

let list_operations_max_results_to_yojson = int_to_yojson

let list_operations_request_to_yojson (x : list_operations_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson list_operations_max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson string__to_yojson x.next_token);
      ("ServiceArn", Some (app_runner_resource_arn_to_yojson x.service_arn));
    ]

let list_observability_configurations_request_to_yojson
    (x : list_observability_configurations_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("LatestOnly", option_to_yojson boolean__to_yojson x.latest_only);
      ( "ObservabilityConfigurationName",
        option_to_yojson observability_configuration_name_to_yojson
          x.observability_configuration_name );
    ]

let connection_name_to_yojson = string_to_yojson

let list_connections_request_to_yojson (x : list_connections_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("ConnectionName", option_to_yojson connection_name_to_yojson x.connection_name);
    ]

let list_auto_scaling_configurations_request_to_yojson
    (x : list_auto_scaling_configurations_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("LatestOnly", option_to_yojson boolean__to_yojson x.latest_only);
      ( "AutoScalingConfigurationName",
        option_to_yojson auto_scaling_configuration_name_to_yojson x.auto_scaling_configuration_name
      );
    ]

let disassociate_custom_domain_request_to_yojson (x : disassociate_custom_domain_request) =
  assoc_to_yojson
    [
      ("DomainName", Some (domain_name_to_yojson x.domain_name));
      ("ServiceArn", Some (app_runner_resource_arn_to_yojson x.service_arn));
    ]

let describe_vpc_ingress_connection_request_to_yojson (x : describe_vpc_ingress_connection_request)
    =
  assoc_to_yojson
    [
      ( "VpcIngressConnectionArn",
        Some (app_runner_resource_arn_to_yojson x.vpc_ingress_connection_arn) );
    ]

let describe_vpc_connector_request_to_yojson (x : describe_vpc_connector_request) =
  assoc_to_yojson
    [ ("VpcConnectorArn", Some (app_runner_resource_arn_to_yojson x.vpc_connector_arn)) ]

let describe_service_request_to_yojson (x : describe_service_request) =
  assoc_to_yojson [ ("ServiceArn", Some (app_runner_resource_arn_to_yojson x.service_arn)) ]

let describe_observability_configuration_request_to_yojson
    (x : describe_observability_configuration_request) =
  assoc_to_yojson
    [
      ( "ObservabilityConfigurationArn",
        Some (app_runner_resource_arn_to_yojson x.observability_configuration_arn) );
    ]

let describe_custom_domains_max_results_to_yojson = int_to_yojson

let describe_custom_domains_request_to_yojson (x : describe_custom_domains_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson describe_custom_domains_max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson string__to_yojson x.next_token);
      ("ServiceArn", Some (app_runner_resource_arn_to_yojson x.service_arn));
    ]

let describe_auto_scaling_configuration_request_to_yojson
    (x : describe_auto_scaling_configuration_request) =
  assoc_to_yojson
    [
      ( "AutoScalingConfigurationArn",
        Some (app_runner_resource_arn_to_yojson x.auto_scaling_configuration_arn) );
    ]

let delete_vpc_ingress_connection_request_to_yojson (x : delete_vpc_ingress_connection_request) =
  assoc_to_yojson
    [
      ( "VpcIngressConnectionArn",
        Some (app_runner_resource_arn_to_yojson x.vpc_ingress_connection_arn) );
    ]

let delete_vpc_connector_request_to_yojson (x : delete_vpc_connector_request) =
  assoc_to_yojson
    [ ("VpcConnectorArn", Some (app_runner_resource_arn_to_yojson x.vpc_connector_arn)) ]

let delete_service_request_to_yojson (x : delete_service_request) =
  assoc_to_yojson [ ("ServiceArn", Some (app_runner_resource_arn_to_yojson x.service_arn)) ]

let delete_observability_configuration_request_to_yojson
    (x : delete_observability_configuration_request) =
  assoc_to_yojson
    [
      ( "ObservabilityConfigurationArn",
        Some (app_runner_resource_arn_to_yojson x.observability_configuration_arn) );
    ]

let delete_connection_request_to_yojson (x : delete_connection_request) =
  assoc_to_yojson [ ("ConnectionArn", Some (app_runner_resource_arn_to_yojson x.connection_arn)) ]

let delete_auto_scaling_configuration_request_to_yojson
    (x : delete_auto_scaling_configuration_request) =
  assoc_to_yojson
    [
      ("DeleteAllRevisions", option_to_yojson boolean__to_yojson x.delete_all_revisions);
      ( "AutoScalingConfigurationArn",
        Some (app_runner_resource_arn_to_yojson x.auto_scaling_configuration_arn) );
    ]

let create_vpc_ingress_connection_request_to_yojson (x : create_vpc_ingress_connection_request) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ( "IngressVpcConfiguration",
        Some (ingress_vpc_configuration_to_yojson x.ingress_vpc_configuration) );
      ( "VpcIngressConnectionName",
        Some (vpc_ingress_connection_name_to_yojson x.vpc_ingress_connection_name) );
      ("ServiceArn", Some (app_runner_resource_arn_to_yojson x.service_arn));
    ]

let create_vpc_connector_request_to_yojson (x : create_vpc_connector_request) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ("SecurityGroups", option_to_yojson string_list_to_yojson x.security_groups);
      ("Subnets", Some (string_list_to_yojson x.subnets));
      ("VpcConnectorName", Some (vpc_connector_name_to_yojson x.vpc_connector_name));
    ]

let create_service_request_to_yojson (x : create_service_request) =
  assoc_to_yojson
    [
      ( "ObservabilityConfiguration",
        option_to_yojson service_observability_configuration_to_yojson x.observability_configuration
      );
      ( "NetworkConfiguration",
        option_to_yojson network_configuration_to_yojson x.network_configuration );
      ( "AutoScalingConfigurationArn",
        option_to_yojson app_runner_resource_arn_to_yojson x.auto_scaling_configuration_arn );
      ( "HealthCheckConfiguration",
        option_to_yojson health_check_configuration_to_yojson x.health_check_configuration );
      ( "EncryptionConfiguration",
        option_to_yojson encryption_configuration_to_yojson x.encryption_configuration );
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ( "InstanceConfiguration",
        option_to_yojson instance_configuration_to_yojson x.instance_configuration );
      ("SourceConfiguration", Some (source_configuration_to_yojson x.source_configuration));
      ("ServiceName", Some (service_name_to_yojson x.service_name));
    ]

let create_observability_configuration_request_to_yojson
    (x : create_observability_configuration_request) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ("TraceConfiguration", option_to_yojson trace_configuration_to_yojson x.trace_configuration);
      ( "ObservabilityConfigurationName",
        Some (observability_configuration_name_to_yojson x.observability_configuration_name) );
    ]

let create_connection_request_to_yojson (x : create_connection_request) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ("ProviderType", Some (provider_type_to_yojson x.provider_type));
      ("ConnectionName", Some (connection_name_to_yojson x.connection_name));
    ]

let as_config_max_concurrency_to_yojson = int_to_yojson
let as_config_min_size_to_yojson = int_to_yojson
let as_config_max_size_to_yojson = int_to_yojson

let create_auto_scaling_configuration_request_to_yojson
    (x : create_auto_scaling_configuration_request) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ("MaxSize", option_to_yojson as_config_max_size_to_yojson x.max_size);
      ("MinSize", option_to_yojson as_config_min_size_to_yojson x.min_size);
      ("MaxConcurrency", option_to_yojson as_config_max_concurrency_to_yojson x.max_concurrency);
      ( "AutoScalingConfigurationName",
        Some (auto_scaling_configuration_name_to_yojson x.auto_scaling_configuration_name) );
    ]

let associate_custom_domain_request_to_yojson (x : associate_custom_domain_request) =
  assoc_to_yojson
    [
      ("EnableWWWSubdomain", option_to_yojson nullable_boolean_to_yojson x.enable_www_subdomain);
      ("DomainName", Some (domain_name_to_yojson x.domain_name));
      ("ServiceArn", Some (app_runner_resource_arn_to_yojson x.service_arn));
    ]
