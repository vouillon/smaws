open Smaws_Lib.Json.SerializeHelpers
open Types

let u_long_to_yojson = long_to_yojson
let float__to_yojson = float_to_yojson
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

let video_to_yojson (x : video) =
  assoc_to_yojson [ ("S3Object", option_to_yojson s3_object_to_yojson x.s3_object) ]

let version_to_yojson = string_to_yojson

let versions_to_yojson (x : versions) =
  assoc_to_yojson
    [
      ("Maximum", option_to_yojson version_to_yojson x.maximum);
      ("Minimum", option_to_yojson version_to_yojson x.minimum);
    ]

let version_name_to_yojson = string_to_yojson
let version_names_to_yojson tree = list_to_yojson version_name_to_yojson tree
let version_description_to_yojson = string_to_yojson

let ground_truth_manifest_to_yojson (x : ground_truth_manifest) =
  assoc_to_yojson [ ("S3Object", option_to_yojson s3_object_to_yojson x.s3_object) ]

let asset_to_yojson (x : asset) =
  assoc_to_yojson
    [
      ( "GroundTruthManifest",
        option_to_yojson ground_truth_manifest_to_yojson x.ground_truth_manifest );
    ]

let assets_to_yojson tree = list_to_yojson asset_to_yojson tree
let percent_to_yojson = float_to_yojson
let user_id_to_yojson = string_to_yojson
let face_id_to_yojson = string_to_yojson
let user_face_id_list_to_yojson tree = list_to_yojson face_id_to_yojson tree
let stream_processor_name_to_yojson = string_to_yojson
let connected_home_label_to_yojson = string_to_yojson
let connected_home_labels_to_yojson tree = list_to_yojson connected_home_label_to_yojson tree

let connected_home_settings_for_update_to_yojson (x : connected_home_settings_for_update) =
  assoc_to_yojson
    [
      ("MinConfidence", option_to_yojson percent_to_yojson x.min_confidence);
      ("Labels", option_to_yojson connected_home_labels_to_yojson x.labels);
    ]

let stream_processor_settings_for_update_to_yojson (x : stream_processor_settings_for_update) =
  assoc_to_yojson
    [
      ( "ConnectedHomeForUpdate",
        option_to_yojson connected_home_settings_for_update_to_yojson x.connected_home_for_update );
    ]

let bounding_box_to_yojson (x : bounding_box) =
  assoc_to_yojson
    [
      ("Top", option_to_yojson float__to_yojson x.top);
      ("Left", option_to_yojson float__to_yojson x.left);
      ("Height", option_to_yojson float__to_yojson x.height);
      ("Width", option_to_yojson float__to_yojson x.width);
    ]

let point_to_yojson (x : point) =
  assoc_to_yojson
    [ ("Y", option_to_yojson float__to_yojson x.y); ("X", option_to_yojson float__to_yojson x.x) ]

let polygon_to_yojson tree = list_to_yojson point_to_yojson tree

let region_of_interest_to_yojson (x : region_of_interest) =
  assoc_to_yojson
    [
      ("Polygon", option_to_yojson polygon_to_yojson x.polygon);
      ("BoundingBox", option_to_yojson bounding_box_to_yojson x.bounding_box);
    ]

let regions_of_interest_to_yojson tree = list_to_yojson region_of_interest_to_yojson tree
let boolean__to_yojson = bool_to_yojson

let stream_processor_data_sharing_preference_to_yojson
    (x : stream_processor_data_sharing_preference) =
  assoc_to_yojson [ ("OptIn", Some (boolean__to_yojson x.opt_in)) ]

