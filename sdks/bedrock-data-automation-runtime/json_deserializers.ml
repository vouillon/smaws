open Smaws_Lib.Json.DeserializeHelpers
open Types

let non_blank_string_of_yojson = string_of_yojson

let validation_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key non_blank_string_of_yojson "message") _list path }
    : validation_exception)

let untag_resource_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  (() : unit)

let tag_key_of_yojson = string_of_yojson

let throttling_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key non_blank_string_of_yojson "message") _list path }
    : throttling_exception)

let resource_not_found_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key non_blank_string_of_yojson "message") _list path }
    : resource_not_found_exception)

let internal_server_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key non_blank_string_of_yojson "message") _list path }
    : internal_server_exception)

let access_denied_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key non_blank_string_of_yojson "message") _list path }
    : access_denied_exception)

let tag_value_of_yojson = string_of_yojson

let tag_resource_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  (() : unit)

let tag_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     value = value_for_key_or ~default:"" tag_value_of_yojson "value" _list path;
     key = value_for_key_or ~default:"" tag_key_of_yojson "key" _list path;
   }
    : tag)

let tag_list_of_yojson tree path = list_of_yojson tag_of_yojson tree path

let service_quota_exceeded_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key non_blank_string_of_yojson "message") _list path }
    : service_quota_exceeded_exception)

let s3_uri_of_yojson = string_of_yojson

let service_unavailable_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key non_blank_string_of_yojson "message") _list path }
    : service_unavailable_exception)

let semantic_modality_of_yojson (tree : t) path =
  ((match tree with
    | `String "VIDEO" -> VIDEO
    | `String "AUDIO" -> AUDIO
    | `String "IMAGE" -> IMAGE
    | `String "DOCUMENT" -> DOCUMENT
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "SemanticModality")
     : semantic_modality)
    : semantic_modality)

let custom_output_status_of_yojson (tree : t) path =
  ((match tree with
    | `String "NO_MATCH" -> NO_MATCH
    | `String "MATCH" -> MATCH
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "CustomOutputStatus")
     : custom_output_status)
    : custom_output_status)

let output_segment_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     standard_output =
       option_of_yojson
         (value_for_key Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson "standardOutput")
         _list path;
     custom_output =
       option_of_yojson
         (value_for_key Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson "customOutput")
         _list path;
     custom_output_status =
       option_of_yojson
         (value_for_key custom_output_status_of_yojson "customOutputStatus")
         _list path;
   }
    : output_segment)

let output_segment_list_of_yojson tree path = list_of_yojson output_segment_of_yojson tree path

let output_configuration_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ s3_uri = value_for_key_or ~default:"" s3_uri_of_yojson "s3Uri" _list path }
    : output_configuration)

let list_tags_for_resource_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ tags = option_of_yojson (value_for_key tag_list_of_yojson "tags") _list path }
    : list_tags_for_resource_response)

let invoke_data_automation_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     output_segments =
       option_of_yojson (value_for_key output_segment_list_of_yojson "outputSegments") _list path;
     semantic_modality =
       value_for_key_or
         ~default:(Unknown_value "" : semantic_modality)
         semantic_modality_of_yojson "semanticModality" _list path;
     output_configuration =
       option_of_yojson
         (value_for_key output_configuration_of_yojson "outputConfiguration")
         _list path;
   }
    : invoke_data_automation_response)

let invocation_arn_of_yojson = string_of_yojson

let invoke_data_automation_async_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     invocation_arn =
       value_for_key_or ~default:"" invocation_arn_of_yojson "invocationArn" _list path;
   }
    : invoke_data_automation_async_response)

let automation_job_status_of_yojson (tree : t) path =
  ((match tree with
    | `String "ClientError" -> CLIENT_ERROR
    | `String "ServiceError" -> SERVICE_ERROR
    | `String "Success" -> SUCCESS
    | `String "InProgress" -> IN_PROGRESS
    | `String "Created" -> CREATED
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "AutomationJobStatus")
     : automation_job_status)
    : automation_job_status)

let get_data_automation_status_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     job_duration_in_seconds =
       option_of_yojson
         (value_for_key Smaws_Lib.Smithy_api.Json_deserializers.integer_of_yojson
            "jobDurationInSeconds")
         _list path;
     job_completion_time =
       option_of_yojson
         (value_for_key Smaws_Lib.Smithy_api.Json_deserializers.timestamp_iso_8601_of_yojson
            "jobCompletionTime")
         _list path;
     job_submission_time =
       option_of_yojson
         (value_for_key Smaws_Lib.Smithy_api.Json_deserializers.timestamp_iso_8601_of_yojson
            "jobSubmissionTime")
         _list path;
     output_configuration =
       option_of_yojson
         (value_for_key output_configuration_of_yojson "outputConfiguration")
         _list path;
     error_message =
       option_of_yojson
         (value_for_key Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson "errorMessage")
         _list path;
     error_type =
       option_of_yojson
         (value_for_key Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson "errorType")
         _list path;
     status = option_of_yojson (value_for_key automation_job_status_of_yojson "status") _list path;
   }
    : get_data_automation_status_response)
