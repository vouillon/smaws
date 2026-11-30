open Smaws_Lib.Json.SerializeHelpers
open Types

let string__to_yojson = string_to_yojson
let timestamp_to_yojson = timestamp_epoch_seconds_to_yojson
let job_id_to_yojson = string_to_yojson

let stop_snomedct_inference_job_request_to_yojson (x : stop_snomedct_inference_job_request) =
  assoc_to_yojson [ ("JobId", Some (job_id_to_yojson x.job_id)) ]

let stop_rx_norm_inference_job_request_to_yojson (x : stop_rx_norm_inference_job_request) =
  assoc_to_yojson [ ("JobId", Some (job_id_to_yojson x.job_id)) ]

let stop_phi_detection_job_request_to_yojson (x : stop_phi_detection_job_request) =
  assoc_to_yojson [ ("JobId", Some (job_id_to_yojson x.job_id)) ]

let stop_icd10cm_inference_job_request_to_yojson (x : stop_icd10cm_inference_job_request) =
  assoc_to_yojson [ ("JobId", Some (job_id_to_yojson x.job_id)) ]

let stop_entities_detection_v2_job_request_to_yojson (x : stop_entities_detection_v2_job_request) =
  assoc_to_yojson [ ("JobId", Some (job_id_to_yojson x.job_id)) ]

let s3_bucket_to_yojson = string_to_yojson
let s3_key_to_yojson = string_to_yojson

let input_data_config_to_yojson (x : input_data_config) =
  assoc_to_yojson
    [
      ("S3Key", option_to_yojson s3_key_to_yojson x.s3_key);
      ("S3Bucket", Some (s3_bucket_to_yojson x.s3_bucket));
    ]

let output_data_config_to_yojson (x : output_data_config) =
  assoc_to_yojson
    [
      ("S3Key", option_to_yojson s3_key_to_yojson x.s3_key);
      ("S3Bucket", Some (s3_bucket_to_yojson x.s3_bucket));
    ]

let iam_role_arn_to_yojson = string_to_yojson
let job_name_to_yojson = string_to_yojson
let client_request_token_string_to_yojson = string_to_yojson
let kms_key_to_yojson = string_to_yojson

let language_code_to_yojson (x : language_code) =
  match x with EN -> `String "en" | Unknown_value v -> `String v

