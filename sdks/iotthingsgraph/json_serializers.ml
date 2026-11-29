open Smaws_Lib.Json.SerializeHelpers
open Types

let version_to_yojson = long_to_yojson
let urn_to_yojson = string_to_yojson
let urns_to_yojson tree = list_to_yojson urn_to_yojson tree
let upload_id_to_yojson = string_to_yojson

let definition_language_to_yojson (x : definition_language) =
  match x with GRAPHQL -> `String "GRAPHQL" | Unknown_value v -> `String v

let definition_text_to_yojson = string_to_yojson

let definition_document_to_yojson (x : definition_document) =
  assoc_to_yojson
    [
      ("text", Some (definition_text_to_yojson x.text));
      ("language", Some (definition_language_to_yojson x.language));
    ]

let sync_with_public_namespace_to_yojson = bool_to_yojson
let deprecate_existing_entities_to_yojson = bool_to_yojson

let upload_entity_definitions_request_to_yojson (x : upload_entity_definitions_request) =
  assoc_to_yojson
    [
      ( "deprecateExistingEntities",
        option_to_yojson deprecate_existing_entities_to_yojson x.deprecate_existing_entities );
      ( "syncWithPublicNamespace",
        option_to_yojson sync_with_public_namespace_to_yojson x.sync_with_public_namespace );
      ("document", option_to_yojson definition_document_to_yojson x.document);
    ]

let timestamp_to_yojson = timestamp_epoch_seconds_to_yojson

let update_system_template_request_to_yojson (x : update_system_template_request) =
  assoc_to_yojson
    [
      ( "compatibleNamespaceVersion",
        option_to_yojson version_to_yojson x.compatible_namespace_version );
      ("definition", Some (definition_document_to_yojson x.definition));
      ("id", Some (urn_to_yojson x.id));
    ]

let update_flow_template_request_to_yojson (x : update_flow_template_request) =
  assoc_to_yojson
    [
      ( "compatibleNamespaceVersion",
        option_to_yojson version_to_yojson x.compatible_namespace_version );
      ("definition", Some (definition_document_to_yojson x.definition));
      ("id", Some (urn_to_yojson x.id));
    ]

let resource_arn_to_yojson = string_to_yojson
let tag_key_to_yojson = string_to_yojson
let tag_key_list_to_yojson tree = list_to_yojson tag_key_to_yojson tree

let untag_resource_request_to_yojson (x : untag_resource_request) =
  assoc_to_yojson
    [
      ("tagKeys", Some (tag_key_list_to_yojson x.tag_keys));
      ("resourceArn", Some (resource_arn_to_yojson x.resource_arn));
    ]

