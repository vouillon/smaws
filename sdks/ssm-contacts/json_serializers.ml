open Smaws_Lib.Json.SerializeHelpers
open Types

let day_of_week_to_yojson (x : day_of_week) =
  match x with
  | SUN -> `String "SUN"
  | SAT -> `String "SAT"
  | FRI -> `String "FRI"
  | THU -> `String "THU"
  | WED -> `String "WED"
  | TUE -> `String "TUE"
  | MON -> `String "MON"
  | Unknown_value v -> `String v

let hour_of_day_to_yojson = int_to_yojson
let minute_of_hour_to_yojson = int_to_yojson

let hand_off_time_to_yojson (x : hand_off_time) =
  assoc_to_yojson
    [
      ("MinuteOfHour", Some (minute_of_hour_to_yojson x.minute_of_hour));
      ("HourOfDay", Some (hour_of_day_to_yojson x.hour_of_day));
    ]

let weekly_setting_to_yojson (x : weekly_setting) =
  assoc_to_yojson
    [
      ("HandOffTime", Some (hand_off_time_to_yojson x.hand_off_time));
      ("DayOfWeek", Some (day_of_week_to_yojson x.day_of_week));
    ]

let weekly_settings_to_yojson tree = list_to_yojson weekly_setting_to_yojson tree
let uuid_to_yojson = string_to_yojson
let ssm_contacts_arn_to_yojson = string_to_yojson
let rotation_contacts_arn_list_to_yojson tree = list_to_yojson ssm_contacts_arn_to_yojson tree
let date_time_to_yojson = timestamp_epoch_seconds_to_yojson
let time_zone_id_to_yojson = string_to_yojson
let day_of_month_to_yojson = int_to_yojson

let monthly_setting_to_yojson (x : monthly_setting) =
  assoc_to_yojson
    [
      ("HandOffTime", Some (hand_off_time_to_yojson x.hand_off_time));
      ("DayOfMonth", Some (day_of_month_to_yojson x.day_of_month));
    ]

let monthly_settings_to_yojson tree = list_to_yojson monthly_setting_to_yojson tree
let daily_settings_to_yojson tree = list_to_yojson hand_off_time_to_yojson tree
let number_of_on_calls_to_yojson = int_to_yojson

let coverage_time_to_yojson (x : coverage_time) =
  assoc_to_yojson
    [
      ("End", option_to_yojson hand_off_time_to_yojson x.end_);
      ("Start", option_to_yojson hand_off_time_to_yojson x.start);
    ]

let coverage_times_to_yojson tree = list_to_yojson coverage_time_to_yojson tree

let shift_coverages_map_to_yojson tree =
  map_to_yojson day_of_week_to_yojson coverage_times_to_yojson tree

let recurrence_multiplier_to_yojson = int_to_yojson

let recurrence_settings_to_yojson (x : recurrence_settings) =
  assoc_to_yojson
    [
      ("RecurrenceMultiplier", Some (recurrence_multiplier_to_yojson x.recurrence_multiplier));
      ("ShiftCoverages", option_to_yojson shift_coverages_map_to_yojson x.shift_coverages);
      ("NumberOfOnCalls", Some (number_of_on_calls_to_yojson x.number_of_on_calls));
      ("DailySettings", option_to_yojson daily_settings_to_yojson x.daily_settings);
      ("WeeklySettings", option_to_yojson weekly_settings_to_yojson x.weekly_settings);
      ("MonthlySettings", option_to_yojson monthly_settings_to_yojson x.monthly_settings);
    ]

let update_rotation_request_to_yojson (x : update_rotation_request) =
  assoc_to_yojson
    [
      ("Recurrence", Some (recurrence_settings_to_yojson x.recurrence));
      ("TimeZoneId", option_to_yojson time_zone_id_to_yojson x.time_zone_id);
      ("StartTime", option_to_yojson date_time_to_yojson x.start_time);
      ("ContactIds", option_to_yojson rotation_contacts_arn_list_to_yojson x.contact_ids);
      ("RotationId", Some (ssm_contacts_arn_to_yojson x.rotation_id));
    ]

let ssm_contacts_arn_list_to_yojson tree = list_to_yojson ssm_contacts_arn_to_yojson tree
let contact_name_to_yojson = string_to_yojson
let stage_duration_in_mins_to_yojson = int_to_yojson
let retry_interval_in_minutes_to_yojson = int_to_yojson

