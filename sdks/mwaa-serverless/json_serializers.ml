open Smaws_Lib.Json.SerializeHelpers
open Types

let workflow_version_to_yojson = string_to_yojson
let workflow_arn_to_yojson = string_to_yojson

let definition_s3_location_to_yojson (x : definition_s3_location) =
  assoc_to_yojson
    [
      ( "VersionId",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.version_id );
      ("ObjectKey", Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.object_key));
      ("Bucket", Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.bucket));
    ]

let generic_string_to_yojson = string_to_yojson

let list_workflow_versions_request_to_yojson (x : list_workflow_versions_request) =
  assoc_to_yojson
    [
      ("WorkflowArn", Some (workflow_arn_to_yojson x.workflow_arn));
      ( "NextToken",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.next_token );
      ( "MaxResults",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.max_results );
    ]

let name_string_to_yojson = string_to_yojson
let description_string_to_yojson = string_to_yojson
let id_string_to_yojson = string_to_yojson
let version_id_to_yojson = string_to_yojson

let list_workflow_runs_request_to_yojson (x : list_workflow_runs_request) =
  assoc_to_yojson
    [
      ("WorkflowVersion", option_to_yojson version_id_to_yojson x.workflow_version);
      ("WorkflowArn", Some (workflow_arn_to_yojson x.workflow_arn));
      ( "NextToken",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.next_token );
      ( "MaxResults",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.max_results );
    ]

let stop_workflow_run_request_to_yojson (x : stop_workflow_run_request) =
  assoc_to_yojson
    [
      ("RunId", Some (id_string_to_yojson x.run_id));
      ("WorkflowArn", Some (workflow_arn_to_yojson x.workflow_arn));
    ]

let object_map_to_yojson tree =
  map_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson
    Smaws_Lib.Smithy_api.Json_serializers.document_to_yojson tree

let get_workflow_run_request_to_yojson (x : get_workflow_run_request) =
  assoc_to_yojson
    [
      ("RunId", Some (id_string_to_yojson x.run_id));
      ("WorkflowArn", Some (workflow_arn_to_yojson x.workflow_arn));
    ]

let idempotency_token_string_to_yojson = string_to_yojson

