open Smaws_Lib.Json.SerializeHelpers
open Types

let timestamp_segment_to_yojson (x : timestamp_segment) =
  assoc_to_yojson
    [
      ( "endTimeMillis",
        Some (Smaws_Lib.Smithy_api.Json_serializers.long_to_yojson x.end_time_millis) );
      ( "startTimeMillis",
        Some (Smaws_Lib.Smithy_api.Json_serializers.long_to_yojson x.start_time_millis) );
    ]

let video_segment_configuration_to_yojson (x : video_segment_configuration) =
  match x with
  | TimestampSegment arg ->
      assoc_to_yojson [ ("timestampSegment", Some (timestamp_segment_to_yojson arg)) ]
  | Unknown_value _ ->
      Stdlib.invalid_arg "video_segment_configuration: Unknown_value has no value to serialise"

let video_asset_processing_configuration_to_yojson (x : video_asset_processing_configuration) =
  assoc_to_yojson
    [
      ( "segmentConfiguration",
        option_to_yojson video_segment_configuration_to_yojson x.segment_configuration );
    ]

let taggable_resource_arn_to_yojson = string_to_yojson
let tag_key_to_yojson = string_to_yojson
let tag_key_list_to_yojson tree = list_to_yojson tag_key_to_yojson tree

let untag_resource_request_to_yojson (x : untag_resource_request) =
  assoc_to_yojson
    [
      ("tagKeys", Some (tag_key_list_to_yojson x.tag_keys));
      ("resourceARN", Some (taggable_resource_arn_to_yojson x.resource_ar_n));
    ]

let tag_value_to_yojson = string_to_yojson

let tag_to_yojson (x : tag) =
  assoc_to_yojson
    [ ("value", Some (tag_value_to_yojson x.value)); ("key", Some (tag_key_to_yojson x.key)) ]

let tag_list_to_yojson tree = list_to_yojson tag_to_yojson tree

let tag_resource_request_to_yojson (x : tag_resource_request) =
  assoc_to_yojson
    [
      ("tags", Some (tag_list_to_yojson x.tags));
      ("resourceARN", Some (taggable_resource_arn_to_yojson x.resource_ar_n));
    ]

let s3_uri_to_yojson = string_to_yojson

let sync_input_configuration_to_yojson (x : sync_input_configuration) =
  assoc_to_yojson
    [
      ("s3Uri", option_to_yojson s3_uri_to_yojson x.s3_uri);
      ("bytes", option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.blob_to_yojson x.bytes);
    ]

let output_configuration_to_yojson (x : output_configuration) =
  assoc_to_yojson [ ("s3Uri", Some (s3_uri_to_yojson x.s3_uri)) ]

let event_bridge_configuration_to_yojson (x : event_bridge_configuration) =
  assoc_to_yojson
    [
      ( "eventBridgeEnabled",
        Some (Smaws_Lib.Smithy_api.Json_serializers.boolean__to_yojson x.event_bridge_enabled) );
    ]

let notification_configuration_to_yojson (x : notification_configuration) =
  assoc_to_yojson
    [
      ( "eventBridgeConfiguration",
        Some (event_bridge_configuration_to_yojson x.event_bridge_configuration) );
    ]

let list_tags_for_resource_request_to_yojson (x : list_tags_for_resource_request) =
  assoc_to_yojson [ ("resourceARN", Some (taggable_resource_arn_to_yojson x.resource_ar_n)) ]

let kms_key_id_to_yojson = string_to_yojson
let data_automation_arn_to_yojson = string_to_yojson

let data_automation_stage_to_yojson (x : data_automation_stage) =
  match x with
  | DEVELOPMENT -> `String "DEVELOPMENT"
  | LIVE -> `String "LIVE"
  | Unknown_value v -> `String v

let data_automation_configuration_to_yojson (x : data_automation_configuration) =
  assoc_to_yojson
    [
      ("stage", option_to_yojson data_automation_stage_to_yojson x.stage);
      ( "dataAutomationProjectArn",
        Some (data_automation_arn_to_yojson x.data_automation_project_arn) );
    ]

let blueprint_arn_to_yojson = string_to_yojson
let blueprint_version_to_yojson = string_to_yojson

let blueprint_stage_to_yojson (x : blueprint_stage) =
  match x with
  | LIVE -> `String "LIVE"
  | DEVELOPMENT -> `String "DEVELOPMENT"
  | Unknown_value v -> `String v

