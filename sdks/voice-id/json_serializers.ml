open Smaws_Lib.Json.SerializeHelpers
open Types

let domain_id_to_yojson = string_to_yojson
let watchlist_id_to_yojson = string_to_yojson
let watchlist_name_to_yojson = string_to_yojson
let watchlist_description_to_yojson = string_to_yojson
let score_to_yojson = int_to_yojson
let domain_name_to_yojson = string_to_yojson
let description_to_yojson = string_to_yojson
let kms_key_id_to_yojson = string_to_yojson

let server_side_encryption_configuration_to_yojson (x : server_side_encryption_configuration) =
  assoc_to_yojson [ ("KmsKeyId", Some (kms_key_id_to_yojson x.kms_key_id)) ]

let max_results_for_list_domain_fe_to_yojson = int_to_yojson
let next_token_to_yojson = string_to_yojson

let list_domains_request_to_yojson (x : list_domains_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_for_list_domain_fe_to_yojson x.max_results);
    ]

let delete_domain_request_to_yojson (x : delete_domain_request) =
  assoc_to_yojson [ ("DomainId", Some (domain_id_to_yojson x.domain_id)) ]

let update_domain_request_to_yojson (x : update_domain_request) =
  assoc_to_yojson
    [
      ( "ServerSideEncryptionConfiguration",
        Some (server_side_encryption_configuration_to_yojson x.server_side_encryption_configuration)
      );
      ("Description", option_to_yojson description_to_yojson x.description);
      ("Name", Some (domain_name_to_yojson x.name));
      ("DomainId", Some (domain_id_to_yojson x.domain_id));
    ]

let describe_domain_request_to_yojson (x : describe_domain_request) =
  assoc_to_yojson [ ("DomainId", Some (domain_id_to_yojson x.domain_id)) ]

let client_token_string_to_yojson = string_to_yojson
let tag_key_to_yojson = string_to_yojson
let tag_value_to_yojson = string_to_yojson

let tag_to_yojson (x : tag) =
  assoc_to_yojson
    [ ("Value", Some (tag_value_to_yojson x.value)); ("Key", Some (tag_key_to_yojson x.key)) ]

let tag_list_to_yojson tree = list_to_yojson tag_to_yojson tree