let stream_processor_parameter_to_delete_to_yojson (x : stream_processor_parameter_to_delete) =
  match x with
  | RegionsOfInterest -> `String "RegionsOfInterest"
  | ConnectedHomeMinConfidence -> `String "ConnectedHomeMinConfidence"
  | Unknown_value v -> `String v

let stream_processor_parameters_to_delete_to_yojson tree =
  list_to_yojson stream_processor_parameter_to_delete_to_yojson tree

let update_stream_processor_request_to_yojson (x : update_stream_processor_request) =
  assoc_to_yojson
    [
      ( "ParametersToDelete",
        option_to_yojson stream_processor_parameters_to_delete_to_yojson x.parameters_to_delete );
      ( "DataSharingPreferenceForUpdate",
        option_to_yojson stream_processor_data_sharing_preference_to_yojson
          x.data_sharing_preference_for_update );
      ( "RegionsOfInterestForUpdate",
        option_to_yojson regions_of_interest_to_yojson x.regions_of_interest_for_update );
      ( "SettingsForUpdate",
        option_to_yojson stream_processor_settings_for_update_to_yojson x.settings_for_update );
      ("Name", Some (stream_processor_name_to_yojson x.name));
    ]

let dataset_arn_to_yojson = string_to_yojson
let ground_truth_blob_to_yojson = blob_to_yojson

let dataset_changes_to_yojson (x : dataset_changes) =
  assoc_to_yojson [ ("GroundTruth", Some (ground_truth_blob_to_yojson x.ground_truth)) ]

let update_dataset_entries_request_to_yojson (x : update_dataset_entries_request) =
  assoc_to_yojson
    [
      ("Changes", Some (dataset_changes_to_yojson x.changes));
      ("DatasetArn", Some (dataset_arn_to_yojson x.dataset_arn));
    ]

let resource_arn_to_yojson = string_to_yojson
let tag_key_to_yojson = string_to_yojson
let tag_key_list_to_yojson tree = list_to_yojson tag_key_to_yojson tree

let untag_resource_request_to_yojson (x : untag_resource_request) =
  assoc_to_yojson
    [
      ("TagKeys", Some (tag_key_list_to_yojson x.tag_keys));
      ("ResourceArn", Some (resource_arn_to_yojson x.resource_arn));
    ]

let u_integer_to_yojson = int_to_yojson

let training_data_to_yojson (x : training_data) =
  assoc_to_yojson [ ("Assets", option_to_yojson assets_to_yojson x.assets) ]

let testing_data_to_yojson (x : testing_data) =
  assoc_to_yojson
    [
      ("AutoCreate", option_to_yojson boolean__to_yojson x.auto_create);
      ("Assets", option_to_yojson assets_to_yojson x.assets);
    ]

let segment_confidence_to_yojson = float_to_yojson
let tag_value_to_yojson = string_to_yojson
let tag_map_to_yojson tree = map_to_yojson tag_key_to_yojson tag_value_to_yojson tree

let tag_resource_request_to_yojson (x : tag_resource_request) =
  assoc_to_yojson
    [
      ("Tags", Some (tag_map_to_yojson x.tags));
      ("ResourceArn", Some (resource_arn_to_yojson x.resource_arn));
    ]

let collection_id_to_yojson = string_to_yojson

let face_search_settings_to_yojson (x : face_search_settings) =
  assoc_to_yojson
    [
      ("FaceMatchThreshold", option_to_yojson percent_to_yojson x.face_match_threshold);
      ("CollectionId", option_to_yojson collection_id_to_yojson x.collection_id);
    ]

let connected_home_settings_to_yojson (x : connected_home_settings) =
  assoc_to_yojson
    [
      ("MinConfidence", option_to_yojson percent_to_yojson x.min_confidence);
      ("Labels", Some (connected_home_labels_to_yojson x.labels));
    ]

let stream_processor_settings_to_yojson (x : stream_processor_settings) =
  assoc_to_yojson
    [
      ("ConnectedHome", option_to_yojson connected_home_settings_to_yojson x.connected_home);
      ("FaceSearch", option_to_yojson face_search_settings_to_yojson x.face_search);
    ]

let kinesis_data_arn_to_yojson = string_to_yojson

let kinesis_data_stream_to_yojson (x : kinesis_data_stream) =
  assoc_to_yojson [ ("Arn", option_to_yojson kinesis_data_arn_to_yojson x.arn) ]

let s3_key_prefix_to_yojson = string_to_yojson

let s3_destination_to_yojson (x : s3_destination) =
  assoc_to_yojson
    [
      ("KeyPrefix", option_to_yojson s3_key_prefix_to_yojson x.key_prefix);
      ("Bucket", option_to_yojson s3_bucket_to_yojson x.bucket);
    ]

let stream_processor_output_to_yojson (x : stream_processor_output) =
  assoc_to_yojson
    [
      ("S3Destination", option_to_yojson s3_destination_to_yojson x.s3_destination);
      ("KinesisDataStream", option_to_yojson kinesis_data_stream_to_yojson x.kinesis_data_stream);
    ]

let sns_topic_arn_to_yojson = string_to_yojson

let stream_processor_notification_channel_to_yojson (x : stream_processor_notification_channel) =
  assoc_to_yojson [ ("SNSTopicArn", Some (sns_topic_arn_to_yojson x.sns_topic_arn)) ]

let kinesis_video_arn_to_yojson = string_to_yojson

let kinesis_video_stream_to_yojson (x : kinesis_video_stream) =
  assoc_to_yojson [ ("Arn", option_to_yojson kinesis_video_arn_to_yojson x.arn) ]

let stream_processor_input_to_yojson (x : stream_processor_input) =
  assoc_to_yojson
    [
      ("KinesisVideoStream", option_to_yojson kinesis_video_stream_to_yojson x.kinesis_video_stream);
    ]

let max_duration_in_seconds_u_long_to_yojson = long_to_yojson

let stream_processing_stop_selector_to_yojson (x : stream_processing_stop_selector) =
  assoc_to_yojson
    [
      ( "MaxDurationInSeconds",
        option_to_yojson max_duration_in_seconds_u_long_to_yojson x.max_duration_in_seconds );
    ]

let kinesis_video_stream_fragment_number_to_yojson = string_to_yojson

let kinesis_video_stream_start_selector_to_yojson (x : kinesis_video_stream_start_selector) =
  assoc_to_yojson
    [
      ( "FragmentNumber",
        option_to_yojson kinesis_video_stream_fragment_number_to_yojson x.fragment_number );
      ("ProducerTimestamp", option_to_yojson u_long_to_yojson x.producer_timestamp);
    ]

let stream_processing_start_selector_to_yojson (x : stream_processing_start_selector) =
  assoc_to_yojson
    [
      ( "KVSStreamStartSelector",
        option_to_yojson kinesis_video_stream_start_selector_to_yojson x.kvs_stream_start_selector
      );
    ]

let stop_stream_processor_request_to_yojson (x : stop_stream_processor_request) =
  assoc_to_yojson [ ("Name", Some (stream_processor_name_to_yojson x.name)) ]

let project_version_arn_to_yojson = string_to_yojson

let stop_project_version_request_to_yojson (x : stop_project_version_request) =
  assoc_to_yojson
    [ ("ProjectVersionArn", Some (project_version_arn_to_yojson x.project_version_arn)) ]

let job_id_to_yojson = string_to_yojson
let client_request_token_to_yojson = string_to_yojson
let role_arn_to_yojson = string_to_yojson

let notification_channel_to_yojson (x : notification_channel) =
  assoc_to_yojson
    [
      ("RoleArn", Some (role_arn_to_yojson x.role_arn));
      ("SNSTopicArn", Some (sns_topic_arn_to_yojson x.sns_topic_arn));
    ]

let job_tag_to_yojson = string_to_yojson
let bounding_box_height_to_yojson = float_to_yojson
let bounding_box_width_to_yojson = float_to_yojson

let detection_filter_to_yojson (x : detection_filter) =
  assoc_to_yojson
    [
      ("MinBoundingBoxWidth", option_to_yojson bounding_box_width_to_yojson x.min_bounding_box_width);
      ( "MinBoundingBoxHeight",
        option_to_yojson bounding_box_height_to_yojson x.min_bounding_box_height );
      ("MinConfidence", option_to_yojson percent_to_yojson x.min_confidence);
    ]

let start_text_detection_filters_to_yojson (x : start_text_detection_filters) =
  assoc_to_yojson
    [
      ("RegionsOfInterest", option_to_yojson regions_of_interest_to_yojson x.regions_of_interest);
      ("WordFilter", option_to_yojson detection_filter_to_yojson x.word_filter);
    ]

let start_text_detection_request_to_yojson (x : start_text_detection_request) =
  assoc_to_yojson
    [
      ("Filters", option_to_yojson start_text_detection_filters_to_yojson x.filters);
      ("JobTag", option_to_yojson job_tag_to_yojson x.job_tag);
      ("NotificationChannel", option_to_yojson notification_channel_to_yojson x.notification_channel);
      ("ClientRequestToken", option_to_yojson client_request_token_to_yojson x.client_request_token);
      ("Video", Some (video_to_yojson x.video));
    ]

let max_pixel_threshold_to_yojson = float_to_yojson
let min_coverage_percentage_to_yojson = float_to_yojson

let black_frame_to_yojson (x : black_frame) =
  assoc_to_yojson
    [
      ( "MinCoveragePercentage",
        option_to_yojson min_coverage_percentage_to_yojson x.min_coverage_percentage );
      ("MaxPixelThreshold", option_to_yojson max_pixel_threshold_to_yojson x.max_pixel_threshold);
    ]

let start_technical_cue_detection_filter_to_yojson (x : start_technical_cue_detection_filter) =
  assoc_to_yojson
    [
      ("BlackFrame", option_to_yojson black_frame_to_yojson x.black_frame);
      ( "MinSegmentConfidence",
        option_to_yojson segment_confidence_to_yojson x.min_segment_confidence );
    ]

let start_stream_processor_request_to_yojson (x : start_stream_processor_request) =
  assoc_to_yojson
    [
      ("StopSelector", option_to_yojson stream_processing_stop_selector_to_yojson x.stop_selector);
      ("StartSelector", option_to_yojson stream_processing_start_selector_to_yojson x.start_selector);
      ("Name", Some (stream_processor_name_to_yojson x.name));
    ]

let start_shot_detection_filter_to_yojson (x : start_shot_detection_filter) =
  assoc_to_yojson
    [
      ( "MinSegmentConfidence",
        option_to_yojson segment_confidence_to_yojson x.min_segment_confidence );
    ]

let start_segment_detection_filters_to_yojson (x : start_segment_detection_filters) =
  assoc_to_yojson
    [
      ("ShotFilter", option_to_yojson start_shot_detection_filter_to_yojson x.shot_filter);
      ( "TechnicalCueFilter",
        option_to_yojson start_technical_cue_detection_filter_to_yojson x.technical_cue_filter );
    ]

let segment_type_to_yojson (x : segment_type) =
  match x with
  | SHOT -> `String "SHOT"
  | TECHNICAL_CUE -> `String "TECHNICAL_CUE"
  | Unknown_value v -> `String v

