open Smaws_Lib.Json.SerializeHelpers
open Types

let xml_string_max_len256_to_yojson = string_to_yojson
let xml_string_max_len256_list_to_yojson tree = list_to_yojson xml_string_max_len256_to_yojson tree
let xml_string_to_yojson = string_to_yojson
let xml_string_list_to_yojson tree = list_to_yojson xml_string_to_yojson tree
let whole_number_to_yojson = int_to_yojson
let string__to_yojson = string_to_yojson
let integer_to_yojson = int_to_yojson
let throughput_val_to_yojson = int_to_yojson

let volume_specification_to_yojson (x : volume_specification) =
  assoc_to_yojson
    [
      ("Throughput", option_to_yojson throughput_val_to_yojson x.throughput);
      ("SizeInGB", Some (integer_to_yojson x.size_in_g_b));
      ("Iops", option_to_yojson integer_to_yojson x.iops);
      ("VolumeType", Some (string__to_yojson x.volume_type));
    ]

let utilization_performance_index_integer_to_yojson = int_to_yojson
let uri_string_to_yojson = string_to_yojson

let identity_type_to_yojson (x : identity_type) =
  match x with GROUP -> `String "GROUP" | USER -> `String "USER" | Unknown_value v -> `String v

let update_studio_session_mapping_input_to_yojson (x : update_studio_session_mapping_input) =
  assoc_to_yojson
    [
      ("SessionPolicyArn", Some (xml_string_max_len256_to_yojson x.session_policy_arn));
      ("IdentityType", Some (identity_type_to_yojson x.identity_type));
      ("IdentityName", option_to_yojson xml_string_max_len256_to_yojson x.identity_name);
      ("IdentityId", option_to_yojson xml_string_max_len256_to_yojson x.identity_id);
      ("StudioId", Some (xml_string_max_len256_to_yojson x.studio_id));
    ]

let subnet_id_list_to_yojson tree = list_to_yojson string__to_yojson tree

let update_studio_input_to_yojson (x : update_studio_input) =
  assoc_to_yojson
    [
      ("EncryptionKeyArn", option_to_yojson xml_string_to_yojson x.encryption_key_arn);
      ("DefaultS3Location", option_to_yojson xml_string_to_yojson x.default_s3_location);
      ("SubnetIds", option_to_yojson subnet_id_list_to_yojson x.subnet_ids);
      ("Description", option_to_yojson xml_string_max_len256_to_yojson x.description);
      ("Name", option_to_yojson xml_string_max_len256_to_yojson x.name);
      ("StudioId", Some (xml_string_max_len256_to_yojson x.studio_id));
    ]

let unit__to_yojson (x : unit_) =
  match x with
  | COUNT_PER_SECOND -> `String "COUNT_PER_SECOND"
  | TERA_BITS_PER_SECOND -> `String "TERA_BITS_PER_SECOND"
  | GIGA_BITS_PER_SECOND -> `String "GIGA_BITS_PER_SECOND"
  | MEGA_BITS_PER_SECOND -> `String "MEGA_BITS_PER_SECOND"
  | KILO_BITS_PER_SECOND -> `String "KILO_BITS_PER_SECOND"
  | BITS_PER_SECOND -> `String "BITS_PER_SECOND"
  | TERA_BYTES_PER_SECOND -> `String "TERA_BYTES_PER_SECOND"
  | GIGA_BYTES_PER_SECOND -> `String "GIGA_BYTES_PER_SECOND"
  | MEGA_BYTES_PER_SECOND -> `String "MEGA_BYTES_PER_SECOND"
  | KILO_BYTES_PER_SECOND -> `String "KILO_BYTES_PER_SECOND"
  | BYTES_PER_SECOND -> `String "BYTES_PER_SECOND"
  | COUNT -> `String "COUNT"
  | PERCENT -> `String "PERCENT"
  | TERA_BITS -> `String "TERA_BITS"
  | GIGA_BITS -> `String "GIGA_BITS"
  | MEGA_BITS -> `String "MEGA_BITS"
  | KILO_BITS -> `String "KILO_BITS"
  | BITS -> `String "BITS"
  | TERA_BYTES -> `String "TERA_BYTES"
  | GIGA_BYTES -> `String "GIGA_BYTES"
  | MEGA_BYTES -> `String "MEGA_BYTES"
  | KILO_BYTES -> `String "KILO_BYTES"
  | BYTES -> `String "BYTES"
  | MILLI_SECONDS -> `String "MILLI_SECONDS"
  | MICRO_SECONDS -> `String "MICRO_SECONDS"
  | SECONDS -> `String "SECONDS"
  | NONE -> `String "NONE"
  | Unknown_value v -> `String v

let cluster_id_to_yojson = string_to_yojson
let session_id_to_yojson = string_to_yojson

let session_state_to_yojson (x : session_state) =
  match x with
  | FAILED -> `String "FAILED"
  | TERMINATED -> `String "TERMINATED"
  | TERMINATING -> `String "TERMINATING"
  | BUSY -> `String "BUSY"
  | IDLE -> `String "IDLE"
  | STARTED -> `String "STARTED"
  | STARTING -> `String "STARTING"
  | SUBMITTED -> `String "SUBMITTED"
  | Unknown_value v -> `String v

let terminate_session_input_to_yojson (x : terminate_session_input) =
  assoc_to_yojson
    [
      ("SessionId", Some (session_id_to_yojson x.session_id));
      ("ClusterId", Some (cluster_id_to_yojson x.cluster_id));
    ]

let terminate_job_flows_input_to_yojson (x : terminate_job_flows_input) =
  assoc_to_yojson [ ("JobFlowIds", Some (xml_string_list_to_yojson x.job_flow_ids)) ]

let tag_to_yojson (x : tag) =
  assoc_to_yojson
    [
      ("Value", option_to_yojson string__to_yojson x.value);
      ("Key", option_to_yojson string__to_yojson x.key);
    ]

let tag_list_to_yojson tree = list_to_yojson tag_to_yojson tree
let supported_products_list_to_yojson tree = list_to_yojson xml_string_max_len256_to_yojson tree

let supported_product_config_to_yojson (x : supported_product_config) =
  assoc_to_yojson
    [
      ("Args", option_to_yojson xml_string_list_to_yojson x.args);
      ("Name", option_to_yojson xml_string_max_len256_to_yojson x.name);
    ]

let boolean__to_yojson = bool_to_yojson

let auth_mode_to_yojson (x : auth_mode) =
  match x with IAM -> `String "IAM" | SSO -> `String "SSO" | Unknown_value v -> `String v

let date_to_yojson = timestamp_epoch_seconds_to_yojson
let arn_type_to_yojson = string_to_yojson
let boolean_object_to_yojson = bool_to_yojson

let idc_user_assignment_to_yojson (x : idc_user_assignment) =
  match x with
  | OPTIONAL -> `String "OPTIONAL"
  | REQUIRED -> `String "REQUIRED"
  | Unknown_value v -> `String v

let string_map_to_yojson tree = map_to_yojson string__to_yojson string__to_yojson tree
let string_list_to_yojson tree = list_to_yojson string__to_yojson tree

let stop_notebook_execution_input_to_yojson (x : stop_notebook_execution_input) =
  assoc_to_yojson
    [ ("NotebookExecutionId", Some (xml_string_max_len256_to_yojson x.notebook_execution_id)) ]

let step_id_to_yojson = string_to_yojson

let action_on_failure_to_yojson (x : action_on_failure) =
  match x with
  | CONTINUE -> `String "CONTINUE"
  | CANCEL_AND_WAIT -> `String "CANCEL_AND_WAIT"
  | TERMINATE_CLUSTER -> `String "TERMINATE_CLUSTER"
  | TERMINATE_JOB_FLOW -> `String "TERMINATE_JOB_FLOW"
  | Unknown_value v -> `String v

let step_state_to_yojson (x : step_state) =
  match x with
  | INTERRUPTED -> `String "INTERRUPTED"
  | FAILED -> `String "FAILED"
  | CANCELLED -> `String "CANCELLED"
  | COMPLETED -> `String "COMPLETED"
  | RUNNING -> `String "RUNNING"
  | CANCEL_PENDING -> `String "CANCEL_PENDING"
  | PENDING -> `String "PENDING"
  | Unknown_value v -> `String v

let step_state_list_to_yojson tree = list_to_yojson step_state_to_yojson tree

let s3_monitoring_configuration_to_yojson (x : s3_monitoring_configuration) =
  assoc_to_yojson
    [
      ("EncryptionKeyArn", option_to_yojson xml_string_to_yojson x.encryption_key_arn);
      ("LogUri", option_to_yojson xml_string_to_yojson x.log_uri);
    ]

let step_monitoring_configuration_to_yojson (x : step_monitoring_configuration) =
  assoc_to_yojson
    [
      ( "S3MonitoringConfiguration",
        option_to_yojson s3_monitoring_configuration_to_yojson x.s3_monitoring_configuration );
    ]

let step_ids_list_to_yojson tree = list_to_yojson xml_string_max_len256_to_yojson tree

let key_value_to_yojson (x : key_value) =
  assoc_to_yojson
    [
      ("Value", option_to_yojson xml_string_to_yojson x.value);
      ("Key", option_to_yojson xml_string_to_yojson x.key);
    ]

let key_value_list_to_yojson tree = list_to_yojson key_value_to_yojson tree

let hadoop_jar_step_config_to_yojson (x : hadoop_jar_step_config) =
  assoc_to_yojson
    [
      ("Args", option_to_yojson xml_string_list_to_yojson x.args);
      ("MainClass", option_to_yojson xml_string_to_yojson x.main_class);
      ("Jar", Some (xml_string_to_yojson x.jar));
      ("Properties", option_to_yojson key_value_list_to_yojson x.properties);
    ]

let step_config_to_yojson (x : step_config) =
  assoc_to_yojson
    [
      ( "StepMonitoringConfiguration",
        option_to_yojson step_monitoring_configuration_to_yojson x.step_monitoring_configuration );
      ("HadoopJarStep", Some (hadoop_jar_step_config_to_yojson x.hadoop_jar_step));
      ("ActionOnFailure", option_to_yojson action_on_failure_to_yojson x.action_on_failure);
      ("Name", Some (xml_string_max_len256_to_yojson x.name));
    ]

let step_config_list_to_yojson tree = list_to_yojson step_config_to_yojson tree

let step_cancellation_option_to_yojson (x : step_cancellation_option) =
  match x with
  | TERMINATE_PROCESS -> `String "TERMINATE_PROCESS"
  | SEND_INTERRUPT -> `String "SEND_INTERRUPT"
  | Unknown_value v -> `String v

