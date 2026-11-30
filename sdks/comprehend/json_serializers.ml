open Smaws_Lib.Json.SerializeHelpers
open Types

let string__to_yojson = string_to_yojson
let security_group_id_to_yojson = string_to_yojson
let security_group_ids_to_yojson tree = list_to_yojson security_group_id_to_yojson tree
let subnet_id_to_yojson = string_to_yojson
let subnets_to_yojson tree = list_to_yojson subnet_id_to_yojson tree

let vpc_config_to_yojson (x : vpc_config) =
  assoc_to_yojson
    [
      ("Subnets", Some (subnets_to_yojson x.subnets));
      ("SecurityGroupIds", Some (security_group_ids_to_yojson x.security_group_ids));
    ]

let version_name_to_yojson = string_to_yojson
let comprehend_flywheel_arn_to_yojson = string_to_yojson
let comprehend_model_arn_to_yojson = string_to_yojson
let iam_role_arn_to_yojson = string_to_yojson

let language_code_to_yojson (x : language_code) =
  match x with
  | ZH_TW -> `String "zh-TW"
  | ZH -> `String "zh"
  | KO -> `String "ko"
  | JA -> `String "ja"
  | HI -> `String "hi"
  | AR -> `String "ar"
  | PT -> `String "pt"
  | IT -> `String "it"
  | DE -> `String "de"
  | FR -> `String "fr"
  | ES -> `String "es"
  | EN -> `String "en"
  | Unknown_value v -> `String v

let document_classifier_mode_to_yojson (x : document_classifier_mode) =
  match x with
  | MULTI_LABEL -> `String "MULTI_LABEL"
  | MULTI_CLASS -> `String "MULTI_CLASS"
  | Unknown_value v -> `String v

let label_list_item_to_yojson = string_to_yojson
let labels_list_to_yojson tree = list_to_yojson label_list_item_to_yojson tree

let document_classification_config_to_yojson (x : document_classification_config) =
  assoc_to_yojson
    [
      ("Labels", option_to_yojson labels_list_to_yojson x.labels);
      ("Mode", Some (document_classifier_mode_to_yojson x.mode));
    ]

let entity_type_name_to_yojson = string_to_yojson

let entity_types_list_item_to_yojson (x : entity_types_list_item) =
  assoc_to_yojson [ ("Type", Some (entity_type_name_to_yojson x.type_)) ]

let entity_types_list_to_yojson tree = list_to_yojson entity_types_list_item_to_yojson tree

let entity_recognition_config_to_yojson (x : entity_recognition_config) =
  assoc_to_yojson [ ("EntityTypes", Some (entity_types_list_to_yojson x.entity_types)) ]

let task_config_to_yojson (x : task_config) =
  assoc_to_yojson
    [
      ( "EntityRecognitionConfig",
        option_to_yojson entity_recognition_config_to_yojson x.entity_recognition_config );
      ( "DocumentClassificationConfig",
        option_to_yojson document_classification_config_to_yojson x.document_classification_config
      );
      ("LanguageCode", Some (language_code_to_yojson x.language_code));
    ]

let s3_uri_to_yojson = string_to_yojson
let kms_key_id_to_yojson = string_to_yojson

let data_security_config_to_yojson (x : data_security_config) =
  assoc_to_yojson
    [
      ("VpcConfig", option_to_yojson vpc_config_to_yojson x.vpc_config);
      ("DataLakeKmsKeyId", option_to_yojson kms_key_id_to_yojson x.data_lake_kms_key_id);
      ("VolumeKmsKeyId", option_to_yojson kms_key_id_to_yojson x.volume_kms_key_id);
      ("ModelKmsKeyId", option_to_yojson kms_key_id_to_yojson x.model_kms_key_id);
    ]

let flywheel_status_to_yojson (x : flywheel_status) =
  match x with
  | FAILED -> `String "FAILED"
  | DELETING -> `String "DELETING"
  | UPDATING -> `String "UPDATING"
  | ACTIVE -> `String "ACTIVE"
  | CREATING -> `String "CREATING"
  | Unknown_value v -> `String v

let model_type_to_yojson (x : model_type) =
  match x with
  | ENTITY_RECOGNIZER -> `String "ENTITY_RECOGNIZER"
  | DOCUMENT_CLASSIFIER -> `String "DOCUMENT_CLASSIFIER"
  | Unknown_value v -> `String v

let timestamp_to_yojson = timestamp_epoch_seconds_to_yojson
let flywheel_iteration_id_to_yojson = string_to_yojson

let update_data_security_config_to_yojson (x : update_data_security_config) =
  assoc_to_yojson
    [
      ("VpcConfig", option_to_yojson vpc_config_to_yojson x.vpc_config);
      ("VolumeKmsKeyId", option_to_yojson kms_key_id_to_yojson x.volume_kms_key_id);
      ("ModelKmsKeyId", option_to_yojson kms_key_id_to_yojson x.model_kms_key_id);
    ]

let update_flywheel_request_to_yojson (x : update_flywheel_request) =
  assoc_to_yojson
    [
      ( "DataSecurityConfig",
        option_to_yojson update_data_security_config_to_yojson x.data_security_config );
      ("DataAccessRoleArn", option_to_yojson iam_role_arn_to_yojson x.data_access_role_arn);
      ("ActiveModelArn", option_to_yojson comprehend_model_arn_to_yojson x.active_model_arn);
      ("FlywheelArn", Some (comprehend_flywheel_arn_to_yojson x.flywheel_arn));
    ]

let comprehend_endpoint_arn_to_yojson = string_to_yojson
let inference_units_integer_to_yojson = int_to_yojson

let update_endpoint_request_to_yojson (x : update_endpoint_request) =
  assoc_to_yojson
    [
      ("FlywheelArn", option_to_yojson comprehend_flywheel_arn_to_yojson x.flywheel_arn);
      ( "DesiredDataAccessRoleArn",
        option_to_yojson iam_role_arn_to_yojson x.desired_data_access_role_arn );
      ( "DesiredInferenceUnits",
        option_to_yojson inference_units_integer_to_yojson x.desired_inference_units );
      ("DesiredModelArn", option_to_yojson comprehend_model_arn_to_yojson x.desired_model_arn);
      ("EndpointArn", Some (comprehend_endpoint_arn_to_yojson x.endpoint_arn));
    ]

let comprehend_arn_to_yojson = string_to_yojson
let tag_key_to_yojson = string_to_yojson
let tag_key_list_to_yojson tree = list_to_yojson tag_key_to_yojson tree

let untag_resource_request_to_yojson (x : untag_resource_request) =
  assoc_to_yojson
    [
      ("TagKeys", Some (tag_key_list_to_yojson x.tag_keys));
      ("ResourceArn", Some (comprehend_arn_to_yojson x.resource_arn));
    ]

let job_id_to_yojson = string_to_yojson
let job_name_to_yojson = string_to_yojson

let job_status_to_yojson (x : job_status) =
  match x with
  | STOPPED -> `String "STOPPED"
  | STOP_REQUESTED -> `String "STOP_REQUESTED"
  | FAILED -> `String "FAILED"
  | COMPLETED -> `String "COMPLETED"
  | IN_PROGRESS -> `String "IN_PROGRESS"
  | SUBMITTED -> `String "SUBMITTED"
  | Unknown_value v -> `String v

let input_format_to_yojson (x : input_format) =
  match x with
  | ONE_DOC_PER_LINE -> `String "ONE_DOC_PER_LINE"
  | ONE_DOC_PER_FILE -> `String "ONE_DOC_PER_FILE"
  | Unknown_value v -> `String v

let document_read_action_to_yojson (x : document_read_action) =
  match x with
  | TEXTRACT_ANALYZE_DOCUMENT -> `String "TEXTRACT_ANALYZE_DOCUMENT"
  | TEXTRACT_DETECT_DOCUMENT_TEXT -> `String "TEXTRACT_DETECT_DOCUMENT_TEXT"
  | Unknown_value v -> `String v