let segment_types_to_yojson tree = list_to_yojson segment_type_to_yojson tree

let start_segment_detection_request_to_yojson (x : start_segment_detection_request) =
  assoc_to_yojson
    [
      ("SegmentTypes", Some (segment_types_to_yojson x.segment_types));
      ("Filters", option_to_yojson start_segment_detection_filters_to_yojson x.filters);
      ("JobTag", option_to_yojson job_tag_to_yojson x.job_tag);
      ("NotificationChannel", option_to_yojson notification_channel_to_yojson x.notification_channel);
      ("ClientRequestToken", option_to_yojson client_request_token_to_yojson x.client_request_token);
      ("Video", Some (video_to_yojson x.video));
    ]

let inference_units_to_yojson = int_to_yojson

let start_project_version_request_to_yojson (x : start_project_version_request) =
  assoc_to_yojson
    [
      ("MaxInferenceUnits", option_to_yojson inference_units_to_yojson x.max_inference_units);
      ("MinInferenceUnits", Some (inference_units_to_yojson x.min_inference_units));
      ("ProjectVersionArn", Some (project_version_arn_to_yojson x.project_version_arn));
    ]

let start_person_tracking_request_to_yojson (x : start_person_tracking_request) =
  assoc_to_yojson
    [
      ("JobTag", option_to_yojson job_tag_to_yojson x.job_tag);
      ("NotificationChannel", option_to_yojson notification_channel_to_yojson x.notification_channel);
      ("ClientRequestToken", option_to_yojson client_request_token_to_yojson x.client_request_token);
      ("Video", Some (video_to_yojson x.video));
    ]

let media_analysis_job_id_to_yojson = string_to_yojson
let media_analysis_job_name_to_yojson = string_to_yojson
let project_version_id_to_yojson = string_to_yojson

let media_analysis_detect_moderation_labels_config_to_yojson
    (x : media_analysis_detect_moderation_labels_config) =
  assoc_to_yojson
    [
      ("ProjectVersion", option_to_yojson project_version_id_to_yojson x.project_version);
      ("MinConfidence", option_to_yojson percent_to_yojson x.min_confidence);
    ]

let media_analysis_operations_config_to_yojson (x : media_analysis_operations_config) =
  assoc_to_yojson
    [
      ( "DetectModerationLabels",
        option_to_yojson media_analysis_detect_moderation_labels_config_to_yojson
          x.detect_moderation_labels );
    ]

let media_analysis_input_to_yojson (x : media_analysis_input) =
  assoc_to_yojson [ ("S3Object", Some (s3_object_to_yojson x.s3_object)) ]

let media_analysis_s3_key_prefix_to_yojson = string_to_yojson

let media_analysis_output_config_to_yojson (x : media_analysis_output_config) =
  assoc_to_yojson
    [
      ("S3KeyPrefix", option_to_yojson media_analysis_s3_key_prefix_to_yojson x.s3_key_prefix);
      ("S3Bucket", Some (s3_bucket_to_yojson x.s3_bucket));
    ]

let kms_key_id_to_yojson = string_to_yojson

let start_media_analysis_job_request_to_yojson (x : start_media_analysis_job_request) =
  assoc_to_yojson
    [
      ("KmsKeyId", option_to_yojson kms_key_id_to_yojson x.kms_key_id);
      ("OutputConfig", Some (media_analysis_output_config_to_yojson x.output_config));
      ("Input", Some (media_analysis_input_to_yojson x.input));
      ("OperationsConfig", Some (media_analysis_operations_config_to_yojson x.operations_config));
      ("JobName", option_to_yojson media_analysis_job_name_to_yojson x.job_name);
      ( "ClientRequestToken",
        Some
          (client_request_token_to_yojson
             (match x.client_request_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ()))
      );
    ]

let label_detection_feature_name_to_yojson (x : label_detection_feature_name) =
  match x with GENERAL_LABELS -> `String "GENERAL_LABELS" | Unknown_value v -> `String v

let label_detection_feature_list_to_yojson tree =
  list_to_yojson label_detection_feature_name_to_yojson tree

let general_labels_filter_value_to_yojson = string_to_yojson

let general_labels_filter_list_to_yojson tree =
  list_to_yojson general_labels_filter_value_to_yojson tree

let general_labels_settings_to_yojson (x : general_labels_settings) =
  assoc_to_yojson
    [
      ( "LabelCategoryExclusionFilters",
        option_to_yojson general_labels_filter_list_to_yojson x.label_category_exclusion_filters );
      ( "LabelCategoryInclusionFilters",
        option_to_yojson general_labels_filter_list_to_yojson x.label_category_inclusion_filters );
      ( "LabelExclusionFilters",
        option_to_yojson general_labels_filter_list_to_yojson x.label_exclusion_filters );
      ( "LabelInclusionFilters",
        option_to_yojson general_labels_filter_list_to_yojson x.label_inclusion_filters );
    ]

let label_detection_settings_to_yojson (x : label_detection_settings) =
  assoc_to_yojson
    [ ("GeneralLabels", option_to_yojson general_labels_settings_to_yojson x.general_labels) ]