let statistic_to_yojson (x : statistic) =
  match x with
  | MAXIMUM -> `String "MAXIMUM"
  | MINIMUM -> `String "MINIMUM"
  | SUM -> `String "SUM"
  | AVERAGE -> `String "AVERAGE"
  | SAMPLE_COUNT -> `String "SAMPLE_COUNT"
  | Unknown_value v -> `String v

let iam_role_arn_to_yojson = string_to_yojson

let rec configuration_to_yojson (x : configuration) =
  assoc_to_yojson
    [
      ("Properties", option_to_yojson string_map_to_yojson x.properties);
      ("Configurations", option_to_yojson configuration_list_to_yojson x.configurations);
      ("Classification", option_to_yojson string__to_yojson x.classification);
    ]

and configuration_list_to_yojson tree = list_to_yojson configuration_to_yojson tree

let log_types_map_to_yojson tree = map_to_yojson xml_string_to_yojson xml_string_list_to_yojson tree

let session_cloud_watch_logging_configuration_to_yojson
    (x : session_cloud_watch_logging_configuration) =
  assoc_to_yojson
    [
      ("LogTypes", option_to_yojson log_types_map_to_yojson x.log_types);
      ("EncryptionKeyArn", option_to_yojson xml_string_to_yojson x.encryption_key_arn);
      ("LogStreamNamePrefix", option_to_yojson xml_string_to_yojson x.log_stream_name_prefix);
      ("LogGroup", option_to_yojson xml_string_to_yojson x.log_group);
      ("Enabled", option_to_yojson boolean__to_yojson x.enabled);
    ]

let session_managed_logging_configuration_to_yojson (x : session_managed_logging_configuration) =
  assoc_to_yojson
    [
      ("EncryptionKeyArn", option_to_yojson xml_string_to_yojson x.encryption_key_arn);
      ("Enabled", option_to_yojson boolean__to_yojson x.enabled);
    ]

let session_s3_logging_configuration_to_yojson (x : session_s3_logging_configuration) =
  assoc_to_yojson
    [
      ("LogTypes", option_to_yojson log_types_map_to_yojson x.log_types);
      ("EncryptionKeyArn", option_to_yojson xml_string_to_yojson x.encryption_key_arn);
      ("LogUri", option_to_yojson xml_string_to_yojson x.log_uri);
      ("Enabled", option_to_yojson boolean__to_yojson x.enabled);
    ]

let session_monitoring_configuration_to_yojson (x : session_monitoring_configuration) =
  assoc_to_yojson
    [
      ( "S3LoggingConfiguration",
        option_to_yojson session_s3_logging_configuration_to_yojson x.s3_logging_configuration );
      ( "ManagedLoggingConfiguration",
        option_to_yojson session_managed_logging_configuration_to_yojson
          x.managed_logging_configuration );
      ( "CloudWatchLoggingConfiguration",
        option_to_yojson session_cloud_watch_logging_configuration_to_yojson
          x.cloud_watch_logging_configuration );
    ]

let long_to_yojson = long_to_yojson
let client_request_token_to_yojson = string_to_yojson

let start_session_input_to_yojson (x : start_session_input) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ("ClientRequestToken", option_to_yojson client_request_token_to_yojson x.client_request_token);
      ( "SessionIdleTimeoutInMinutes",
        option_to_yojson long_to_yojson x.session_idle_timeout_in_minutes );
      ( "MonitoringConfiguration",
        option_to_yojson session_monitoring_configuration_to_yojson x.monitoring_configuration );
      ("EngineConfigurations", option_to_yojson configuration_list_to_yojson x.engine_configurations);
      ("ExecutionRoleArn", option_to_yojson iam_role_arn_to_yojson x.execution_role_arn);
      ("ClusterId", Some (cluster_id_to_yojson x.cluster_id));
      ("Name", option_to_yojson xml_string_max_len256_to_yojson x.name);
    ]

let execution_engine_type_to_yojson (x : execution_engine_type) =
  match x with EMR -> `String "EMR" | Unknown_value v -> `String v

let execution_engine_config_to_yojson (x : execution_engine_config) =
  assoc_to_yojson
    [
      ("ExecutionRoleArn", option_to_yojson iam_role_arn_to_yojson x.execution_role_arn);
      ( "MasterInstanceSecurityGroupId",
        option_to_yojson xml_string_max_len256_to_yojson x.master_instance_security_group_id );
      ("Type", option_to_yojson execution_engine_type_to_yojson x.type_);
      ("Id", Some (xml_string_max_len256_to_yojson x.id));
    ]

let notebook_s3_location_from_input_to_yojson (x : notebook_s3_location_from_input) =
  assoc_to_yojson
    [
      ("Key", option_to_yojson uri_string_to_yojson x.key);
      ("Bucket", option_to_yojson xml_string_max_len256_to_yojson x.bucket);
    ]

let output_notebook_s3_location_from_input_to_yojson (x : output_notebook_s3_location_from_input) =
  assoc_to_yojson
    [
      ("Key", option_to_yojson uri_string_to_yojson x.key);
      ("Bucket", option_to_yojson xml_string_max_len256_to_yojson x.bucket);
    ]

let output_notebook_format_to_yojson (x : output_notebook_format) =
  match x with HTML -> `String "HTML" | Unknown_value v -> `String v

let environment_variables_map_to_yojson tree =
  map_to_yojson xml_string_max_len256_to_yojson xml_string_to_yojson tree

let start_notebook_execution_input_to_yojson (x : start_notebook_execution_input) =
  assoc_to_yojson
    [
      ( "EnvironmentVariables",
        option_to_yojson environment_variables_map_to_yojson x.environment_variables );
      ( "OutputNotebookFormat",
        option_to_yojson output_notebook_format_to_yojson x.output_notebook_format );
      ( "OutputNotebookS3Location",
        option_to_yojson output_notebook_s3_location_from_input_to_yojson
          x.output_notebook_s3_location );
      ( "NotebookS3Location",
        option_to_yojson notebook_s3_location_from_input_to_yojson x.notebook_s3_location );
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ( "NotebookInstanceSecurityGroupId",
        option_to_yojson xml_string_max_len256_to_yojson x.notebook_instance_security_group_id );
      ("ServiceRole", Some (xml_string_to_yojson x.service_role));
      ("ExecutionEngine", Some (execution_engine_config_to_yojson x.execution_engine));
      ("NotebookParams", option_to_yojson xml_string_to_yojson x.notebook_params);
      ( "NotebookExecutionName",
        option_to_yojson xml_string_max_len256_to_yojson x.notebook_execution_name );
      ("RelativePath", option_to_yojson xml_string_to_yojson x.relative_path);
      ("EditorId", option_to_yojson xml_string_max_len256_to_yojson x.editor_id);
    ]

let spot_provisioning_allocation_strategy_to_yojson (x : spot_provisioning_allocation_strategy) =
  match x with
  | CAPACITY_OPTIMIZED_PRIORITIZED -> `String "capacity-optimized-prioritized"
  | DIVERSIFIED -> `String "diversified"
  | LOWEST_PRICE -> `String "lowest-price"
  | PRICE_CAPACITY_OPTIMIZED -> `String "price-capacity-optimized"
  | CAPACITY_OPTIMIZED -> `String "capacity-optimized"
  | Unknown_value v -> `String v

let spot_resizing_specification_to_yojson (x : spot_resizing_specification) =
  assoc_to_yojson
    [
      ( "AllocationStrategy",
        option_to_yojson spot_provisioning_allocation_strategy_to_yojson x.allocation_strategy );
      ("TimeoutDurationMinutes", option_to_yojson whole_number_to_yojson x.timeout_duration_minutes);
    ]