let channel_target_info_to_yojson (x : channel_target_info) =
  assoc_to_yojson
    [
      ( "RetryIntervalInMinutes",
        option_to_yojson retry_interval_in_minutes_to_yojson x.retry_interval_in_minutes );
      ("ContactChannelId", Some (ssm_contacts_arn_to_yojson x.contact_channel_id));
    ]

let is_essential_to_yojson = bool_to_yojson

let contact_target_info_to_yojson (x : contact_target_info) =
  assoc_to_yojson
    [
      ("IsEssential", Some (is_essential_to_yojson x.is_essential));
      ("ContactId", option_to_yojson ssm_contacts_arn_to_yojson x.contact_id);
    ]

let target_to_yojson (x : target) =
  assoc_to_yojson
    [
      ("ContactTargetInfo", option_to_yojson contact_target_info_to_yojson x.contact_target_info);
      ("ChannelTargetInfo", option_to_yojson channel_target_info_to_yojson x.channel_target_info);
    ]

let targets_list_to_yojson tree = list_to_yojson target_to_yojson tree

let stage_to_yojson (x : stage) =
  assoc_to_yojson
    [
      ("Targets", Some (targets_list_to_yojson x.targets));
      ("DurationInMinutes", Some (stage_duration_in_mins_to_yojson x.duration_in_minutes));
    ]

let stages_list_to_yojson tree = list_to_yojson stage_to_yojson tree

let plan_to_yojson (x : plan) =
  assoc_to_yojson
    [
      ("RotationIds", option_to_yojson ssm_contacts_arn_list_to_yojson x.rotation_ids);
      ("Stages", option_to_yojson stages_list_to_yojson x.stages);
    ]

let update_contact_request_to_yojson (x : update_contact_request) =
  assoc_to_yojson
    [
      ("Plan", option_to_yojson plan_to_yojson x.plan);
      ("DisplayName", option_to_yojson contact_name_to_yojson x.display_name);
      ("ContactId", Some (ssm_contacts_arn_to_yojson x.contact_id));
    ]

let channel_name_to_yojson = string_to_yojson
let simple_address_to_yojson = string_to_yojson

let contact_channel_address_to_yojson (x : contact_channel_address) =
  assoc_to_yojson [ ("SimpleAddress", option_to_yojson simple_address_to_yojson x.simple_address) ]