let create_domain_request_to_yojson (x : create_domain_request) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ( "ClientToken",
        Some
          (client_token_string_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ( "ServerSideEncryptionConfiguration",
        Some (server_side_encryption_configuration_to_yojson x.server_side_encryption_configuration)
      );
      ("Description", option_to_yojson description_to_yojson x.description);
      ("Name", Some (domain_name_to_yojson x.name));
    ]

let update_watchlist_request_to_yojson (x : update_watchlist_request) =
  assoc_to_yojson
    [
      ("Description", option_to_yojson watchlist_description_to_yojson x.description);
      ("Name", option_to_yojson watchlist_name_to_yojson x.name);
      ("WatchlistId", Some (watchlist_id_to_yojson x.watchlist_id));
      ("DomainId", Some (domain_id_to_yojson x.domain_id));
    ]

let amazon_resource_name_to_yojson = string_to_yojson
let tag_key_list_to_yojson tree = list_to_yojson tag_key_to_yojson tree

let untag_resource_request_to_yojson (x : untag_resource_request) =
  assoc_to_yojson
    [
      ("TagKeys", Some (tag_key_list_to_yojson x.tag_keys));
      ("ResourceArn", Some (amazon_resource_name_to_yojson x.resource_arn));
    ]

let tag_resource_request_to_yojson (x : tag_resource_request) =
  assoc_to_yojson
    [
      ("Tags", Some (tag_list_to_yojson x.tags));
      ("ResourceArn", Some (amazon_resource_name_to_yojson x.resource_arn));
    ]

let job_name_to_yojson = string_to_yojson
let job_id_to_yojson = string_to_yojson

let speaker_enrollment_job_status_to_yojson (x : speaker_enrollment_job_status) =
  match x with
  | SUBMITTED -> `String "SUBMITTED"
  | IN_PROGRESS -> `String "IN_PROGRESS"
  | COMPLETED -> `String "COMPLETED"
  | COMPLETED_WITH_ERRORS -> `String "COMPLETED_WITH_ERRORS"
  | FAILED -> `String "FAILED"
  | Unknown_value v -> `String v

let iam_role_arn_to_yojson = string_to_yojson

let existing_enrollment_action_to_yojson (x : existing_enrollment_action) =
  match x with
  | SKIP -> `String "SKIP"
  | OVERWRITE -> `String "OVERWRITE"
  | Unknown_value v -> `String v

let fraud_detection_action_to_yojson (x : fraud_detection_action) =
  match x with IGNORE -> `String "IGNORE" | FAIL -> `String "FAIL" | Unknown_value v -> `String v

let enrollment_job_fraud_detection_config_watchlist_ids_to_yojson tree =
  list_to_yojson watchlist_id_to_yojson tree

let enrollment_job_fraud_detection_config_to_yojson (x : enrollment_job_fraud_detection_config) =
  assoc_to_yojson
    [
      ( "WatchlistIds",
        option_to_yojson enrollment_job_fraud_detection_config_watchlist_ids_to_yojson
          x.watchlist_ids );
      ("RiskThreshold", option_to_yojson score_to_yojson x.risk_threshold);
      ( "FraudDetectionAction",
        option_to_yojson fraud_detection_action_to_yojson x.fraud_detection_action );
    ]

let enrollment_config_to_yojson (x : enrollment_config) =
  assoc_to_yojson
    [
      ( "FraudDetectionConfig",
        option_to_yojson enrollment_job_fraud_detection_config_to_yojson x.fraud_detection_config );
      ( "ExistingEnrollmentAction",
        option_to_yojson existing_enrollment_action_to_yojson x.existing_enrollment_action );
    ]

let s3_uri_to_yojson = string_to_yojson

let input_data_config_to_yojson (x : input_data_config) =
  assoc_to_yojson [ ("S3Uri", Some (s3_uri_to_yojson x.s3_uri)) ]

let output_data_config_to_yojson (x : output_data_config) =
  assoc_to_yojson
    [
      ("KmsKeyId", option_to_yojson kms_key_id_to_yojson x.kms_key_id);
      ("S3Uri", Some (s3_uri_to_yojson x.s3_uri));
    ]

let start_speaker_enrollment_job_request_to_yojson (x : start_speaker_enrollment_job_request) =
  assoc_to_yojson
    [
      ("OutputDataConfig", Some (output_data_config_to_yojson x.output_data_config));
      ("InputDataConfig", Some (input_data_config_to_yojson x.input_data_config));
      ("EnrollmentConfig", option_to_yojson enrollment_config_to_yojson x.enrollment_config);
      ("DataAccessRoleArn", Some (iam_role_arn_to_yojson x.data_access_role_arn));
      ("DomainId", Some (domain_id_to_yojson x.domain_id));
      ("JobName", option_to_yojson job_name_to_yojson x.job_name);
      ( "ClientToken",
        Some
          (client_token_string_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
    ]

let fraudster_registration_job_status_to_yojson (x : fraudster_registration_job_status) =
  match x with
  | SUBMITTED -> `String "SUBMITTED"
  | IN_PROGRESS -> `String "IN_PROGRESS"
  | COMPLETED -> `String "COMPLETED"
  | COMPLETED_WITH_ERRORS -> `String "COMPLETED_WITH_ERRORS"
  | FAILED -> `String "FAILED"
  | Unknown_value v -> `String v

let duplicate_registration_action_to_yojson (x : duplicate_registration_action) =
  match x with
  | SKIP -> `String "SKIP"
  | REGISTER_AS_NEW -> `String "REGISTER_AS_NEW"
  | Unknown_value v -> `String v

let registration_config_watchlist_ids_to_yojson tree = list_to_yojson watchlist_id_to_yojson tree

let registration_config_to_yojson (x : registration_config) =
  assoc_to_yojson
    [
      ("WatchlistIds", option_to_yojson registration_config_watchlist_ids_to_yojson x.watchlist_ids);
      ( "FraudsterSimilarityThreshold",
        option_to_yojson score_to_yojson x.fraudster_similarity_threshold );
      ( "DuplicateRegistrationAction",
        option_to_yojson duplicate_registration_action_to_yojson x.duplicate_registration_action );
    ]

let start_fraudster_registration_job_request_to_yojson
    (x : start_fraudster_registration_job_request) =
  assoc_to_yojson
    [
      ("OutputDataConfig", Some (output_data_config_to_yojson x.output_data_config));
      ("InputDataConfig", Some (input_data_config_to_yojson x.input_data_config));
      ("RegistrationConfig", option_to_yojson registration_config_to_yojson x.registration_config);
      ("DataAccessRoleArn", Some (iam_role_arn_to_yojson x.data_access_role_arn));
      ("DomainId", Some (domain_id_to_yojson x.domain_id));
      ("JobName", option_to_yojson job_name_to_yojson x.job_name);
      ( "ClientToken",
        Some
          (client_token_string_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
    ]

let speaker_id_to_yojson = string_to_yojson

let opt_out_speaker_request_to_yojson (x : opt_out_speaker_request) =
  assoc_to_yojson
    [
      ("SpeakerId", Some (speaker_id_to_yojson x.speaker_id));
      ("DomainId", Some (domain_id_to_yojson x.domain_id));
    ]

let max_results_for_list_to_yojson = int_to_yojson

let list_watchlists_request_to_yojson (x : list_watchlists_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_for_list_to_yojson x.max_results);
      ("DomainId", Some (domain_id_to_yojson x.domain_id));
    ]

let list_tags_for_resource_request_to_yojson (x : list_tags_for_resource_request) =
  assoc_to_yojson [ ("ResourceArn", Some (amazon_resource_name_to_yojson x.resource_arn)) ]

let list_speakers_request_to_yojson (x : list_speakers_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_for_list_to_yojson x.max_results);
      ("DomainId", Some (domain_id_to_yojson x.domain_id));
    ]

let list_speaker_enrollment_jobs_request_to_yojson (x : list_speaker_enrollment_jobs_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_for_list_to_yojson x.max_results);
      ("JobStatus", option_to_yojson speaker_enrollment_job_status_to_yojson x.job_status);
      ("DomainId", Some (domain_id_to_yojson x.domain_id));
    ]

let list_fraudsters_request_to_yojson (x : list_fraudsters_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_for_list_to_yojson x.max_results);
      ("WatchlistId", option_to_yojson watchlist_id_to_yojson x.watchlist_id);
      ("DomainId", Some (domain_id_to_yojson x.domain_id));
    ]

let list_fraudster_registration_jobs_request_to_yojson
    (x : list_fraudster_registration_jobs_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_for_list_to_yojson x.max_results);
      ("JobStatus", option_to_yojson fraudster_registration_job_status_to_yojson x.job_status);
      ("DomainId", Some (domain_id_to_yojson x.domain_id));
    ]

let session_name_or_id_to_yojson = string_to_yojson

let evaluate_session_request_to_yojson (x : evaluate_session_request) =
  assoc_to_yojson
    [
      ("SessionNameOrId", Some (session_name_or_id_to_yojson x.session_name_or_id));
      ("DomainId", Some (domain_id_to_yojson x.domain_id));
    ]

let fraudster_id_to_yojson = string_to_yojson

let disassociate_fraudster_request_to_yojson (x : disassociate_fraudster_request) =
  assoc_to_yojson
    [
      ("FraudsterId", Some (fraudster_id_to_yojson x.fraudster_id));
      ("WatchlistId", Some (watchlist_id_to_yojson x.watchlist_id));
      ("DomainId", Some (domain_id_to_yojson x.domain_id));
    ]

let describe_watchlist_request_to_yojson (x : describe_watchlist_request) =
  assoc_to_yojson
    [
      ("WatchlistId", Some (watchlist_id_to_yojson x.watchlist_id));
      ("DomainId", Some (domain_id_to_yojson x.domain_id));
    ]

let describe_speaker_enrollment_job_request_to_yojson (x : describe_speaker_enrollment_job_request)
    =
  assoc_to_yojson
    [
      ("JobId", Some (job_id_to_yojson x.job_id));
      ("DomainId", Some (domain_id_to_yojson x.domain_id));
    ]

let describe_speaker_request_to_yojson (x : describe_speaker_request) =
  assoc_to_yojson
    [
      ("SpeakerId", Some (speaker_id_to_yojson x.speaker_id));
      ("DomainId", Some (domain_id_to_yojson x.domain_id));
    ]

let describe_fraudster_registration_job_request_to_yojson
    (x : describe_fraudster_registration_job_request) =
  assoc_to_yojson
    [
      ("JobId", Some (job_id_to_yojson x.job_id));
      ("DomainId", Some (domain_id_to_yojson x.domain_id));
    ]

let describe_fraudster_request_to_yojson (x : describe_fraudster_request) =
  assoc_to_yojson
    [
      ("FraudsterId", Some (fraudster_id_to_yojson x.fraudster_id));
      ("DomainId", Some (domain_id_to_yojson x.domain_id));
    ]

let delete_watchlist_request_to_yojson (x : delete_watchlist_request) =
  assoc_to_yojson
    [
      ("WatchlistId", Some (watchlist_id_to_yojson x.watchlist_id));
      ("DomainId", Some (domain_id_to_yojson x.domain_id));
    ]

let delete_speaker_request_to_yojson (x : delete_speaker_request) =
  assoc_to_yojson
    [
      ("SpeakerId", Some (speaker_id_to_yojson x.speaker_id));
      ("DomainId", Some (domain_id_to_yojson x.domain_id));
    ]

let delete_fraudster_request_to_yojson (x : delete_fraudster_request) =
  assoc_to_yojson
    [
      ("FraudsterId", Some (fraudster_id_to_yojson x.fraudster_id));
      ("DomainId", Some (domain_id_to_yojson x.domain_id));
    ]

let create_watchlist_request_to_yojson (x : create_watchlist_request) =
  assoc_to_yojson
    [
      ( "ClientToken",
        Some
          (client_token_string_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("Description", option_to_yojson watchlist_description_to_yojson x.description);
      ("Name", Some (watchlist_name_to_yojson x.name));
      ("DomainId", Some (domain_id_to_yojson x.domain_id));
    ]

let associate_fraudster_request_to_yojson (x : associate_fraudster_request) =
  assoc_to_yojson
    [
      ("FraudsterId", Some (fraudster_id_to_yojson x.fraudster_id));
      ("WatchlistId", Some (watchlist_id_to_yojson x.watchlist_id));
      ("DomainId", Some (domain_id_to_yojson x.domain_id));
    ]