let spot_provisioning_timeout_action_to_yojson (x : spot_provisioning_timeout_action) =
  match x with
  | TERMINATE_CLUSTER -> `String "TERMINATE_CLUSTER"
  | SWITCH_TO_ON_DEMAND -> `String "SWITCH_TO_ON_DEMAND"
  | Unknown_value v -> `String v

let spot_provisioning_specification_to_yojson (x : spot_provisioning_specification) =
  assoc_to_yojson
    [
      ( "AllocationStrategy",
        option_to_yojson spot_provisioning_allocation_strategy_to_yojson x.allocation_strategy );
      ("BlockDurationMinutes", option_to_yojson whole_number_to_yojson x.block_duration_minutes);
      ("TimeoutAction", Some (spot_provisioning_timeout_action_to_yojson x.timeout_action));
      ("TimeoutDurationMinutes", Some (whole_number_to_yojson x.timeout_duration_minutes));
    ]

let adjustment_type_to_yojson (x : adjustment_type) =
  match x with
  | EXACT_CAPACITY -> `String "EXACT_CAPACITY"
  | PERCENT_CHANGE_IN_CAPACITY -> `String "PERCENT_CHANGE_IN_CAPACITY"
  | CHANGE_IN_CAPACITY -> `String "CHANGE_IN_CAPACITY"
  | Unknown_value v -> `String v

let simple_scaling_policy_configuration_to_yojson (x : simple_scaling_policy_configuration) =
  assoc_to_yojson
    [
      ("CoolDown", option_to_yojson integer_to_yojson x.cool_down);
      ("ScalingAdjustment", Some (integer_to_yojson x.scaling_adjustment));
      ("AdjustmentType", option_to_yojson adjustment_type_to_yojson x.adjustment_type);
    ]

let instance_id_to_yojson = string_to_yojson
let ec2_instance_ids_list_to_yojson tree = list_to_yojson instance_id_to_yojson tree

let instance_resize_policy_to_yojson (x : instance_resize_policy) =
  assoc_to_yojson
    [
      ( "InstanceTerminationTimeout",
        option_to_yojson integer_to_yojson x.instance_termination_timeout );
      ("InstancesToProtect", option_to_yojson ec2_instance_ids_list_to_yojson x.instances_to_protect);
      ( "InstancesToTerminate",
        option_to_yojson ec2_instance_ids_list_to_yojson x.instances_to_terminate );
    ]

let shrink_policy_to_yojson (x : shrink_policy) =
  assoc_to_yojson
    [
      ( "InstanceResizePolicy",
        option_to_yojson instance_resize_policy_to_yojson x.instance_resize_policy );
      ("DecommissionTimeout", option_to_yojson integer_to_yojson x.decommission_timeout);
    ]

let set_visible_to_all_users_input_to_yojson (x : set_visible_to_all_users_input) =
  assoc_to_yojson
    [
      ("VisibleToAllUsers", Some (boolean__to_yojson x.visible_to_all_users));
      ("JobFlowIds", Some (xml_string_list_to_yojson x.job_flow_ids));
    ]

let set_unhealthy_node_replacement_input_to_yojson (x : set_unhealthy_node_replacement_input) =
  assoc_to_yojson
    [
      ("UnhealthyNodeReplacement", Some (boolean_object_to_yojson x.unhealthy_node_replacement));
      ("JobFlowIds", Some (xml_string_list_to_yojson x.job_flow_ids));
    ]

let set_termination_protection_input_to_yojson (x : set_termination_protection_input) =
  assoc_to_yojson
    [
      ("TerminationProtected", Some (boolean__to_yojson x.termination_protected));
      ("JobFlowIds", Some (xml_string_list_to_yojson x.job_flow_ids));
    ]

let set_keep_job_flow_alive_when_no_steps_input_to_yojson
    (x : set_keep_job_flow_alive_when_no_steps_input) =
  assoc_to_yojson
    [
      ("KeepJobFlowAliveWhenNoSteps", Some (boolean__to_yojson x.keep_job_flow_alive_when_no_steps));
      ("JobFlowIds", Some (xml_string_list_to_yojson x.job_flow_ids));
    ]

let session_state_list_to_yojson tree = list_to_yojson session_state_to_yojson tree
let security_groups_list_to_yojson tree = list_to_yojson xml_string_max_len256_to_yojson tree

let script_bootstrap_action_config_to_yojson (x : script_bootstrap_action_config) =
  assoc_to_yojson
    [
      ("Args", option_to_yojson xml_string_list_to_yojson x.args);
      ("Path", Some (xml_string_to_yojson x.path));
    ]

let comparison_operator_to_yojson (x : comparison_operator) =
  match x with
  | LESS_THAN_OR_EQUAL -> `String "LESS_THAN_OR_EQUAL"
  | LESS_THAN -> `String "LESS_THAN"
  | GREATER_THAN -> `String "GREATER_THAN"
  | GREATER_THAN_OR_EQUAL -> `String "GREATER_THAN_OR_EQUAL"
  | Unknown_value v -> `String v

let non_negative_double_to_yojson = double_to_yojson

let metric_dimension_to_yojson (x : metric_dimension) =
  assoc_to_yojson
    [
      ("Value", option_to_yojson string__to_yojson x.value);
      ("Key", option_to_yojson string__to_yojson x.key);
    ]

let metric_dimension_list_to_yojson tree = list_to_yojson metric_dimension_to_yojson tree

let cloud_watch_alarm_definition_to_yojson (x : cloud_watch_alarm_definition) =
  assoc_to_yojson
    [
      ("Dimensions", option_to_yojson metric_dimension_list_to_yojson x.dimensions);
      ("Unit", option_to_yojson unit__to_yojson x.unit_);
      ("Threshold", Some (non_negative_double_to_yojson x.threshold));
      ("Statistic", option_to_yojson statistic_to_yojson x.statistic);
      ("Period", Some (integer_to_yojson x.period));
      ("Namespace", option_to_yojson string__to_yojson x.namespace);
      ("MetricName", Some (string__to_yojson x.metric_name));
      ("EvaluationPeriods", option_to_yojson integer_to_yojson x.evaluation_periods);
      ("ComparisonOperator", Some (comparison_operator_to_yojson x.comparison_operator));
    ]

let scaling_trigger_to_yojson (x : scaling_trigger) =
  assoc_to_yojson
    [
      ( "CloudWatchAlarmDefinition",
        Some (cloud_watch_alarm_definition_to_yojson x.cloud_watch_alarm_definition) );
    ]

let scaling_strategy_to_yojson (x : scaling_strategy) =
  match x with
  | ADVANCED -> `String "ADVANCED"
  | DEFAULT -> `String "DEFAULT"
  | Unknown_value v -> `String v

let market_type_to_yojson (x : market_type) =
  match x with
  | SPOT -> `String "SPOT"
  | ON_DEMAND -> `String "ON_DEMAND"
  | Unknown_value v -> `String v

let scaling_action_to_yojson (x : scaling_action) =
  assoc_to_yojson
    [
      ( "SimpleScalingPolicyConfiguration",
        Some (simple_scaling_policy_configuration_to_yojson x.simple_scaling_policy_configuration)
      );
      ("Market", option_to_yojson market_type_to_yojson x.market);
    ]

let scaling_rule_to_yojson (x : scaling_rule) =
  assoc_to_yojson
    [
      ("Trigger", Some (scaling_trigger_to_yojson x.trigger));
      ("Action", Some (scaling_action_to_yojson x.action));
      ("Description", option_to_yojson string__to_yojson x.description);
      ("Name", Some (string__to_yojson x.name));
    ]

let scaling_rule_list_to_yojson tree = list_to_yojson scaling_rule_to_yojson tree

let scaling_constraints_to_yojson (x : scaling_constraints) =
  assoc_to_yojson
    [
      ("MaxCapacity", Some (integer_to_yojson x.max_capacity));
      ("MinCapacity", Some (integer_to_yojson x.min_capacity));
    ]