let deployment_target_to_yojson (x : deployment_target) =
  match x with
  | CLOUD -> `String "CLOUD"
  | GREENGRASS -> `String "GREENGRASS"
  | Unknown_value v -> `String v

let group_name_to_yojson = string_to_yojson

let undeploy_system_instance_request_to_yojson (x : undeploy_system_instance_request) =
  assoc_to_yojson [ ("id", option_to_yojson urn_to_yojson x.id) ]

let thing_name_to_yojson = string_to_yojson
let tag_value_to_yojson = string_to_yojson

let tag_to_yojson (x : tag) =
  assoc_to_yojson
    [ ("value", Some (tag_value_to_yojson x.value)); ("key", Some (tag_key_to_yojson x.key)) ]

let tag_list_to_yojson tree = list_to_yojson tag_to_yojson tree

let tag_resource_request_to_yojson (x : tag_resource_request) =
  assoc_to_yojson
    [
      ("tags", Some (tag_list_to_yojson x.tags));
      ("resourceArn", Some (resource_arn_to_yojson x.resource_arn));
    ]

let system_template_filter_name_to_yojson (x : system_template_filter_name) =
  match x with FLOW_TEMPLATE_ID -> `String "FLOW_TEMPLATE_ID" | Unknown_value v -> `String v

let system_template_filter_value_to_yojson = string_to_yojson

let system_template_filter_values_to_yojson tree =
  list_to_yojson system_template_filter_value_to_yojson tree

let system_template_filter_to_yojson (x : system_template_filter) =
  assoc_to_yojson
    [
      ("value", Some (system_template_filter_values_to_yojson x.value));
      ("name", Some (system_template_filter_name_to_yojson x.name));
    ]

let system_template_filters_to_yojson tree = list_to_yojson system_template_filter_to_yojson tree

let system_instance_filter_name_to_yojson (x : system_instance_filter_name) =
  match x with
  | GREENGRASS_GROUP_NAME -> `String "GREENGRASS_GROUP_NAME"
  | STATUS -> `String "STATUS"
  | SYSTEM_TEMPLATE_ID -> `String "SYSTEM_TEMPLATE_ID"
  | Unknown_value v -> `String v

let system_instance_filter_value_to_yojson = string_to_yojson

let system_instance_filter_values_to_yojson tree =
  list_to_yojson system_instance_filter_value_to_yojson tree

let system_instance_filter_to_yojson (x : system_instance_filter) =
  assoc_to_yojson
    [
      ("value", option_to_yojson system_instance_filter_values_to_yojson x.value);
      ("name", option_to_yojson system_instance_filter_name_to_yojson x.name);
    ]

let system_instance_filters_to_yojson tree = list_to_yojson system_instance_filter_to_yojson tree
let s3_bucket_name_to_yojson = string_to_yojson
let enabled_to_yojson = bool_to_yojson
let role_arn_to_yojson = string_to_yojson

let metrics_configuration_to_yojson (x : metrics_configuration) =
  assoc_to_yojson
    [
      ("metricRuleRoleArn", option_to_yojson role_arn_to_yojson x.metric_rule_role_arn);
      ("cloudMetricEnabled", option_to_yojson enabled_to_yojson x.cloud_metric_enabled);
    ]

let next_token_to_yojson = string_to_yojson
let max_results_to_yojson = int_to_yojson

let search_things_request_to_yojson (x : search_things_request) =
  assoc_to_yojson
    [
      ("namespaceVersion", option_to_yojson version_to_yojson x.namespace_version);
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("entityId", Some (urn_to_yojson x.entity_id));
    ]

let search_system_templates_request_to_yojson (x : search_system_templates_request) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("filters", option_to_yojson system_template_filters_to_yojson x.filters);
    ]

let search_system_instances_request_to_yojson (x : search_system_instances_request) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("filters", option_to_yojson system_instance_filters_to_yojson x.filters);
    ]

let flow_template_filter_name_to_yojson (x : flow_template_filter_name) =
  match x with DEVICE_MODEL_ID -> `String "DEVICE_MODEL_ID" | Unknown_value v -> `String v

let flow_template_filter_value_to_yojson = string_to_yojson

let flow_template_filter_values_to_yojson tree =
  list_to_yojson flow_template_filter_value_to_yojson tree

let flow_template_filter_to_yojson (x : flow_template_filter) =
  assoc_to_yojson
    [
      ("value", Some (flow_template_filter_values_to_yojson x.value));
      ("name", Some (flow_template_filter_name_to_yojson x.name));
    ]

let flow_template_filters_to_yojson tree = list_to_yojson flow_template_filter_to_yojson tree

let search_flow_templates_request_to_yojson (x : search_flow_templates_request) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("filters", option_to_yojson flow_template_filters_to_yojson x.filters);
    ]

let flow_execution_id_to_yojson = string_to_yojson

let search_flow_executions_request_to_yojson (x : search_flow_executions_request) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("endTime", option_to_yojson timestamp_to_yojson x.end_time);
      ("startTime", option_to_yojson timestamp_to_yojson x.start_time);
      ("flowExecutionId", option_to_yojson flow_execution_id_to_yojson x.flow_execution_id);
      ("systemInstanceId", Some (urn_to_yojson x.system_instance_id));
    ]

let entity_type_to_yojson (x : entity_type) =
  match x with
  | ENUM -> `String "ENUM"
  | MAPPING -> `String "MAPPING"
  | PROPERTY -> `String "PROPERTY"
  | EVENT -> `String "EVENT"
  | ACTION -> `String "ACTION"
  | STATE -> `String "STATE"
  | CAPABILITY -> `String "CAPABILITY"
  | DEVICE_MODEL -> `String "DEVICE_MODEL"
  | SERVICE -> `String "SERVICE"
  | DEVICE -> `String "DEVICE"
  | Unknown_value v -> `String v

let entity_types_to_yojson tree = list_to_yojson entity_type_to_yojson tree