let start_label_detection_request_to_yojson (x : start_label_detection_request) =
  assoc_to_yojson
    [
      ("Settings", option_to_yojson label_detection_settings_to_yojson x.settings);
      ("Features", option_to_yojson label_detection_feature_list_to_yojson x.features);
      ("JobTag", option_to_yojson job_tag_to_yojson x.job_tag);
      ("NotificationChannel", option_to_yojson notification_channel_to_yojson x.notification_channel);
      ("MinConfidence", option_to_yojson percent_to_yojson x.min_confidence);
      ("ClientRequestToken", option_to_yojson client_request_token_to_yojson x.client_request_token);
      ("Video", Some (video_to_yojson x.video));
    ]

let start_face_search_request_to_yojson (x : start_face_search_request) =
  assoc_to_yojson
    [
      ("JobTag", option_to_yojson job_tag_to_yojson x.job_tag);
      ("NotificationChannel", option_to_yojson notification_channel_to_yojson x.notification_channel);
      ("CollectionId", Some (collection_id_to_yojson x.collection_id));
      ("FaceMatchThreshold", option_to_yojson percent_to_yojson x.face_match_threshold);
      ("ClientRequestToken", option_to_yojson client_request_token_to_yojson x.client_request_token);
      ("Video", Some (video_to_yojson x.video));
    ]

let face_attributes_to_yojson (x : face_attributes) =
  match x with ALL -> `String "ALL" | DEFAULT -> `String "DEFAULT" | Unknown_value v -> `String v

let start_face_detection_request_to_yojson (x : start_face_detection_request) =
  assoc_to_yojson
    [
      ("JobTag", option_to_yojson job_tag_to_yojson x.job_tag);
      ("FaceAttributes", option_to_yojson face_attributes_to_yojson x.face_attributes);
      ("NotificationChannel", option_to_yojson notification_channel_to_yojson x.notification_channel);
      ("ClientRequestToken", option_to_yojson client_request_token_to_yojson x.client_request_token);
      ("Video", Some (video_to_yojson x.video));
    ]

let start_content_moderation_request_to_yojson (x : start_content_moderation_request) =
  assoc_to_yojson
    [
      ("JobTag", option_to_yojson job_tag_to_yojson x.job_tag);
      ("NotificationChannel", option_to_yojson notification_channel_to_yojson x.notification_channel);
      ("ClientRequestToken", option_to_yojson client_request_token_to_yojson x.client_request_token);
      ("MinConfidence", option_to_yojson percent_to_yojson x.min_confidence);
      ("Video", Some (video_to_yojson x.video));
    ]

let start_celebrity_recognition_request_to_yojson (x : start_celebrity_recognition_request) =
  assoc_to_yojson
    [
      ("JobTag", option_to_yojson job_tag_to_yojson x.job_tag);
      ("NotificationChannel", option_to_yojson notification_channel_to_yojson x.notification_channel);
      ("ClientRequestToken", option_to_yojson client_request_token_to_yojson x.client_request_token);
      ("Video", Some (video_to_yojson x.video));
    ]

let max_user_results_to_yojson = int_to_yojson

let search_users_request_to_yojson (x : search_users_request) =
  assoc_to_yojson
    [
      ("MaxUsers", option_to_yojson max_user_results_to_yojson x.max_users);
      ("UserMatchThreshold", option_to_yojson percent_to_yojson x.user_match_threshold);
      ("FaceId", option_to_yojson face_id_to_yojson x.face_id);
      ("UserId", option_to_yojson user_id_to_yojson x.user_id);
      ("CollectionId", Some (collection_id_to_yojson x.collection_id));
    ]

let image_blob_to_yojson = blob_to_yojson

let image_to_yojson (x : image) =
  assoc_to_yojson
    [
      ("S3Object", option_to_yojson s3_object_to_yojson x.s3_object);
      ("Bytes", option_to_yojson image_blob_to_yojson x.bytes);
    ]

let quality_filter_to_yojson (x : quality_filter) =
  match x with
  | HIGH -> `String "HIGH"
  | MEDIUM -> `String "MEDIUM"
  | LOW -> `String "LOW"
  | AUTO -> `String "AUTO"
  | NONE -> `String "NONE"
  | Unknown_value v -> `String v

let search_users_by_image_request_to_yojson (x : search_users_by_image_request) =
  assoc_to_yojson
    [
      ("QualityFilter", option_to_yojson quality_filter_to_yojson x.quality_filter);
      ("MaxUsers", option_to_yojson max_user_results_to_yojson x.max_users);
      ("UserMatchThreshold", option_to_yojson percent_to_yojson x.user_match_threshold);
      ("Image", Some (image_to_yojson x.image));
      ("CollectionId", Some (collection_id_to_yojson x.collection_id));
    ]

let external_image_id_to_yojson = string_to_yojson
let max_faces_to_yojson = int_to_yojson

let search_faces_request_to_yojson (x : search_faces_request) =
  assoc_to_yojson
    [
      ("FaceMatchThreshold", option_to_yojson percent_to_yojson x.face_match_threshold);
      ("MaxFaces", option_to_yojson max_faces_to_yojson x.max_faces);
      ("FaceId", Some (face_id_to_yojson x.face_id));
      ("CollectionId", Some (collection_id_to_yojson x.collection_id));
    ]

let search_faces_by_image_request_to_yojson (x : search_faces_by_image_request) =
  assoc_to_yojson
    [
      ("QualityFilter", option_to_yojson quality_filter_to_yojson x.quality_filter);
      ("FaceMatchThreshold", option_to_yojson percent_to_yojson x.face_match_threshold);
      ("MaxFaces", option_to_yojson max_faces_to_yojson x.max_faces);
      ("Image", Some (image_to_yojson x.image));
      ("CollectionId", Some (collection_id_to_yojson x.collection_id));
    ]

let rekognition_unique_id_to_yojson = string_to_yojson

let recognize_celebrities_request_to_yojson (x : recognize_celebrities_request) =
  assoc_to_yojson [ ("Image", Some (image_to_yojson x.image)) ]

let project_policy_revision_id_to_yojson = string_to_yojson
let project_arn_to_yojson = string_to_yojson
let project_policy_name_to_yojson = string_to_yojson
let project_policy_document_to_yojson = string_to_yojson

let put_project_policy_request_to_yojson (x : put_project_policy_request) =
  assoc_to_yojson
    [
      ("PolicyDocument", Some (project_policy_document_to_yojson x.policy_document));
      ( "PolicyRevisionId",
        option_to_yojson project_policy_revision_id_to_yojson x.policy_revision_id );
      ("PolicyName", Some (project_policy_name_to_yojson x.policy_name));
      ("ProjectArn", Some (project_arn_to_yojson x.project_arn));
    ]

let pagination_token_to_yojson = string_to_yojson

let list_users_request_to_yojson (x : list_users_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_user_results_to_yojson x.max_results);
      ("CollectionId", Some (collection_id_to_yojson x.collection_id));
    ]

let list_tags_for_resource_request_to_yojson (x : list_tags_for_resource_request) =
  assoc_to_yojson [ ("ResourceArn", Some (resource_arn_to_yojson x.resource_arn)) ]

let max_results_to_yojson = int_to_yojson

let list_stream_processors_request_to_yojson (x : list_stream_processors_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson pagination_token_to_yojson x.next_token);
    ]

let extended_pagination_token_to_yojson = string_to_yojson
let list_project_policies_page_size_to_yojson = int_to_yojson

let list_project_policies_request_to_yojson (x : list_project_policies_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson list_project_policies_page_size_to_yojson x.max_results);
      ("NextToken", option_to_yojson extended_pagination_token_to_yojson x.next_token);
      ("ProjectArn", Some (project_arn_to_yojson x.project_arn));
    ]

let list_media_analysis_jobs_page_size_to_yojson = int_to_yojson

let list_media_analysis_jobs_request_to_yojson (x : list_media_analysis_jobs_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson list_media_analysis_jobs_page_size_to_yojson x.max_results);
      ("NextToken", option_to_yojson extended_pagination_token_to_yojson x.next_token);
    ]

let page_size_to_yojson = int_to_yojson
let face_id_list_to_yojson tree = list_to_yojson face_id_to_yojson tree

let list_faces_request_to_yojson (x : list_faces_request) =
  assoc_to_yojson
    [
      ("FaceIds", option_to_yojson face_id_list_to_yojson x.face_ids);
      ("UserId", option_to_yojson user_id_to_yojson x.user_id);
      ("MaxResults", option_to_yojson page_size_to_yojson x.max_results);
      ("NextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("CollectionId", Some (collection_id_to_yojson x.collection_id));
    ]

let dataset_label_to_yojson = string_to_yojson
let list_dataset_labels_page_size_to_yojson = int_to_yojson

let list_dataset_labels_request_to_yojson (x : list_dataset_labels_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson list_dataset_labels_page_size_to_yojson x.max_results);
      ("NextToken", option_to_yojson extended_pagination_token_to_yojson x.next_token);
      ("DatasetArn", Some (dataset_arn_to_yojson x.dataset_arn));
    ]

let dataset_labels_to_yojson tree = list_to_yojson dataset_label_to_yojson tree
let is_labeled_to_yojson = bool_to_yojson
let query_string_to_yojson = string_to_yojson
let has_errors_to_yojson = bool_to_yojson
let list_dataset_entries_page_size_to_yojson = int_to_yojson

let list_dataset_entries_request_to_yojson (x : list_dataset_entries_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson list_dataset_entries_page_size_to_yojson x.max_results);
      ("NextToken", option_to_yojson extended_pagination_token_to_yojson x.next_token);
      ("HasErrors", option_to_yojson has_errors_to_yojson x.has_errors);
      ("SourceRefContains", option_to_yojson query_string_to_yojson x.source_ref_contains);
      ("Labeled", option_to_yojson is_labeled_to_yojson x.labeled);
      ("ContainsLabels", option_to_yojson dataset_labels_to_yojson x.contains_labels);
      ("DatasetArn", Some (dataset_arn_to_yojson x.dataset_arn));
    ]

let list_collections_request_to_yojson (x : list_collections_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson page_size_to_yojson x.max_results);
      ("NextToken", option_to_yojson pagination_token_to_yojson x.next_token);
    ]

let attribute_to_yojson (x : attribute) =
  match x with
  | SUNGLASSES -> `String "SUNGLASSES"
  | SMILE -> `String "SMILE"
  | FACE_OCCLUDED -> `String "FACE_OCCLUDED"
  | MUSTACHE -> `String "MUSTACHE"
  | MOUTH_OPEN -> `String "MOUTH_OPEN"
  | GENDER -> `String "GENDER"
  | EYES_OPEN -> `String "EYES_OPEN"
  | EYEGLASSES -> `String "EYEGLASSES"
  | EYE_DIRECTION -> `String "EYE_DIRECTION"
  | EMOTIONS -> `String "EMOTIONS"
  | BEARD -> `String "BEARD"
  | AGE_RANGE -> `String "AGE_RANGE"
  | ALL -> `String "ALL"
  | DEFAULT -> `String "DEFAULT"
  | Unknown_value v -> `String v