let scale_down_behavior_to_yojson (x : scale_down_behavior) =
  match x with
  | TERMINATE_AT_TASK_COMPLETION -> `String "TERMINATE_AT_TASK_COMPLETION"
  | TERMINATE_AT_INSTANCE_HOUR -> `String "TERMINATE_AT_INSTANCE_HOUR"
  | Unknown_value v -> `String v

let log_upload_policy_value_to_yojson (x : log_upload_policy_value) =
  match x with
  | DISABLED -> `String "disabled"
  | ON_CUSTOMER_S3ONLY -> `String "on-customer-s3only"
  | EMR_MANAGED -> `String "emr-managed"
  | Unknown_value v -> `String v

let log_type_to_yojson (x : log_type) =
  match x with
  | PERSISTENT_UI_LOGS -> `String "persistent-ui-logs"
  | APPLICATION_LOGS -> `String "application-logs"
  | SYSTEM_LOGS -> `String "system-logs"
  | Unknown_value v -> `String v

let log_type_map_to_yojson tree =
  map_to_yojson log_type_to_yojson log_upload_policy_value_to_yojson tree

let s3_logging_configuration_to_yojson (x : s3_logging_configuration) =
  assoc_to_yojson
    [ ("LogTypeUploadPolicy", option_to_yojson log_type_map_to_yojson x.log_type_upload_policy) ]

let instance_type_to_yojson = string_to_yojson

let instance_role_type_to_yojson (x : instance_role_type) =
  match x with
  | TASK -> `String "TASK"
  | CORE -> `String "CORE"
  | MASTER -> `String "MASTER"
  | Unknown_value v -> `String v

let ebs_block_device_config_to_yojson (x : ebs_block_device_config) =
  assoc_to_yojson
    [
      ("VolumesPerInstance", option_to_yojson integer_to_yojson x.volumes_per_instance);
      ("VolumeSpecification", Some (volume_specification_to_yojson x.volume_specification));
    ]

let ebs_block_device_config_list_to_yojson tree =
  list_to_yojson ebs_block_device_config_to_yojson tree

let ebs_configuration_to_yojson (x : ebs_configuration) =
  assoc_to_yojson
    [
      ("EbsOptimized", option_to_yojson boolean_object_to_yojson x.ebs_optimized);
      ( "EbsBlockDeviceConfigs",
        option_to_yojson ebs_block_device_config_list_to_yojson x.ebs_block_device_configs );
    ]

let auto_scaling_policy_to_yojson (x : auto_scaling_policy) =
  assoc_to_yojson
    [
      ("Rules", Some (scaling_rule_list_to_yojson x.rules));
      ("Constraints", Some (scaling_constraints_to_yojson x.constraints));
    ]

let instance_group_config_to_yojson (x : instance_group_config) =
  assoc_to_yojson
    [
      ("CustomAmiId", option_to_yojson xml_string_max_len256_to_yojson x.custom_ami_id);
      ("AutoScalingPolicy", option_to_yojson auto_scaling_policy_to_yojson x.auto_scaling_policy);
      ("EbsConfiguration", option_to_yojson ebs_configuration_to_yojson x.ebs_configuration);
      ("Configurations", option_to_yojson configuration_list_to_yojson x.configurations);
      ("InstanceCount", Some (integer_to_yojson x.instance_count));
      ("InstanceType", Some (instance_type_to_yojson x.instance_type));
      ("BidPrice", option_to_yojson xml_string_max_len256_to_yojson x.bid_price);
      ("InstanceRole", Some (instance_role_type_to_yojson x.instance_role));
      ("Market", option_to_yojson market_type_to_yojson x.market);
      ("Name", option_to_yojson xml_string_max_len256_to_yojson x.name);
    ]

let instance_group_config_list_to_yojson tree = list_to_yojson instance_group_config_to_yojson tree

let instance_fleet_type_to_yojson (x : instance_fleet_type) =
  match x with
  | TASK -> `String "TASK"
  | CORE -> `String "CORE"
  | MASTER -> `String "MASTER"
  | Unknown_value v -> `String v

let instance_type_config_to_yojson (x : instance_type_config) =
  assoc_to_yojson
    [
      ("Priority", option_to_yojson non_negative_double_to_yojson x.priority);
      ("CustomAmiId", option_to_yojson xml_string_max_len256_to_yojson x.custom_ami_id);
      ("Configurations", option_to_yojson configuration_list_to_yojson x.configurations);
      ("EbsConfiguration", option_to_yojson ebs_configuration_to_yojson x.ebs_configuration);
      ( "BidPriceAsPercentageOfOnDemandPrice",
        option_to_yojson non_negative_double_to_yojson x.bid_price_as_percentage_of_on_demand_price
      );
      ("BidPrice", option_to_yojson xml_string_max_len256_to_yojson x.bid_price);
      ("WeightedCapacity", option_to_yojson whole_number_to_yojson x.weighted_capacity);
      ("InstanceType", Some (instance_type_to_yojson x.instance_type));
    ]

let instance_type_config_list_to_yojson tree = list_to_yojson instance_type_config_to_yojson tree

let on_demand_provisioning_allocation_strategy_to_yojson
    (x : on_demand_provisioning_allocation_strategy) =
  match x with
  | PRIORITIZED -> `String "prioritized"
  | LOWEST_PRICE -> `String "lowest-price"
  | Unknown_value v -> `String v

let on_demand_capacity_reservation_usage_strategy_to_yojson
    (x : on_demand_capacity_reservation_usage_strategy) =
  match x with
  | USE_CAPACITY_RESERVATIONS_FIRST -> `String "use-capacity-reservations-first"
  | Unknown_value v -> `String v

let on_demand_capacity_reservation_preference_to_yojson
    (x : on_demand_capacity_reservation_preference) =
  match x with NONE -> `String "none" | OPEN -> `String "open" | Unknown_value v -> `String v

let on_demand_capacity_reservation_options_to_yojson (x : on_demand_capacity_reservation_options) =
  assoc_to_yojson
    [
      ( "CapacityReservationResourceGroupArn",
        option_to_yojson xml_string_max_len256_to_yojson x.capacity_reservation_resource_group_arn
      );
      ( "CapacityReservationPreference",
        option_to_yojson on_demand_capacity_reservation_preference_to_yojson
          x.capacity_reservation_preference );
      ( "UsageStrategy",
        option_to_yojson on_demand_capacity_reservation_usage_strategy_to_yojson x.usage_strategy );
    ]

let on_demand_provisioning_specification_to_yojson (x : on_demand_provisioning_specification) =
  assoc_to_yojson
    [
      ( "CapacityReservationOptions",
        option_to_yojson on_demand_capacity_reservation_options_to_yojson
          x.capacity_reservation_options );
      ( "AllocationStrategy",
        Some (on_demand_provisioning_allocation_strategy_to_yojson x.allocation_strategy) );
    ]

let instance_fleet_provisioning_specifications_to_yojson
    (x : instance_fleet_provisioning_specifications) =
  assoc_to_yojson
    [
      ( "OnDemandSpecification",
        option_to_yojson on_demand_provisioning_specification_to_yojson x.on_demand_specification );
      ( "SpotSpecification",
        option_to_yojson spot_provisioning_specification_to_yojson x.spot_specification );
    ]

let on_demand_resizing_specification_to_yojson (x : on_demand_resizing_specification) =
  assoc_to_yojson
    [
      ( "CapacityReservationOptions",
        option_to_yojson on_demand_capacity_reservation_options_to_yojson
          x.capacity_reservation_options );
      ( "AllocationStrategy",
        option_to_yojson on_demand_provisioning_allocation_strategy_to_yojson x.allocation_strategy
      );
      ("TimeoutDurationMinutes", option_to_yojson whole_number_to_yojson x.timeout_duration_minutes);
    ]

let instance_fleet_resizing_specifications_to_yojson (x : instance_fleet_resizing_specifications) =
  assoc_to_yojson
    [
      ( "OnDemandResizeSpecification",
        option_to_yojson on_demand_resizing_specification_to_yojson x.on_demand_resize_specification
      );
      ( "SpotResizeSpecification",
        option_to_yojson spot_resizing_specification_to_yojson x.spot_resize_specification );
    ]

let instance_fleet_config_to_yojson (x : instance_fleet_config) =
  assoc_to_yojson
    [
      ("Context", option_to_yojson xml_string_max_len256_to_yojson x.context);
      ( "ResizeSpecifications",
        option_to_yojson instance_fleet_resizing_specifications_to_yojson x.resize_specifications );
      ( "LaunchSpecifications",
        option_to_yojson instance_fleet_provisioning_specifications_to_yojson
          x.launch_specifications );
      ( "InstanceTypeConfigs",
        option_to_yojson instance_type_config_list_to_yojson x.instance_type_configs );
      ("TargetSpotCapacity", option_to_yojson whole_number_to_yojson x.target_spot_capacity);
      ("TargetOnDemandCapacity", option_to_yojson whole_number_to_yojson x.target_on_demand_capacity);
      ("InstanceFleetType", Some (instance_fleet_type_to_yojson x.instance_fleet_type));
      ("Name", option_to_yojson xml_string_max_len256_to_yojson x.name);
    ]

let instance_fleet_config_list_to_yojson tree = list_to_yojson instance_fleet_config_to_yojson tree

let placement_type_to_yojson (x : placement_type) =
  assoc_to_yojson
    [
      ( "AvailabilityZones",
        option_to_yojson xml_string_max_len256_list_to_yojson x.availability_zones );
      ("AvailabilityZone", option_to_yojson xml_string_to_yojson x.availability_zone);
    ]

let job_flow_instances_config_to_yojson (x : job_flow_instances_config) =
  assoc_to_yojson
    [
      ( "AdditionalSlaveSecurityGroups",
        option_to_yojson security_groups_list_to_yojson x.additional_slave_security_groups );
      ( "AdditionalMasterSecurityGroups",
        option_to_yojson security_groups_list_to_yojson x.additional_master_security_groups );
      ( "ServiceAccessSecurityGroup",
        option_to_yojson xml_string_max_len256_to_yojson x.service_access_security_group );
      ( "EmrManagedSlaveSecurityGroup",
        option_to_yojson xml_string_max_len256_to_yojson x.emr_managed_slave_security_group );
      ( "EmrManagedMasterSecurityGroup",
        option_to_yojson xml_string_max_len256_to_yojson x.emr_managed_master_security_group );
      ("Ec2SubnetIds", option_to_yojson xml_string_max_len256_list_to_yojson x.ec2_subnet_ids);
      ("Ec2SubnetId", option_to_yojson xml_string_max_len256_to_yojson x.ec2_subnet_id);
      ("HadoopVersion", option_to_yojson xml_string_max_len256_to_yojson x.hadoop_version);
      ( "UnhealthyNodeReplacement",
        option_to_yojson boolean_object_to_yojson x.unhealthy_node_replacement );
      ("TerminationProtected", option_to_yojson boolean__to_yojson x.termination_protected);
      ( "KeepJobFlowAliveWhenNoSteps",
        option_to_yojson boolean__to_yojson x.keep_job_flow_alive_when_no_steps );
      ("Placement", option_to_yojson placement_type_to_yojson x.placement);
      ("Ec2KeyName", option_to_yojson xml_string_max_len256_to_yojson x.ec2_key_name);
      ("InstanceFleets", option_to_yojson instance_fleet_config_list_to_yojson x.instance_fleets);
      ("InstanceGroups", option_to_yojson instance_group_config_list_to_yojson x.instance_groups);
      ("InstanceCount", option_to_yojson integer_to_yojson x.instance_count);
      ("SlaveInstanceType", option_to_yojson instance_type_to_yojson x.slave_instance_type);
      ("MasterInstanceType", option_to_yojson instance_type_to_yojson x.master_instance_type);
    ]

let bootstrap_action_config_to_yojson (x : bootstrap_action_config) =
  assoc_to_yojson
    [
      ( "ScriptBootstrapAction",
        Some (script_bootstrap_action_config_to_yojson x.script_bootstrap_action) );
      ("Name", Some (xml_string_max_len256_to_yojson x.name));
    ]

let bootstrap_action_config_list_to_yojson tree =
  list_to_yojson bootstrap_action_config_to_yojson tree

let new_supported_products_list_to_yojson tree =
  list_to_yojson supported_product_config_to_yojson tree

let application_to_yojson (x : application) =
  assoc_to_yojson
    [
      ("AdditionalInfo", option_to_yojson string_map_to_yojson x.additional_info);
      ("Args", option_to_yojson string_list_to_yojson x.args);
      ("Version", option_to_yojson string__to_yojson x.version);
      ("Name", option_to_yojson string__to_yojson x.name);
    ]

let application_list_to_yojson tree = list_to_yojson application_to_yojson tree

let repo_upgrade_on_boot_to_yojson (x : repo_upgrade_on_boot) =
  match x with
  | NONE -> `String "NONE"
  | SECURITY -> `String "SECURITY"
  | Unknown_value v -> `String v

