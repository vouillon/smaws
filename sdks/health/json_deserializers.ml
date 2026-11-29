open Smaws_Lib.Json.DeserializeHelpers
open Types

let timestamp_of_yojson = timestamp_epoch_seconds_of_yojson
let tag_value_of_yojson = string_of_yojson
let tag_key_of_yojson = string_of_yojson
let tag_set_of_yojson tree path = map_of_yojson tag_key_of_yojson tag_value_of_yojson tree path
let string__of_yojson = string_of_yojson
let service_of_yojson = string_of_yojson
let region_of_yojson = string_of_yojson
let next_token_of_yojson = string_of_yojson
let metadata_value_of_yojson = string_of_yojson
let metadata_key_of_yojson = string_of_yojson
let health_service_access_status_for_organization_of_yojson = string_of_yojson
let event_type_code_of_yojson = string_of_yojson

let event_type_category_of_yojson (tree : t) path =
  ((match tree with
    | `String "investigation" -> INVESTIGATION
    | `String "scheduledChange" -> SCHEDULED_CHANGE
    | `String "accountNotification" -> ACCOUNT_NOTIFICATION
    | `String "issue" -> ISSUE
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "eventTypeCategory")
     : event_type_category)
    : event_type_category)

let event_status_code_of_yojson (tree : t) path =
  ((match tree with
    | `String "upcoming" -> UPCOMING
    | `String "closed" -> CLOSED
    | `String "open" -> OPEN
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "eventStatusCode")
     : event_status_code)
    : event_status_code)

let event_scope_code_of_yojson (tree : t) path =
  ((match tree with
    | `String "NONE" -> NONE
    | `String "ACCOUNT_SPECIFIC" -> ACCOUNT_SPECIFIC
    | `String "PUBLIC" -> PUBLIC
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "eventScopeCode")
     : event_scope_code)
    : event_scope_code)

let event_metadata_of_yojson tree path =
  map_of_yojson metadata_key_of_yojson metadata_value_of_yojson tree path

let event_arn_of_yojson = string_of_yojson
let entity_value_of_yojson = string_of_yojson
let entity_url_of_yojson = string_of_yojson
let count_of_yojson = int_of_yojson

let entity_status_code_of_yojson (tree : t) path =
  ((match tree with
    | `String "RESOLVED" -> RESOLVED
    | `String "PENDING" -> PENDING
    | `String "UNKNOWN" -> UNKNOWN
    | `String "UNIMPAIRED" -> UNIMPAIRED
    | `String "IMPAIRED" -> IMPAIRED
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "entityStatusCode")
     : entity_status_code)
    : entity_status_code)

let entity_statuses_of_yojson tree path =
  map_of_yojson entity_status_code_of_yojson count_of_yojson tree path

let entity_metadata_value_of_yojson = string_of_yojson
let entity_metadata_key_of_yojson = string_of_yojson

let entity_metadata_of_yojson tree path =
  map_of_yojson entity_metadata_key_of_yojson entity_metadata_value_of_yojson tree path

let entity_arn_of_yojson = string_of_yojson
let account_id_of_yojson = string_of_yojson
let availability_zone_of_yojson = string_of_yojson
let aggregate_value_of_yojson = string_of_yojson
let affected_accounts_list_of_yojson tree path = list_of_yojson account_id_of_yojson tree path

let unsupported_locale_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key string__of_yojson "message") _list path }
    : unsupported_locale)

let event_actionability_of_yojson (tree : t) path =
  ((match tree with
    | `String "INFORMATIONAL" -> INFORMATIONAL
    | `String "ACTION_MAY_BE_REQUIRED" -> ACTION_MAY_BE_REQUIRED
    | `String "ACTION_REQUIRED" -> ACTION_REQUIRED
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "EventActionability")
     : event_actionability)
    : event_actionability)