let attributes_to_yojson tree = list_to_yojson attribute_to_yojson tree
let max_faces_to_index_to_yojson = int_to_yojson

let index_faces_request_to_yojson (x : index_faces_request) =
  assoc_to_yojson
    [
      ("QualityFilter", option_to_yojson quality_filter_to_yojson x.quality_filter);
      ("MaxFaces", option_to_yojson max_faces_to_index_to_yojson x.max_faces);
      ("DetectionAttributes", option_to_yojson attributes_to_yojson x.detection_attributes);
      ("ExternalImageId", option_to_yojson external_image_id_to_yojson x.external_image_id);
      ("Image", Some (image_to_yojson x.image));
      ("CollectionId", Some (collection_id_to_yojson x.collection_id));
    ]

let get_text_detection_request_to_yojson (x : get_text_detection_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("JobId", Some (job_id_to_yojson x.job_id));
    ]

let get_segment_detection_request_to_yojson (x : get_segment_detection_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("JobId", Some (job_id_to_yojson x.job_id));
    ]

let person_tracking_sort_by_to_yojson (x : person_tracking_sort_by) =
  match x with
  | TIMESTAMP -> `String "TIMESTAMP"
  | INDEX -> `String "INDEX"
  | Unknown_value v -> `String v

let get_person_tracking_request_to_yojson (x : get_person_tracking_request) =
  assoc_to_yojson
    [
      ("SortBy", option_to_yojson person_tracking_sort_by_to_yojson x.sort_by);
      ("NextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("JobId", Some (job_id_to_yojson x.job_id));
    ]

let get_media_analysis_job_request_to_yojson (x : get_media_analysis_job_request) =
  assoc_to_yojson [ ("JobId", Some (media_analysis_job_id_to_yojson x.job_id)) ]

let label_detection_sort_by_to_yojson (x : label_detection_sort_by) =
  match x with
  | TIMESTAMP -> `String "TIMESTAMP"
  | NAME -> `String "NAME"
  | Unknown_value v -> `String v

let label_detection_aggregate_by_to_yojson (x : label_detection_aggregate_by) =
  match x with
  | SEGMENTS -> `String "SEGMENTS"
  | TIMESTAMPS -> `String "TIMESTAMPS"
  | Unknown_value v -> `String v

let get_label_detection_request_to_yojson (x : get_label_detection_request) =
  assoc_to_yojson
    [
      ("AggregateBy", option_to_yojson label_detection_aggregate_by_to_yojson x.aggregate_by);
      ("SortBy", option_to_yojson label_detection_sort_by_to_yojson x.sort_by);
      ("NextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("JobId", Some (job_id_to_yojson x.job_id));
    ]

let face_search_sort_by_to_yojson (x : face_search_sort_by) =
  match x with
  | TIMESTAMP -> `String "TIMESTAMP"
  | INDEX -> `String "INDEX"
  | Unknown_value v -> `String v