let kerberos_attributes_to_yojson (x : kerberos_attributes) =
  assoc_to_yojson
    [
      ( "ADDomainJoinPassword",
        option_to_yojson xml_string_max_len256_to_yojson x.ad_domain_join_password );
      ("ADDomainJoinUser", option_to_yojson xml_string_max_len256_to_yojson x.ad_domain_join_user);
      ( "CrossRealmTrustPrincipalPassword",
        option_to_yojson xml_string_max_len256_to_yojson x.cross_realm_trust_principal_password );
      ("KdcAdminPassword", Some (xml_string_max_len256_to_yojson x.kdc_admin_password));
      ("Realm", Some (xml_string_max_len256_to_yojson x.realm));
    ]

let compute_limits_unit_type_to_yojson (x : compute_limits_unit_type) =
  match x with
  | VCPU -> `String "VCPU"
  | Instances -> `String "Instances"
  | InstanceFleetUnits -> `String "InstanceFleetUnits"
  | Unknown_value v -> `String v

let compute_limits_to_yojson (x : compute_limits) =
  assoc_to_yojson
    [
      ("MaximumCoreCapacityUnits", option_to_yojson integer_to_yojson x.maximum_core_capacity_units);
      ( "MaximumOnDemandCapacityUnits",
        option_to_yojson integer_to_yojson x.maximum_on_demand_capacity_units );
      ("MaximumCapacityUnits", Some (integer_to_yojson x.maximum_capacity_units));
      ("MinimumCapacityUnits", Some (integer_to_yojson x.minimum_capacity_units));
      ("UnitType", Some (compute_limits_unit_type_to_yojson x.unit_type));
    ]

let managed_scaling_policy_to_yojson (x : managed_scaling_policy) =
  assoc_to_yojson
    [
      ("ScalingStrategy", option_to_yojson scaling_strategy_to_yojson x.scaling_strategy);
      ( "UtilizationPerformanceIndex",
        option_to_yojson utilization_performance_index_integer_to_yojson
          x.utilization_performance_index );
      ("ComputeLimits", option_to_yojson compute_limits_to_yojson x.compute_limits);
    ]

let placement_group_strategy_to_yojson (x : placement_group_strategy) =
  match x with
  | NONE -> `String "NONE"
  | CLUSTER -> `String "CLUSTER"
  | PARTITION -> `String "PARTITION"
  | SPREAD -> `String "SPREAD"
  | Unknown_value v -> `String v

let placement_group_config_to_yojson (x : placement_group_config) =
  assoc_to_yojson
    [
      ("PlacementStrategy", option_to_yojson placement_group_strategy_to_yojson x.placement_strategy);
      ("InstanceRole", Some (instance_role_type_to_yojson x.instance_role));
    ]

let placement_group_config_list_to_yojson tree =
  list_to_yojson placement_group_config_to_yojson tree

let auto_termination_policy_to_yojson (x : auto_termination_policy) =
  assoc_to_yojson [ ("IdleTimeout", option_to_yojson long_to_yojson x.idle_timeout) ]

let cloud_watch_log_configuration_to_yojson (x : cloud_watch_log_configuration) =
  assoc_to_yojson
    [
      ("LogTypes", option_to_yojson log_types_map_to_yojson x.log_types);
      ("EncryptionKeyArn", option_to_yojson xml_string_to_yojson x.encryption_key_arn);
      ("LogStreamNamePrefix", option_to_yojson xml_string_to_yojson x.log_stream_name_prefix);
      ("LogGroupName", option_to_yojson xml_string_to_yojson x.log_group_name);
      ("Enabled", Some (boolean__to_yojson x.enabled));
    ]

let monitoring_configuration_to_yojson (x : monitoring_configuration) =
  assoc_to_yojson
    [
      ( "S3LoggingConfiguration",
        option_to_yojson s3_logging_configuration_to_yojson x.s3_logging_configuration );
      ( "CloudWatchLogConfiguration",
        option_to_yojson cloud_watch_log_configuration_to_yojson x.cloud_watch_log_configuration );
    ]

let run_job_flow_input_to_yojson (x : run_job_flow_input) =
  assoc_to_yojson
    [
      ("SessionEnabled", option_to_yojson boolean_object_to_yojson x.session_enabled);
      ( "MonitoringConfiguration",
        option_to_yojson monitoring_configuration_to_yojson x.monitoring_configuration );
      ("ExtendedSupport", option_to_yojson boolean_object_to_yojson x.extended_support);
      ("EbsRootVolumeThroughput", option_to_yojson integer_to_yojson x.ebs_root_volume_throughput);
      ("EbsRootVolumeIops", option_to_yojson integer_to_yojson x.ebs_root_volume_iops);
      ("OSReleaseLabel", option_to_yojson xml_string_max_len256_to_yojson x.os_release_label);
      ( "AutoTerminationPolicy",
        option_to_yojson auto_termination_policy_to_yojson x.auto_termination_policy );
      ( "PlacementGroupConfigs",
        option_to_yojson placement_group_config_list_to_yojson x.placement_group_configs );
      ( "ManagedScalingPolicy",
        option_to_yojson managed_scaling_policy_to_yojson x.managed_scaling_policy );
      ("StepConcurrencyLevel", option_to_yojson integer_to_yojson x.step_concurrency_level);
      ("KerberosAttributes", option_to_yojson kerberos_attributes_to_yojson x.kerberos_attributes);
      ("RepoUpgradeOnBoot", option_to_yojson repo_upgrade_on_boot_to_yojson x.repo_upgrade_on_boot);
      ("EbsRootVolumeSize", option_to_yojson integer_to_yojson x.ebs_root_volume_size);
      ("CustomAmiId", option_to_yojson xml_string_max_len256_to_yojson x.custom_ami_id);
      ("ScaleDownBehavior", option_to_yojson scale_down_behavior_to_yojson x.scale_down_behavior);
      ("AutoScalingRole", option_to_yojson xml_string_to_yojson x.auto_scaling_role);
      ("SecurityConfiguration", option_to_yojson xml_string_to_yojson x.security_configuration);
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ("ServiceRole", option_to_yojson xml_string_to_yojson x.service_role);
      ("JobFlowRole", option_to_yojson xml_string_to_yojson x.job_flow_role);
      ("VisibleToAllUsers", option_to_yojson boolean__to_yojson x.visible_to_all_users);
      ("Configurations", option_to_yojson configuration_list_to_yojson x.configurations);
      ("Applications", option_to_yojson application_list_to_yojson x.applications);
      ( "NewSupportedProducts",
        option_to_yojson new_supported_products_list_to_yojson x.new_supported_products );
      ("SupportedProducts", option_to_yojson supported_products_list_to_yojson x.supported_products);
      ( "BootstrapActions",
        option_to_yojson bootstrap_action_config_list_to_yojson x.bootstrap_actions );
      ("StepExecutionRoleArn", option_to_yojson arn_type_to_yojson x.step_execution_role_arn);
      ("Steps", option_to_yojson step_config_list_to_yojson x.steps);
      ("Instances", Some (job_flow_instances_config_to_yojson x.instances));
      ("ReleaseLabel", option_to_yojson xml_string_max_len256_to_yojson x.release_label);
      ("AmiVersion", option_to_yojson xml_string_max_len256_to_yojson x.ami_version);
      ("AdditionalInfo", option_to_yojson xml_string_to_yojson x.additional_info);
      ("LogEncryptionKmsKeyId", option_to_yojson xml_string_to_yojson x.log_encryption_kms_key_id);
      ("LogUri", option_to_yojson xml_string_to_yojson x.log_uri);
      ("Name", Some (xml_string_max_len256_to_yojson x.name));
    ]

let resource_id_to_yojson = string_to_yojson

let remove_tags_input_to_yojson (x : remove_tags_input) =
  assoc_to_yojson
    [
      ("ClusterId", option_to_yojson cluster_id_to_yojson x.cluster_id);
      ("TagKeys", Some (string_list_to_yojson x.tag_keys));
      ("ResourceId", Some (resource_id_to_yojson x.resource_id));
    ]

let remove_managed_scaling_policy_input_to_yojson (x : remove_managed_scaling_policy_input) =
  assoc_to_yojson [ ("ClusterId", Some (cluster_id_to_yojson x.cluster_id)) ]

let remove_auto_termination_policy_input_to_yojson (x : remove_auto_termination_policy_input) =
  assoc_to_yojson [ ("ClusterId", Some (cluster_id_to_yojson x.cluster_id)) ]

let instance_group_id_to_yojson = string_to_yojson

let remove_auto_scaling_policy_input_to_yojson (x : remove_auto_scaling_policy_input) =
  assoc_to_yojson
    [
      ("InstanceGroupId", Some (instance_group_id_to_yojson x.instance_group_id));
      ("ClusterId", Some (cluster_id_to_yojson x.cluster_id));
    ]

let release_label_filter_to_yojson (x : release_label_filter) =
  assoc_to_yojson
    [
      ("Application", option_to_yojson string__to_yojson x.application);
      ("Prefix", option_to_yojson string__to_yojson x.prefix);
    ]

let reconfiguration_type_to_yojson (x : reconfiguration_type) =
  match x with
  | MERGE -> `String "MERGE"
  | OVERWRITE -> `String "OVERWRITE"
  | Unknown_value v -> `String v

