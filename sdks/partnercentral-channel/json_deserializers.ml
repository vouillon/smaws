open Smaws_Lib.Json.DeserializeHelpers
open Types

let validation_exception_reason_of_yojson (tree : t) path =
  ((match tree with
    | `String "BUSINESS_VALIDATION_FAILED" -> BUSINESS_VALIDATION_FAILED
    | `String "REQUEST_VALIDATION_FAILED" -> REQUEST_VALIDATION_FAILED
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "ValidationExceptionReason")
     : validation_exception_reason)
    : validation_exception_reason)

let validation_exception_field_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     message =
       value_for_key_or ~default:"" Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson
         "message" _list path;
     code =
       value_for_key_or ~default:"" Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson "code"
         _list path;
     name =
       value_for_key_or ~default:"" Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson "name"
         _list path;
   }
    : validation_exception_field)

let validation_exception_field_list_of_yojson tree path =
  list_of_yojson validation_exception_field_of_yojson tree path

let validation_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     field_list =
       option_of_yojson
         (value_for_key validation_exception_field_list_of_yojson "fieldList")
         _list path;
     reason =
       value_for_key_or
         ~default:(Unknown_value "" : validation_exception_reason)
         validation_exception_reason_of_yojson "reason" _list path;
     message =
       value_for_key_or ~default:"" Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson
         "message" _list path;
   }
    : validation_exception)

let arn_of_yojson = string_of_yojson
let relationship_id_of_yojson = string_of_yojson
let revision_of_yojson = string_of_yojson
let relationship_display_name_of_yojson = string_of_yojson

let update_relationship_detail_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     display_name =
       option_of_yojson (value_for_key relationship_display_name_of_yojson "displayName") _list path;
     revision = option_of_yojson (value_for_key revision_of_yojson "revision") _list path;
     id = option_of_yojson (value_for_key relationship_id_of_yojson "id") _list path;
     arn = option_of_yojson (value_for_key arn_of_yojson "arn") _list path;
   }
    : update_relationship_detail)

let update_relationship_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     relationship_detail =
       option_of_yojson
         (value_for_key update_relationship_detail_of_yojson "relationshipDetail")
         _list path;
   }
    : update_relationship_response)

let catalog_of_yojson = string_of_yojson
let account_id_of_yojson = string_of_yojson

let throttling_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     quota_code =
       option_of_yojson
         (value_for_key Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson "quotaCode")
         _list path;
     service_code =
       option_of_yojson
         (value_for_key Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson "serviceCode")
         _list path;
     message =
       value_for_key_or ~default:"" Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson
         "message" _list path;
   }
    : throttling_exception)

let resource_not_found_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     resource_type =
       option_of_yojson
         (value_for_key Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson "resourceType")
         _list path;
     resource_id =
       option_of_yojson
         (value_for_key Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson "resourceId")
         _list path;
     message =
       value_for_key_or ~default:"" Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson
         "message" _list path;
   }
    : resource_not_found_exception)

let internal_server_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     message =
       value_for_key_or ~default:"" Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson
         "message" _list path;
   }
    : internal_server_exception)

let conflict_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     resource_type =
       value_for_key_or ~default:"" Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson
         "resourceType" _list path;
     resource_id =
       value_for_key_or ~default:"" Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson
         "resourceId" _list path;
     message =
       value_for_key_or ~default:"" Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson
         "message" _list path;
   }
    : conflict_exception)

let access_denied_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     reason =
       option_of_yojson
         (value_for_key Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson "reason")
         _list path;
     message =
       value_for_key_or ~default:"" Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson
         "message" _list path;
   }
    : access_denied_exception)

let program_management_account_id_of_yojson = string_of_yojson
let program_management_account_display_name_of_yojson = string_of_yojson

let update_program_management_account_detail_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     display_name =
       option_of_yojson
         (value_for_key program_management_account_display_name_of_yojson "displayName")
         _list path;
     revision = option_of_yojson (value_for_key revision_of_yojson "revision") _list path;
     arn = option_of_yojson (value_for_key arn_of_yojson "arn") _list path;
     id = option_of_yojson (value_for_key program_management_account_id_of_yojson "id") _list path;
   }
    : update_program_management_account_detail)