let get_face_search_request_to_yojson (x : get_face_search_request) =
  assoc_to_yojson
    [
      ("SortBy", option_to_yojson face_search_sort_by_to_yojson x.sort_by);
      ("NextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("JobId", Some (job_id_to_yojson x.job_id));
    ]

let liveness_session_id_to_yojson = string_to_yojson

let challenge_type_to_yojson (x : challenge_type) =
  match x with
  | FACE_MOVEMENT_CHALLENGE -> `String "FaceMovementChallenge"
  | FACE_MOVEMENT_AND_LIGHT_CHALLENGE -> `String "FaceMovementAndLightChallenge"
  | Unknown_value v -> `String v

let get_face_liveness_session_results_request_to_yojson
    (x : get_face_liveness_session_results_request) =
  assoc_to_yojson [ ("SessionId", Some (liveness_session_id_to_yojson x.session_id)) ]

let get_face_detection_request_to_yojson (x : get_face_detection_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("JobId", Some (job_id_to_yojson x.job_id));
    ]

let content_moderation_sort_by_to_yojson (x : content_moderation_sort_by) =
  match x with
  | TIMESTAMP -> `String "TIMESTAMP"
  | NAME -> `String "NAME"
  | Unknown_value v -> `String v

let content_moderation_aggregate_by_to_yojson (x : content_moderation_aggregate_by) =
  match x with
  | SEGMENTS -> `String "SEGMENTS"
  | TIMESTAMPS -> `String "TIMESTAMPS"
  | Unknown_value v -> `String v

let get_content_moderation_request_to_yojson (x : get_content_moderation_request) =
  assoc_to_yojson
    [
      ("AggregateBy", option_to_yojson content_moderation_aggregate_by_to_yojson x.aggregate_by);
      ("SortBy", option_to_yojson content_moderation_sort_by_to_yojson x.sort_by);
      ("NextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("JobId", Some (job_id_to_yojson x.job_id));
    ]

let celebrity_recognition_sort_by_to_yojson (x : celebrity_recognition_sort_by) =
  match x with
  | TIMESTAMP -> `String "TIMESTAMP"
  | ID -> `String "ID"
  | Unknown_value v -> `String v

let get_celebrity_recognition_request_to_yojson (x : get_celebrity_recognition_request) =
  assoc_to_yojson
    [
      ("SortBy", option_to_yojson celebrity_recognition_sort_by_to_yojson x.sort_by);
      ("NextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("JobId", Some (job_id_to_yojson x.job_id));
    ]

let get_celebrity_info_request_to_yojson (x : get_celebrity_info_request) =
  assoc_to_yojson [ ("Id", Some (rekognition_unique_id_to_yojson x.id)) ]

let distribute_dataset_to_yojson (x : distribute_dataset) =
  assoc_to_yojson [ ("Arn", Some (dataset_arn_to_yojson x.arn)) ]

let distribute_dataset_metadata_list_to_yojson tree =
  list_to_yojson distribute_dataset_to_yojson tree

let distribute_dataset_entries_request_to_yojson (x : distribute_dataset_entries_request) =
  assoc_to_yojson [ ("Datasets", Some (distribute_dataset_metadata_list_to_yojson x.datasets)) ]

let disassociate_faces_request_to_yojson (x : disassociate_faces_request) =
  assoc_to_yojson
    [
      ("FaceIds", Some (user_face_id_list_to_yojson x.face_ids));
      ( "ClientRequestToken",
        Some
          (client_request_token_to_yojson
             (match x.client_request_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ()))
      );
      ("UserId", Some (user_id_to_yojson x.user_id));
      ("CollectionId", Some (collection_id_to_yojson x.collection_id));
    ]

let detect_text_filters_to_yojson (x : detect_text_filters) =
  assoc_to_yojson
    [
      ("RegionsOfInterest", option_to_yojson regions_of_interest_to_yojson x.regions_of_interest);
      ("WordFilter", option_to_yojson detection_filter_to_yojson x.word_filter);
    ]

let detect_text_request_to_yojson (x : detect_text_request) =
  assoc_to_yojson
    [
      ("Filters", option_to_yojson detect_text_filters_to_yojson x.filters);
      ("Image", Some (image_to_yojson x.image));
    ]

let protective_equipment_type_to_yojson (x : protective_equipment_type) =
  match x with
  | HEAD_COVER -> `String "HEAD_COVER"
  | HAND_COVER -> `String "HAND_COVER"
  | FACE_COVER -> `String "FACE_COVER"
  | Unknown_value v -> `String v

let protective_equipment_types_to_yojson tree =
  list_to_yojson protective_equipment_type_to_yojson tree

let protective_equipment_summarization_attributes_to_yojson
    (x : protective_equipment_summarization_attributes) =
  assoc_to_yojson
    [
      ( "RequiredEquipmentTypes",
        Some (protective_equipment_types_to_yojson x.required_equipment_types) );
      ("MinConfidence", Some (percent_to_yojson x.min_confidence));
    ]

let detect_protective_equipment_request_to_yojson (x : detect_protective_equipment_request) =
  assoc_to_yojson
    [
      ( "SummarizationAttributes",
        option_to_yojson protective_equipment_summarization_attributes_to_yojson
          x.summarization_attributes );
      ("Image", Some (image_to_yojson x.image));
    ]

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

let detect_moderation_labels_request_to_yojson (x : detect_moderation_labels_request) =
  assoc_to_yojson
    [
      ("ProjectVersion", option_to_yojson project_version_id_to_yojson x.project_version);
      ("HumanLoopConfig", option_to_yojson human_loop_config_to_yojson x.human_loop_config);
      ("MinConfidence", option_to_yojson percent_to_yojson x.min_confidence);
      ("Image", Some (image_to_yojson x.image));
    ]

let detect_labels_feature_name_to_yojson (x : detect_labels_feature_name) =
  match x with
  | IMAGE_PROPERTIES -> `String "IMAGE_PROPERTIES"
  | GENERAL_LABELS -> `String "GENERAL_LABELS"
  | Unknown_value v -> `String v

let detect_labels_feature_list_to_yojson tree =
  list_to_yojson detect_labels_feature_name_to_yojson tree

let detect_labels_max_dominant_colors_to_yojson = int_to_yojson

let detect_labels_image_properties_settings_to_yojson (x : detect_labels_image_properties_settings)
    =
  assoc_to_yojson
    [
      ( "MaxDominantColors",
        option_to_yojson detect_labels_max_dominant_colors_to_yojson x.max_dominant_colors );
    ]

let detect_labels_settings_to_yojson (x : detect_labels_settings) =
  assoc_to_yojson
    [
      ( "ImageProperties",
        option_to_yojson detect_labels_image_properties_settings_to_yojson x.image_properties );
      ("GeneralLabels", option_to_yojson general_labels_settings_to_yojson x.general_labels);
    ]

let detect_labels_request_to_yojson (x : detect_labels_request) =
  assoc_to_yojson
    [
      ("Settings", option_to_yojson detect_labels_settings_to_yojson x.settings);
      ("Features", option_to_yojson detect_labels_feature_list_to_yojson x.features);
      ("MinConfidence", option_to_yojson percent_to_yojson x.min_confidence);
      ("MaxLabels", option_to_yojson u_integer_to_yojson x.max_labels);
      ("Image", Some (image_to_yojson x.image));
    ]

let detect_faces_request_to_yojson (x : detect_faces_request) =
  assoc_to_yojson
    [
      ("Attributes", option_to_yojson attributes_to_yojson x.attributes);
      ("Image", Some (image_to_yojson x.image));
    ]

let detect_custom_labels_request_to_yojson (x : detect_custom_labels_request) =
  assoc_to_yojson
    [
      ("MinConfidence", option_to_yojson percent_to_yojson x.min_confidence);
      ("MaxResults", option_to_yojson u_integer_to_yojson x.max_results);
      ("Image", Some (image_to_yojson x.image));
      ("ProjectVersionArn", Some (project_version_arn_to_yojson x.project_version_arn));
    ]

let describe_stream_processor_request_to_yojson (x : describe_stream_processor_request) =
  assoc_to_yojson [ ("Name", Some (stream_processor_name_to_yojson x.name)) ]

let output_config_to_yojson (x : output_config) =
  assoc_to_yojson
    [
      ("S3KeyPrefix", option_to_yojson s3_key_prefix_to_yojson x.s3_key_prefix);
      ("S3Bucket", option_to_yojson s3_bucket_to_yojson x.s3_bucket);
    ]

let customization_feature_to_yojson (x : customization_feature) =
  match x with
  | CUSTOM_LABELS -> `String "CUSTOM_LABELS"
  | CONTENT_MODERATION -> `String "CONTENT_MODERATION"
  | Unknown_value v -> `String v

let customization_feature_content_moderation_config_to_yojson
    (x : customization_feature_content_moderation_config) =
  assoc_to_yojson
    [ ("ConfidenceThreshold", option_to_yojson percent_to_yojson x.confidence_threshold) ]

let customization_feature_config_to_yojson (x : customization_feature_config) =
  assoc_to_yojson
    [
      ( "ContentModeration",
        option_to_yojson customization_feature_content_moderation_config_to_yojson
          x.content_moderation );
    ]

let project_versions_page_size_to_yojson = int_to_yojson

let describe_project_versions_request_to_yojson (x : describe_project_versions_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson project_versions_page_size_to_yojson x.max_results);
      ("NextToken", option_to_yojson extended_pagination_token_to_yojson x.next_token);
      ("VersionNames", option_to_yojson version_names_to_yojson x.version_names);
      ("ProjectArn", Some (project_arn_to_yojson x.project_arn));
    ]

let dataset_type_to_yojson (x : dataset_type) =
  match x with TEST -> `String "TEST" | TRAIN -> `String "TRAIN" | Unknown_value v -> `String v

let project_auto_update_to_yojson (x : project_auto_update) =
  match x with
  | DISABLED -> `String "DISABLED"
  | ENABLED -> `String "ENABLED"
  | Unknown_value v -> `String v

let projects_page_size_to_yojson = int_to_yojson
let project_name_to_yojson = string_to_yojson
let project_names_to_yojson tree = list_to_yojson project_name_to_yojson tree
let customization_features_to_yojson tree = list_to_yojson customization_feature_to_yojson tree

let describe_projects_request_to_yojson (x : describe_projects_request) =
  assoc_to_yojson
    [
      ("Features", option_to_yojson customization_features_to_yojson x.features);
      ("ProjectNames", option_to_yojson project_names_to_yojson x.project_names);
      ("MaxResults", option_to_yojson projects_page_size_to_yojson x.max_results);
      ("NextToken", option_to_yojson extended_pagination_token_to_yojson x.next_token);
    ]

let describe_dataset_request_to_yojson (x : describe_dataset_request) =
  assoc_to_yojson [ ("DatasetArn", Some (dataset_arn_to_yojson x.dataset_arn)) ]

let describe_collection_request_to_yojson (x : describe_collection_request) =
  assoc_to_yojson [ ("CollectionId", Some (collection_id_to_yojson x.collection_id)) ]

let delete_user_request_to_yojson (x : delete_user_request) =
  assoc_to_yojson
    [
      ( "ClientRequestToken",
        Some
          (client_request_token_to_yojson
             (match x.client_request_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ()))
      );
      ("UserId", Some (user_id_to_yojson x.user_id));
      ("CollectionId", Some (collection_id_to_yojson x.collection_id));
    ]

let delete_stream_processor_request_to_yojson (x : delete_stream_processor_request) =
  assoc_to_yojson [ ("Name", Some (stream_processor_name_to_yojson x.name)) ]

let delete_project_version_request_to_yojson (x : delete_project_version_request) =
  assoc_to_yojson
    [ ("ProjectVersionArn", Some (project_version_arn_to_yojson x.project_version_arn)) ]

let delete_project_policy_request_to_yojson (x : delete_project_policy_request) =
  assoc_to_yojson
    [
      ( "PolicyRevisionId",
        option_to_yojson project_policy_revision_id_to_yojson x.policy_revision_id );
      ("PolicyName", Some (project_policy_name_to_yojson x.policy_name));
      ("ProjectArn", Some (project_arn_to_yojson x.project_arn));
    ]

let delete_project_request_to_yojson (x : delete_project_request) =
  assoc_to_yojson [ ("ProjectArn", Some (project_arn_to_yojson x.project_arn)) ]

let delete_faces_request_to_yojson (x : delete_faces_request) =
  assoc_to_yojson
    [
      ("FaceIds", Some (face_id_list_to_yojson x.face_ids));
      ("CollectionId", Some (collection_id_to_yojson x.collection_id));
    ]

let delete_dataset_request_to_yojson (x : delete_dataset_request) =
  assoc_to_yojson [ ("DatasetArn", Some (dataset_arn_to_yojson x.dataset_arn)) ]

let delete_collection_request_to_yojson (x : delete_collection_request) =
  assoc_to_yojson [ ("CollectionId", Some (collection_id_to_yojson x.collection_id)) ]

let create_user_request_to_yojson (x : create_user_request) =
  assoc_to_yojson
    [
      ( "ClientRequestToken",
        Some
          (client_request_token_to_yojson
             (match x.client_request_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ()))
      );
      ("UserId", Some (user_id_to_yojson x.user_id));
      ("CollectionId", Some (collection_id_to_yojson x.collection_id));
    ]

let create_stream_processor_request_to_yojson (x : create_stream_processor_request) =
  assoc_to_yojson
    [
      ( "DataSharingPreference",
        option_to_yojson stream_processor_data_sharing_preference_to_yojson
          x.data_sharing_preference );
      ("RegionsOfInterest", option_to_yojson regions_of_interest_to_yojson x.regions_of_interest);
      ("KmsKeyId", option_to_yojson kms_key_id_to_yojson x.kms_key_id);
      ( "NotificationChannel",
        option_to_yojson stream_processor_notification_channel_to_yojson x.notification_channel );
      ("Tags", option_to_yojson tag_map_to_yojson x.tags);
      ("RoleArn", Some (role_arn_to_yojson x.role_arn));
      ("Settings", Some (stream_processor_settings_to_yojson x.settings));
      ("Name", Some (stream_processor_name_to_yojson x.name));
      ("Output", Some (stream_processor_output_to_yojson x.output));
      ("Input", Some (stream_processor_input_to_yojson x.input));
    ]

let create_project_version_request_to_yojson (x : create_project_version_request) =
  assoc_to_yojson
    [
      ("FeatureConfig", option_to_yojson customization_feature_config_to_yojson x.feature_config);
      ("VersionDescription", option_to_yojson version_description_to_yojson x.version_description);
      ("KmsKeyId", option_to_yojson kms_key_id_to_yojson x.kms_key_id);
      ("Tags", option_to_yojson tag_map_to_yojson x.tags);
      ("TestingData", option_to_yojson testing_data_to_yojson x.testing_data);
      ("TrainingData", option_to_yojson training_data_to_yojson x.training_data);
      ("OutputConfig", Some (output_config_to_yojson x.output_config));
      ("VersionName", Some (version_name_to_yojson x.version_name));
      ("ProjectArn", Some (project_arn_to_yojson x.project_arn));
    ]

let create_project_request_to_yojson (x : create_project_request) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tag_map_to_yojson x.tags);
      ("AutoUpdate", option_to_yojson project_auto_update_to_yojson x.auto_update);
      ("Feature", option_to_yojson customization_feature_to_yojson x.feature);
      ("ProjectName", Some (project_name_to_yojson x.project_name));
    ]