let document_read_mode_to_yojson (x : document_read_mode) =
  match x with
  | FORCE_DOCUMENT_READ_ACTION -> `String "FORCE_DOCUMENT_READ_ACTION"
  | SERVICE_DEFAULT -> `String "SERVICE_DEFAULT"
  | Unknown_value v -> `String v

let document_read_feature_types_to_yojson (x : document_read_feature_types) =
  match x with
  | FORMS -> `String "FORMS"
  | TABLES -> `String "TABLES"
  | Unknown_value v -> `String v

let list_of_document_read_feature_types_to_yojson tree =
  list_to_yojson document_read_feature_types_to_yojson tree

let document_reader_config_to_yojson (x : document_reader_config) =
  assoc_to_yojson
    [
      ( "FeatureTypes",
        option_to_yojson list_of_document_read_feature_types_to_yojson x.feature_types );
      ("DocumentReadMode", option_to_yojson document_read_mode_to_yojson x.document_read_mode);
      ("DocumentReadAction", Some (document_read_action_to_yojson x.document_read_action));
    ]

let input_data_config_to_yojson (x : input_data_config) =
  assoc_to_yojson
    [
      ( "DocumentReaderConfig",
        option_to_yojson document_reader_config_to_yojson x.document_reader_config );
      ("InputFormat", option_to_yojson input_format_to_yojson x.input_format);
      ("S3Uri", Some (s3_uri_to_yojson x.s3_uri));
    ]

let output_data_config_to_yojson (x : output_data_config) =
  assoc_to_yojson
    [
      ("KmsKeyId", option_to_yojson kms_key_id_to_yojson x.kms_key_id);
      ("S3Uri", Some (s3_uri_to_yojson x.s3_uri));
    ]

let topics_detection_job_filter_to_yojson (x : topics_detection_job_filter) =
  assoc_to_yojson
    [
      ("SubmitTimeAfter", option_to_yojson timestamp_to_yojson x.submit_time_after);
      ("SubmitTimeBefore", option_to_yojson timestamp_to_yojson x.submit_time_before);
      ("JobStatus", option_to_yojson job_status_to_yojson x.job_status);
      ("JobName", option_to_yojson job_name_to_yojson x.job_name);
    ]

let customer_input_string_to_yojson = string_to_yojson

let text_segment_to_yojson (x : text_segment) =
  assoc_to_yojson [ ("Text", Some (customer_input_string_to_yojson x.text)) ]

let targeted_sentiment_detection_job_filter_to_yojson (x : targeted_sentiment_detection_job_filter)
    =
  assoc_to_yojson
    [
      ("SubmitTimeAfter", option_to_yojson timestamp_to_yojson x.submit_time_after);
      ("SubmitTimeBefore", option_to_yojson timestamp_to_yojson x.submit_time_before);
      ("JobStatus", option_to_yojson job_status_to_yojson x.job_status);
      ("JobName", option_to_yojson job_name_to_yojson x.job_name);
    ]

let event_type_string_to_yojson = string_to_yojson
let target_event_types_to_yojson tree = list_to_yojson event_type_string_to_yojson tree
let tag_value_to_yojson = string_to_yojson

let tag_to_yojson (x : tag) =
  assoc_to_yojson
    [
      ("Value", option_to_yojson tag_value_to_yojson x.value);
      ("Key", Some (tag_key_to_yojson x.key));
    ]

let tag_list_to_yojson tree = list_to_yojson tag_to_yojson tree

let tag_resource_request_to_yojson (x : tag_resource_request) =
  assoc_to_yojson
    [
      ("Tags", Some (tag_list_to_yojson x.tags));
      ("ResourceArn", Some (comprehend_arn_to_yojson x.resource_arn));
    ]

let syntax_language_code_to_yojson (x : syntax_language_code) =
  match x with
  | PT -> `String "pt"
  | IT -> `String "it"
  | DE -> `String "de"
  | FR -> `String "fr"
  | ES -> `String "es"
  | EN -> `String "en"
  | Unknown_value v -> `String v

let entity_recognizer_arn_to_yojson = string_to_yojson

let stop_training_entity_recognizer_request_to_yojson (x : stop_training_entity_recognizer_request)
    =
  assoc_to_yojson
    [ ("EntityRecognizerArn", Some (entity_recognizer_arn_to_yojson x.entity_recognizer_arn)) ]

let document_classifier_arn_to_yojson = string_to_yojson

let stop_training_document_classifier_request_to_yojson
    (x : stop_training_document_classifier_request) =
  assoc_to_yojson
    [
      ("DocumentClassifierArn", Some (document_classifier_arn_to_yojson x.document_classifier_arn));
    ]

let stop_targeted_sentiment_detection_job_request_to_yojson
    (x : stop_targeted_sentiment_detection_job_request) =
  assoc_to_yojson [ ("JobId", Some (job_id_to_yojson x.job_id)) ]

let stop_sentiment_detection_job_request_to_yojson (x : stop_sentiment_detection_job_request) =
  assoc_to_yojson [ ("JobId", Some (job_id_to_yojson x.job_id)) ]

let stop_pii_entities_detection_job_request_to_yojson (x : stop_pii_entities_detection_job_request)
    =
  assoc_to_yojson [ ("JobId", Some (job_id_to_yojson x.job_id)) ]

let stop_key_phrases_detection_job_request_to_yojson (x : stop_key_phrases_detection_job_request) =
  assoc_to_yojson [ ("JobId", Some (job_id_to_yojson x.job_id)) ]

let stop_events_detection_job_request_to_yojson (x : stop_events_detection_job_request) =
  assoc_to_yojson [ ("JobId", Some (job_id_to_yojson x.job_id)) ]

let stop_entities_detection_job_request_to_yojson (x : stop_entities_detection_job_request) =
  assoc_to_yojson [ ("JobId", Some (job_id_to_yojson x.job_id)) ]

let stop_dominant_language_detection_job_request_to_yojson
    (x : stop_dominant_language_detection_job_request) =
  assoc_to_yojson [ ("JobId", Some (job_id_to_yojson x.job_id)) ]

let number_of_topics_integer_to_yojson = int_to_yojson
let client_request_token_string_to_yojson = string_to_yojson

let start_topics_detection_job_request_to_yojson (x : start_topics_detection_job_request) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ("VpcConfig", option_to_yojson vpc_config_to_yojson x.vpc_config);
      ("VolumeKmsKeyId", option_to_yojson kms_key_id_to_yojson x.volume_kms_key_id);
      ( "ClientRequestToken",
        Some
          (client_request_token_string_to_yojson
             (match x.client_request_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ()))
      );
      ("NumberOfTopics", option_to_yojson number_of_topics_integer_to_yojson x.number_of_topics);
      ("JobName", option_to_yojson job_name_to_yojson x.job_name);
      ("DataAccessRoleArn", Some (iam_role_arn_to_yojson x.data_access_role_arn));
      ("OutputDataConfig", Some (output_data_config_to_yojson x.output_data_config));
      ("InputDataConfig", Some (input_data_config_to_yojson x.input_data_config));
    ]

let start_targeted_sentiment_detection_job_request_to_yojson
    (x : start_targeted_sentiment_detection_job_request) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ("VpcConfig", option_to_yojson vpc_config_to_yojson x.vpc_config);
      ("VolumeKmsKeyId", option_to_yojson kms_key_id_to_yojson x.volume_kms_key_id);
      ( "ClientRequestToken",
        Some
          (client_request_token_string_to_yojson
             (match x.client_request_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ()))
      );
      ("LanguageCode", Some (language_code_to_yojson x.language_code));
      ("JobName", option_to_yojson job_name_to_yojson x.job_name);
      ("DataAccessRoleArn", Some (iam_role_arn_to_yojson x.data_access_role_arn));
      ("OutputDataConfig", Some (output_data_config_to_yojson x.output_data_config));
      ("InputDataConfig", Some (input_data_config_to_yojson x.input_data_config));
    ]

let start_sentiment_detection_job_request_to_yojson (x : start_sentiment_detection_job_request) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ("VpcConfig", option_to_yojson vpc_config_to_yojson x.vpc_config);
      ("VolumeKmsKeyId", option_to_yojson kms_key_id_to_yojson x.volume_kms_key_id);
      ( "ClientRequestToken",
        Some
          (client_request_token_string_to_yojson
             (match x.client_request_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ()))
      );
      ("LanguageCode", Some (language_code_to_yojson x.language_code));
      ("JobName", option_to_yojson job_name_to_yojson x.job_name);
      ("DataAccessRoleArn", Some (iam_role_arn_to_yojson x.data_access_role_arn));
      ("OutputDataConfig", Some (output_data_config_to_yojson x.output_data_config));
      ("InputDataConfig", Some (input_data_config_to_yojson x.input_data_config));
    ]

let pii_entities_detection_mode_to_yojson (x : pii_entities_detection_mode) =
  match x with
  | ONLY_OFFSETS -> `String "ONLY_OFFSETS"
  | ONLY_REDACTION -> `String "ONLY_REDACTION"
  | Unknown_value v -> `String v