let update_program_management_account_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     program_management_account_detail =
       option_of_yojson
         (value_for_key update_program_management_account_detail_of_yojson
            "programManagementAccountDetail")
         _list path;
   }
    : update_program_management_account_response)

let untag_resource_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  (() : unit)

let tag_key_of_yojson = string_of_yojson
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

let service_period_type_of_yojson (tree : t) path =
  ((match tree with
    | `String "FIXED_COMMITMENT_PERIOD" -> FIXED_COMMITMENT_PERIOD
    | `String "MINIMUM_NOTICE_PERIOD" -> MINIMUM_NOTICE_PERIOD
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "ServicePeriodType")
     : service_period_type)
    : service_period_type)

let note_of_yojson = string_of_yojson
let minimum_notice_days_of_yojson = string_of_yojson
let date_time_of_yojson = timestamp_iso_8601_of_yojson

let start_service_period_handshake_detail_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     end_date = option_of_yojson (value_for_key date_time_of_yojson "endDate") _list path;
     start_date = option_of_yojson (value_for_key date_time_of_yojson "startDate") _list path;
     minimum_notice_days =
       option_of_yojson (value_for_key minimum_notice_days_of_yojson "minimumNoticeDays") _list path;
     service_period_type =
       option_of_yojson (value_for_key service_period_type_of_yojson "servicePeriodType") _list path;
     note = option_of_yojson (value_for_key note_of_yojson "note") _list path;
   }
    : start_service_period_handshake_detail)

let service_quota_exceeded_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     quota_code =
       value_for_key_or ~default:"" Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson
         "quotaCode" _list path;
     resource_type =
       value_for_key_or ~default:"" Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson
         "resourceType" _list path;
     resource_id =
       value_for_key_or ~default:"" Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson
         "resourceId" _list path;
     message =
       value_for_key_or ~default:"" Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson
         "message" _list path;
   }
    : service_quota_exceeded_exception)

let sector_of_yojson (tree : t) path =
  ((match tree with
    | `String "GOVERNMENT_EXCEPTION" -> GOVERNMENT_EXCEPTION
    | `String "GOVERNMENT" -> GOVERNMENT
    | `String "COMMERCIAL" -> COMMERCIAL
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "Sector")
     : sector)
    : sector)

let revoke_service_period_handshake_detail_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     end_date = option_of_yojson (value_for_key date_time_of_yojson "endDate") _list path;
     start_date = option_of_yojson (value_for_key date_time_of_yojson "startDate") _list path;
     minimum_notice_days =
       option_of_yojson (value_for_key minimum_notice_days_of_yojson "minimumNoticeDays") _list path;
     service_period_type =
       option_of_yojson (value_for_key service_period_type_of_yojson "servicePeriodType") _list path;
     note = option_of_yojson (value_for_key note_of_yojson "note") _list path;
   }
    : revoke_service_period_handshake_detail)

let resale_account_model_of_yojson (tree : t) path =
  ((match tree with
    | `String "SOLUTION_PROVIDER" -> SOLUTION_PROVIDER
    | `String "END_CUSTOMER" -> END_CUSTOMER
    | `String "DISTRIBUTOR" -> DISTRIBUTOR
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "ResaleAccountModel")
     : resale_account_model)
    : resale_account_model)