let update_contact_channel_request_to_yojson (x : update_contact_channel_request) =
  assoc_to_yojson
    [
      ("DeliveryAddress", option_to_yojson contact_channel_address_to_yojson x.delivery_address);
      ("Name", option_to_yojson channel_name_to_yojson x.name);
      ("ContactChannelId", Some (ssm_contacts_arn_to_yojson x.contact_channel_id));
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

let time_range_to_yojson (x : time_range) =
  assoc_to_yojson
    [
      ("EndTime", option_to_yojson date_time_to_yojson x.end_time);
      ("StartTime", option_to_yojson date_time_to_yojson x.start_time);
    ]

let tag_value_to_yojson = string_to_yojson

let tag_to_yojson (x : tag) =
  assoc_to_yojson
    [
      ("Value", option_to_yojson tag_value_to_yojson x.value);
      ("Key", option_to_yojson tag_key_to_yojson x.key);
    ]

let tags_list_to_yojson tree = list_to_yojson tag_to_yojson tree

let tag_resource_request_to_yojson (x : tag_resource_request) =
  assoc_to_yojson
    [
      ("Tags", Some (tags_list_to_yojson x.tags));
      ("ResourceARN", Some (amazon_resource_name_to_yojson x.resource_ar_n));
    ]

let subject_to_yojson = string_to_yojson
let stop_reason_to_yojson = string_to_yojson

let stop_engagement_request_to_yojson (x : stop_engagement_request) =
  assoc_to_yojson
    [
      ("Reason", option_to_yojson stop_reason_to_yojson x.reason);
      ("EngagementId", Some (ssm_contacts_arn_to_yojson x.engagement_id));
    ]

let sender_to_yojson = string_to_yojson
let content_to_yojson = string_to_yojson
let public_subject_to_yojson = string_to_yojson
let public_content_to_yojson = string_to_yojson
let incident_id_to_yojson = string_to_yojson
let idempotency_token_to_yojson = string_to_yojson

let start_engagement_request_to_yojson (x : start_engagement_request) =
  assoc_to_yojson
    [
      ( "IdempotencyToken",
        Some
          (idempotency_token_to_yojson
             (match x.idempotency_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("IncidentId", option_to_yojson incident_id_to_yojson x.incident_id);
      ("PublicContent", option_to_yojson public_content_to_yojson x.public_content);
      ("PublicSubject", option_to_yojson public_subject_to_yojson x.public_subject);
      ("Content", Some (content_to_yojson x.content));
      ("Subject", Some (subject_to_yojson x.subject));
      ("Sender", Some (sender_to_yojson x.sender));
      ("ContactId", Some (ssm_contacts_arn_to_yojson x.contact_id));
    ]

let send_activation_code_request_to_yojson (x : send_activation_code_request) =
  assoc_to_yojson [ ("ContactChannelId", Some (ssm_contacts_arn_to_yojson x.contact_channel_id)) ]

let policy_to_yojson = string_to_yojson

let put_contact_policy_request_to_yojson (x : put_contact_policy_request) =
  assoc_to_yojson
    [
      ("Policy", Some (policy_to_yojson x.policy));
      ("ContactArn", Some (ssm_contacts_arn_to_yojson x.contact_arn));
    ]

let list_tags_for_resource_request_to_yojson (x : list_tags_for_resource_request) =
  assoc_to_yojson [ ("ResourceARN", Some (amazon_resource_name_to_yojson x.resource_ar_n)) ]

let pagination_token_to_yojson = string_to_yojson
let max_results_to_yojson = int_to_yojson

let list_rotation_shifts_request_to_yojson (x : list_rotation_shifts_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("EndTime", Some (date_time_to_yojson x.end_time));
      ("StartTime", option_to_yojson date_time_to_yojson x.start_time);
      ("RotationId", Some (ssm_contacts_arn_to_yojson x.rotation_id));
    ]

let rotation_name_to_yojson = string_to_yojson

let list_rotations_request_to_yojson (x : list_rotations_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("RotationNamePrefix", option_to_yojson rotation_name_to_yojson x.rotation_name_prefix);
    ]

let list_rotation_overrides_request_to_yojson (x : list_rotation_overrides_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("EndTime", Some (date_time_to_yojson x.end_time));
      ("StartTime", Some (date_time_to_yojson x.start_time));
      ("RotationId", Some (ssm_contacts_arn_to_yojson x.rotation_id));
    ]

let member_to_yojson = string_to_yojson
let rotation_preview_member_list_to_yojson tree = list_to_yojson member_to_yojson tree
let rotation_override_preview_member_list_to_yojson tree = list_to_yojson member_to_yojson tree

let preview_override_to_yojson (x : preview_override) =
  assoc_to_yojson
    [
      ("EndTime", option_to_yojson date_time_to_yojson x.end_time);
      ("StartTime", option_to_yojson date_time_to_yojson x.start_time);
      ("NewMembers", option_to_yojson rotation_override_preview_member_list_to_yojson x.new_members);
    ]

let override_list_to_yojson tree = list_to_yojson preview_override_to_yojson tree

let list_preview_rotation_shifts_request_to_yojson (x : list_preview_rotation_shifts_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("Overrides", option_to_yojson override_list_to_yojson x.overrides);
      ("Recurrence", Some (recurrence_settings_to_yojson x.recurrence));
      ("TimeZoneId", Some (time_zone_id_to_yojson x.time_zone_id));
      ("Members", Some (rotation_preview_member_list_to_yojson x.members));
      ("EndTime", Some (date_time_to_yojson x.end_time));
      ("StartTime", option_to_yojson date_time_to_yojson x.start_time);
      ("RotationStartTime", option_to_yojson date_time_to_yojson x.rotation_start_time);
    ]

let list_pages_by_engagement_request_to_yojson (x : list_pages_by_engagement_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("EngagementId", Some (ssm_contacts_arn_to_yojson x.engagement_id));
    ]

let list_pages_by_contact_request_to_yojson (x : list_pages_by_contact_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("ContactId", Some (ssm_contacts_arn_to_yojson x.contact_id));
    ]

let contact_type_to_yojson (x : contact_type) =
  match x with
  | ONCALL_SCHEDULE -> `String "ONCALL_SCHEDULE"
  | ESCALATION -> `String "ESCALATION"
  | PERSONAL -> `String "PERSONAL"
  | Unknown_value v -> `String v

let list_page_resolutions_request_to_yojson (x : list_page_resolutions_request) =
  assoc_to_yojson
    [
      ("PageId", Some (ssm_contacts_arn_to_yojson x.page_id));
      ("NextToken", option_to_yojson pagination_token_to_yojson x.next_token);
    ]

let receipt_info_to_yojson = string_to_yojson

let list_page_receipts_request_to_yojson (x : list_page_receipts_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("PageId", Some (ssm_contacts_arn_to_yojson x.page_id));
    ]

let list_engagements_request_to_yojson (x : list_engagements_request) =
  assoc_to_yojson
    [
      ("TimeRangeValue", option_to_yojson time_range_to_yojson x.time_range_value);
      ("IncidentId", option_to_yojson incident_id_to_yojson x.incident_id);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson pagination_token_to_yojson x.next_token);
    ]

let contact_alias_to_yojson = string_to_yojson

let list_contacts_request_to_yojson (x : list_contacts_request) =
  assoc_to_yojson
    [
      ("Type", option_to_yojson contact_type_to_yojson x.type_);
      ("AliasPrefix", option_to_yojson contact_alias_to_yojson x.alias_prefix);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson pagination_token_to_yojson x.next_token);
    ]

let channel_type_to_yojson (x : channel_type) =
  match x with
  | EMAIL -> `String "EMAIL"
  | VOICE -> `String "VOICE"
  | SMS -> `String "SMS"
  | Unknown_value v -> `String v

let list_contact_channels_request_to_yojson (x : list_contact_channels_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("ContactId", Some (ssm_contacts_arn_to_yojson x.contact_id));
    ]

let get_rotation_override_request_to_yojson (x : get_rotation_override_request) =
  assoc_to_yojson
    [
      ("RotationOverrideId", Some (uuid_to_yojson x.rotation_override_id));
      ("RotationId", Some (ssm_contacts_arn_to_yojson x.rotation_id));
    ]

let get_rotation_request_to_yojson (x : get_rotation_request) =
  assoc_to_yojson [ ("RotationId", Some (ssm_contacts_arn_to_yojson x.rotation_id)) ]

let get_contact_policy_request_to_yojson (x : get_contact_policy_request) =
  assoc_to_yojson [ ("ContactArn", Some (ssm_contacts_arn_to_yojson x.contact_arn)) ]

let get_contact_channel_request_to_yojson (x : get_contact_channel_request) =
  assoc_to_yojson [ ("ContactChannelId", Some (ssm_contacts_arn_to_yojson x.contact_channel_id)) ]

let get_contact_request_to_yojson (x : get_contact_request) =
  assoc_to_yojson [ ("ContactId", Some (ssm_contacts_arn_to_yojson x.contact_id)) ]

let describe_page_request_to_yojson (x : describe_page_request) =
  assoc_to_yojson [ ("PageId", Some (ssm_contacts_arn_to_yojson x.page_id)) ]

let describe_engagement_request_to_yojson (x : describe_engagement_request) =
  assoc_to_yojson [ ("EngagementId", Some (ssm_contacts_arn_to_yojson x.engagement_id)) ]

let delete_rotation_override_request_to_yojson (x : delete_rotation_override_request) =
  assoc_to_yojson
    [
      ("RotationOverrideId", Some (uuid_to_yojson x.rotation_override_id));
      ("RotationId", Some (ssm_contacts_arn_to_yojson x.rotation_id));
    ]

let delete_rotation_request_to_yojson (x : delete_rotation_request) =
  assoc_to_yojson [ ("RotationId", Some (ssm_contacts_arn_to_yojson x.rotation_id)) ]

let delete_contact_channel_request_to_yojson (x : delete_contact_channel_request) =
  assoc_to_yojson [ ("ContactChannelId", Some (ssm_contacts_arn_to_yojson x.contact_channel_id)) ]

let delete_contact_request_to_yojson (x : delete_contact_request) =
  assoc_to_yojson [ ("ContactId", Some (ssm_contacts_arn_to_yojson x.contact_id)) ]

let deactivate_contact_channel_request_to_yojson (x : deactivate_contact_channel_request) =
  assoc_to_yojson [ ("ContactChannelId", Some (ssm_contacts_arn_to_yojson x.contact_channel_id)) ]

let rotation_override_contacts_arn_list_to_yojson tree =
  list_to_yojson ssm_contacts_arn_to_yojson tree

let create_rotation_override_request_to_yojson (x : create_rotation_override_request) =
  assoc_to_yojson
    [
      ("IdempotencyToken", option_to_yojson idempotency_token_to_yojson x.idempotency_token);
      ("EndTime", Some (date_time_to_yojson x.end_time));
      ("StartTime", Some (date_time_to_yojson x.start_time));
      ("NewContactIds", Some (rotation_override_contacts_arn_list_to_yojson x.new_contact_ids));
      ("RotationId", Some (ssm_contacts_arn_to_yojson x.rotation_id));
    ]

let create_rotation_request_to_yojson (x : create_rotation_request) =
  assoc_to_yojson
    [
      ("IdempotencyToken", option_to_yojson idempotency_token_to_yojson x.idempotency_token);
      ("Tags", option_to_yojson tags_list_to_yojson x.tags);
      ("Recurrence", Some (recurrence_settings_to_yojson x.recurrence));
      ("TimeZoneId", Some (time_zone_id_to_yojson x.time_zone_id));
      ("StartTime", option_to_yojson date_time_to_yojson x.start_time);
      ("ContactIds", Some (rotation_contacts_arn_list_to_yojson x.contact_ids));
      ("Name", Some (rotation_name_to_yojson x.name));
    ]

let defer_activation_to_yojson = bool_to_yojson

let create_contact_channel_request_to_yojson (x : create_contact_channel_request) =
  assoc_to_yojson
    [
      ( "IdempotencyToken",
        Some
          (idempotency_token_to_yojson
             (match x.idempotency_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("DeferActivation", option_to_yojson defer_activation_to_yojson x.defer_activation);
      ("DeliveryAddress", Some (contact_channel_address_to_yojson x.delivery_address));
      ("Type", Some (channel_type_to_yojson x.type_));
      ("Name", Some (channel_name_to_yojson x.name));
      ("ContactId", Some (ssm_contacts_arn_to_yojson x.contact_id));
    ]

let create_contact_request_to_yojson (x : create_contact_request) =
  assoc_to_yojson
    [
      ( "IdempotencyToken",
        Some
          (idempotency_token_to_yojson
             (match x.idempotency_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("Tags", option_to_yojson tags_list_to_yojson x.tags);
      ("Plan", Some (plan_to_yojson x.plan));
      ("Type", Some (contact_type_to_yojson x.type_));
      ("DisplayName", option_to_yojson contact_name_to_yojson x.display_name);
      ("Alias", Some (contact_alias_to_yojson x.alias));
    ]

let activation_code_to_yojson = string_to_yojson

let activate_contact_channel_request_to_yojson (x : activate_contact_channel_request) =
  assoc_to_yojson
    [
      ("ActivationCode", Some (activation_code_to_yojson x.activation_code));
      ("ContactChannelId", Some (ssm_contacts_arn_to_yojson x.contact_channel_id));
    ]

let accept_type_to_yojson (x : accept_type) =
  match x with
  | READ -> `String "READ"
  | DELIVERED -> `String "DELIVERED"
  | Unknown_value v -> `String v

let accept_code_to_yojson = string_to_yojson

let accept_code_validation_to_yojson (x : accept_code_validation) =
  match x with
  | ENFORCE -> `String "ENFORCE"
  | IGNORE -> `String "IGNORE"
  | Unknown_value v -> `String v

let accept_page_request_to_yojson (x : accept_page_request) =
  assoc_to_yojson
    [
      ( "AcceptCodeValidation",
        option_to_yojson accept_code_validation_to_yojson x.accept_code_validation );
      ("AcceptCode", Some (accept_code_to_yojson x.accept_code));
      ("Note", option_to_yojson receipt_info_to_yojson x.note);
      ("AcceptType", Some (accept_type_to_yojson x.accept_type));
      ("ContactChannelId", option_to_yojson ssm_contacts_arn_to_yojson x.contact_channel_id);
      ("PageId", Some (ssm_contacts_arn_to_yojson x.page_id));
    ]