let pii_entity_type_to_yojson (x : pii_entity_type) =
  match x with
  | IN_VOTER_NUMBER -> `String "IN_VOTER_NUMBER"
  | IN_AADHAAR -> `String "IN_AADHAAR"
  | CA_HEALTH_NUMBER -> `String "CA_HEALTH_NUMBER"
  | UK_NATIONAL_HEALTH_SERVICE_NUMBER -> `String "UK_NATIONAL_HEALTH_SERVICE_NUMBER"
  | SWIFT_CODE -> `String "SWIFT_CODE"
  | INTERNATIONAL_BANK_ACCOUNT_NUMBER -> `String "INTERNATIONAL_BANK_ACCOUNT_NUMBER"
  | IN_NREGA -> `String "IN_NREGA"
  | IN_PERMANENT_ACCOUNT_NUMBER -> `String "IN_PERMANENT_ACCOUNT_NUMBER"
  | UK_UNIQUE_TAXPAYER_REFERENCE_NUMBER -> `String "UK_UNIQUE_TAXPAYER_REFERENCE_NUMBER"
  | US_INDIVIDUAL_TAX_IDENTIFICATION_NUMBER -> `String "US_INDIVIDUAL_TAX_IDENTIFICATION_NUMBER"
  | CA_SOCIAL_INSURANCE_NUMBER -> `String "CA_SOCIAL_INSURANCE_NUMBER"
  | UK_NATIONAL_INSURANCE_NUMBER -> `String "UK_NATIONAL_INSURANCE_NUMBER"
  | VEHICLE_IDENTIFICATION_NUMBER -> `String "VEHICLE_IDENTIFICATION_NUMBER"
  | LICENSE_PLATE -> `String "LICENSE_PLATE"
  | ALL -> `String "ALL"
  | MAC_ADDRESS -> `String "MAC_ADDRESS"
  | IP_ADDRESS -> `String "IP_ADDRESS"
  | AWS_SECRET_KEY -> `String "AWS_SECRET_KEY"
  | AWS_ACCESS_KEY -> `String "AWS_ACCESS_KEY"
  | PASSWORD -> `String "PASSWORD"
  | USERNAME -> `String "USERNAME"
  | AGE -> `String "AGE"
  | URL -> `String "URL"
  | DRIVER_ID -> `String "DRIVER_ID"
  | PASSPORT_NUMBER -> `String "PASSPORT_NUMBER"
  | DATE_TIME -> `String "DATE_TIME"
  | SSN -> `String "SSN"
  | PHONE -> `String "PHONE"
  | NAME -> `String "NAME"
  | ADDRESS -> `String "ADDRESS"
  | EMAIL -> `String "EMAIL"
  | PIN -> `String "PIN"
  | CREDIT_DEBIT_EXPIRY -> `String "CREDIT_DEBIT_EXPIRY"
  | CREDIT_DEBIT_CVV -> `String "CREDIT_DEBIT_CVV"
  | CREDIT_DEBIT_NUMBER -> `String "CREDIT_DEBIT_NUMBER"
  | BANK_ROUTING -> `String "BANK_ROUTING"
  | BANK_ACCOUNT_NUMBER -> `String "BANK_ACCOUNT_NUMBER"
  | Unknown_value v -> `String v

let list_of_pii_entity_types_to_yojson tree = list_to_yojson pii_entity_type_to_yojson tree

let pii_entities_detection_mask_mode_to_yojson (x : pii_entities_detection_mask_mode) =
  match x with
  | REPLACE_WITH_PII_ENTITY_TYPE -> `String "REPLACE_WITH_PII_ENTITY_TYPE"
  | MASK -> `String "MASK"
  | Unknown_value v -> `String v

let mask_character_to_yojson = string_to_yojson

let redaction_config_to_yojson (x : redaction_config) =
  assoc_to_yojson
    [
      ("MaskCharacter", option_to_yojson mask_character_to_yojson x.mask_character);
      ("MaskMode", option_to_yojson pii_entities_detection_mask_mode_to_yojson x.mask_mode);
      ("PiiEntityTypes", option_to_yojson list_of_pii_entity_types_to_yojson x.pii_entity_types);
    ]

let start_pii_entities_detection_job_request_to_yojson
    (x : start_pii_entities_detection_job_request) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ( "ClientRequestToken",
        Some
          (client_request_token_string_to_yojson
             (match x.client_request_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ()))
      );
      ("LanguageCode", Some (language_code_to_yojson x.language_code));
      ("JobName", option_to_yojson job_name_to_yojson x.job_name);
      ("DataAccessRoleArn", Some (iam_role_arn_to_yojson x.data_access_role_arn));
      ("RedactionConfig", option_to_yojson redaction_config_to_yojson x.redaction_config);
      ("Mode", Some (pii_entities_detection_mode_to_yojson x.mode));
      ("OutputDataConfig", Some (output_data_config_to_yojson x.output_data_config));
      ("InputDataConfig", Some (input_data_config_to_yojson x.input_data_config));
    ]

let start_key_phrases_detection_job_request_to_yojson (x : start_key_phrases_detection_job_request)
    =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ("VpcConfig", option_to_yojson vpc_config_to_yojson x.vpc_config);
      ("VolumeKmsKeyId", option_to_yojson kms_key_id_to_yojson x.volume_kms_key_id);
      ( "ClientRequestToken",
        Some
          (client_request_token_string_to_yojson
             (match x.client_request_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ()))
      );
      ("LanguageCode", Some (language_code_to_yojson x.language_code));
      ("JobName", option_to_yojson job_name_to_yojson x.job_name);
      ("DataAccessRoleArn", Some (iam_role_arn_to_yojson x.data_access_role_arn));
      ("OutputDataConfig", Some (output_data_config_to_yojson x.output_data_config));
      ("InputDataConfig", Some (input_data_config_to_yojson x.input_data_config));
    ]

let start_flywheel_iteration_request_to_yojson (x : start_flywheel_iteration_request) =
  assoc_to_yojson
    [
      ( "ClientRequestToken",
        option_to_yojson client_request_token_string_to_yojson x.client_request_token );
      ("FlywheelArn", Some (comprehend_flywheel_arn_to_yojson x.flywheel_arn));
    ]

let start_events_detection_job_request_to_yojson (x : start_events_detection_job_request) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ("TargetEventTypes", Some (target_event_types_to_yojson x.target_event_types));
      ( "ClientRequestToken",
        Some
          (client_request_token_string_to_yojson
             (match x.client_request_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ()))
      );
      ("LanguageCode", Some (language_code_to_yojson x.language_code));
      ("JobName", option_to_yojson job_name_to_yojson x.job_name);
      ("DataAccessRoleArn", Some (iam_role_arn_to_yojson x.data_access_role_arn));
      ("OutputDataConfig", Some (output_data_config_to_yojson x.output_data_config));
      ("InputDataConfig", Some (input_data_config_to_yojson x.input_data_config));
    ]

let start_entities_detection_job_request_to_yojson (x : start_entities_detection_job_request) =
  assoc_to_yojson
    [
      ("FlywheelArn", option_to_yojson comprehend_flywheel_arn_to_yojson x.flywheel_arn);
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ("VpcConfig", option_to_yojson vpc_config_to_yojson x.vpc_config);
      ("VolumeKmsKeyId", option_to_yojson kms_key_id_to_yojson x.volume_kms_key_id);
      ( "ClientRequestToken",
        Some
          (client_request_token_string_to_yojson
             (match x.client_request_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ()))
      );
      ("LanguageCode", Some (language_code_to_yojson x.language_code));
      ( "EntityRecognizerArn",
        option_to_yojson entity_recognizer_arn_to_yojson x.entity_recognizer_arn );
      ("JobName", option_to_yojson job_name_to_yojson x.job_name);
      ("DataAccessRoleArn", Some (iam_role_arn_to_yojson x.data_access_role_arn));
      ("OutputDataConfig", Some (output_data_config_to_yojson x.output_data_config));
      ("InputDataConfig", Some (input_data_config_to_yojson x.input_data_config));
    ]

let start_dominant_language_detection_job_request_to_yojson
    (x : start_dominant_language_detection_job_request) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ("VpcConfig", option_to_yojson vpc_config_to_yojson x.vpc_config);
      ("VolumeKmsKeyId", option_to_yojson kms_key_id_to_yojson x.volume_kms_key_id);
      ( "ClientRequestToken",
        Some
          (client_request_token_string_to_yojson
             (match x.client_request_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ()))
      );
      ("JobName", option_to_yojson job_name_to_yojson x.job_name);
      ("DataAccessRoleArn", Some (iam_role_arn_to_yojson x.data_access_role_arn));
      ("OutputDataConfig", Some (output_data_config_to_yojson x.output_data_config));
      ("InputDataConfig", Some (input_data_config_to_yojson x.input_data_config));
    ]

let start_document_classification_job_request_to_yojson
    (x : start_document_classification_job_request) =
  assoc_to_yojson
    [
      ("FlywheelArn", option_to_yojson comprehend_flywheel_arn_to_yojson x.flywheel_arn);
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ("VpcConfig", option_to_yojson vpc_config_to_yojson x.vpc_config);
      ("VolumeKmsKeyId", option_to_yojson kms_key_id_to_yojson x.volume_kms_key_id);
      ( "ClientRequestToken",
        Some
          (client_request_token_string_to_yojson
             (match x.client_request_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ()))
      );
      ("DataAccessRoleArn", Some (iam_role_arn_to_yojson x.data_access_role_arn));
      ("OutputDataConfig", Some (output_data_config_to_yojson x.output_data_config));
      ("InputDataConfig", Some (input_data_config_to_yojson x.input_data_config));
      ( "DocumentClassifierArn",
        option_to_yojson document_classifier_arn_to_yojson x.document_classifier_arn );
      ("JobName", option_to_yojson job_name_to_yojson x.job_name);
    ]

let split_to_yojson (x : split) =
  match x with TEST -> `String "TEST" | TRAIN -> `String "TRAIN" | Unknown_value v -> `String v