let entity_filter_name_to_yojson (x : entity_filter_name) =
  match x with
  | REFERENCED_ENTITY_ID -> `String "REFERENCED_ENTITY_ID"
  | SEMANTIC_TYPE_PATH -> `String "SEMANTIC_TYPE_PATH"
  | NAMESPACE -> `String "NAMESPACE"
  | NAME -> `String "NAME"
  | Unknown_value v -> `String v

let entity_filter_value_to_yojson = string_to_yojson
let entity_filter_values_to_yojson tree = list_to_yojson entity_filter_value_to_yojson tree

let entity_filter_to_yojson (x : entity_filter) =
  assoc_to_yojson
    [
      ("value", option_to_yojson entity_filter_values_to_yojson x.value);
      ("name", option_to_yojson entity_filter_name_to_yojson x.name);
    ]

let entity_filters_to_yojson tree = list_to_yojson entity_filter_to_yojson tree

let search_entities_request_to_yojson (x : search_entities_request) =
  assoc_to_yojson
    [
      ("namespaceVersion", option_to_yojson version_to_yojson x.namespace_version);
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("filters", option_to_yojson entity_filters_to_yojson x.filters);
      ("entityTypes", Some (entity_types_to_yojson x.entity_types));
    ]

let namespace_name_to_yojson = string_to_yojson

let list_tags_for_resource_request_to_yojson (x : list_tags_for_resource_request) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("resourceArn", Some (resource_arn_to_yojson x.resource_arn));
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
    ]

let list_flow_execution_messages_request_to_yojson (x : list_flow_execution_messages_request) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("flowExecutionId", Some (flow_execution_id_to_yojson x.flow_execution_id));
    ]

let get_upload_status_request_to_yojson (x : get_upload_status_request) =
  assoc_to_yojson [ ("uploadId", Some (upload_id_to_yojson x.upload_id)) ]

let get_system_template_revisions_request_to_yojson (x : get_system_template_revisions_request) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("id", Some (urn_to_yojson x.id));
    ]

let get_system_template_request_to_yojson (x : get_system_template_request) =
  assoc_to_yojson
    [
      ("revisionNumber", option_to_yojson version_to_yojson x.revision_number);
      ("id", Some (urn_to_yojson x.id));
    ]

let get_system_instance_request_to_yojson (x : get_system_instance_request) =
  assoc_to_yojson [ ("id", Some (urn_to_yojson x.id)) ]

let get_namespace_deletion_status_request_to_yojson = unit_to_yojson

let get_flow_template_revisions_request_to_yojson (x : get_flow_template_revisions_request) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("id", Some (urn_to_yojson x.id));
    ]

let get_flow_template_request_to_yojson (x : get_flow_template_request) =
  assoc_to_yojson
    [
      ("revisionNumber", option_to_yojson version_to_yojson x.revision_number);
      ("id", Some (urn_to_yojson x.id));
    ]

let get_entities_request_to_yojson (x : get_entities_request) =
  assoc_to_yojson
    [
      ("namespaceVersion", option_to_yojson version_to_yojson x.namespace_version);
      ("ids", Some (urns_to_yojson x.ids));
    ]

let dissociate_entity_from_thing_request_to_yojson (x : dissociate_entity_from_thing_request) =
  assoc_to_yojson
    [
      ("entityType", Some (entity_type_to_yojson x.entity_type));
      ("thingName", Some (thing_name_to_yojson x.thing_name));
    ]

let describe_namespace_request_to_yojson (x : describe_namespace_request) =
  assoc_to_yojson [ ("namespaceName", option_to_yojson namespace_name_to_yojson x.namespace_name) ]

let deprecate_system_template_request_to_yojson (x : deprecate_system_template_request) =
  assoc_to_yojson [ ("id", Some (urn_to_yojson x.id)) ]

let deprecate_flow_template_request_to_yojson (x : deprecate_flow_template_request) =
  assoc_to_yojson [ ("id", Some (urn_to_yojson x.id)) ]

let deploy_system_instance_request_to_yojson (x : deploy_system_instance_request) =
  assoc_to_yojson [ ("id", option_to_yojson urn_to_yojson x.id) ]

let delete_system_template_request_to_yojson (x : delete_system_template_request) =
  assoc_to_yojson [ ("id", Some (urn_to_yojson x.id)) ]

let delete_system_instance_request_to_yojson (x : delete_system_instance_request) =
  assoc_to_yojson [ ("id", option_to_yojson urn_to_yojson x.id) ]

let delete_namespace_request_to_yojson = unit_to_yojson

let delete_flow_template_request_to_yojson (x : delete_flow_template_request) =
  assoc_to_yojson [ ("id", Some (urn_to_yojson x.id)) ]

let create_system_template_request_to_yojson (x : create_system_template_request) =
  assoc_to_yojson
    [
      ( "compatibleNamespaceVersion",
        option_to_yojson version_to_yojson x.compatible_namespace_version );
      ("definition", Some (definition_document_to_yojson x.definition));
    ]

let create_system_instance_request_to_yojson (x : create_system_instance_request) =
  assoc_to_yojson
    [
      ("flowActionsRoleArn", option_to_yojson role_arn_to_yojson x.flow_actions_role_arn);
      ( "metricsConfiguration",
        option_to_yojson metrics_configuration_to_yojson x.metrics_configuration );
      ("s3BucketName", option_to_yojson s3_bucket_name_to_yojson x.s3_bucket_name);
      ("greengrassGroupName", option_to_yojson group_name_to_yojson x.greengrass_group_name);
      ("target", Some (deployment_target_to_yojson x.target));
      ("definition", Some (definition_document_to_yojson x.definition));
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
    ]

let create_flow_template_request_to_yojson (x : create_flow_template_request) =
  assoc_to_yojson
    [
      ( "compatibleNamespaceVersion",
        option_to_yojson version_to_yojson x.compatible_namespace_version );
      ("definition", Some (definition_document_to_yojson x.definition));
    ]

let associate_entity_to_thing_request_to_yojson (x : associate_entity_to_thing_request) =
  assoc_to_yojson
    [
      ("namespaceVersion", option_to_yojson version_to_yojson x.namespace_version);
      ("entityId", Some (urn_to_yojson x.entity_id));
      ("thingName", Some (thing_name_to_yojson x.thing_name));
    ]
