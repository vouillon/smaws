open Smaws_Lib.Json.SerializeHelpers
open Types

let resource_name_to_yojson = string_to_yojson
let timestamp_to_yojson = timestamp_epoch_seconds_to_yojson
let description_to_yojson = string_to_yojson
let s3_uri_to_yojson = string_to_yojson

let parallel_data_format_to_yojson (x : parallel_data_format) =
  match x with
  | TMX -> `String "TMX"
  | CSV -> `String "CSV"
  | TSV -> `String "TSV"
  | Unknown_value v -> `String v

let parallel_data_config_to_yojson (x : parallel_data_config) =
  assoc_to_yojson
    [
      ("Format", option_to_yojson parallel_data_format_to_yojson x.format);
      ("S3Uri", option_to_yojson s3_uri_to_yojson x.s3_uri);
    ]

let client_token_string_to_yojson = string_to_yojson

let update_parallel_data_request_to_yojson (x : update_parallel_data_request) =
  assoc_to_yojson
    [
      ("ClientToken", Some (client_token_string_to_yojson x.client_token));
      ("ParallelDataConfig", Some (parallel_data_config_to_yojson x.parallel_data_config));
      ("Description", option_to_yojson description_to_yojson x.description);
      ("Name", Some (resource_name_to_yojson x.name));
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

let language_code_string_to_yojson = string_to_yojson

let formality_to_yojson (x : formality) =
  match x with
  | INFORMAL -> `String "INFORMAL"
  | FORMAL -> `String "FORMAL"
  | Unknown_value v -> `String v

let profanity_to_yojson (x : profanity) =
  match x with MASK -> `String "MASK" | Unknown_value v -> `String v

let brevity_to_yojson (x : brevity) =
  match x with ON -> `String "ON" | Unknown_value v -> `String v

let translation_settings_to_yojson (x : translation_settings) =
  assoc_to_yojson
    [
      ("Brevity", option_to_yojson brevity_to_yojson x.brevity);
      ("Profanity", option_to_yojson profanity_to_yojson x.profanity);
      ("Formality", option_to_yojson formality_to_yojson x.formality);
    ]

let bounded_length_string_to_yojson = string_to_yojson
let resource_name_list_to_yojson tree = list_to_yojson resource_name_to_yojson tree

let translate_text_request_to_yojson (x : translate_text_request) =
  assoc_to_yojson
    [
      ("Settings", option_to_yojson translation_settings_to_yojson x.settings);
      ("TargetLanguageCode", Some (language_code_string_to_yojson x.target_language_code));
      ("SourceLanguageCode", Some (language_code_string_to_yojson x.source_language_code));
      ("TerminologyNames", option_to_yojson resource_name_list_to_yojson x.terminology_names);
      ("Text", Some (bounded_length_string_to_yojson x.text));
    ]

let document_content_to_yojson = blob_to_yojson
let content_type_to_yojson = string_to_yojson

let document_to_yojson (x : document) =
  assoc_to_yojson
    [
      ("ContentType", Some (content_type_to_yojson x.content_type));
      ("Content", Some (document_content_to_yojson x.content));
    ]

let translate_document_request_to_yojson (x : translate_document_request) =
  assoc_to_yojson
    [
      ("Settings", option_to_yojson translation_settings_to_yojson x.settings);
      ("TargetLanguageCode", Some (language_code_string_to_yojson x.target_language_code));
      ("SourceLanguageCode", Some (language_code_string_to_yojson x.source_language_code));
      ("TerminologyNames", option_to_yojson resource_name_list_to_yojson x.terminology_names);
      ("Document", Some (document_to_yojson x.document));
    ]

let job_id_to_yojson = string_to_yojson
let job_name_to_yojson = string_to_yojson

let job_status_to_yojson (x : job_status) =
  match x with
  | STOPPED -> `String "STOPPED"
  | STOP_REQUESTED -> `String "STOP_REQUESTED"
  | FAILED -> `String "FAILED"
  | COMPLETED_WITH_ERROR -> `String "COMPLETED_WITH_ERROR"
  | COMPLETED -> `String "COMPLETED"
  | IN_PROGRESS -> `String "IN_PROGRESS"
  | SUBMITTED -> `String "SUBMITTED"
  | Unknown_value v -> `String v

let target_language_code_string_list_to_yojson tree =
  list_to_yojson language_code_string_to_yojson tree

let input_data_config_to_yojson (x : input_data_config) =
  assoc_to_yojson
    [
      ("ContentType", Some (content_type_to_yojson x.content_type));
      ("S3Uri", Some (s3_uri_to_yojson x.s3_uri));
    ]

let encryption_key_type_to_yojson (x : encryption_key_type) =
  match x with KMS -> `String "KMS" | Unknown_value v -> `String v

let encryption_key_i_d_to_yojson = string_to_yojson

let encryption_key_to_yojson (x : encryption_key) =
  assoc_to_yojson
    [
      ("Id", Some (encryption_key_i_d_to_yojson x.id));
      ("Type", Some (encryption_key_type_to_yojson x.type_));
    ]

let output_data_config_to_yojson (x : output_data_config) =
  assoc_to_yojson
    [
      ("EncryptionKey", option_to_yojson encryption_key_to_yojson x.encryption_key);
      ("S3Uri", Some (s3_uri_to_yojson x.s3_uri));
    ]

let iam_role_arn_to_yojson = string_to_yojson

let text_translation_job_filter_to_yojson (x : text_translation_job_filter) =
  assoc_to_yojson
    [
      ("SubmittedAfterTime", option_to_yojson timestamp_to_yojson x.submitted_after_time);
      ("SubmittedBeforeTime", option_to_yojson timestamp_to_yojson x.submitted_before_time);
      ("JobStatus", option_to_yojson job_status_to_yojson x.job_status);
      ("JobName", option_to_yojson job_name_to_yojson x.job_name);
    ]

let directionality_to_yojson (x : directionality) =
  match x with MULTI -> `String "MULTI" | UNI -> `String "UNI" | Unknown_value v -> `String v

let terminology_data_format_to_yojson (x : terminology_data_format) =
  match x with
  | TSV -> `String "TSV"
  | TMX -> `String "TMX"
  | CSV -> `String "CSV"
  | Unknown_value v -> `String v

let terminology_file_to_yojson = blob_to_yojson

let terminology_data_to_yojson (x : terminology_data) =
  assoc_to_yojson
    [
      ("Directionality", option_to_yojson directionality_to_yojson x.directionality);
      ("Format", Some (terminology_data_format_to_yojson x.format));
      ("File", Some (terminology_file_to_yojson x.file));
    ]

let tag_value_to_yojson = string_to_yojson

let tag_to_yojson (x : tag) =
  assoc_to_yojson
    [ ("Value", Some (tag_value_to_yojson x.value)); ("Key", Some (tag_key_to_yojson x.key)) ]

let tag_list_to_yojson tree = list_to_yojson tag_to_yojson tree

let tag_resource_request_to_yojson (x : tag_resource_request) =
  assoc_to_yojson
    [
      ("Tags", Some (tag_list_to_yojson x.tags));
      ("ResourceArn", Some (resource_arn_to_yojson x.resource_arn));
    ]

let stop_text_translation_job_request_to_yojson (x : stop_text_translation_job_request) =
  assoc_to_yojson [ ("JobId", Some (job_id_to_yojson x.job_id)) ]

let start_text_translation_job_request_to_yojson (x : start_text_translation_job_request) =
  assoc_to_yojson
    [
      ("Settings", option_to_yojson translation_settings_to_yojson x.settings);
      ("ClientToken", Some (client_token_string_to_yojson x.client_token));
      ("ParallelDataNames", option_to_yojson resource_name_list_to_yojson x.parallel_data_names);
      ("TerminologyNames", option_to_yojson resource_name_list_to_yojson x.terminology_names);
      ( "TargetLanguageCodes",
        Some (target_language_code_string_list_to_yojson x.target_language_codes) );
      ("SourceLanguageCode", Some (language_code_string_to_yojson x.source_language_code));
      ("DataAccessRoleArn", Some (iam_role_arn_to_yojson x.data_access_role_arn));
      ("OutputDataConfig", Some (output_data_config_to_yojson x.output_data_config));
      ("InputDataConfig", Some (input_data_config_to_yojson x.input_data_config));
      ("JobName", option_to_yojson job_name_to_yojson x.job_name);
    ]

let next_token_to_yojson = string_to_yojson

let merge_strategy_to_yojson (x : merge_strategy) =
  match x with OVERWRITE -> `String "OVERWRITE" | Unknown_value v -> `String v

let max_results_integer_to_yojson = int_to_yojson

let list_text_translation_jobs_request_to_yojson (x : list_text_translation_jobs_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_integer_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("Filter", option_to_yojson text_translation_job_filter_to_yojson x.filter);
    ]

let list_terminologies_request_to_yojson (x : list_terminologies_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_integer_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
    ]

let list_tags_for_resource_request_to_yojson (x : list_tags_for_resource_request) =
  assoc_to_yojson [ ("ResourceArn", Some (resource_arn_to_yojson x.resource_arn)) ]

let list_parallel_data_request_to_yojson (x : list_parallel_data_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_integer_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
    ]

let display_language_code_to_yojson (x : display_language_code) =
  match x with
  | ZH_TW -> `String "zh-TW"
  | ZH -> `String "zh"
  | PT -> `String "pt"
  | KO -> `String "ko"
  | JA -> `String "ja"
  | IT -> `String "it"
  | FR -> `String "fr"
  | ES -> `String "es"
  | EN -> `String "en"
  | DE -> `String "de"
  | Unknown_value v -> `String v

let list_languages_request_to_yojson (x : list_languages_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_integer_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ( "DisplayLanguageCode",
        option_to_yojson display_language_code_to_yojson x.display_language_code );
    ]

let import_terminology_request_to_yojson (x : import_terminology_request) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ("EncryptionKey", option_to_yojson encryption_key_to_yojson x.encryption_key);
      ("TerminologyData", Some (terminology_data_to_yojson x.terminology_data));
      ("Description", option_to_yojson description_to_yojson x.description);
      ("MergeStrategy", Some (merge_strategy_to_yojson x.merge_strategy));
      ("Name", Some (resource_name_to_yojson x.name));
    ]

let get_terminology_request_to_yojson (x : get_terminology_request) =
  assoc_to_yojson
    [
      ( "TerminologyDataFormat",
        option_to_yojson terminology_data_format_to_yojson x.terminology_data_format );
      ("Name", Some (resource_name_to_yojson x.name));
    ]

let get_parallel_data_request_to_yojson (x : get_parallel_data_request) =
  assoc_to_yojson [ ("Name", Some (resource_name_to_yojson x.name)) ]

let describe_text_translation_job_request_to_yojson (x : describe_text_translation_job_request) =
  assoc_to_yojson [ ("JobId", Some (job_id_to_yojson x.job_id)) ]

let delete_terminology_request_to_yojson (x : delete_terminology_request) =
  assoc_to_yojson [ ("Name", Some (resource_name_to_yojson x.name)) ]

let delete_parallel_data_request_to_yojson (x : delete_parallel_data_request) =
  assoc_to_yojson [ ("Name", Some (resource_name_to_yojson x.name)) ]

let create_parallel_data_request_to_yojson (x : create_parallel_data_request) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ("ClientToken", Some (client_token_string_to_yojson x.client_token));
      ("EncryptionKey", option_to_yojson encryption_key_to_yojson x.encryption_key);
      ("ParallelDataConfig", Some (parallel_data_config_to_yojson x.parallel_data_config));
      ("Description", option_to_yojson description_to_yojson x.description);
      ("Name", Some (resource_name_to_yojson x.name));
    ]