let sentiment_detection_job_filter_to_yojson (x : sentiment_detection_job_filter) =
  assoc_to_yojson
    [
      ("SubmitTimeAfter", option_to_yojson timestamp_to_yojson x.submit_time_after);
      ("SubmitTimeBefore", option_to_yojson timestamp_to_yojson x.submit_time_before);
      ("JobStatus", option_to_yojson job_status_to_yojson x.job_status);
      ("JobName", option_to_yojson job_name_to_yojson x.job_name);
    ]

let semi_structured_document_blob_to_yojson = blob_to_yojson
let policy_revision_id_to_yojson = string_to_yojson
let policy_to_yojson = string_to_yojson

let put_resource_policy_request_to_yojson (x : put_resource_policy_request) =
  assoc_to_yojson
    [
      ("PolicyRevisionId", option_to_yojson policy_revision_id_to_yojson x.policy_revision_id);
      ("ResourcePolicy", Some (policy_to_yojson x.resource_policy));
      ("ResourceArn", Some (comprehend_model_arn_to_yojson x.resource_arn));
    ]

let pii_entities_detection_job_filter_to_yojson (x : pii_entities_detection_job_filter) =
  assoc_to_yojson
    [
      ("SubmitTimeAfter", option_to_yojson timestamp_to_yojson x.submit_time_after);
      ("SubmitTimeBefore", option_to_yojson timestamp_to_yojson x.submit_time_before);
      ("JobStatus", option_to_yojson job_status_to_yojson x.job_status);
      ("JobName", option_to_yojson job_name_to_yojson x.job_name);
    ]

let model_status_to_yojson (x : model_status) =
  match x with
  | TRAINED_WITH_WARNING -> `String "TRAINED_WITH_WARNING"
  | TRAINED -> `String "TRAINED"
  | IN_ERROR -> `String "IN_ERROR"
  | STOPPED -> `String "STOPPED"
  | STOP_REQUESTED -> `String "STOP_REQUESTED"
  | DELETING -> `String "DELETING"
  | TRAINING -> `String "TRAINING"
  | SUBMITTED -> `String "SUBMITTED"
  | Unknown_value v -> `String v

let max_results_integer_to_yojson = int_to_yojson

let list_topics_detection_jobs_request_to_yojson (x : list_topics_detection_jobs_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_integer_to_yojson x.max_results);
      ("NextToken", option_to_yojson string__to_yojson x.next_token);
      ("Filter", option_to_yojson topics_detection_job_filter_to_yojson x.filter);
    ]

let list_targeted_sentiment_detection_jobs_request_to_yojson
    (x : list_targeted_sentiment_detection_jobs_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_integer_to_yojson x.max_results);
      ("NextToken", option_to_yojson string__to_yojson x.next_token);
      ("Filter", option_to_yojson targeted_sentiment_detection_job_filter_to_yojson x.filter);
    ]

let list_tags_for_resource_request_to_yojson (x : list_tags_for_resource_request) =
  assoc_to_yojson [ ("ResourceArn", Some (comprehend_arn_to_yojson x.resource_arn)) ]

let list_sentiment_detection_jobs_request_to_yojson (x : list_sentiment_detection_jobs_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_integer_to_yojson x.max_results);
      ("NextToken", option_to_yojson string__to_yojson x.next_token);
      ("Filter", option_to_yojson sentiment_detection_job_filter_to_yojson x.filter);
    ]

let list_pii_entities_detection_jobs_request_to_yojson
    (x : list_pii_entities_detection_jobs_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_integer_to_yojson x.max_results);
      ("NextToken", option_to_yojson string__to_yojson x.next_token);
      ("Filter", option_to_yojson pii_entities_detection_job_filter_to_yojson x.filter);
    ]

let list_of_text_segments_to_yojson tree = list_to_yojson text_segment_to_yojson tree

let key_phrases_detection_job_filter_to_yojson (x : key_phrases_detection_job_filter) =
  assoc_to_yojson
    [
      ("SubmitTimeAfter", option_to_yojson timestamp_to_yojson x.submit_time_after);
      ("SubmitTimeBefore", option_to_yojson timestamp_to_yojson x.submit_time_before);
      ("JobStatus", option_to_yojson job_status_to_yojson x.job_status);
      ("JobName", option_to_yojson job_name_to_yojson x.job_name);
    ]

let list_key_phrases_detection_jobs_request_to_yojson (x : list_key_phrases_detection_jobs_request)
    =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_integer_to_yojson x.max_results);
      ("NextToken", option_to_yojson string__to_yojson x.next_token);
      ("Filter", option_to_yojson key_phrases_detection_job_filter_to_yojson x.filter);
    ]

let flywheel_filter_to_yojson (x : flywheel_filter) =
  assoc_to_yojson
    [
      ("CreationTimeBefore", option_to_yojson timestamp_to_yojson x.creation_time_before);
      ("CreationTimeAfter", option_to_yojson timestamp_to_yojson x.creation_time_after);
      ("Status", option_to_yojson flywheel_status_to_yojson x.status);
    ]

let list_flywheels_request_to_yojson (x : list_flywheels_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_integer_to_yojson x.max_results);
      ("NextToken", option_to_yojson string__to_yojson x.next_token);
      ("Filter", option_to_yojson flywheel_filter_to_yojson x.filter);
    ]

let flywheel_iteration_filter_to_yojson (x : flywheel_iteration_filter) =
  assoc_to_yojson
    [
      ("CreationTimeBefore", option_to_yojson timestamp_to_yojson x.creation_time_before);
      ("CreationTimeAfter", option_to_yojson timestamp_to_yojson x.creation_time_after);
    ]

let list_flywheel_iteration_history_request_to_yojson (x : list_flywheel_iteration_history_request)
    =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_integer_to_yojson x.max_results);
      ("NextToken", option_to_yojson string__to_yojson x.next_token);
      ("Filter", option_to_yojson flywheel_iteration_filter_to_yojson x.filter);
      ("FlywheelArn", Some (comprehend_flywheel_arn_to_yojson x.flywheel_arn));
    ]

let events_detection_job_filter_to_yojson (x : events_detection_job_filter) =
  assoc_to_yojson
    [
      ("SubmitTimeAfter", option_to_yojson timestamp_to_yojson x.submit_time_after);
      ("SubmitTimeBefore", option_to_yojson timestamp_to_yojson x.submit_time_before);
      ("JobStatus", option_to_yojson job_status_to_yojson x.job_status);
      ("JobName", option_to_yojson job_name_to_yojson x.job_name);
    ]

let list_events_detection_jobs_request_to_yojson (x : list_events_detection_jobs_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_integer_to_yojson x.max_results);
      ("NextToken", option_to_yojson string__to_yojson x.next_token);
      ("Filter", option_to_yojson events_detection_job_filter_to_yojson x.filter);
    ]

let entity_recognizer_data_format_to_yojson (x : entity_recognizer_data_format) =
  match x with
  | AUGMENTED_MANIFEST -> `String "AUGMENTED_MANIFEST"
  | COMPREHEND_CSV -> `String "COMPREHEND_CSV"
  | Unknown_value v -> `String v