let start_workflow_run_request_to_yojson (x : start_workflow_run_request) =
  assoc_to_yojson
    [
      ("WorkflowVersion", option_to_yojson version_id_to_yojson x.workflow_version);
      ("OverrideParameters", option_to_yojson object_map_to_yojson x.override_parameters);
      ( "ClientToken",
        Some
          (idempotency_token_string_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("WorkflowArn", Some (workflow_arn_to_yojson x.workflow_arn));
    ]

let list_workflows_request_to_yojson (x : list_workflows_request) =
  assoc_to_yojson
    [
      ( "NextToken",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.next_token );
      ( "MaxResults",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.max_results );
    ]

let delete_workflow_request_to_yojson (x : delete_workflow_request) =
  assoc_to_yojson
    [
      ("WorkflowVersion", option_to_yojson workflow_version_to_yojson x.workflow_version);
      ("WorkflowArn", Some (workflow_arn_to_yojson x.workflow_arn));
    ]

let role_ar_n_to_yojson = string_to_yojson

let logging_configuration_to_yojson (x : logging_configuration) =
  assoc_to_yojson
    [
      ( "LogGroupName",
        Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.log_group_name) );
    ]

let engine_version_to_yojson (x : engine_version) =
  match x with ONE -> `Int 1 | Unknown_value v -> `Int v

let security_group_string_to_yojson = string_to_yojson
let security_group_ids_to_yojson tree = list_to_yojson security_group_string_to_yojson tree
let subnet_string_to_yojson = string_to_yojson
let subnet_ids_to_yojson tree = list_to_yojson subnet_string_to_yojson tree

let network_configuration_to_yojson (x : network_configuration) =
  assoc_to_yojson
    [
      ("SubnetIds", option_to_yojson subnet_ids_to_yojson x.subnet_ids);
      ("SecurityGroupIds", option_to_yojson security_group_ids_to_yojson x.security_group_ids);
    ]

let update_workflow_request_to_yojson (x : update_workflow_request) =
  assoc_to_yojson
    [
      ("TriggerMode", option_to_yojson generic_string_to_yojson x.trigger_mode);
      ( "NetworkConfiguration",
        option_to_yojson network_configuration_to_yojson x.network_configuration );
      ("EngineVersion", option_to_yojson engine_version_to_yojson x.engine_version);
      ( "LoggingConfiguration",
        option_to_yojson logging_configuration_to_yojson x.logging_configuration );
      ("Description", option_to_yojson description_string_to_yojson x.description);
      ("RoleArn", Some (role_ar_n_to_yojson x.role_arn));
      ("DefinitionS3Location", Some (definition_s3_location_to_yojson x.definition_s3_location));
      ("WorkflowArn", Some (workflow_arn_to_yojson x.workflow_arn));
    ]

let encryption_type_to_yojson (x : encryption_type) =
  match x with
  | CUSTOMER_MANAGED_KEY -> `String "CUSTOMER_MANAGED_KEY"
  | AWS_MANAGED_KEY -> `String "AWS_MANAGED_KEY"
  | Unknown_value v -> `String v

let encryption_configuration_to_yojson (x : encryption_configuration) =
  assoc_to_yojson
    [
      ( "KmsKeyId",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.kms_key_id );
      ("Type", Some (encryption_type_to_yojson x.type_));
    ]

let get_workflow_request_to_yojson (x : get_workflow_request) =
  assoc_to_yojson
    [
      ("WorkflowVersion", option_to_yojson workflow_version_to_yojson x.workflow_version);
      ("WorkflowArn", Some (workflow_arn_to_yojson x.workflow_arn));
    ]

let tag_value_to_yojson = string_to_yojson
let tag_key_to_yojson = string_to_yojson
let tags_to_yojson tree = map_to_yojson tag_key_to_yojson tag_value_to_yojson tree

let create_workflow_request_to_yojson (x : create_workflow_request) =
  assoc_to_yojson
    [
      ("TriggerMode", option_to_yojson generic_string_to_yojson x.trigger_mode);
      ("Tags", option_to_yojson tags_to_yojson x.tags);
      ( "NetworkConfiguration",
        option_to_yojson network_configuration_to_yojson x.network_configuration );
      ("EngineVersion", option_to_yojson engine_version_to_yojson x.engine_version);
      ( "LoggingConfiguration",
        option_to_yojson logging_configuration_to_yojson x.logging_configuration );
      ( "EncryptionConfiguration",
        option_to_yojson encryption_configuration_to_yojson x.encryption_configuration );
      ("Description", option_to_yojson description_string_to_yojson x.description);
      ("RoleArn", Some (role_ar_n_to_yojson x.role_arn));
      ("DefinitionS3Location", Some (definition_s3_location_to_yojson x.definition_s3_location));
      ( "ClientToken",
        Some
          (idempotency_token_string_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("Name", Some (name_string_to_yojson x.name));
    ]

let taggable_resource_arn_to_yojson = string_to_yojson
let tag_keys_to_yojson tree = list_to_yojson tag_key_to_yojson tree

let untag_resource_request_to_yojson (x : untag_resource_request) =
  assoc_to_yojson
    [
      ("TagKeys", Some (tag_keys_to_yojson x.tag_keys));
      ("ResourceArn", Some (taggable_resource_arn_to_yojson x.resource_arn));
    ]

let list_task_instances_request_to_yojson (x : list_task_instances_request) =
  assoc_to_yojson
    [
      ( "NextToken",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.next_token );
      ( "MaxResults",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.max_results );
      ("RunId", Some (id_string_to_yojson x.run_id));
      ("WorkflowArn", Some (workflow_arn_to_yojson x.workflow_arn));
    ]

let get_task_instance_request_to_yojson (x : get_task_instance_request) =
  assoc_to_yojson
    [
      ("RunId", Some (id_string_to_yojson x.run_id));
      ("TaskInstanceId", Some (id_string_to_yojson x.task_instance_id));
      ("WorkflowArn", Some (workflow_arn_to_yojson x.workflow_arn));
    ]

let tag_resource_request_to_yojson (x : tag_resource_request) =
  assoc_to_yojson
    [
      ("Tags", Some (tags_to_yojson x.tags));
      ("ResourceArn", Some (taggable_resource_arn_to_yojson x.resource_arn));
    ]

let list_tags_for_resource_request_to_yojson (x : list_tags_for_resource_request) =
  assoc_to_yojson [ ("ResourceArn", Some (taggable_resource_arn_to_yojson x.resource_arn)) ]