let event_persona_of_yojson (tree : t) path =
  ((match tree with
    | `String "BILLING" -> BILLING
    | `String "SECURITY" -> SECURITY
    | `String "OPERATIONS" -> OPERATIONS
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "EventPersona")
     : event_persona)
    : event_persona)

let event_persona_list_of_yojson tree path = list_of_yojson event_persona_of_yojson tree path

let organization_event_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     personas = option_of_yojson (value_for_key event_persona_list_of_yojson "personas") _list path;
     actionability =
       option_of_yojson (value_for_key event_actionability_of_yojson "actionability") _list path;
     status_code =
       option_of_yojson (value_for_key event_status_code_of_yojson "statusCode") _list path;
     last_updated_time =
       option_of_yojson (value_for_key timestamp_of_yojson "lastUpdatedTime") _list path;
     end_time = option_of_yojson (value_for_key timestamp_of_yojson "endTime") _list path;
     start_time = option_of_yojson (value_for_key timestamp_of_yojson "startTime") _list path;
     region = option_of_yojson (value_for_key region_of_yojson "region") _list path;
     event_scope_code =
       option_of_yojson (value_for_key event_scope_code_of_yojson "eventScopeCode") _list path;
     event_type_category =
       option_of_yojson (value_for_key event_type_category_of_yojson "eventTypeCategory") _list path;
     event_type_code =
       option_of_yojson (value_for_key event_type_code_of_yojson "eventTypeCode") _list path;
     service = option_of_yojson (value_for_key service_of_yojson "service") _list path;
     arn = option_of_yojson (value_for_key event_arn_of_yojson "arn") _list path;
   }
    : organization_event)

let organization_event_list_of_yojson tree path =
  list_of_yojson organization_event_of_yojson tree path

let organization_event_details_error_item_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     error_message = option_of_yojson (value_for_key string__of_yojson "errorMessage") _list path;
     error_name = option_of_yojson (value_for_key string__of_yojson "errorName") _list path;
     event_arn = option_of_yojson (value_for_key event_arn_of_yojson "eventArn") _list path;
     aws_account_id =
       option_of_yojson (value_for_key account_id_of_yojson "awsAccountId") _list path;
   }
    : organization_event_details_error_item)

let event_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     personas = option_of_yojson (value_for_key event_persona_list_of_yojson "personas") _list path;
     actionability =
       option_of_yojson (value_for_key event_actionability_of_yojson "actionability") _list path;
     event_scope_code =
       option_of_yojson (value_for_key event_scope_code_of_yojson "eventScopeCode") _list path;
     status_code =
       option_of_yojson (value_for_key event_status_code_of_yojson "statusCode") _list path;
     last_updated_time =
       option_of_yojson (value_for_key timestamp_of_yojson "lastUpdatedTime") _list path;
     end_time = option_of_yojson (value_for_key timestamp_of_yojson "endTime") _list path;
     start_time = option_of_yojson (value_for_key timestamp_of_yojson "startTime") _list path;
     availability_zone =
       option_of_yojson (value_for_key availability_zone_of_yojson "availabilityZone") _list path;
     region = option_of_yojson (value_for_key region_of_yojson "region") _list path;
     event_type_category =
       option_of_yojson (value_for_key event_type_category_of_yojson "eventTypeCategory") _list path;
     event_type_code =
       option_of_yojson (value_for_key event_type_code_of_yojson "eventTypeCode") _list path;
     service = option_of_yojson (value_for_key service_of_yojson "service") _list path;
     arn = option_of_yojson (value_for_key event_arn_of_yojson "arn") _list path;
   }
    : event)

let event_description2_of_yojson = string_of_yojson

let event_description_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     latest_description =
       option_of_yojson (value_for_key event_description2_of_yojson "latestDescription") _list path;
   }
    : event_description)

let organization_event_details_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     event_metadata =
       option_of_yojson (value_for_key event_metadata_of_yojson "eventMetadata") _list path;
     event_description =
       option_of_yojson (value_for_key event_description_of_yojson "eventDescription") _list path;
     event = option_of_yojson (value_for_key event_of_yojson "event") _list path;
     aws_account_id =
       option_of_yojson (value_for_key account_id_of_yojson "awsAccountId") _list path;
   }
    : organization_event_details)

let account_entity_aggregate_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     statuses = option_of_yojson (value_for_key entity_statuses_of_yojson "statuses") _list path;
     count = Some (value_for_key_or ~default:0 count_of_yojson "count" _list path);
     account_id = option_of_yojson (value_for_key event_arn_of_yojson "accountId") _list path;
   }
    : account_entity_aggregate)

let account_entity_aggregates_list_of_yojson tree path =
  list_of_yojson account_entity_aggregate_of_yojson tree path

let organization_entity_aggregate_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     accounts =
       option_of_yojson
         (value_for_key account_entity_aggregates_list_of_yojson "accounts")
         _list path;
     statuses = option_of_yojson (value_for_key entity_statuses_of_yojson "statuses") _list path;
     count = Some (value_for_key_or ~default:0 count_of_yojson "count" _list path);
     event_arn = option_of_yojson (value_for_key event_arn_of_yojson "eventArn") _list path;
   }
    : organization_entity_aggregate)

let organization_entity_aggregates_list_of_yojson tree path =
  list_of_yojson organization_entity_aggregate_of_yojson tree path

let organization_affected_entities_error_item_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     error_message = option_of_yojson (value_for_key string__of_yojson "errorMessage") _list path;
     error_name = option_of_yojson (value_for_key string__of_yojson "errorName") _list path;
     event_arn = option_of_yojson (value_for_key event_arn_of_yojson "eventArn") _list path;
     aws_account_id =
       option_of_yojson (value_for_key account_id_of_yojson "awsAccountId") _list path;
   }
    : organization_affected_entities_error_item)

let invalid_pagination_token_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key string__of_yojson "message") _list path }
    : invalid_pagination_token)

let event_type_persona_of_yojson (tree : t) path =
  ((match tree with
    | `String "BILLING" -> BILLING
    | `String "SECURITY" -> SECURITY
    | `String "OPERATIONS" -> OPERATIONS
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "EventTypePersona")
     : event_type_persona)
    : event_type_persona)

