open Smaws_Lib.Json.SerializeHelpers
open Types

let adapter_id_to_yojson = string_to_yojson
let adapter_name_to_yojson = string_to_yojson
let date_time_to_yojson = timestamp_epoch_seconds_to_yojson
let adapter_description_to_yojson = string_to_yojson

let feature_type_to_yojson (x : feature_type) =
  match x with
  | LAYOUT -> `String "LAYOUT"
  | SIGNATURES -> `String "SIGNATURES"
  | QUERIES -> `String "QUERIES"
  | FORMS -> `String "FORMS"
  | TABLES -> `String "TABLES"
  | Unknown_value v -> `String v

let feature_types_to_yojson tree = list_to_yojson feature_type_to_yojson tree

let auto_update_to_yojson (x : auto_update) =
  match x with
  | DISABLED -> `String "DISABLED"
  | ENABLED -> `String "ENABLED"
  | Unknown_value v -> `String v

let update_adapter_request_to_yojson (x : update_adapter_request) =
  assoc_to_yojson
    [
      ("AutoUpdate", option_to_yojson auto_update_to_yojson x.auto_update);
      ("AdapterName", option_to_yojson adapter_name_to_yojson x.adapter_name);
      ("Description", option_to_yojson adapter_description_to_yojson x.description);
      ("AdapterId", Some (adapter_id_to_yojson x.adapter_id));
    ]

let amazon_resource_name_to_yojson = string_to_yojson
let tag_key_to_yojson = string_to_yojson
let tag_key_list_to_yojson tree = list_to_yojson tag_key_to_yojson tree

let untag_resource_request_to_yojson (x : untag_resource_request) =
  assoc_to_yojson
    [
      ("TagKeys", Some (tag_key_list_to_yojson x.tag_keys));
      ("ResourceARN", Some (amazon_resource_name_to_yojson x.resource_ar_n));
    ]

let tag_value_to_yojson = string_to_yojson
let tag_map_to_yojson tree = map_to_yojson tag_key_to_yojson tag_value_to_yojson tree

let tag_resource_request_to_yojson (x : tag_resource_request) =
  assoc_to_yojson
    [
      ("Tags", Some (tag_map_to_yojson x.tags));
      ("ResourceARN", Some (amazon_resource_name_to_yojson x.resource_ar_n));
    ]

let job_id_to_yojson = string_to_yojson
let s3_bucket_to_yojson = string_to_yojson
let s3_object_name_to_yojson = string_to_yojson
let s3_object_version_to_yojson = string_to_yojson

let s3_object_to_yojson (x : s3_object) =
  assoc_to_yojson
    [
      ("Version", option_to_yojson s3_object_version_to_yojson x.version);
      ("Name", option_to_yojson s3_object_name_to_yojson x.name);
      ("Bucket", option_to_yojson s3_bucket_to_yojson x.bucket);
    ]

let document_location_to_yojson (x : document_location) =
  assoc_to_yojson [ ("S3Object", option_to_yojson s3_object_to_yojson x.s3_object) ]

let client_request_token_to_yojson = string_to_yojson
let job_tag_to_yojson = string_to_yojson
let sns_topic_arn_to_yojson = string_to_yojson
let role_arn_to_yojson = string_to_yojson

let notification_channel_to_yojson (x : notification_channel) =
  assoc_to_yojson
    [
      ("RoleArn", Some (role_arn_to_yojson x.role_arn));
      ("SNSTopicArn", Some (sns_topic_arn_to_yojson x.sns_topic_arn));
    ]

let output_config_to_yojson (x : output_config) =
  assoc_to_yojson
    [
      ("S3Prefix", option_to_yojson s3_object_name_to_yojson x.s3_prefix);
      ("S3Bucket", Some (s3_bucket_to_yojson x.s3_bucket));
    ]

let kms_key_id_to_yojson = string_to_yojson

let start_lending_analysis_request_to_yojson (x : start_lending_analysis_request) =
  assoc_to_yojson
    [
      ("KMSKeyId", option_to_yojson kms_key_id_to_yojson x.kms_key_id);
      ("OutputConfig", option_to_yojson output_config_to_yojson x.output_config);
      ("NotificationChannel", option_to_yojson notification_channel_to_yojson x.notification_channel);
      ("JobTag", option_to_yojson job_tag_to_yojson x.job_tag);
      ("ClientRequestToken", option_to_yojson client_request_token_to_yojson x.client_request_token);
      ("DocumentLocation", Some (document_location_to_yojson x.document_location));
    ]

let start_expense_analysis_request_to_yojson (x : start_expense_analysis_request) =
  assoc_to_yojson
    [
      ("KMSKeyId", option_to_yojson kms_key_id_to_yojson x.kms_key_id);
      ("OutputConfig", option_to_yojson output_config_to_yojson x.output_config);
      ("NotificationChannel", option_to_yojson notification_channel_to_yojson x.notification_channel);
      ("JobTag", option_to_yojson job_tag_to_yojson x.job_tag);
      ("ClientRequestToken", option_to_yojson client_request_token_to_yojson x.client_request_token);
      ("DocumentLocation", Some (document_location_to_yojson x.document_location));
    ]

let start_document_text_detection_request_to_yojson (x : start_document_text_detection_request) =
  assoc_to_yojson
    [
      ("KMSKeyId", option_to_yojson kms_key_id_to_yojson x.kms_key_id);
      ("OutputConfig", option_to_yojson output_config_to_yojson x.output_config);
      ("NotificationChannel", option_to_yojson notification_channel_to_yojson x.notification_channel);
      ("JobTag", option_to_yojson job_tag_to_yojson x.job_tag);
      ("ClientRequestToken", option_to_yojson client_request_token_to_yojson x.client_request_token);
      ("DocumentLocation", Some (document_location_to_yojson x.document_location));
    ]

let query_input_to_yojson = string_to_yojson
let query_page_to_yojson = string_to_yojson
let query_pages_to_yojson tree = list_to_yojson query_page_to_yojson tree

let query_to_yojson (x : query) =
  assoc_to_yojson
    [
      ("Pages", option_to_yojson query_pages_to_yojson x.pages);
      ("Alias", option_to_yojson query_input_to_yojson x.alias);
      ("Text", Some (query_input_to_yojson x.text));
    ]

let queries_to_yojson tree = list_to_yojson query_to_yojson tree

let queries_config_to_yojson (x : queries_config) =
  assoc_to_yojson [ ("Queries", Some (queries_to_yojson x.queries)) ]

let adapter_page_to_yojson = string_to_yojson
let adapter_pages_to_yojson tree = list_to_yojson adapter_page_to_yojson tree
let adapter_version_to_yojson = string_to_yojson

let adapter_to_yojson (x : adapter) =
  assoc_to_yojson
    [
      ("Version", Some (adapter_version_to_yojson x.version));
      ("Pages", option_to_yojson adapter_pages_to_yojson x.pages);
      ("AdapterId", Some (adapter_id_to_yojson x.adapter_id));
    ]

let adapters_to_yojson tree = list_to_yojson adapter_to_yojson tree

let adapters_config_to_yojson (x : adapters_config) =
  assoc_to_yojson [ ("Adapters", Some (adapters_to_yojson x.adapters)) ]

let start_document_analysis_request_to_yojson (x : start_document_analysis_request) =
  assoc_to_yojson
    [
      ("AdaptersConfig", option_to_yojson adapters_config_to_yojson x.adapters_config);
      ("QueriesConfig", option_to_yojson queries_config_to_yojson x.queries_config);
      ("KMSKeyId", option_to_yojson kms_key_id_to_yojson x.kms_key_id);
      ("OutputConfig", option_to_yojson output_config_to_yojson x.output_config);
      ("NotificationChannel", option_to_yojson notification_channel_to_yojson x.notification_channel);
      ("JobTag", option_to_yojson job_tag_to_yojson x.job_tag);
      ("ClientRequestToken", option_to_yojson client_request_token_to_yojson x.client_request_token);
      ("FeatureTypes", Some (feature_types_to_yojson x.feature_types));
      ("DocumentLocation", Some (document_location_to_yojson x.document_location));
    ]

let list_tags_for_resource_request_to_yojson (x : list_tags_for_resource_request) =
  assoc_to_yojson [ ("ResourceARN", Some (amazon_resource_name_to_yojson x.resource_ar_n)) ]

let pagination_token_to_yojson = string_to_yojson
let max_results_to_yojson = int_to_yojson

let list_adapter_versions_request_to_yojson (x : list_adapter_versions_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("BeforeCreationTime", option_to_yojson date_time_to_yojson x.before_creation_time);
      ("AfterCreationTime", option_to_yojson date_time_to_yojson x.after_creation_time);
      ("AdapterId", option_to_yojson adapter_id_to_yojson x.adapter_id);
    ]

let list_adapters_request_to_yojson (x : list_adapters_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("BeforeCreationTime", option_to_yojson date_time_to_yojson x.before_creation_time);
      ("AfterCreationTime", option_to_yojson date_time_to_yojson x.after_creation_time);
    ]

let get_lending_analysis_summary_request_to_yojson (x : get_lending_analysis_summary_request) =
  assoc_to_yojson [ ("JobId", Some (job_id_to_yojson x.job_id)) ]

let get_lending_analysis_request_to_yojson (x : get_lending_analysis_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("JobId", Some (job_id_to_yojson x.job_id));
    ]

let get_expense_analysis_request_to_yojson (x : get_expense_analysis_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("JobId", Some (job_id_to_yojson x.job_id));
    ]

let get_document_text_detection_request_to_yojson (x : get_document_text_detection_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("JobId", Some (job_id_to_yojson x.job_id));
    ]

let get_document_analysis_request_to_yojson (x : get_document_analysis_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("JobId", Some (job_id_to_yojson x.job_id));
    ]

let adapter_version_dataset_config_to_yojson (x : adapter_version_dataset_config) =
  assoc_to_yojson
    [ ("ManifestS3Object", option_to_yojson s3_object_to_yojson x.manifest_s3_object) ]

let get_adapter_version_request_to_yojson (x : get_adapter_version_request) =
  assoc_to_yojson
    [
      ("AdapterVersion", Some (adapter_version_to_yojson x.adapter_version));
      ("AdapterId", Some (adapter_id_to_yojson x.adapter_id));
    ]

let get_adapter_request_to_yojson (x : get_adapter_request) =
  assoc_to_yojson [ ("AdapterId", Some (adapter_id_to_yojson x.adapter_id)) ]

let image_blob_to_yojson = blob_to_yojson

let document_to_yojson (x : document) =
  assoc_to_yojson
    [
      ("S3Object", option_to_yojson s3_object_to_yojson x.s3_object);
      ("Bytes", option_to_yojson image_blob_to_yojson x.bytes);
    ]

let detect_document_text_request_to_yojson (x : detect_document_text_request) =
  assoc_to_yojson [ ("Document", Some (document_to_yojson x.document)) ]

let delete_adapter_version_request_to_yojson (x : delete_adapter_version_request) =
  assoc_to_yojson
    [
      ("AdapterVersion", Some (adapter_version_to_yojson x.adapter_version));
      ("AdapterId", Some (adapter_id_to_yojson x.adapter_id));
    ]

let delete_adapter_request_to_yojson (x : delete_adapter_request) =
  assoc_to_yojson [ ("AdapterId", Some (adapter_id_to_yojson x.adapter_id)) ]

let create_adapter_version_request_to_yojson (x : create_adapter_version_request) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tag_map_to_yojson x.tags);
      ("OutputConfig", Some (output_config_to_yojson x.output_config));
      ("KMSKeyId", option_to_yojson kms_key_id_to_yojson x.kms_key_id);
      ("DatasetConfig", Some (adapter_version_dataset_config_to_yojson x.dataset_config));
      ( "ClientRequestToken",
        Some
          (client_request_token_to_yojson
             (match x.client_request_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ()))
      );
      ("AdapterId", Some (adapter_id_to_yojson x.adapter_id));
    ]

let create_adapter_request_to_yojson (x : create_adapter_request) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tag_map_to_yojson x.tags);
      ("AutoUpdate", option_to_yojson auto_update_to_yojson x.auto_update);
      ("FeatureTypes", Some (feature_types_to_yojson x.feature_types));
      ("Description", option_to_yojson adapter_description_to_yojson x.description);
      ( "ClientRequestToken",
        Some
          (client_request_token_to_yojson
             (match x.client_request_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ()))
      );
      ("AdapterName", Some (adapter_name_to_yojson x.adapter_name));
    ]

let document_pages_to_yojson tree = list_to_yojson document_to_yojson tree

let analyze_id_request_to_yojson (x : analyze_id_request) =
  assoc_to_yojson [ ("DocumentPages", Some (document_pages_to_yojson x.document_pages)) ]

let analyze_expense_request_to_yojson (x : analyze_expense_request) =
  assoc_to_yojson [ ("Document", Some (document_to_yojson x.document)) ]

let human_loop_name_to_yojson = string_to_yojson
let flow_definition_arn_to_yojson = string_to_yojson

let content_classifier_to_yojson (x : content_classifier) =
  match x with
  | FREE_OF_ADULT_CONTENT -> `String "FreeOfAdultContent"
  | FREE_OF_PERSONALLY_IDENTIFIABLE_INFORMATION -> `String "FreeOfPersonallyIdentifiableInformation"
  | Unknown_value v -> `String v

let content_classifiers_to_yojson tree = list_to_yojson content_classifier_to_yojson tree

let human_loop_data_attributes_to_yojson (x : human_loop_data_attributes) =
  assoc_to_yojson
    [ ("ContentClassifiers", option_to_yojson content_classifiers_to_yojson x.content_classifiers) ]

let human_loop_config_to_yojson (x : human_loop_config) =
  assoc_to_yojson
    [
      ("DataAttributes", option_to_yojson human_loop_data_attributes_to_yojson x.data_attributes);
      ("FlowDefinitionArn", Some (flow_definition_arn_to_yojson x.flow_definition_arn));
      ("HumanLoopName", Some (human_loop_name_to_yojson x.human_loop_name));
    ]

let analyze_document_request_to_yojson (x : analyze_document_request) =
  assoc_to_yojson
    [
      ("AdaptersConfig", option_to_yojson adapters_config_to_yojson x.adapters_config);
      ("QueriesConfig", option_to_yojson queries_config_to_yojson x.queries_config);
      ("HumanLoopConfig", option_to_yojson human_loop_config_to_yojson x.human_loop_config);
      ("FeatureTypes", Some (feature_types_to_yojson x.feature_types));
      ("Document", Some (document_to_yojson x.document));
    ]