let entity_recognizer_documents_to_yojson (x : entity_recognizer_documents) =
  assoc_to_yojson
    [
      ("InputFormat", option_to_yojson input_format_to_yojson x.input_format);
      ("TestS3Uri", option_to_yojson s3_uri_to_yojson x.test_s3_uri);
      ("S3Uri", Some (s3_uri_to_yojson x.s3_uri));
    ]

let entity_recognizer_annotations_to_yojson (x : entity_recognizer_annotations) =
  assoc_to_yojson
    [
      ("TestS3Uri", option_to_yojson s3_uri_to_yojson x.test_s3_uri);
      ("S3Uri", Some (s3_uri_to_yojson x.s3_uri));
    ]

let entity_recognizer_entity_list_to_yojson (x : entity_recognizer_entity_list) =
  assoc_to_yojson [ ("S3Uri", Some (s3_uri_to_yojson x.s3_uri)) ]

let attribute_names_list_item_to_yojson = string_to_yojson
let attribute_names_list_to_yojson tree = list_to_yojson attribute_names_list_item_to_yojson tree

let augmented_manifests_document_type_format_to_yojson
    (x : augmented_manifests_document_type_format) =
  match x with
  | SEMI_STRUCTURED_DOCUMENT -> `String "SEMI_STRUCTURED_DOCUMENT"
  | PLAIN_TEXT_DOCUMENT -> `String "PLAIN_TEXT_DOCUMENT"
  | Unknown_value v -> `String v

let augmented_manifests_list_item_to_yojson (x : augmented_manifests_list_item) =
  assoc_to_yojson
    [
      ( "DocumentType",
        option_to_yojson augmented_manifests_document_type_format_to_yojson x.document_type );
      ("SourceDocumentsS3Uri", option_to_yojson s3_uri_to_yojson x.source_documents_s3_uri);
      ("AnnotationDataS3Uri", option_to_yojson s3_uri_to_yojson x.annotation_data_s3_uri);
      ("AttributeNames", Some (attribute_names_list_to_yojson x.attribute_names));
      ("Split", option_to_yojson split_to_yojson x.split);
      ("S3Uri", Some (s3_uri_to_yojson x.s3_uri));
    ]

let entity_recognizer_augmented_manifests_list_to_yojson tree =
  list_to_yojson augmented_manifests_list_item_to_yojson tree

let entity_recognizer_input_data_config_to_yojson (x : entity_recognizer_input_data_config) =
  assoc_to_yojson
    [
      ( "AugmentedManifests",
        option_to_yojson entity_recognizer_augmented_manifests_list_to_yojson x.augmented_manifests
      );
      ("EntityList", option_to_yojson entity_recognizer_entity_list_to_yojson x.entity_list);
      ("Annotations", option_to_yojson entity_recognizer_annotations_to_yojson x.annotations);
      ("Documents", option_to_yojson entity_recognizer_documents_to_yojson x.documents);
      ("EntityTypes", Some (entity_types_list_to_yojson x.entity_types));
      ("DataFormat", option_to_yojson entity_recognizer_data_format_to_yojson x.data_format);
    ]

let comprehend_arn_name_to_yojson = string_to_yojson

let entity_recognizer_filter_to_yojson (x : entity_recognizer_filter) =
  assoc_to_yojson
    [
      ("SubmitTimeAfter", option_to_yojson timestamp_to_yojson x.submit_time_after);
      ("SubmitTimeBefore", option_to_yojson timestamp_to_yojson x.submit_time_before);
      ("RecognizerName", option_to_yojson comprehend_arn_name_to_yojson x.recognizer_name);
      ("Status", option_to_yojson model_status_to_yojson x.status);
    ]

let list_entity_recognizers_request_to_yojson (x : list_entity_recognizers_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_integer_to_yojson x.max_results);
      ("NextToken", option_to_yojson string__to_yojson x.next_token);
      ("Filter", option_to_yojson entity_recognizer_filter_to_yojson x.filter);
    ]

let list_entity_recognizer_summaries_request_to_yojson
    (x : list_entity_recognizer_summaries_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_integer_to_yojson x.max_results);
      ("NextToken", option_to_yojson string__to_yojson x.next_token);
    ]

let entities_detection_job_filter_to_yojson (x : entities_detection_job_filter) =
  assoc_to_yojson
    [
      ("SubmitTimeAfter", option_to_yojson timestamp_to_yojson x.submit_time_after);
      ("SubmitTimeBefore", option_to_yojson timestamp_to_yojson x.submit_time_before);
      ("JobStatus", option_to_yojson job_status_to_yojson x.job_status);
      ("JobName", option_to_yojson job_name_to_yojson x.job_name);
    ]

let list_entities_detection_jobs_request_to_yojson (x : list_entities_detection_jobs_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_integer_to_yojson x.max_results);
      ("NextToken", option_to_yojson string__to_yojson x.next_token);
      ("Filter", option_to_yojson entities_detection_job_filter_to_yojson x.filter);
    ]

let endpoint_status_to_yojson (x : endpoint_status) =
  match x with
  | UPDATING -> `String "UPDATING"
  | IN_SERVICE -> `String "IN_SERVICE"
  | FAILED -> `String "FAILED"
  | DELETING -> `String "DELETING"
  | CREATING -> `String "CREATING"
  | Unknown_value v -> `String v

let endpoint_filter_to_yojson (x : endpoint_filter) =
  assoc_to_yojson
    [
      ("CreationTimeAfter", option_to_yojson timestamp_to_yojson x.creation_time_after);
      ("CreationTimeBefore", option_to_yojson timestamp_to_yojson x.creation_time_before);
      ("Status", option_to_yojson endpoint_status_to_yojson x.status);
      ("ModelArn", option_to_yojson comprehend_model_arn_to_yojson x.model_arn);
    ]

let list_endpoints_request_to_yojson (x : list_endpoints_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_integer_to_yojson x.max_results);
      ("NextToken", option_to_yojson string__to_yojson x.next_token);
      ("Filter", option_to_yojson endpoint_filter_to_yojson x.filter);
    ]

let dominant_language_detection_job_filter_to_yojson (x : dominant_language_detection_job_filter) =
  assoc_to_yojson
    [
      ("SubmitTimeAfter", option_to_yojson timestamp_to_yojson x.submit_time_after);
      ("SubmitTimeBefore", option_to_yojson timestamp_to_yojson x.submit_time_before);
      ("JobStatus", option_to_yojson job_status_to_yojson x.job_status);
      ("JobName", option_to_yojson job_name_to_yojson x.job_name);
    ]

let list_dominant_language_detection_jobs_request_to_yojson
    (x : list_dominant_language_detection_jobs_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_integer_to_yojson x.max_results);
      ("NextToken", option_to_yojson string__to_yojson x.next_token);
      ("Filter", option_to_yojson dominant_language_detection_job_filter_to_yojson x.filter);
    ]

let document_classifier_data_format_to_yojson (x : document_classifier_data_format) =
  match x with
  | AUGMENTED_MANIFEST -> `String "AUGMENTED_MANIFEST"
  | COMPREHEND_CSV -> `String "COMPREHEND_CSV"
  | Unknown_value v -> `String v