let event_type_persona_list_of_yojson tree path =
  list_of_yojson event_type_persona_of_yojson tree path

let event_type_actionability_of_yojson (tree : t) path =
  ((match tree with
    | `String "INFORMATIONAL" -> INFORMATIONAL
    | `String "ACTION_MAY_BE_REQUIRED" -> ACTION_MAY_BE_REQUIRED
    | `String "ACTION_REQUIRED" -> ACTION_REQUIRED
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "EventTypeActionability")
     : event_type_actionability)
    : event_type_actionability)

let event_type_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     personas =
       option_of_yojson (value_for_key event_type_persona_list_of_yojson "personas") _list path;
     actionability =
       option_of_yojson
         (value_for_key event_type_actionability_of_yojson "actionability")
         _list path;
     category = option_of_yojson (value_for_key event_type_category_of_yojson "category") _list path;
     code = option_of_yojson (value_for_key event_type_code_of_yojson "code") _list path;
     service = option_of_yojson (value_for_key service_of_yojson "service") _list path;
   }
    : event_type)

let event_type_list_of_yojson tree path = list_of_yojson event_type_of_yojson tree path
let event_list_of_yojson tree path = list_of_yojson event_of_yojson tree path

let event_details_error_item_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     error_message = option_of_yojson (value_for_key string__of_yojson "errorMessage") _list path;
     error_name = option_of_yojson (value_for_key string__of_yojson "errorName") _list path;
     event_arn = option_of_yojson (value_for_key event_arn_of_yojson "eventArn") _list path;
   }
    : event_details_error_item)

let event_details_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     event_metadata =
       option_of_yojson (value_for_key event_metadata_of_yojson "eventMetadata") _list path;
     event_description =
       option_of_yojson (value_for_key event_description_of_yojson "eventDescription") _list path;
     event = option_of_yojson (value_for_key event_of_yojson "event") _list path;
   }
    : event_details)

let event_aggregate_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     count = Some (value_for_key_or ~default:0 count_of_yojson "count" _list path);
     aggregate_value =
       option_of_yojson (value_for_key aggregate_value_of_yojson "aggregateValue") _list path;
   }
    : event_aggregate)

let event_aggregate_list_of_yojson tree path = list_of_yojson event_aggregate_of_yojson tree path

let affected_entity_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     entity_metadata =
       option_of_yojson (value_for_key entity_metadata_of_yojson "entityMetadata") _list path;
     tags = option_of_yojson (value_for_key tag_set_of_yojson "tags") _list path;
     status_code =
       option_of_yojson (value_for_key entity_status_code_of_yojson "statusCode") _list path;
     last_updated_time =
       option_of_yojson (value_for_key timestamp_of_yojson "lastUpdatedTime") _list path;
     aws_account_id =
       option_of_yojson (value_for_key account_id_of_yojson "awsAccountId") _list path;
     entity_url = option_of_yojson (value_for_key entity_url_of_yojson "entityUrl") _list path;
     entity_value = option_of_yojson (value_for_key entity_value_of_yojson "entityValue") _list path;
     event_arn = option_of_yojson (value_for_key event_arn_of_yojson "eventArn") _list path;
     entity_arn = option_of_yojson (value_for_key entity_arn_of_yojson "entityArn") _list path;
   }
    : affected_entity)

let entity_list_of_yojson tree path = list_of_yojson affected_entity_of_yojson tree path

let entity_aggregate_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     statuses = option_of_yojson (value_for_key entity_statuses_of_yojson "statuses") _list path;
     count = Some (value_for_key_or ~default:0 count_of_yojson "count" _list path);
     event_arn = option_of_yojson (value_for_key event_arn_of_yojson "eventArn") _list path;
   }
    : entity_aggregate)

let entity_aggregate_list_of_yojson tree path = list_of_yojson entity_aggregate_of_yojson tree path

let concurrent_modification_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key string__of_yojson "message") _list path }
    : concurrent_modification_exception)

let describe_health_service_status_for_organization_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     health_service_access_status_for_organization =
       option_of_yojson
         (value_for_key health_service_access_status_for_organization_of_yojson
            "healthServiceAccessStatusForOrganization")
         _list path;
   }
    : describe_health_service_status_for_organization_response)

let describe_events_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     next_token = option_of_yojson (value_for_key next_token_of_yojson "nextToken") _list path;
     events = option_of_yojson (value_for_key event_list_of_yojson "events") _list path;
   }
    : describe_events_response)

let describe_events_for_organization_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     next_token = option_of_yojson (value_for_key next_token_of_yojson "nextToken") _list path;
     events = option_of_yojson (value_for_key organization_event_list_of_yojson "events") _list path;
   }
    : describe_events_for_organization_response)

let describe_event_types_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     next_token = option_of_yojson (value_for_key next_token_of_yojson "nextToken") _list path;
     event_types =
       option_of_yojson (value_for_key event_type_list_of_yojson "eventTypes") _list path;
   }
    : describe_event_types_response)

let describe_event_details_successful_set_of_yojson tree path =
  list_of_yojson event_details_of_yojson tree path

let describe_event_details_failed_set_of_yojson tree path =
  list_of_yojson event_details_error_item_of_yojson tree path

let describe_event_details_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     failed_set =
       option_of_yojson
         (value_for_key describe_event_details_failed_set_of_yojson "failedSet")
         _list path;
     successful_set =
       option_of_yojson
         (value_for_key describe_event_details_successful_set_of_yojson "successfulSet")
         _list path;
   }
    : describe_event_details_response)

let describe_event_details_for_organization_successful_set_of_yojson tree path =
  list_of_yojson organization_event_details_of_yojson tree path

let describe_event_details_for_organization_failed_set_of_yojson tree path =
  list_of_yojson organization_event_details_error_item_of_yojson tree path

let describe_event_details_for_organization_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     failed_set =
       option_of_yojson
         (value_for_key describe_event_details_for_organization_failed_set_of_yojson "failedSet")
         _list path;
     successful_set =
       option_of_yojson
         (value_for_key describe_event_details_for_organization_successful_set_of_yojson
            "successfulSet")
         _list path;
   }
    : describe_event_details_for_organization_response)

let describe_event_aggregates_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     next_token = option_of_yojson (value_for_key next_token_of_yojson "nextToken") _list path;
     event_aggregates =
       option_of_yojson (value_for_key event_aggregate_list_of_yojson "eventAggregates") _list path;
   }
    : describe_event_aggregates_response)

let describe_entity_aggregates_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     entity_aggregates =
       option_of_yojson
         (value_for_key entity_aggregate_list_of_yojson "entityAggregates")
         _list path;
   }
    : describe_entity_aggregates_response)

let describe_entity_aggregates_for_organization_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     organization_entity_aggregates =
       option_of_yojson
         (value_for_key organization_entity_aggregates_list_of_yojson "organizationEntityAggregates")
         _list path;
   }
    : describe_entity_aggregates_for_organization_response)

let describe_affected_entities_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     next_token = option_of_yojson (value_for_key next_token_of_yojson "nextToken") _list path;
     entities = option_of_yojson (value_for_key entity_list_of_yojson "entities") _list path;
   }
    : describe_affected_entities_response)

let describe_affected_entities_for_organization_failed_set_of_yojson tree path =
  list_of_yojson organization_affected_entities_error_item_of_yojson tree path

let describe_affected_entities_for_organization_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     next_token = option_of_yojson (value_for_key next_token_of_yojson "nextToken") _list path;
     failed_set =
       option_of_yojson
         (value_for_key describe_affected_entities_for_organization_failed_set_of_yojson "failedSet")
         _list path;
     entities = option_of_yojson (value_for_key entity_list_of_yojson "entities") _list path;
   }
    : describe_affected_entities_for_organization_response)

let describe_affected_accounts_for_organization_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     next_token = option_of_yojson (value_for_key next_token_of_yojson "nextToken") _list path;
     event_scope_code =
       option_of_yojson (value_for_key event_scope_code_of_yojson "eventScopeCode") _list path;
     affected_accounts =
       option_of_yojson
         (value_for_key affected_accounts_list_of_yojson "affectedAccounts")
         _list path;
   }
    : describe_affected_accounts_for_organization_response)