let put_managed_scaling_policy_input_to_yojson (x : put_managed_scaling_policy_input) =
  assoc_to_yojson
    [
      ("ManagedScalingPolicy", Some (managed_scaling_policy_to_yojson x.managed_scaling_policy));
      ("ClusterId", Some (cluster_id_to_yojson x.cluster_id));
    ]

let port_to_yojson = int_to_yojson

let port_range_to_yojson (x : port_range) =
  assoc_to_yojson
    [
      ("MaxRange", option_to_yojson port_to_yojson x.max_range);
      ("MinRange", Some (port_to_yojson x.min_range));
    ]

let port_ranges_to_yojson tree = list_to_yojson port_range_to_yojson tree

let block_public_access_configuration_to_yojson (x : block_public_access_configuration) =
  assoc_to_yojson
    [
      ("Properties", option_to_yojson string_map_to_yojson x.properties);
      ("Configurations", option_to_yojson configuration_list_to_yojson x.configurations);
      ("Classification", option_to_yojson string__to_yojson x.classification);
      ( "PermittedPublicSecurityGroupRuleRanges",
        option_to_yojson port_ranges_to_yojson x.permitted_public_security_group_rule_ranges );
      ( "BlockPublicSecurityGroupRules",
        Some (boolean__to_yojson x.block_public_security_group_rules) );
    ]

let put_block_public_access_configuration_input_to_yojson
    (x : put_block_public_access_configuration_input) =
  assoc_to_yojson
    [
      ( "BlockPublicAccessConfiguration",
        Some (block_public_access_configuration_to_yojson x.block_public_access_configuration) );
    ]

let put_auto_termination_policy_input_to_yojson (x : put_auto_termination_policy_input) =
  assoc_to_yojson
    [
      ( "AutoTerminationPolicy",
        option_to_yojson auto_termination_policy_to_yojson x.auto_termination_policy );
      ("ClusterId", Some (cluster_id_to_yojson x.cluster_id));
    ]

let put_auto_scaling_policy_input_to_yojson (x : put_auto_scaling_policy_input) =
  assoc_to_yojson
    [
      ("AutoScalingPolicy", Some (auto_scaling_policy_to_yojson x.auto_scaling_policy));
      ("InstanceGroupId", Some (instance_group_id_to_yojson x.instance_group_id));
      ("ClusterId", Some (cluster_id_to_yojson x.cluster_id));
    ]

let profiler_type_to_yojson (x : profiler_type) =
  match x with
  | YTS -> `String "YTS"
  | TEZUI -> `String "TEZUI"
  | SHS -> `String "SHS"
  | Unknown_value v -> `String v

let persistent_app_ui_type_to_yojson (x : persistent_app_ui_type) =
  match x with
  | YTS -> `String "YTS"
  | TEZ -> `String "TEZ"
  | SHS -> `String "SHS"
  | Unknown_value v -> `String v

let on_cluster_app_ui_type_to_yojson (x : on_cluster_app_ui_type) =
  match x with
  | ResourceManager -> `String "ResourceManager"
  | JobHistoryServer -> `String "JobHistoryServer"
  | ApplicationMaster -> `String "ApplicationMaster"
  | TezUI -> `String "TezUI"
  | YarnTimelineService -> `String "YarnTimelineService"
  | SparkHistoryServer -> `String "SparkHistoryServer"
  | Unknown_value v -> `String v

let notebook_execution_status_to_yojson (x : notebook_execution_status) =
  match x with
  | STOPPED -> `String "STOPPED"
  | STOPPING -> `String "STOPPING"
  | STOP_PENDING -> `String "STOP_PENDING"
  | FAILED -> `String "FAILED"
  | FAILING -> `String "FAILING"
  | FINISHED -> `String "FINISHED"
  | FINISHING -> `String "FINISHING"
  | RUNNING -> `String "RUNNING"
  | STARTING -> `String "STARTING"
  | START_PENDING -> `String "START_PENDING"
  | Unknown_value v -> `String v

let ec2_instance_ids_to_terminate_list_to_yojson tree = list_to_yojson instance_id_to_yojson tree

let instance_group_modify_config_to_yojson (x : instance_group_modify_config) =
  assoc_to_yojson
    [
      ("Configurations", option_to_yojson configuration_list_to_yojson x.configurations);
      ("ReconfigurationType", option_to_yojson reconfiguration_type_to_yojson x.reconfiguration_type);
      ("ShrinkPolicy", option_to_yojson shrink_policy_to_yojson x.shrink_policy);
      ( "EC2InstanceIdsToTerminate",
        option_to_yojson ec2_instance_ids_to_terminate_list_to_yojson
          x.ec2_instance_ids_to_terminate );
      ("InstanceCount", option_to_yojson integer_to_yojson x.instance_count);
      ("InstanceGroupId", Some (xml_string_max_len256_to_yojson x.instance_group_id));
    ]

let instance_group_modify_config_list_to_yojson tree =
  list_to_yojson instance_group_modify_config_to_yojson tree

let modify_instance_groups_input_to_yojson (x : modify_instance_groups_input) =
  assoc_to_yojson
    [
      ( "InstanceGroups",
        option_to_yojson instance_group_modify_config_list_to_yojson x.instance_groups );
      ("ClusterId", option_to_yojson cluster_id_to_yojson x.cluster_id);
    ]

let instance_fleet_id_to_yojson = string_to_yojson

let instance_fleet_modify_config_to_yojson (x : instance_fleet_modify_config) =
  assoc_to_yojson
    [
      ("Context", option_to_yojson xml_string_max_len256_to_yojson x.context);
      ( "InstanceTypeConfigs",
        option_to_yojson instance_type_config_list_to_yojson x.instance_type_configs );
      ( "ResizeSpecifications",
        option_to_yojson instance_fleet_resizing_specifications_to_yojson x.resize_specifications );
      ("TargetSpotCapacity", option_to_yojson whole_number_to_yojson x.target_spot_capacity);
      ("TargetOnDemandCapacity", option_to_yojson whole_number_to_yojson x.target_on_demand_capacity);
      ("InstanceFleetId", Some (instance_fleet_id_to_yojson x.instance_fleet_id));
    ]

let modify_instance_fleet_input_to_yojson (x : modify_instance_fleet_input) =
  assoc_to_yojson
    [
      ("InstanceFleet", Some (instance_fleet_modify_config_to_yojson x.instance_fleet));
      ("ClusterId", Some (cluster_id_to_yojson x.cluster_id));
    ]