let association_type_of_yojson (tree : t) path =
  ((match tree with
    | `String "INTERNAL" -> INTERNAL
    | `String "END_CUSTOMER" -> END_CUSTOMER
    | `String "DOWNSTREAM_SELLER" -> DOWNSTREAM_SELLER
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "AssociationType")
     : association_type)
    : association_type)

let relationship_summary_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     start_date = option_of_yojson (value_for_key date_time_of_yojson "startDate") _list path;
     updated_at = option_of_yojson (value_for_key date_time_of_yojson "updatedAt") _list path;
     created_at = option_of_yojson (value_for_key date_time_of_yojson "createdAt") _list path;
     sector = option_of_yojson (value_for_key sector_of_yojson "sector") _list path;
     display_name =
       option_of_yojson (value_for_key relationship_display_name_of_yojson "displayName") _list path;
     associated_account_id =
       option_of_yojson (value_for_key account_id_of_yojson "associatedAccountId") _list path;
     program_management_account_id =
       option_of_yojson
         (value_for_key program_management_account_id_of_yojson "programManagementAccountId")
         _list path;
     association_type =
       option_of_yojson (value_for_key association_type_of_yojson "associationType") _list path;
     catalog = option_of_yojson (value_for_key catalog_of_yojson "catalog") _list path;
     revision = option_of_yojson (value_for_key revision_of_yojson "revision") _list path;
     id = option_of_yojson (value_for_key relationship_id_of_yojson "id") _list path;
     arn = option_of_yojson (value_for_key arn_of_yojson "arn") _list path;
   }
    : relationship_summary)

let relationship_summaries_of_yojson tree path =
  list_of_yojson relationship_summary_of_yojson tree path

let next_token_of_yojson = string_of_yojson

let list_relationships_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     next_token = option_of_yojson (value_for_key next_token_of_yojson "nextToken") _list path;
     items = option_of_yojson (value_for_key relationship_summaries_of_yojson "items") _list path;
   }
    : list_relationships_response)

let delete_relationship_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  (() : unit)

let relationship_detail_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     start_date = option_of_yojson (value_for_key date_time_of_yojson "startDate") _list path;
     updated_at = option_of_yojson (value_for_key date_time_of_yojson "updatedAt") _list path;
     created_at = option_of_yojson (value_for_key date_time_of_yojson "createdAt") _list path;
     sector = option_of_yojson (value_for_key sector_of_yojson "sector") _list path;
     resale_account_model =
       option_of_yojson
         (value_for_key resale_account_model_of_yojson "resaleAccountModel")
         _list path;
     display_name =
       option_of_yojson (value_for_key relationship_display_name_of_yojson "displayName") _list path;
     associated_account_id =
       option_of_yojson (value_for_key account_id_of_yojson "associatedAccountId") _list path;
     program_management_account_id =
       option_of_yojson
         (value_for_key program_management_account_id_of_yojson "programManagementAccountId")
         _list path;
     association_type =
       option_of_yojson (value_for_key association_type_of_yojson "associationType") _list path;
     catalog = option_of_yojson (value_for_key catalog_of_yojson "catalog") _list path;
     revision = option_of_yojson (value_for_key revision_of_yojson "revision") _list path;
     id = option_of_yojson (value_for_key relationship_id_of_yojson "id") _list path;
     arn = option_of_yojson (value_for_key arn_of_yojson "arn") _list path;
   }
    : relationship_detail)

let get_relationship_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     relationship_detail =
       option_of_yojson
         (value_for_key relationship_detail_of_yojson "relationshipDetail")
         _list path;
   }
    : get_relationship_response)

let create_relationship_detail_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     id = option_of_yojson (value_for_key relationship_id_of_yojson "id") _list path;
     arn = option_of_yojson (value_for_key arn_of_yojson "arn") _list path;
   }
    : create_relationship_detail)

let create_relationship_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     relationship_detail =
       option_of_yojson
         (value_for_key create_relationship_detail_of_yojson "relationshipDetail")
         _list path;
   }
    : create_relationship_response)

let channel_handshake_id_of_yojson = string_of_yojson

let handshake_status_of_yojson (tree : t) path =
  ((match tree with
    | `String "EXPIRED" -> EXPIRED
    | `String "CANCELED" -> CANCELED
    | `String "REJECTED" -> REJECTED
    | `String "ACCEPTED" -> ACCEPTED
    | `String "PENDING" -> PENDING
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "HandshakeStatus")
     : handshake_status)
    : handshake_status)

let reject_channel_handshake_detail_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     status = option_of_yojson (value_for_key handshake_status_of_yojson "status") _list path;
     arn = option_of_yojson (value_for_key arn_of_yojson "arn") _list path;
     id = option_of_yojson (value_for_key channel_handshake_id_of_yojson "id") _list path;
   }
    : reject_channel_handshake_detail)