let label_delimiter_to_yojson = string_to_yojson

let document_classifier_augmented_manifests_list_to_yojson tree =
  list_to_yojson augmented_manifests_list_item_to_yojson tree

let document_classifier_document_type_format_to_yojson
    (x : document_classifier_document_type_format) =
  match x with
  | SEMI_STRUCTURED_DOCUMENT -> `String "SEMI_STRUCTURED_DOCUMENT"
  | PLAIN_TEXT_DOCUMENT -> `String "PLAIN_TEXT_DOCUMENT"
  | Unknown_value v -> `String v

let document_classifier_documents_to_yojson (x : document_classifier_documents) =
  assoc_to_yojson
    [
      ("TestS3Uri", option_to_yojson s3_uri_to_yojson x.test_s3_uri);
      ("S3Uri", Some (s3_uri_to_yojson x.s3_uri));
    ]

let document_classifier_input_data_config_to_yojson (x : document_classifier_input_data_config) =
  assoc_to_yojson
    [
      ( "DocumentReaderConfig",
        option_to_yojson document_reader_config_to_yojson x.document_reader_config );
      ("Documents", option_to_yojson document_classifier_documents_to_yojson x.documents);
      ( "DocumentType",
        option_to_yojson document_classifier_document_type_format_to_yojson x.document_type );
      ( "AugmentedManifests",
        option_to_yojson document_classifier_augmented_manifests_list_to_yojson
          x.augmented_manifests );
      ("LabelDelimiter", option_to_yojson label_delimiter_to_yojson x.label_delimiter);
      ("TestS3Uri", option_to_yojson s3_uri_to_yojson x.test_s3_uri);
      ("S3Uri", option_to_yojson s3_uri_to_yojson x.s3_uri);
      ("DataFormat", option_to_yojson document_classifier_data_format_to_yojson x.data_format);
    ]

let document_classifier_output_data_config_to_yojson (x : document_classifier_output_data_config) =
  assoc_to_yojson
    [
      ("FlywheelStatsS3Prefix", option_to_yojson s3_uri_to_yojson x.flywheel_stats_s3_prefix);
      ("KmsKeyId", option_to_yojson kms_key_id_to_yojson x.kms_key_id);
      ("S3Uri", option_to_yojson s3_uri_to_yojson x.s3_uri);
    ]

let document_classifier_filter_to_yojson (x : document_classifier_filter) =
  assoc_to_yojson
    [
      ("SubmitTimeAfter", option_to_yojson timestamp_to_yojson x.submit_time_after);
      ("SubmitTimeBefore", option_to_yojson timestamp_to_yojson x.submit_time_before);
      ( "DocumentClassifierName",
        option_to_yojson comprehend_arn_name_to_yojson x.document_classifier_name );
      ("Status", option_to_yojson model_status_to_yojson x.status);
    ]

let list_document_classifiers_request_to_yojson (x : list_document_classifiers_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_integer_to_yojson x.max_results);
      ("NextToken", option_to_yojson string__to_yojson x.next_token);
      ("Filter", option_to_yojson document_classifier_filter_to_yojson x.filter);
    ]

let list_document_classifier_summaries_request_to_yojson
    (x : list_document_classifier_summaries_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_integer_to_yojson x.max_results);
      ("NextToken", option_to_yojson string__to_yojson x.next_token);
    ]

let document_classification_job_filter_to_yojson (x : document_classification_job_filter) =
  assoc_to_yojson
    [
      ("SubmitTimeAfter", option_to_yojson timestamp_to_yojson x.submit_time_after);
      ("SubmitTimeBefore", option_to_yojson timestamp_to_yojson x.submit_time_before);
      ("JobStatus", option_to_yojson job_status_to_yojson x.job_status);
      ("JobName", option_to_yojson job_name_to_yojson x.job_name);
    ]

let list_document_classification_jobs_request_to_yojson
    (x : list_document_classification_jobs_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_integer_to_yojson x.max_results);
      ("NextToken", option_to_yojson string__to_yojson x.next_token);
      ("Filter", option_to_yojson document_classification_job_filter_to_yojson x.filter);
    ]

let comprehend_dataset_arn_to_yojson = string_to_yojson

let dataset_type_to_yojson (x : dataset_type) =
  match x with TEST -> `String "TEST" | TRAIN -> `String "TRAIN" | Unknown_value v -> `String v

let description_to_yojson = string_to_yojson

let dataset_status_to_yojson (x : dataset_status) =
  match x with
  | FAILED -> `String "FAILED"
  | COMPLETED -> `String "COMPLETED"
  | CREATING -> `String "CREATING"
  | Unknown_value v -> `String v

let dataset_filter_to_yojson (x : dataset_filter) =
  assoc_to_yojson
    [
      ("CreationTimeBefore", option_to_yojson timestamp_to_yojson x.creation_time_before);
      ("CreationTimeAfter", option_to_yojson timestamp_to_yojson x.creation_time_after);
      ("DatasetType", option_to_yojson dataset_type_to_yojson x.dataset_type);
      ("Status", option_to_yojson dataset_status_to_yojson x.status);
    ]

let list_datasets_request_to_yojson (x : list_datasets_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_integer_to_yojson x.max_results);
      ("NextToken", option_to_yojson string__to_yojson x.next_token);
      ("Filter", option_to_yojson dataset_filter_to_yojson x.filter);
      ("FlywheelArn", option_to_yojson comprehend_flywheel_arn_to_yojson x.flywheel_arn);
    ]

let import_model_request_to_yojson (x : import_model_request) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ("DataAccessRoleArn", option_to_yojson iam_role_arn_to_yojson x.data_access_role_arn);
      ("ModelKmsKeyId", option_to_yojson kms_key_id_to_yojson x.model_kms_key_id);
      ("VersionName", option_to_yojson version_name_to_yojson x.version_name);
      ("ModelName", option_to_yojson comprehend_arn_name_to_yojson x.model_name);
      ("SourceModelArn", Some (comprehend_model_arn_to_yojson x.source_model_arn));
    ]

let flywheel_s3_uri_to_yojson = string_to_yojson
let entity_recognizer_endpoint_arn_to_yojson = string_to_yojson
let document_classifier_endpoint_arn_to_yojson = string_to_yojson

let detect_toxic_content_request_to_yojson (x : detect_toxic_content_request) =
  assoc_to_yojson
    [
      ("LanguageCode", Some (language_code_to_yojson x.language_code));
      ("TextSegments", Some (list_of_text_segments_to_yojson x.text_segments));
    ]

let detect_targeted_sentiment_request_to_yojson (x : detect_targeted_sentiment_request) =
  assoc_to_yojson
    [
      ("LanguageCode", Some (language_code_to_yojson x.language_code));
      ("Text", Some (customer_input_string_to_yojson x.text));
    ]

let detect_syntax_request_to_yojson (x : detect_syntax_request) =
  assoc_to_yojson
    [
      ("LanguageCode", Some (syntax_language_code_to_yojson x.language_code));
      ("Text", Some (customer_input_string_to_yojson x.text));
    ]

let detect_sentiment_request_to_yojson (x : detect_sentiment_request) =
  assoc_to_yojson
    [
      ("LanguageCode", Some (language_code_to_yojson x.language_code));
      ("Text", Some (customer_input_string_to_yojson x.text));
    ]

let detect_pii_entities_request_to_yojson (x : detect_pii_entities_request) =
  assoc_to_yojson
    [
      ("LanguageCode", Some (language_code_to_yojson x.language_code));
      ("Text", Some (string__to_yojson x.text));
    ]