let start_snomedct_inference_job_request_to_yojson (x : start_snomedct_inference_job_request) =
  assoc_to_yojson
    [
      ("LanguageCode", Some (language_code_to_yojson x.language_code));
      ("KMSKey", option_to_yojson kms_key_to_yojson x.kms_key);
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

let start_rx_norm_inference_job_request_to_yojson (x : start_rx_norm_inference_job_request) =
  assoc_to_yojson
    [
      ("LanguageCode", Some (language_code_to_yojson x.language_code));
      ("KMSKey", option_to_yojson kms_key_to_yojson x.kms_key);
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

let start_phi_detection_job_request_to_yojson (x : start_phi_detection_job_request) =
  assoc_to_yojson
    [
      ("LanguageCode", Some (language_code_to_yojson x.language_code));
      ("KMSKey", option_to_yojson kms_key_to_yojson x.kms_key);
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

let start_icd10cm_inference_job_request_to_yojson (x : start_icd10cm_inference_job_request) =
  assoc_to_yojson
    [
      ("LanguageCode", Some (language_code_to_yojson x.language_code));
      ("KMSKey", option_to_yojson kms_key_to_yojson x.kms_key);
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

let start_entities_detection_v2_job_request_to_yojson (x : start_entities_detection_v2_job_request)
    =
  assoc_to_yojson
    [
      ("LanguageCode", Some (language_code_to_yojson x.language_code));
      ("KMSKey", option_to_yojson kms_key_to_yojson x.kms_key);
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

let ontology_linking_bounded_length_string_to_yojson = string_to_yojson
let max_results_integer_to_yojson = int_to_yojson

let job_status_to_yojson (x : job_status) =
  match x with
  | STOPPED -> `String "STOPPED"
  | STOP_REQUESTED -> `String "STOP_REQUESTED"
  | FAILED -> `String "FAILED"
  | PARTIAL_SUCCESS -> `String "PARTIAL_SUCCESS"
  | COMPLETED -> `String "COMPLETED"
  | IN_PROGRESS -> `String "IN_PROGRESS"
  | SUBMITTED -> `String "SUBMITTED"
  | Unknown_value v -> `String v

let comprehend_medical_async_job_filter_to_yojson (x : comprehend_medical_async_job_filter) =
  assoc_to_yojson
    [
      ("SubmitTimeAfter", option_to_yojson timestamp_to_yojson x.submit_time_after);
      ("SubmitTimeBefore", option_to_yojson timestamp_to_yojson x.submit_time_before);
      ("JobStatus", option_to_yojson job_status_to_yojson x.job_status);
      ("JobName", option_to_yojson job_name_to_yojson x.job_name);
    ]

let list_snomedct_inference_jobs_request_to_yojson (x : list_snomedct_inference_jobs_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_integer_to_yojson x.max_results);
      ("NextToken", option_to_yojson string__to_yojson x.next_token);
      ("Filter", option_to_yojson comprehend_medical_async_job_filter_to_yojson x.filter);
    ]

let list_rx_norm_inference_jobs_request_to_yojson (x : list_rx_norm_inference_jobs_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_integer_to_yojson x.max_results);
      ("NextToken", option_to_yojson string__to_yojson x.next_token);
      ("Filter", option_to_yojson comprehend_medical_async_job_filter_to_yojson x.filter);
    ]

let list_phi_detection_jobs_request_to_yojson (x : list_phi_detection_jobs_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_integer_to_yojson x.max_results);
      ("NextToken", option_to_yojson string__to_yojson x.next_token);
      ("Filter", option_to_yojson comprehend_medical_async_job_filter_to_yojson x.filter);
    ]

let list_icd10cm_inference_jobs_request_to_yojson (x : list_icd10cm_inference_jobs_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_integer_to_yojson x.max_results);
      ("NextToken", option_to_yojson string__to_yojson x.next_token);
      ("Filter", option_to_yojson comprehend_medical_async_job_filter_to_yojson x.filter);
    ]

let list_entities_detection_v2_jobs_request_to_yojson (x : list_entities_detection_v2_jobs_request)
    =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_integer_to_yojson x.max_results);
      ("NextToken", option_to_yojson string__to_yojson x.next_token);
      ("Filter", option_to_yojson comprehend_medical_async_job_filter_to_yojson x.filter);
    ]

let infer_snomedct_request_to_yojson (x : infer_snomedct_request) =
  assoc_to_yojson [ ("Text", Some (ontology_linking_bounded_length_string_to_yojson x.text)) ]

let infer_rx_norm_request_to_yojson (x : infer_rx_norm_request) =
  assoc_to_yojson [ ("Text", Some (ontology_linking_bounded_length_string_to_yojson x.text)) ]

let infer_icd10cm_request_to_yojson (x : infer_icd10cm_request) =
  assoc_to_yojson [ ("Text", Some (ontology_linking_bounded_length_string_to_yojson x.text)) ]

let bounded_length_string_to_yojson = string_to_yojson

let detect_phi_request_to_yojson (x : detect_phi_request) =
  assoc_to_yojson [ ("Text", Some (bounded_length_string_to_yojson x.text)) ]

let detect_entities_v2_request_to_yojson (x : detect_entities_v2_request) =
  assoc_to_yojson [ ("Text", Some (bounded_length_string_to_yojson x.text)) ]

let detect_entities_request_to_yojson (x : detect_entities_request) =
  assoc_to_yojson [ ("Text", Some (bounded_length_string_to_yojson x.text)) ]

let describe_snomedct_inference_job_request_to_yojson (x : describe_snomedct_inference_job_request)
    =
  assoc_to_yojson [ ("JobId", Some (job_id_to_yojson x.job_id)) ]

let describe_rx_norm_inference_job_request_to_yojson (x : describe_rx_norm_inference_job_request) =
  assoc_to_yojson [ ("JobId", Some (job_id_to_yojson x.job_id)) ]

let describe_phi_detection_job_request_to_yojson (x : describe_phi_detection_job_request) =
  assoc_to_yojson [ ("JobId", Some (job_id_to_yojson x.job_id)) ]

let describe_icd10cm_inference_job_request_to_yojson (x : describe_icd10cm_inference_job_request) =
  assoc_to_yojson [ ("JobId", Some (job_id_to_yojson x.job_id)) ]

let describe_entities_detection_v2_job_request_to_yojson
    (x : describe_entities_detection_v2_job_request) =
  assoc_to_yojson [ ("JobId", Some (job_id_to_yojson x.job_id)) ]