let reject_channel_handshake_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     channel_handshake_detail =
       option_of_yojson
         (value_for_key reject_channel_handshake_detail_of_yojson "channelHandshakeDetail")
         _list path;
   }
    : reject_channel_handshake_response)

let program_of_yojson (tree : t) path =
  ((match tree with
    | `String "DISTRIBUTION_SELLER" -> DISTRIBUTION_SELLER
    | `String "DISTRIBUTION" -> DISTRIBUTION
    | `String "SOLUTION_PROVIDER" -> SOLUTION_PROVIDER
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "Program")
     : program)
    : program)

let program_management_account_status_of_yojson (tree : t) path =
  ((match tree with
    | `String "INACTIVE" -> INACTIVE
    | `String "ACTIVE" -> ACTIVE
    | `String "PENDING" -> PENDING
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "ProgramManagementAccountStatus")
     : program_management_account_status)
    : program_management_account_status)

let program_management_account_summary_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     status =
       option_of_yojson
         (value_for_key program_management_account_status_of_yojson "status")
         _list path;
     start_date = option_of_yojson (value_for_key date_time_of_yojson "startDate") _list path;
     updated_at = option_of_yojson (value_for_key date_time_of_yojson "updatedAt") _list path;
     created_at = option_of_yojson (value_for_key date_time_of_yojson "createdAt") _list path;
     arn = option_of_yojson (value_for_key arn_of_yojson "arn") _list path;
     account_id = option_of_yojson (value_for_key account_id_of_yojson "accountId") _list path;
     display_name =
       option_of_yojson
         (value_for_key program_management_account_display_name_of_yojson "displayName")
         _list path;
     program = option_of_yojson (value_for_key program_of_yojson "program") _list path;
     catalog = option_of_yojson (value_for_key catalog_of_yojson "catalog") _list path;
     revision = option_of_yojson (value_for_key revision_of_yojson "revision") _list path;
     id = option_of_yojson (value_for_key program_management_account_id_of_yojson "id") _list path;
   }
    : program_management_account_summary)

let program_management_account_summaries_of_yojson tree path =
  list_of_yojson program_management_account_summary_of_yojson tree path

let list_program_management_accounts_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     next_token = option_of_yojson (value_for_key next_token_of_yojson "nextToken") _list path;
     items =
       option_of_yojson
         (value_for_key program_management_account_summaries_of_yojson "items")
         _list path;
   }
    : list_program_management_accounts_response)

let delete_program_management_account_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  (() : unit)

let create_program_management_account_detail_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     arn = option_of_yojson (value_for_key arn_of_yojson "arn") _list path;
     id = option_of_yojson (value_for_key program_management_account_id_of_yojson "id") _list path;
   }
    : create_program_management_account_detail)

let create_program_management_account_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     program_management_account_detail =
       option_of_yojson
         (value_for_key create_program_management_account_detail_of_yojson
            "programManagementAccountDetail")
         _list path;
   }
    : create_program_management_account_response)

let program_management_account_handshake_detail_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ program = option_of_yojson (value_for_key program_of_yojson "program") _list path }
    : program_management_account_handshake_detail)

let partner_profile_display_name_of_yojson = string_of_yojson

let cancel_channel_handshake_detail_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     status = option_of_yojson (value_for_key handshake_status_of_yojson "status") _list path;
     arn = option_of_yojson (value_for_key arn_of_yojson "arn") _list path;
     id = option_of_yojson (value_for_key channel_handshake_id_of_yojson "id") _list path;
   }
    : cancel_channel_handshake_detail)

let cancel_channel_handshake_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     channel_handshake_detail =
       option_of_yojson
         (value_for_key cancel_channel_handshake_detail_of_yojson "channelHandshakeDetail")
         _list path;
   }
    : cancel_channel_handshake_response)

let accept_channel_handshake_detail_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     status = option_of_yojson (value_for_key handshake_status_of_yojson "status") _list path;
     arn = option_of_yojson (value_for_key arn_of_yojson "arn") _list path;
     id = option_of_yojson (value_for_key channel_handshake_id_of_yojson "id") _list path;
   }
    : accept_channel_handshake_detail)