let detect_key_phrases_request_to_yojson (x : detect_key_phrases_request) =
  assoc_to_yojson
    [
      ("LanguageCode", Some (language_code_to_yojson x.language_code));
      ("Text", Some (customer_input_string_to_yojson x.text));
    ]

let detect_entities_request_to_yojson (x : detect_entities_request) =
  assoc_to_yojson
    [
      ( "DocumentReaderConfig",
        option_to_yojson document_reader_config_to_yojson x.document_reader_config );
      ("Bytes", option_to_yojson semi_structured_document_blob_to_yojson x.bytes);
      ("EndpointArn", option_to_yojson entity_recognizer_endpoint_arn_to_yojson x.endpoint_arn);
      ("LanguageCode", option_to_yojson language_code_to_yojson x.language_code);
      ("Text", option_to_yojson customer_input_string_to_yojson x.text);
    ]

let detect_dominant_language_request_to_yojson (x : detect_dominant_language_request) =
  assoc_to_yojson [ ("Text", Some (customer_input_string_to_yojson x.text)) ]

let describe_topics_detection_job_request_to_yojson (x : describe_topics_detection_job_request) =
  assoc_to_yojson [ ("JobId", Some (job_id_to_yojson x.job_id)) ]

let describe_targeted_sentiment_detection_job_request_to_yojson
    (x : describe_targeted_sentiment_detection_job_request) =
  assoc_to_yojson [ ("JobId", Some (job_id_to_yojson x.job_id)) ]

let describe_sentiment_detection_job_request_to_yojson
    (x : describe_sentiment_detection_job_request) =
  assoc_to_yojson [ ("JobId", Some (job_id_to_yojson x.job_id)) ]

let describe_resource_policy_request_to_yojson (x : describe_resource_policy_request) =
  assoc_to_yojson [ ("ResourceArn", Some (comprehend_model_arn_to_yojson x.resource_arn)) ]

let describe_pii_entities_detection_job_request_to_yojson
    (x : describe_pii_entities_detection_job_request) =
  assoc_to_yojson [ ("JobId", Some (job_id_to_yojson x.job_id)) ]

let describe_key_phrases_detection_job_request_to_yojson
    (x : describe_key_phrases_detection_job_request) =
  assoc_to_yojson [ ("JobId", Some (job_id_to_yojson x.job_id)) ]

let describe_flywheel_request_to_yojson (x : describe_flywheel_request) =
  assoc_to_yojson [ ("FlywheelArn", Some (comprehend_flywheel_arn_to_yojson x.flywheel_arn)) ]

let describe_flywheel_iteration_request_to_yojson (x : describe_flywheel_iteration_request) =
  assoc_to_yojson
    [
      ("FlywheelIterationId", Some (flywheel_iteration_id_to_yojson x.flywheel_iteration_id));
      ("FlywheelArn", Some (comprehend_flywheel_arn_to_yojson x.flywheel_arn));
    ]

let describe_events_detection_job_request_to_yojson (x : describe_events_detection_job_request) =
  assoc_to_yojson [ ("JobId", Some (job_id_to_yojson x.job_id)) ]

let describe_entity_recognizer_request_to_yojson (x : describe_entity_recognizer_request) =
  assoc_to_yojson
    [ ("EntityRecognizerArn", Some (entity_recognizer_arn_to_yojson x.entity_recognizer_arn)) ]

let describe_entities_detection_job_request_to_yojson (x : describe_entities_detection_job_request)
    =
  assoc_to_yojson [ ("JobId", Some (job_id_to_yojson x.job_id)) ]

let describe_endpoint_request_to_yojson (x : describe_endpoint_request) =
  assoc_to_yojson [ ("EndpointArn", Some (comprehend_endpoint_arn_to_yojson x.endpoint_arn)) ]

let describe_dominant_language_detection_job_request_to_yojson
    (x : describe_dominant_language_detection_job_request) =
  assoc_to_yojson [ ("JobId", Some (job_id_to_yojson x.job_id)) ]

let describe_document_classifier_request_to_yojson (x : describe_document_classifier_request) =
  assoc_to_yojson
    [
      ("DocumentClassifierArn", Some (document_classifier_arn_to_yojson x.document_classifier_arn));
    ]

let describe_document_classification_job_request_to_yojson
    (x : describe_document_classification_job_request) =
  assoc_to_yojson [ ("JobId", Some (job_id_to_yojson x.job_id)) ]

let describe_dataset_request_to_yojson (x : describe_dataset_request) =
  assoc_to_yojson [ ("DatasetArn", Some (comprehend_dataset_arn_to_yojson x.dataset_arn)) ]

let delete_resource_policy_request_to_yojson (x : delete_resource_policy_request) =
  assoc_to_yojson
    [
      ("PolicyRevisionId", option_to_yojson policy_revision_id_to_yojson x.policy_revision_id);
      ("ResourceArn", Some (comprehend_model_arn_to_yojson x.resource_arn));
    ]

let delete_flywheel_request_to_yojson (x : delete_flywheel_request) =
  assoc_to_yojson [ ("FlywheelArn", Some (comprehend_flywheel_arn_to_yojson x.flywheel_arn)) ]

let delete_entity_recognizer_request_to_yojson (x : delete_entity_recognizer_request) =
  assoc_to_yojson
    [ ("EntityRecognizerArn", Some (entity_recognizer_arn_to_yojson x.entity_recognizer_arn)) ]

let delete_endpoint_request_to_yojson (x : delete_endpoint_request) =
  assoc_to_yojson [ ("EndpointArn", Some (comprehend_endpoint_arn_to_yojson x.endpoint_arn)) ]

let delete_document_classifier_request_to_yojson (x : delete_document_classifier_request) =
  assoc_to_yojson
    [
      ("DocumentClassifierArn", Some (document_classifier_arn_to_yojson x.document_classifier_arn));
    ]

let dataset_augmented_manifests_list_item_to_yojson (x : dataset_augmented_manifests_list_item) =
  assoc_to_yojson
    [
      ( "DocumentType",
        option_to_yojson augmented_manifests_document_type_format_to_yojson x.document_type );
      ("SourceDocumentsS3Uri", option_to_yojson s3_uri_to_yojson x.source_documents_s3_uri);
      ("AnnotationDataS3Uri", option_to_yojson s3_uri_to_yojson x.annotation_data_s3_uri);
      ("S3Uri", Some (s3_uri_to_yojson x.s3_uri));
      ("AttributeNames", Some (attribute_names_list_to_yojson x.attribute_names));
    ]

let dataset_augmented_manifests_list_to_yojson tree =
  list_to_yojson dataset_augmented_manifests_list_item_to_yojson tree