let blueprint_to_yojson (x : blueprint) =
  assoc_to_yojson
    [
      ("stage", option_to_yojson blueprint_stage_to_yojson x.stage);
      ("version", option_to_yojson blueprint_version_to_yojson x.version);
      ("blueprintArn", Some (blueprint_arn_to_yojson x.blueprint_arn));
    ]

let blueprint_list_to_yojson tree = list_to_yojson blueprint_to_yojson tree
let data_automation_profile_arn_to_yojson = string_to_yojson
let encryption_context_value_to_yojson = string_to_yojson
let encryption_context_key_to_yojson = string_to_yojson

let encryption_context_map_to_yojson tree =
  map_to_yojson encryption_context_key_to_yojson encryption_context_value_to_yojson tree

let encryption_configuration_to_yojson (x : encryption_configuration) =
  assoc_to_yojson
    [
      ( "kmsEncryptionContext",
        option_to_yojson encryption_context_map_to_yojson x.kms_encryption_context );
      ("kmsKeyId", Some (kms_key_id_to_yojson x.kms_key_id));
    ]

let invoke_data_automation_request_to_yojson (x : invoke_data_automation_request) =
  assoc_to_yojson
    [
      ("outputConfiguration", option_to_yojson output_configuration_to_yojson x.output_configuration);
      ( "encryptionConfiguration",
        option_to_yojson encryption_configuration_to_yojson x.encryption_configuration );
      ( "dataAutomationProfileArn",
        Some (data_automation_profile_arn_to_yojson x.data_automation_profile_arn) );
      ("blueprints", option_to_yojson blueprint_list_to_yojson x.blueprints);
      ( "dataAutomationConfiguration",
        option_to_yojson data_automation_configuration_to_yojson x.data_automation_configuration );
      ("inputConfiguration", Some (sync_input_configuration_to_yojson x.input_configuration));
    ]

let invocation_arn_to_yojson = string_to_yojson
let idempotency_token_to_yojson = string_to_yojson

let asset_processing_configuration_to_yojson (x : asset_processing_configuration) =
  assoc_to_yojson
    [ ("video", option_to_yojson video_asset_processing_configuration_to_yojson x.video) ]

let input_configuration_to_yojson (x : input_configuration) =
  assoc_to_yojson
    [
      ( "assetProcessingConfiguration",
        option_to_yojson asset_processing_configuration_to_yojson x.asset_processing_configuration
      );
      ("s3Uri", Some (s3_uri_to_yojson x.s3_uri));
    ]

let invoke_data_automation_async_request_to_yojson (x : invoke_data_automation_async_request) =
  assoc_to_yojson
    [
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ( "dataAutomationProfileArn",
        Some (data_automation_profile_arn_to_yojson x.data_automation_profile_arn) );
      ("blueprints", option_to_yojson blueprint_list_to_yojson x.blueprints);
      ( "notificationConfiguration",
        option_to_yojson notification_configuration_to_yojson x.notification_configuration );
      ( "encryptionConfiguration",
        option_to_yojson encryption_configuration_to_yojson x.encryption_configuration );
      ( "dataAutomationConfiguration",
        option_to_yojson data_automation_configuration_to_yojson x.data_automation_configuration );
      ("outputConfiguration", Some (output_configuration_to_yojson x.output_configuration));
      ("inputConfiguration", Some (input_configuration_to_yojson x.input_configuration));
      ( "clientToken",
        Some
          (idempotency_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
    ]

let get_data_automation_status_request_to_yojson (x : get_data_automation_status_request) =
  assoc_to_yojson [ ("invocationArn", Some (invocation_arn_to_yojson x.invocation_arn)) ]