let liveness_s3_key_prefix_to_yojson = string_to_yojson

let liveness_output_config_to_yojson (x : liveness_output_config) =
  assoc_to_yojson
    [
      ("S3KeyPrefix", option_to_yojson liveness_s3_key_prefix_to_yojson x.s3_key_prefix);
      ("S3Bucket", Some (s3_bucket_to_yojson x.s3_bucket));
    ]

let audit_images_limit_to_yojson = int_to_yojson

let challenge_preference_to_yojson (x : challenge_preference) =
  assoc_to_yojson
    [
      ("Versions", option_to_yojson versions_to_yojson x.versions);
      ("Type", Some (challenge_type_to_yojson x.type_));
    ]

let challenge_preferences_to_yojson tree = list_to_yojson challenge_preference_to_yojson tree

let create_face_liveness_session_request_settings_to_yojson
    (x : create_face_liveness_session_request_settings) =
  assoc_to_yojson
    [
      ( "ChallengePreferences",
        option_to_yojson challenge_preferences_to_yojson x.challenge_preferences );
      ("AuditImagesLimit", option_to_yojson audit_images_limit_to_yojson x.audit_images_limit);
      ("OutputConfig", option_to_yojson liveness_output_config_to_yojson x.output_config);
    ]

let create_face_liveness_session_request_to_yojson (x : create_face_liveness_session_request) =
  assoc_to_yojson
    [
      ("ClientRequestToken", option_to_yojson client_request_token_to_yojson x.client_request_token);
      ( "Settings",
        option_to_yojson create_face_liveness_session_request_settings_to_yojson x.settings );
      ("KmsKeyId", option_to_yojson kms_key_id_to_yojson x.kms_key_id);
    ]