let dataset_data_format_to_yojson (x : dataset_data_format) =
  match x with
  | AUGMENTED_MANIFEST -> `String "AUGMENTED_MANIFEST"
  | COMPREHEND_CSV -> `String "COMPREHEND_CSV"
  | Unknown_value v -> `String v

let dataset_document_classifier_input_data_config_to_yojson
    (x : dataset_document_classifier_input_data_config) =
  assoc_to_yojson
    [
      ("LabelDelimiter", option_to_yojson label_delimiter_to_yojson x.label_delimiter);
      ("S3Uri", Some (s3_uri_to_yojson x.s3_uri));
    ]

let dataset_entity_recognizer_annotations_to_yojson (x : dataset_entity_recognizer_annotations) =
  assoc_to_yojson [ ("S3Uri", Some (s3_uri_to_yojson x.s3_uri)) ]

let dataset_entity_recognizer_documents_to_yojson (x : dataset_entity_recognizer_documents) =
  assoc_to_yojson
    [
      ("InputFormat", option_to_yojson input_format_to_yojson x.input_format);
      ("S3Uri", Some (s3_uri_to_yojson x.s3_uri));
    ]

let dataset_entity_recognizer_entity_list_to_yojson (x : dataset_entity_recognizer_entity_list) =
  assoc_to_yojson [ ("S3Uri", Some (s3_uri_to_yojson x.s3_uri)) ]

let dataset_entity_recognizer_input_data_config_to_yojson
    (x : dataset_entity_recognizer_input_data_config) =
  assoc_to_yojson
    [
      ("EntityList", option_to_yojson dataset_entity_recognizer_entity_list_to_yojson x.entity_list);
      ("Documents", Some (dataset_entity_recognizer_documents_to_yojson x.documents));
      ("Annotations", option_to_yojson dataset_entity_recognizer_annotations_to_yojson x.annotations);
    ]

let dataset_input_data_config_to_yojson (x : dataset_input_data_config) =
  assoc_to_yojson
    [
      ( "EntityRecognizerInputDataConfig",
        option_to_yojson dataset_entity_recognizer_input_data_config_to_yojson
          x.entity_recognizer_input_data_config );
      ( "DocumentClassifierInputDataConfig",
        option_to_yojson dataset_document_classifier_input_data_config_to_yojson
          x.document_classifier_input_data_config );
      ("DataFormat", option_to_yojson dataset_data_format_to_yojson x.data_format);
      ( "AugmentedManifests",
        option_to_yojson dataset_augmented_manifests_list_to_yojson x.augmented_manifests );
    ]

let customer_input_string_list_to_yojson tree = list_to_yojson customer_input_string_to_yojson tree

let create_flywheel_request_to_yojson (x : create_flywheel_request) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ( "ClientRequestToken",
        Some
          (client_request_token_string_to_yojson
             (match x.client_request_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ()))
      );
      ("DataSecurityConfig", option_to_yojson data_security_config_to_yojson x.data_security_config);
      ("DataLakeS3Uri", Some (flywheel_s3_uri_to_yojson x.data_lake_s3_uri));
      ("ModelType", option_to_yojson model_type_to_yojson x.model_type);
      ("TaskConfig", option_to_yojson task_config_to_yojson x.task_config);
      ("DataAccessRoleArn", Some (iam_role_arn_to_yojson x.data_access_role_arn));
      ("ActiveModelArn", option_to_yojson comprehend_model_arn_to_yojson x.active_model_arn);
      ("FlywheelName", Some (comprehend_arn_name_to_yojson x.flywheel_name));
    ]

let create_entity_recognizer_request_to_yojson (x : create_entity_recognizer_request) =
  assoc_to_yojson
    [
      ("ModelPolicy", option_to_yojson policy_to_yojson x.model_policy);
      ("ModelKmsKeyId", option_to_yojson kms_key_id_to_yojson x.model_kms_key_id);
      ("VpcConfig", option_to_yojson vpc_config_to_yojson x.vpc_config);
      ("VolumeKmsKeyId", option_to_yojson kms_key_id_to_yojson x.volume_kms_key_id);
      ("LanguageCode", Some (language_code_to_yojson x.language_code));
      ( "ClientRequestToken",
        Some
          (client_request_token_string_to_yojson
             (match x.client_request_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ()))
      );
      ("InputDataConfig", Some (entity_recognizer_input_data_config_to_yojson x.input_data_config));
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ("DataAccessRoleArn", Some (iam_role_arn_to_yojson x.data_access_role_arn));
      ("VersionName", option_to_yojson version_name_to_yojson x.version_name);
      ("RecognizerName", Some (comprehend_arn_name_to_yojson x.recognizer_name));
    ]

let comprehend_endpoint_name_to_yojson = string_to_yojson

let create_endpoint_request_to_yojson (x : create_endpoint_request) =
  assoc_to_yojson
    [
      ("FlywheelArn", option_to_yojson comprehend_flywheel_arn_to_yojson x.flywheel_arn);
      ("DataAccessRoleArn", option_to_yojson iam_role_arn_to_yojson x.data_access_role_arn);
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ( "ClientRequestToken",
        Some
          (client_request_token_string_to_yojson
             (match x.client_request_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ()))
      );
      ("DesiredInferenceUnits", Some (inference_units_integer_to_yojson x.desired_inference_units));
      ("ModelArn", option_to_yojson comprehend_model_arn_to_yojson x.model_arn);
      ("EndpointName", Some (comprehend_endpoint_name_to_yojson x.endpoint_name));
    ]

let create_document_classifier_request_to_yojson (x : create_document_classifier_request) =
  assoc_to_yojson
    [
      ("ModelPolicy", option_to_yojson policy_to_yojson x.model_policy);
      ("ModelKmsKeyId", option_to_yojson kms_key_id_to_yojson x.model_kms_key_id);
      ("Mode", option_to_yojson document_classifier_mode_to_yojson x.mode);
      ("VpcConfig", option_to_yojson vpc_config_to_yojson x.vpc_config);
      ("VolumeKmsKeyId", option_to_yojson kms_key_id_to_yojson x.volume_kms_key_id);
      ("LanguageCode", Some (language_code_to_yojson x.language_code));
      ( "ClientRequestToken",
        Some
          (client_request_token_string_to_yojson
             (match x.client_request_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ()))
      );
      ( "OutputDataConfig",
        option_to_yojson document_classifier_output_data_config_to_yojson x.output_data_config );
      ("InputDataConfig", Some (document_classifier_input_data_config_to_yojson x.input_data_config));
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ("DataAccessRoleArn", Some (iam_role_arn_to_yojson x.data_access_role_arn));
      ("VersionName", option_to_yojson version_name_to_yojson x.version_name);
      ("DocumentClassifierName", Some (comprehend_arn_name_to_yojson x.document_classifier_name));
    ]

let create_dataset_request_to_yojson (x : create_dataset_request) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ( "ClientRequestToken",
        Some
          (client_request_token_string_to_yojson
             (match x.client_request_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ()))
      );
      ("InputDataConfig", Some (dataset_input_data_config_to_yojson x.input_data_config));
      ("Description", option_to_yojson description_to_yojson x.description);
      ("DatasetType", option_to_yojson dataset_type_to_yojson x.dataset_type);
      ("DatasetName", Some (comprehend_arn_name_to_yojson x.dataset_name));
      ("FlywheelArn", Some (comprehend_flywheel_arn_to_yojson x.flywheel_arn));
    ]

let contains_pii_entities_request_to_yojson (x : contains_pii_entities_request) =
  assoc_to_yojson
    [
      ("LanguageCode", Some (language_code_to_yojson x.language_code));
      ("Text", Some (string__to_yojson x.text));
    ]

let classify_document_request_to_yojson (x : classify_document_request) =
  assoc_to_yojson
    [
      ( "DocumentReaderConfig",
        option_to_yojson document_reader_config_to_yojson x.document_reader_config );
      ("Bytes", option_to_yojson semi_structured_document_blob_to_yojson x.bytes);
      ("EndpointArn", Some (document_classifier_endpoint_arn_to_yojson x.endpoint_arn));
      ("Text", option_to_yojson customer_input_string_to_yojson x.text);
    ]

let batch_detect_targeted_sentiment_request_to_yojson (x : batch_detect_targeted_sentiment_request)
    =
  assoc_to_yojson
    [
      ("LanguageCode", Some (language_code_to_yojson x.language_code));
      ("TextList", Some (customer_input_string_list_to_yojson x.text_list));
    ]

let batch_detect_syntax_request_to_yojson (x : batch_detect_syntax_request) =
  assoc_to_yojson
    [
      ("LanguageCode", Some (syntax_language_code_to_yojson x.language_code));
      ("TextList", Some (customer_input_string_list_to_yojson x.text_list));
    ]

let batch_detect_sentiment_request_to_yojson (x : batch_detect_sentiment_request) =
  assoc_to_yojson
    [
      ("LanguageCode", Some (language_code_to_yojson x.language_code));
      ("TextList", Some (customer_input_string_list_to_yojson x.text_list));
    ]

let batch_detect_key_phrases_request_to_yojson (x : batch_detect_key_phrases_request) =
  assoc_to_yojson
    [
      ("LanguageCode", Some (language_code_to_yojson x.language_code));
      ("TextList", Some (customer_input_string_list_to_yojson x.text_list));
    ]

let batch_detect_entities_request_to_yojson (x : batch_detect_entities_request) =
  assoc_to_yojson
    [
      ("LanguageCode", Some (language_code_to_yojson x.language_code));
      ("TextList", Some (customer_input_string_list_to_yojson x.text_list));
    ]

let batch_detect_dominant_language_request_to_yojson (x : batch_detect_dominant_language_request) =
  assoc_to_yojson [ ("TextList", Some (customer_input_string_list_to_yojson x.text_list)) ]