let modify_cluster_input_to_yojson (x : modify_cluster_input) =
  assoc_to_yojson
    [
      ("ExtendedSupport", option_to_yojson boolean_object_to_yojson x.extended_support);
      ("StepConcurrencyLevel", option_to_yojson integer_to_yojson x.step_concurrency_level);
      ("ClusterId", Some (string__to_yojson x.cluster_id));
    ]

let max_results_number_to_yojson = int_to_yojson
let marker_to_yojson = string_to_yojson

let list_supported_instance_types_input_to_yojson (x : list_supported_instance_types_input) =
  assoc_to_yojson
    [
      ("Marker", option_to_yojson string__to_yojson x.marker);
      ("ReleaseLabel", Some (string__to_yojson x.release_label));
    ]

let list_studios_input_to_yojson (x : list_studios_input) =
  assoc_to_yojson [ ("Marker", option_to_yojson marker_to_yojson x.marker) ]

let list_studio_session_mappings_input_to_yojson (x : list_studio_session_mappings_input) =
  assoc_to_yojson
    [
      ("Marker", option_to_yojson marker_to_yojson x.marker);
      ("IdentityType", option_to_yojson identity_type_to_yojson x.identity_type);
      ("StudioId", option_to_yojson xml_string_max_len256_to_yojson x.studio_id);
    ]

let list_steps_input_to_yojson (x : list_steps_input) =
  assoc_to_yojson
    [
      ("Marker", option_to_yojson marker_to_yojson x.marker);
      ("StepIds", option_to_yojson xml_string_list_to_yojson x.step_ids);
      ("StepStates", option_to_yojson step_state_list_to_yojson x.step_states);
      ("ClusterId", Some (cluster_id_to_yojson x.cluster_id));
    ]

let list_sessions_input_to_yojson (x : list_sessions_input) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_number_to_yojson x.max_results);
      ("NextToken", option_to_yojson string__to_yojson x.next_token);
      ("SessionStates", option_to_yojson session_state_list_to_yojson x.session_states);
      ("ClusterId", Some (cluster_id_to_yojson x.cluster_id));
    ]

let list_security_configurations_input_to_yojson (x : list_security_configurations_input) =
  assoc_to_yojson [ ("Marker", option_to_yojson marker_to_yojson x.marker) ]

let list_release_labels_input_to_yojson (x : list_release_labels_input) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_number_to_yojson x.max_results);
      ("NextToken", option_to_yojson string__to_yojson x.next_token);
      ("Filters", option_to_yojson release_label_filter_to_yojson x.filters);
    ]

let list_notebook_executions_input_to_yojson (x : list_notebook_executions_input) =
  assoc_to_yojson
    [
      ("ExecutionEngineId", option_to_yojson xml_string_to_yojson x.execution_engine_id);
      ("Marker", option_to_yojson marker_to_yojson x.marker);
      ("To", option_to_yojson date_to_yojson x.to_);
      ("From", option_to_yojson date_to_yojson x.from_);
      ("Status", option_to_yojson notebook_execution_status_to_yojson x.status);
      ("EditorId", option_to_yojson xml_string_max_len256_to_yojson x.editor_id);
    ]

let instance_state_to_yojson (x : instance_state) =
  match x with
  | TERMINATED -> `String "TERMINATED"
  | RUNNING -> `String "RUNNING"
  | BOOTSTRAPPING -> `String "BOOTSTRAPPING"
  | PROVISIONING -> `String "PROVISIONING"
  | AWAITING_FULFILLMENT -> `String "AWAITING_FULFILLMENT"
  | Unknown_value v -> `String v

let instance_group_type_to_yojson (x : instance_group_type) =
  match x with
  | TASK -> `String "TASK"
  | CORE -> `String "CORE"
  | MASTER -> `String "MASTER"
  | Unknown_value v -> `String v

let instance_group_type_list_to_yojson tree = list_to_yojson instance_group_type_to_yojson tree
let instance_state_list_to_yojson tree = list_to_yojson instance_state_to_yojson tree

let list_instances_input_to_yojson (x : list_instances_input) =
  assoc_to_yojson
    [
      ("Marker", option_to_yojson marker_to_yojson x.marker);
      ("InstanceStates", option_to_yojson instance_state_list_to_yojson x.instance_states);
      ("InstanceFleetType", option_to_yojson instance_fleet_type_to_yojson x.instance_fleet_type);
      ("InstanceFleetId", option_to_yojson instance_fleet_id_to_yojson x.instance_fleet_id);
      ( "InstanceGroupTypes",
        option_to_yojson instance_group_type_list_to_yojson x.instance_group_types );
      ("InstanceGroupId", option_to_yojson instance_group_id_to_yojson x.instance_group_id);
      ("ClusterId", Some (cluster_id_to_yojson x.cluster_id));
    ]

let list_instance_groups_input_to_yojson (x : list_instance_groups_input) =
  assoc_to_yojson
    [
      ("Marker", option_to_yojson marker_to_yojson x.marker);
      ("ClusterId", Some (cluster_id_to_yojson x.cluster_id));
    ]

let list_instance_fleets_input_to_yojson (x : list_instance_fleets_input) =
  assoc_to_yojson
    [
      ("Marker", option_to_yojson marker_to_yojson x.marker);
      ("ClusterId", Some (cluster_id_to_yojson x.cluster_id));
    ]

let cluster_state_to_yojson (x : cluster_state) =
  match x with
  | TERMINATED_WITH_ERRORS -> `String "TERMINATED_WITH_ERRORS"
  | TERMINATED -> `String "TERMINATED"
  | TERMINATING -> `String "TERMINATING"
  | WAITING -> `String "WAITING"
  | RUNNING -> `String "RUNNING"
  | BOOTSTRAPPING -> `String "BOOTSTRAPPING"
  | STARTING -> `String "STARTING"
  | Unknown_value v -> `String v

let cluster_state_list_to_yojson tree = list_to_yojson cluster_state_to_yojson tree

let list_clusters_input_to_yojson (x : list_clusters_input) =
  assoc_to_yojson
    [
      ("Marker", option_to_yojson marker_to_yojson x.marker);
      ("ClusterStates", option_to_yojson cluster_state_list_to_yojson x.cluster_states);
      ("CreatedBefore", option_to_yojson date_to_yojson x.created_before);
      ("CreatedAfter", option_to_yojson date_to_yojson x.created_after);
    ]

let list_bootstrap_actions_input_to_yojson (x : list_bootstrap_actions_input) =
  assoc_to_yojson
    [
      ("Marker", option_to_yojson marker_to_yojson x.marker);
      ("ClusterId", Some (cluster_id_to_yojson x.cluster_id));
    ]