let dataset_source_to_yojson (x : dataset_source) =
  assoc_to_yojson
    [
      ("DatasetArn", option_to_yojson dataset_arn_to_yojson x.dataset_arn);
      ( "GroundTruthManifest",
        option_to_yojson ground_truth_manifest_to_yojson x.ground_truth_manifest );
    ]

let create_dataset_request_to_yojson (x : create_dataset_request) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tag_map_to_yojson x.tags);
      ("ProjectArn", Some (project_arn_to_yojson x.project_arn));
      ("DatasetType", Some (dataset_type_to_yojson x.dataset_type));
      ("DatasetSource", option_to_yojson dataset_source_to_yojson x.dataset_source);
    ]

let create_collection_request_to_yojson (x : create_collection_request) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tag_map_to_yojson x.tags);
      ("CollectionId", Some (collection_id_to_yojson x.collection_id));
    ]

let copy_project_version_request_to_yojson (x : copy_project_version_request) =
  assoc_to_yojson
    [
      ("KmsKeyId", option_to_yojson kms_key_id_to_yojson x.kms_key_id);
      ("Tags", option_to_yojson tag_map_to_yojson x.tags);
      ("OutputConfig", Some (output_config_to_yojson x.output_config));
      ("VersionName", Some (version_name_to_yojson x.version_name));
      ("DestinationProjectArn", Some (project_arn_to_yojson x.destination_project_arn));
      ("SourceProjectVersionArn", Some (project_version_arn_to_yojson x.source_project_version_arn));
      ("SourceProjectArn", Some (project_arn_to_yojson x.source_project_arn));
    ]

let compare_faces_request_to_yojson (x : compare_faces_request) =
  assoc_to_yojson
    [
      ("QualityFilter", option_to_yojson quality_filter_to_yojson x.quality_filter);
      ("SimilarityThreshold", option_to_yojson percent_to_yojson x.similarity_threshold);
      ("TargetImage", Some (image_to_yojson x.target_image));
      ("SourceImage", Some (image_to_yojson x.source_image));
    ]

let associate_faces_request_to_yojson (x : associate_faces_request) =
  assoc_to_yojson
    [
      ( "ClientRequestToken",
        Some
          (client_request_token_to_yojson
             (match x.client_request_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ()))
      );
      ("UserMatchThreshold", option_to_yojson percent_to_yojson x.user_match_threshold);
      ("FaceIds", Some (user_face_id_list_to_yojson x.face_ids));
      ("UserId", Some (user_id_to_yojson x.user_id));
      ("CollectionId", Some (collection_id_to_yojson x.collection_id));
    ]