let accept_channel_handshake_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     channel_handshake_detail =
       option_of_yojson
         (value_for_key accept_channel_handshake_detail_of_yojson "channelHandshakeDetail")
         _list path;
   }
    : accept_channel_handshake_response)

let handshake_type_of_yojson (tree : t) path =
  ((match tree with
    | `String "PROGRAM_MANAGEMENT_ACCOUNT" -> PROGRAM_MANAGEMENT_ACCOUNT
    | `String "REVOKE_SERVICE_PERIOD" -> REVOKE_SERVICE_PERIOD
    | `String "START_SERVICE_PERIOD" -> START_SERVICE_PERIOD
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "HandshakeType")
     : handshake_type)
    : handshake_type)

let associated_resource_id_of_yojson = string_of_yojson

let handshake_detail_of_yojson (tree : t) path =
  let key, value_ = union_member_of_yojson tree path in
  (match key with
   | "programManagementAccountHandshakeDetail" ->
       ProgramManagementAccountHandshakeDetail
         (program_management_account_handshake_detail_of_yojson value_ path)
   | "revokeServicePeriodHandshakeDetail" ->
       RevokeServicePeriodHandshakeDetail
         (revoke_service_period_handshake_detail_of_yojson value_ path)
   | "startServicePeriodHandshakeDetail" ->
       StartServicePeriodHandshakeDetail
         (start_service_period_handshake_detail_of_yojson value_ path)
   | unknown -> Unknown_value unknown
    : handshake_detail)

let channel_handshake_summary_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     status = option_of_yojson (value_for_key handshake_status_of_yojson "status") _list path;
     updated_at = option_of_yojson (value_for_key date_time_of_yojson "updatedAt") _list path;
     created_at = option_of_yojson (value_for_key date_time_of_yojson "createdAt") _list path;
     detail = option_of_yojson (value_for_key handshake_detail_of_yojson "detail") _list path;
     associated_resource_id =
       option_of_yojson
         (value_for_key associated_resource_id_of_yojson "associatedResourceId")
         _list path;
     receiver_account_id =
       option_of_yojson (value_for_key account_id_of_yojson "receiverAccountId") _list path;
     sender_display_name =
       option_of_yojson
         (value_for_key partner_profile_display_name_of_yojson "senderDisplayName")
         _list path;
     sender_account_id =
       option_of_yojson (value_for_key account_id_of_yojson "senderAccountId") _list path;
     owner_account_id =
       option_of_yojson (value_for_key account_id_of_yojson "ownerAccountId") _list path;
     handshake_type =
       option_of_yojson (value_for_key handshake_type_of_yojson "handshakeType") _list path;
     catalog = option_of_yojson (value_for_key catalog_of_yojson "catalog") _list path;
     arn = option_of_yojson (value_for_key arn_of_yojson "arn") _list path;
     id = option_of_yojson (value_for_key channel_handshake_id_of_yojson "id") _list path;
   }
    : channel_handshake_summary)

let channel_handshake_summaries_of_yojson tree path =
  list_of_yojson channel_handshake_summary_of_yojson tree path

let list_channel_handshakes_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     next_token = option_of_yojson (value_for_key next_token_of_yojson "nextToken") _list path;
     items =
       option_of_yojson (value_for_key channel_handshake_summaries_of_yojson "items") _list path;
   }
    : list_channel_handshakes_response)

let create_channel_handshake_detail_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     arn = option_of_yojson (value_for_key arn_of_yojson "arn") _list path;
     id = option_of_yojson (value_for_key channel_handshake_id_of_yojson "id") _list path;
   }
    : create_channel_handshake_detail)

let create_channel_handshake_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     channel_handshake_detail =
       option_of_yojson
         (value_for_key create_channel_handshake_detail_of_yojson "channelHandshakeDetail")
         _list path;
   }
    : create_channel_handshake_response)

let list_tags_for_resource_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ tags = option_of_yojson (value_for_key tag_list_of_yojson "tags") _list path }
    : list_tags_for_resource_response)