let job_flow_execution_state_to_yojson (x : job_flow_execution_state) =
  match x with
  | FAILED -> `String "FAILED"
  | COMPLETED -> `String "COMPLETED"
  | TERMINATED -> `String "TERMINATED"
  | SHUTTING_DOWN -> `String "SHUTTING_DOWN"
  | WAITING -> `String "WAITING"
  | RUNNING -> `String "RUNNING"
  | BOOTSTRAPPING -> `String "BOOTSTRAPPING"
  | STARTING -> `String "STARTING"
  | Unknown_value v -> `String v

let job_flow_execution_state_list_to_yojson tree =
  list_to_yojson job_flow_execution_state_to_yojson tree

let get_studio_session_mapping_input_to_yojson (x : get_studio_session_mapping_input) =
  assoc_to_yojson
    [
      ("IdentityType", Some (identity_type_to_yojson x.identity_type));
      ("IdentityName", option_to_yojson xml_string_max_len256_to_yojson x.identity_name);
      ("IdentityId", option_to_yojson xml_string_max_len256_to_yojson x.identity_id);
      ("StudioId", Some (xml_string_max_len256_to_yojson x.studio_id));
    ]

let get_session_input_to_yojson (x : get_session_input) =
  assoc_to_yojson
    [
      ("SessionId", Some (session_id_to_yojson x.session_id));
      ("ClusterId", Some (cluster_id_to_yojson x.cluster_id));
    ]

let get_session_endpoint_input_to_yojson (x : get_session_endpoint_input) =
  assoc_to_yojson
    [
      ("SessionId", Some (session_id_to_yojson x.session_id));
      ("ClusterId", Some (cluster_id_to_yojson x.cluster_id));
    ]

let get_persistent_app_ui_presigned_url_input_to_yojson
    (x : get_persistent_app_ui_presigned_url_input) =
  assoc_to_yojson
    [
      ("ExecutionRoleArn", option_to_yojson arn_type_to_yojson x.execution_role_arn);
      ("AuthProxyCall", option_to_yojson boolean_object_to_yojson x.auth_proxy_call);
      ("ApplicationId", option_to_yojson xml_string_max_len256_to_yojson x.application_id);
      ( "PersistentAppUIType",
        option_to_yojson persistent_app_ui_type_to_yojson x.persistent_app_ui_type );
      ("PersistentAppUIId", Some (xml_string_max_len256_to_yojson x.persistent_app_ui_id));
    ]

let get_on_cluster_app_ui_presigned_url_input_to_yojson
    (x : get_on_cluster_app_ui_presigned_url_input) =
  assoc_to_yojson
    [
      ("ExecutionRoleArn", option_to_yojson arn_type_to_yojson x.execution_role_arn);
      ("DryRun", option_to_yojson boolean_object_to_yojson x.dry_run);
      ("ApplicationId", option_to_yojson xml_string_max_len256_to_yojson x.application_id);
      ( "OnClusterAppUIType",
        option_to_yojson on_cluster_app_ui_type_to_yojson x.on_cluster_app_ui_type );
      ("ClusterId", Some (xml_string_max_len256_to_yojson x.cluster_id));
    ]

let get_managed_scaling_policy_input_to_yojson (x : get_managed_scaling_policy_input) =
  assoc_to_yojson [ ("ClusterId", Some (cluster_id_to_yojson x.cluster_id)) ]

let get_cluster_session_credentials_input_to_yojson (x : get_cluster_session_credentials_input) =
  assoc_to_yojson
    [
      ("ExecutionRoleArn", option_to_yojson arn_type_to_yojson x.execution_role_arn);
      ("ClusterId", Some (xml_string_max_len256_to_yojson x.cluster_id));
    ]

let get_block_public_access_configuration_input_to_yojson = unit_to_yojson

let get_auto_termination_policy_input_to_yojson (x : get_auto_termination_policy_input) =
  assoc_to_yojson [ ("ClusterId", Some (cluster_id_to_yojson x.cluster_id)) ]

let describe_studio_input_to_yojson (x : describe_studio_input) =
  assoc_to_yojson [ ("StudioId", Some (xml_string_max_len256_to_yojson x.studio_id)) ]

let describe_step_input_to_yojson (x : describe_step_input) =
  assoc_to_yojson
    [
      ("StepId", Some (step_id_to_yojson x.step_id));
      ("ClusterId", Some (cluster_id_to_yojson x.cluster_id));
    ]

let describe_security_configuration_input_to_yojson (x : describe_security_configuration_input) =
  assoc_to_yojson [ ("Name", Some (xml_string_to_yojson x.name)) ]

let describe_release_label_input_to_yojson (x : describe_release_label_input) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_number_to_yojson x.max_results);
      ("NextToken", option_to_yojson string__to_yojson x.next_token);
      ("ReleaseLabel", option_to_yojson string__to_yojson x.release_label);
    ]

let describe_persistent_app_ui_input_to_yojson (x : describe_persistent_app_ui_input) =
  assoc_to_yojson
    [ ("PersistentAppUIId", Some (xml_string_max_len256_to_yojson x.persistent_app_ui_id)) ]

let describe_notebook_execution_input_to_yojson (x : describe_notebook_execution_input) =
  assoc_to_yojson
    [ ("NotebookExecutionId", Some (xml_string_max_len256_to_yojson x.notebook_execution_id)) ]

let describe_job_flows_input_to_yojson (x : describe_job_flows_input) =
  assoc_to_yojson
    [
      ("JobFlowStates", option_to_yojson job_flow_execution_state_list_to_yojson x.job_flow_states);
      ("JobFlowIds", option_to_yojson xml_string_list_to_yojson x.job_flow_ids);
      ("CreatedBefore", option_to_yojson date_to_yojson x.created_before);
      ("CreatedAfter", option_to_yojson date_to_yojson x.created_after);
    ]

let describe_cluster_input_to_yojson (x : describe_cluster_input) =
  assoc_to_yojson [ ("ClusterId", Some (cluster_id_to_yojson x.cluster_id)) ]

let delete_studio_session_mapping_input_to_yojson (x : delete_studio_session_mapping_input) =
  assoc_to_yojson
    [
      ("IdentityType", Some (identity_type_to_yojson x.identity_type));
      ("IdentityName", option_to_yojson xml_string_max_len256_to_yojson x.identity_name);
      ("IdentityId", option_to_yojson xml_string_max_len256_to_yojson x.identity_id);
      ("StudioId", Some (xml_string_max_len256_to_yojson x.studio_id));
    ]

let delete_studio_input_to_yojson (x : delete_studio_input) =
  assoc_to_yojson [ ("StudioId", Some (xml_string_max_len256_to_yojson x.studio_id)) ]

let delete_security_configuration_input_to_yojson (x : delete_security_configuration_input) =
  assoc_to_yojson [ ("Name", Some (xml_string_to_yojson x.name)) ]

let create_studio_session_mapping_input_to_yojson (x : create_studio_session_mapping_input) =
  assoc_to_yojson
    [
      ("SessionPolicyArn", Some (xml_string_max_len256_to_yojson x.session_policy_arn));
      ("IdentityType", Some (identity_type_to_yojson x.identity_type));
      ("IdentityName", option_to_yojson xml_string_max_len256_to_yojson x.identity_name);
      ("IdentityId", option_to_yojson xml_string_max_len256_to_yojson x.identity_id);
      ("StudioId", Some (xml_string_max_len256_to_yojson x.studio_id));
    ]

let create_studio_input_to_yojson (x : create_studio_input) =
  assoc_to_yojson
    [
      ("EncryptionKeyArn", option_to_yojson xml_string_to_yojson x.encryption_key_arn);
      ("IdcInstanceArn", option_to_yojson arn_type_to_yojson x.idc_instance_arn);
      ("IdcUserAssignment", option_to_yojson idc_user_assignment_to_yojson x.idc_user_assignment);
      ( "TrustedIdentityPropagationEnabled",
        option_to_yojson boolean_object_to_yojson x.trusted_identity_propagation_enabled );
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ( "IdpRelayStateParameterName",
        option_to_yojson xml_string_max_len256_to_yojson x.idp_relay_state_parameter_name );
      ("IdpAuthUrl", option_to_yojson xml_string_to_yojson x.idp_auth_url);
      ("DefaultS3Location", Some (xml_string_to_yojson x.default_s3_location));
      ("EngineSecurityGroupId", Some (xml_string_max_len256_to_yojson x.engine_security_group_id));
      ( "WorkspaceSecurityGroupId",
        Some (xml_string_max_len256_to_yojson x.workspace_security_group_id) );
      ("UserRole", option_to_yojson xml_string_to_yojson x.user_role);
      ("ServiceRole", Some (xml_string_to_yojson x.service_role));
      ("SubnetIds", Some (subnet_id_list_to_yojson x.subnet_ids));
      ("VpcId", Some (xml_string_max_len256_to_yojson x.vpc_id));
      ("AuthMode", Some (auth_mode_to_yojson x.auth_mode));
      ("Description", option_to_yojson xml_string_max_len256_to_yojson x.description);
      ("Name", Some (xml_string_max_len256_to_yojson x.name));
    ]

let create_security_configuration_input_to_yojson (x : create_security_configuration_input) =
  assoc_to_yojson
    [
      ("SecurityConfiguration", Some (string__to_yojson x.security_configuration));
      ("Name", Some (xml_string_to_yojson x.name));
    ]

let emr_containers_config_to_yojson (x : emr_containers_config) =
  assoc_to_yojson [ ("JobRunId", option_to_yojson xml_string_max_len256_to_yojson x.job_run_id) ]

let create_persistent_app_ui_input_to_yojson (x : create_persistent_app_ui_input) =
  assoc_to_yojson
    [
      ("ProfilerType", option_to_yojson profiler_type_to_yojson x.profiler_type);
      ("XReferer", option_to_yojson string__to_yojson x.x_referer);
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ( "EMRContainersConfig",
        option_to_yojson emr_containers_config_to_yojson x.emr_containers_config );
      ("TargetResourceArn", Some (arn_type_to_yojson x.target_resource_arn));
    ]

let cancel_steps_input_to_yojson (x : cancel_steps_input) =
  assoc_to_yojson
    [
      ( "StepCancellationOption",
        option_to_yojson step_cancellation_option_to_yojson x.step_cancellation_option );
      ("StepIds", Some (step_ids_list_to_yojson x.step_ids));
      ("ClusterId", Some (xml_string_max_len256_to_yojson x.cluster_id));
    ]

let add_tags_input_to_yojson (x : add_tags_input) =
  assoc_to_yojson
    [
      ("ClusterId", option_to_yojson cluster_id_to_yojson x.cluster_id);
      ("Tags", Some (tag_list_to_yojson x.tags));
      ("ResourceId", Some (resource_id_to_yojson x.resource_id));
    ]

let add_job_flow_steps_input_to_yojson (x : add_job_flow_steps_input) =
  assoc_to_yojson
    [
      ("ExecutionRoleArn", option_to_yojson arn_type_to_yojson x.execution_role_arn);
      ("Steps", Some (step_config_list_to_yojson x.steps));
      ("JobFlowId", Some (xml_string_max_len256_to_yojson x.job_flow_id));
    ]

let add_instance_groups_input_to_yojson (x : add_instance_groups_input) =
  assoc_to_yojson
    [
      ("JobFlowId", Some (xml_string_max_len256_to_yojson x.job_flow_id));
      ("InstanceGroups", Some (instance_group_config_list_to_yojson x.instance_groups));
    ]

let add_instance_fleet_input_to_yojson (x : add_instance_fleet_input) =
  assoc_to_yojson
    [
      ("InstanceFleet", Some (instance_fleet_config_to_yojson x.instance_fleet));
      ("ClusterId", Some (xml_string_max_len256_to_yojson x.cluster_id));
    ]
