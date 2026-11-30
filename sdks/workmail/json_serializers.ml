open Smaws_Lib.Json.SerializeHelpers
open Types

let string__to_yojson = string_to_yojson
let organization_id_to_yojson = string_to_yojson
let entity_identifier_to_yojson = string_to_yojson

let user_role_to_yojson (x : user_role) =
  match x with
  | REMOTE_USER -> `String "REMOTE_USER"
  | SYSTEM_USER -> `String "SYSTEM_USER"
  | RESOURCE -> `String "RESOURCE"
  | USER -> `String "USER"
  | Unknown_value v -> `String v

let user_attribute_to_yojson = string_to_yojson
let boolean_object_to_yojson = bool_to_yojson
let identity_provider_user_id_for_update_to_yojson = string_to_yojson

let update_user_request_to_yojson (x : update_user_request) =
  assoc_to_yojson
    [
      ( "IdentityProviderUserId",
        option_to_yojson identity_provider_user_id_for_update_to_yojson x.identity_provider_user_id
      );
      ("Office", option_to_yojson user_attribute_to_yojson x.office);
      ("Country", option_to_yojson user_attribute_to_yojson x.country);
      ("Department", option_to_yojson user_attribute_to_yojson x.department);
      ("ZipCode", option_to_yojson user_attribute_to_yojson x.zip_code);
      ("Company", option_to_yojson user_attribute_to_yojson x.company);
      ("City", option_to_yojson user_attribute_to_yojson x.city);
      ("JobTitle", option_to_yojson user_attribute_to_yojson x.job_title);
      ("Street", option_to_yojson user_attribute_to_yojson x.street);
      ("Telephone", option_to_yojson user_attribute_to_yojson x.telephone);
      ("Initials", option_to_yojson user_attribute_to_yojson x.initials);
      ( "HiddenFromGlobalAddressList",
        option_to_yojson boolean_object_to_yojson x.hidden_from_global_address_list );
      ("LastName", option_to_yojson user_attribute_to_yojson x.last_name);
      ("FirstName", option_to_yojson user_attribute_to_yojson x.first_name);
      ("DisplayName", option_to_yojson user_attribute_to_yojson x.display_name);
      ("Role", option_to_yojson user_role_to_yojson x.role);
      ("UserId", Some (entity_identifier_to_yojson x.user_id));
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
    ]

let resource_name_to_yojson = string_to_yojson
let boolean__to_yojson = bool_to_yojson

let booking_options_to_yojson (x : booking_options) =
  assoc_to_yojson
    [
      ( "AutoDeclineConflictingRequests",
        option_to_yojson boolean__to_yojson x.auto_decline_conflicting_requests );
      ( "AutoDeclineRecurringRequests",
        option_to_yojson boolean__to_yojson x.auto_decline_recurring_requests );
      ("AutoAcceptRequests", option_to_yojson boolean__to_yojson x.auto_accept_requests);
    ]

let new_resource_description_to_yojson = string_to_yojson

let resource_type_to_yojson (x : resource_type) =
  match x with
  | EQUIPMENT -> `String "EQUIPMENT"
  | ROOM -> `String "ROOM"
  | Unknown_value v -> `String v

let update_resource_request_to_yojson (x : update_resource_request) =
  assoc_to_yojson
    [
      ( "HiddenFromGlobalAddressList",
        option_to_yojson boolean_object_to_yojson x.hidden_from_global_address_list );
      ("Type", option_to_yojson resource_type_to_yojson x.type_);
      ("Description", option_to_yojson new_resource_description_to_yojson x.description);
      ("BookingOptions", option_to_yojson booking_options_to_yojson x.booking_options);
      ("Name", option_to_yojson resource_name_to_yojson x.name);
      ("ResourceId", Some (entity_identifier_to_yojson x.resource_id));
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
    ]

let email_address_to_yojson = string_to_yojson

let update_primary_email_address_request_to_yojson (x : update_primary_email_address_request) =
  assoc_to_yojson
    [
      ("Email", Some (email_address_to_yojson x.email));
      ("EntityId", Some (entity_identifier_to_yojson x.entity_id));
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
    ]

let mobile_device_access_rule_id_to_yojson = string_to_yojson
let mobile_device_access_rule_name_to_yojson = string_to_yojson
let mobile_device_access_rule_description_to_yojson = string_to_yojson

let mobile_device_access_rule_effect_to_yojson (x : mobile_device_access_rule_effect) =
  match x with DENY -> `String "DENY" | ALLOW -> `String "ALLOW" | Unknown_value v -> `String v

let device_type_to_yojson = string_to_yojson
let device_type_list_to_yojson tree = list_to_yojson device_type_to_yojson tree
let device_model_to_yojson = string_to_yojson
let device_model_list_to_yojson tree = list_to_yojson device_model_to_yojson tree
let device_operating_system_to_yojson = string_to_yojson

let device_operating_system_list_to_yojson tree =
  list_to_yojson device_operating_system_to_yojson tree

let device_user_agent_to_yojson = string_to_yojson
let device_user_agent_list_to_yojson tree = list_to_yojson device_user_agent_to_yojson tree

let update_mobile_device_access_rule_request_to_yojson
    (x : update_mobile_device_access_rule_request) =
  assoc_to_yojson
    [
      ( "NotDeviceUserAgents",
        option_to_yojson device_user_agent_list_to_yojson x.not_device_user_agents );
      ("DeviceUserAgents", option_to_yojson device_user_agent_list_to_yojson x.device_user_agents);
      ( "NotDeviceOperatingSystems",
        option_to_yojson device_operating_system_list_to_yojson x.not_device_operating_systems );
      ( "DeviceOperatingSystems",
        option_to_yojson device_operating_system_list_to_yojson x.device_operating_systems );
      ("NotDeviceModels", option_to_yojson device_model_list_to_yojson x.not_device_models);
      ("DeviceModels", option_to_yojson device_model_list_to_yojson x.device_models);
      ("NotDeviceTypes", option_to_yojson device_type_list_to_yojson x.not_device_types);
      ("DeviceTypes", option_to_yojson device_type_list_to_yojson x.device_types);
      ("Effect", Some (mobile_device_access_rule_effect_to_yojson x.effect_));
      ("Description", option_to_yojson mobile_device_access_rule_description_to_yojson x.description);
      ("Name", Some (mobile_device_access_rule_name_to_yojson x.name));
      ( "MobileDeviceAccessRuleId",
        Some (mobile_device_access_rule_id_to_yojson x.mobile_device_access_rule_id) );
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
    ]

let mailbox_quota_to_yojson = int_to_yojson

let update_mailbox_quota_request_to_yojson (x : update_mailbox_quota_request) =
  assoc_to_yojson
    [
      ("MailboxQuota", Some (mailbox_quota_to_yojson x.mailbox_quota));
      ("UserId", Some (entity_identifier_to_yojson x.user_id));
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
    ]

let impersonation_role_id_to_yojson = string_to_yojson
let impersonation_role_name_to_yojson = string_to_yojson

let impersonation_role_type_to_yojson (x : impersonation_role_type) =
  match x with
  | READ_ONLY -> `String "READ_ONLY"
  | FULL_ACCESS -> `String "FULL_ACCESS"
  | Unknown_value v -> `String v

let impersonation_role_description_to_yojson = string_to_yojson
let impersonation_rule_id_to_yojson = string_to_yojson
let impersonation_rule_name_to_yojson = string_to_yojson
let impersonation_rule_description_to_yojson = string_to_yojson

let access_effect_to_yojson (x : access_effect) =
  match x with DENY -> `String "DENY" | ALLOW -> `String "ALLOW" | Unknown_value v -> `String v

let target_users_to_yojson tree = list_to_yojson entity_identifier_to_yojson tree

let impersonation_rule_to_yojson (x : impersonation_rule) =
  assoc_to_yojson
    [
      ("NotTargetUsers", option_to_yojson target_users_to_yojson x.not_target_users);
      ("TargetUsers", option_to_yojson target_users_to_yojson x.target_users);
      ("Effect", Some (access_effect_to_yojson x.effect_));
      ("Description", option_to_yojson impersonation_rule_description_to_yojson x.description);
      ("Name", option_to_yojson impersonation_rule_name_to_yojson x.name);
      ("ImpersonationRuleId", Some (impersonation_rule_id_to_yojson x.impersonation_rule_id));
    ]

let impersonation_rule_list_to_yojson tree = list_to_yojson impersonation_rule_to_yojson tree

let update_impersonation_role_request_to_yojson (x : update_impersonation_role_request) =
  assoc_to_yojson
    [
      ("Rules", Some (impersonation_rule_list_to_yojson x.rules));
      ("Description", option_to_yojson impersonation_role_description_to_yojson x.description);
      ("Type", Some (impersonation_role_type_to_yojson x.type_));
      ("Name", Some (impersonation_role_name_to_yojson x.name));
      ("ImpersonationRoleId", Some (impersonation_role_id_to_yojson x.impersonation_role_id));
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
    ]

let update_group_request_to_yojson (x : update_group_request) =
  assoc_to_yojson
    [
      ( "HiddenFromGlobalAddressList",
        option_to_yojson boolean_object_to_yojson x.hidden_from_global_address_list );
      ("GroupId", Some (entity_identifier_to_yojson x.group_id));
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
    ]

let work_mail_domain_name_to_yojson = string_to_yojson

let update_default_mail_domain_request_to_yojson (x : update_default_mail_domain_request) =
  assoc_to_yojson
    [
      ("DomainName", Some (work_mail_domain_name_to_yojson x.domain_name));
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
    ]

let domain_name_to_yojson = string_to_yojson
let url_to_yojson = string_to_yojson
let external_user_name_to_yojson = string_to_yojson
let password_to_yojson = string_to_yojson

let ews_availability_provider_to_yojson (x : ews_availability_provider) =
  assoc_to_yojson
    [
      ("EwsPassword", Some (password_to_yojson x.ews_password));
      ("EwsUsername", Some (external_user_name_to_yojson x.ews_username));
      ("EwsEndpoint", Some (url_to_yojson x.ews_endpoint));
    ]

let lambda_arn_to_yojson = string_to_yojson

let lambda_availability_provider_to_yojson (x : lambda_availability_provider) =
  assoc_to_yojson [ ("LambdaArn", Some (lambda_arn_to_yojson x.lambda_arn)) ]

let update_availability_configuration_request_to_yojson
    (x : update_availability_configuration_request) =
  assoc_to_yojson
    [
      ("LambdaProvider", option_to_yojson lambda_availability_provider_to_yojson x.lambda_provider);
      ("EwsProvider", option_to_yojson ews_availability_provider_to_yojson x.ews_provider);
      ("DomainName", Some (domain_name_to_yojson x.domain_name));
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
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

let test_availability_configuration_request_to_yojson (x : test_availability_configuration_request)
    =
  assoc_to_yojson
    [
      ("LambdaProvider", option_to_yojson lambda_availability_provider_to_yojson x.lambda_provider);
      ("EwsProvider", option_to_yojson ews_availability_provider_to_yojson x.ews_provider);
      ("DomainName", option_to_yojson domain_name_to_yojson x.domain_name);
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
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
      ("ResourceARN", Some (amazon_resource_name_to_yojson x.resource_ar_n));
    ]

let mailbox_export_job_id_to_yojson = string_to_yojson
let idempotency_client_token_to_yojson = string_to_yojson
let description_to_yojson = string_to_yojson
let role_arn_to_yojson = string_to_yojson
let kms_key_arn_to_yojson = string_to_yojson
let s3_bucket_name_to_yojson = string_to_yojson
let s3_object_key_to_yojson = string_to_yojson

let start_mailbox_export_job_request_to_yojson (x : start_mailbox_export_job_request) =
  assoc_to_yojson
    [
      ("S3Prefix", Some (s3_object_key_to_yojson x.s3_prefix));
      ("S3BucketName", Some (s3_bucket_name_to_yojson x.s3_bucket_name));
      ("KmsKeyArn", Some (kms_key_arn_to_yojson x.kms_key_arn));
      ("RoleArn", Some (role_arn_to_yojson x.role_arn));
      ("Description", option_to_yojson description_to_yojson x.description);
      ("EntityId", Some (entity_identifier_to_yojson x.entity_id));
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
      ("ClientToken", Some (idempotency_client_token_to_yojson x.client_token));
    ]

let work_mail_identifier_to_yojson = string_to_yojson

let reset_password_request_to_yojson (x : reset_password_request) =
  assoc_to_yojson
    [
      ("Password", Some (password_to_yojson x.password));
      ("UserId", Some (work_mail_identifier_to_yojson x.user_id));
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
    ]

let register_to_work_mail_request_to_yojson (x : register_to_work_mail_request) =
  assoc_to_yojson
    [
      ("Email", Some (email_address_to_yojson x.email));
      ("EntityId", Some (entity_identifier_to_yojson x.entity_id));
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
    ]

let register_mail_domain_request_to_yojson (x : register_mail_domain_request) =
  assoc_to_yojson
    [
      ("DomainName", Some (work_mail_domain_name_to_yojson x.domain_name));
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
      ( "ClientToken",
        Some
          (idempotency_client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
    ]

let short_string_to_yojson = string_to_yojson
let policy_description_to_yojson = string_to_yojson

let folder_name_to_yojson (x : folder_name) =
  match x with
  | JUNK_EMAIL -> `String "JUNK_EMAIL"
  | DRAFTS -> `String "DRAFTS"
  | SENT_ITEMS -> `String "SENT_ITEMS"
  | DELETED_ITEMS -> `String "DELETED_ITEMS"
  | INBOX -> `String "INBOX"
  | Unknown_value v -> `String v

let retention_action_to_yojson (x : retention_action) =
  match x with
  | PERMANENTLY_DELETE -> `String "PERMANENTLY_DELETE"
  | DELETE -> `String "DELETE"
  | NONE -> `String "NONE"
  | Unknown_value v -> `String v

let retention_period_to_yojson = int_to_yojson

let folder_configuration_to_yojson (x : folder_configuration) =
  assoc_to_yojson
    [
      ("Period", option_to_yojson retention_period_to_yojson x.period);
      ("Action", Some (retention_action_to_yojson x.action));
      ("Name", Some (folder_name_to_yojson x.name));
    ]

let folder_configurations_to_yojson tree = list_to_yojson folder_configuration_to_yojson tree

let put_retention_policy_request_to_yojson (x : put_retention_policy_request) =
  assoc_to_yojson
    [
      ("FolderConfigurations", Some (folder_configurations_to_yojson x.folder_configurations));
      ("Description", option_to_yojson policy_description_to_yojson x.description);
      ("Name", Some (short_string_to_yojson x.name));
      ("Id", option_to_yojson short_string_to_yojson x.id);
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
    ]

let device_id_to_yojson = string_to_yojson

let put_mobile_device_access_override_request_to_yojson
    (x : put_mobile_device_access_override_request) =
  assoc_to_yojson
    [
      ("Description", option_to_yojson mobile_device_access_rule_description_to_yojson x.description);
      ("Effect", Some (mobile_device_access_rule_effect_to_yojson x.effect_));
      ("DeviceId", Some (device_id_to_yojson x.device_id));
      ("UserId", Some (entity_identifier_to_yojson x.user_id));
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
    ]

let permission_type_to_yojson (x : permission_type) =
  match x with
  | SEND_ON_BEHALF -> `String "SEND_ON_BEHALF"
  | SEND_AS -> `String "SEND_AS"
  | FULL_ACCESS -> `String "FULL_ACCESS"
  | Unknown_value v -> `String v

let permission_values_to_yojson tree = list_to_yojson permission_type_to_yojson tree

let put_mailbox_permissions_request_to_yojson (x : put_mailbox_permissions_request) =
  assoc_to_yojson
    [
      ("PermissionValues", Some (permission_values_to_yojson x.permission_values));
      ("GranteeId", Some (entity_identifier_to_yojson x.grantee_id));
      ("EntityId", Some (entity_identifier_to_yojson x.entity_id));
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
    ]

let put_inbound_dmarc_settings_request_to_yojson (x : put_inbound_dmarc_settings_request) =
  assoc_to_yojson
    [
      ("Enforced", Some (boolean_object_to_yojson x.enforced));
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
    ]

let identity_provider_authentication_mode_to_yojson (x : identity_provider_authentication_mode) =
  match x with
  | IDENTITY_PROVIDER_AND_DIRECTORY -> `String "IDENTITY_PROVIDER_AND_DIRECTORY"
  | IDENTITY_PROVIDER_ONLY -> `String "IDENTITY_PROVIDER_ONLY"
  | Unknown_value v -> `String v

let instance_arn_to_yojson = string_to_yojson
let application_arn_to_yojson = string_to_yojson

let identity_center_configuration_to_yojson (x : identity_center_configuration) =
  assoc_to_yojson
    [
      ("ApplicationArn", Some (application_arn_to_yojson x.application_arn));
      ("InstanceArn", Some (instance_arn_to_yojson x.instance_arn));
    ]

let personal_access_token_configuration_status_to_yojson
    (x : personal_access_token_configuration_status) =
  match x with
  | INACTIVE -> `String "INACTIVE"
  | ACTIVE -> `String "ACTIVE"
  | Unknown_value v -> `String v

let personal_access_token_lifetime_in_days_to_yojson = int_to_yojson

let personal_access_token_configuration_to_yojson (x : personal_access_token_configuration) =
  assoc_to_yojson
    [
      ( "LifetimeInDays",
        option_to_yojson personal_access_token_lifetime_in_days_to_yojson x.lifetime_in_days );
      ("Status", Some (personal_access_token_configuration_status_to_yojson x.status));
    ]

let put_identity_provider_configuration_request_to_yojson
    (x : put_identity_provider_configuration_request) =
  assoc_to_yojson
    [
      ( "PersonalAccessTokenConfiguration",
        Some (personal_access_token_configuration_to_yojson x.personal_access_token_configuration)
      );
      ( "IdentityCenterConfiguration",
        Some (identity_center_configuration_to_yojson x.identity_center_configuration) );
      ( "AuthenticationMode",
        Some (identity_provider_authentication_mode_to_yojson x.authentication_mode) );
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
    ]

let log_group_arn_to_yojson = string_to_yojson

let put_email_monitoring_configuration_request_to_yojson
    (x : put_email_monitoring_configuration_request) =
  assoc_to_yojson
    [
      ("LogGroupArn", Some (log_group_arn_to_yojson x.log_group_arn));
      ("RoleArn", option_to_yojson role_arn_to_yojson x.role_arn);
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
    ]

let access_control_rule_name_to_yojson = string_to_yojson

let access_control_rule_effect_to_yojson (x : access_control_rule_effect) =
  match x with DENY -> `String "DENY" | ALLOW -> `String "ALLOW" | Unknown_value v -> `String v

let access_control_rule_description_to_yojson = string_to_yojson
let ip_range_to_yojson = string_to_yojson
let ip_range_list_to_yojson tree = list_to_yojson ip_range_to_yojson tree
let access_control_rule_action_to_yojson = string_to_yojson
let actions_list_to_yojson tree = list_to_yojson access_control_rule_action_to_yojson tree
let user_id_list_to_yojson tree = list_to_yojson work_mail_identifier_to_yojson tree
let impersonation_role_id_list_to_yojson tree = list_to_yojson impersonation_role_id_to_yojson tree

let put_access_control_rule_request_to_yojson (x : put_access_control_rule_request) =
  assoc_to_yojson
    [
      ( "NotImpersonationRoleIds",
        option_to_yojson impersonation_role_id_list_to_yojson x.not_impersonation_role_ids );
      ( "ImpersonationRoleIds",
        option_to_yojson impersonation_role_id_list_to_yojson x.impersonation_role_ids );
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
      ("NotUserIds", option_to_yojson user_id_list_to_yojson x.not_user_ids);
      ("UserIds", option_to_yojson user_id_list_to_yojson x.user_ids);
      ("NotActions", option_to_yojson actions_list_to_yojson x.not_actions);
      ("Actions", option_to_yojson actions_list_to_yojson x.actions);
      ("NotIpRanges", option_to_yojson ip_range_list_to_yojson x.not_ip_ranges);
      ("IpRanges", option_to_yojson ip_range_list_to_yojson x.ip_ranges);
      ("Description", Some (access_control_rule_description_to_yojson x.description));
      ("Effect", Some (access_control_rule_effect_to_yojson x.effect_));
      ("Name", Some (access_control_rule_name_to_yojson x.name));
    ]

let user_name_to_yojson = string_to_yojson

let entity_state_to_yojson (x : entity_state) =
  match x with
  | DELETED -> `String "DELETED"
  | DISABLED -> `String "DISABLED"
  | ENABLED -> `String "ENABLED"
  | Unknown_value v -> `String v

let identity_provider_user_id_to_yojson = string_to_yojson
let next_token_to_yojson = string_to_yojson
let max_results_to_yojson = int_to_yojson
let identity_provider_user_id_prefix_to_yojson = string_to_yojson

let list_users_filters_to_yojson (x : list_users_filters) =
  assoc_to_yojson
    [
      ( "IdentityProviderUserIdPrefix",
        option_to_yojson identity_provider_user_id_prefix_to_yojson
          x.identity_provider_user_id_prefix );
      ("State", option_to_yojson entity_state_to_yojson x.state);
      ("PrimaryEmailPrefix", option_to_yojson string__to_yojson x.primary_email_prefix);
      ("DisplayNamePrefix", option_to_yojson user_attribute_to_yojson x.display_name_prefix);
      ("UsernamePrefix", option_to_yojson string__to_yojson x.username_prefix);
    ]

let list_users_request_to_yojson (x : list_users_request) =
  assoc_to_yojson
    [
      ("Filters", option_to_yojson list_users_filters_to_yojson x.filters);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
    ]

let list_tags_for_resource_request_to_yojson (x : list_tags_for_resource_request) =
  assoc_to_yojson [ ("ResourceARN", Some (amazon_resource_name_to_yojson x.resource_ar_n)) ]

let resource_description_to_yojson = string_to_yojson

let list_resources_filters_to_yojson (x : list_resources_filters) =
  assoc_to_yojson
    [
      ("State", option_to_yojson entity_state_to_yojson x.state);
      ("PrimaryEmailPrefix", option_to_yojson string__to_yojson x.primary_email_prefix);
      ("NamePrefix", option_to_yojson string__to_yojson x.name_prefix);
    ]

let list_resources_request_to_yojson (x : list_resources_request) =
  assoc_to_yojson
    [
      ("Filters", option_to_yojson list_resources_filters_to_yojson x.filters);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
    ]

let list_resource_delegates_request_to_yojson (x : list_resource_delegates_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("ResourceId", Some (entity_identifier_to_yojson x.resource_id));
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
    ]

let personal_access_token_id_to_yojson = string_to_yojson

let list_personal_access_tokens_request_to_yojson (x : list_personal_access_tokens_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("UserId", option_to_yojson entity_identifier_to_yojson x.user_id);
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
    ]

let organization_name_to_yojson = string_to_yojson

let list_organizations_request_to_yojson (x : list_organizations_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
    ]

let list_mobile_device_access_rules_request_to_yojson (x : list_mobile_device_access_rules_request)
    =
  assoc_to_yojson [ ("OrganizationId", Some (organization_id_to_yojson x.organization_id)) ]

let list_mobile_device_access_overrides_request_to_yojson
    (x : list_mobile_device_access_overrides_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("DeviceId", option_to_yojson device_id_to_yojson x.device_id);
      ("UserId", option_to_yojson entity_identifier_to_yojson x.user_id);
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
    ]

let list_mail_domains_request_to_yojson (x : list_mail_domains_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
    ]

let list_mailbox_permissions_request_to_yojson (x : list_mailbox_permissions_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("EntityId", Some (entity_identifier_to_yojson x.entity_id));
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
    ]

let list_mailbox_export_jobs_request_to_yojson (x : list_mailbox_export_jobs_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
    ]

let list_impersonation_roles_request_to_yojson (x : list_impersonation_roles_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
    ]

let group_name_to_yojson = string_to_yojson

let list_groups_for_entity_filters_to_yojson (x : list_groups_for_entity_filters) =
  assoc_to_yojson [ ("GroupNamePrefix", option_to_yojson string__to_yojson x.group_name_prefix) ]

let list_groups_for_entity_request_to_yojson (x : list_groups_for_entity_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("Filters", option_to_yojson list_groups_for_entity_filters_to_yojson x.filters);
      ("EntityId", Some (entity_identifier_to_yojson x.entity_id));
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
    ]

let list_groups_filters_to_yojson (x : list_groups_filters) =
  assoc_to_yojson
    [
      ("State", option_to_yojson entity_state_to_yojson x.state);
      ("PrimaryEmailPrefix", option_to_yojson string__to_yojson x.primary_email_prefix);
      ("NamePrefix", option_to_yojson string__to_yojson x.name_prefix);
    ]

let list_groups_request_to_yojson (x : list_groups_request) =
  assoc_to_yojson
    [
      ("Filters", option_to_yojson list_groups_filters_to_yojson x.filters);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
    ]

let list_group_members_request_to_yojson (x : list_group_members_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("GroupId", Some (entity_identifier_to_yojson x.group_id));
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
    ]

let list_availability_configurations_request_to_yojson
    (x : list_availability_configurations_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
    ]

let list_aliases_request_to_yojson (x : list_aliases_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("EntityId", Some (work_mail_identifier_to_yojson x.entity_id));
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
    ]

let list_access_control_rules_request_to_yojson (x : list_access_control_rules_request) =
  assoc_to_yojson [ ("OrganizationId", Some (organization_id_to_yojson x.organization_id)) ]

let get_personal_access_token_metadata_request_to_yojson
    (x : get_personal_access_token_metadata_request) =
  assoc_to_yojson
    [
      ("PersonalAccessTokenId", Some (personal_access_token_id_to_yojson x.personal_access_token_id));
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
    ]

let get_mobile_device_access_override_request_to_yojson
    (x : get_mobile_device_access_override_request) =
  assoc_to_yojson
    [
      ("DeviceId", Some (device_id_to_yojson x.device_id));
      ("UserId", Some (entity_identifier_to_yojson x.user_id));
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
    ]

let get_mobile_device_access_effect_request_to_yojson (x : get_mobile_device_access_effect_request)
    =
  assoc_to_yojson
    [
      ("DeviceUserAgent", option_to_yojson device_user_agent_to_yojson x.device_user_agent);
      ( "DeviceOperatingSystem",
        option_to_yojson device_operating_system_to_yojson x.device_operating_system );
      ("DeviceModel", option_to_yojson device_model_to_yojson x.device_model);
      ("DeviceType", option_to_yojson device_type_to_yojson x.device_type);
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
    ]

let get_mail_domain_request_to_yojson (x : get_mail_domain_request) =
  assoc_to_yojson
    [
      ("DomainName", Some (work_mail_domain_name_to_yojson x.domain_name));
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
    ]

let get_mailbox_details_request_to_yojson (x : get_mailbox_details_request) =
  assoc_to_yojson
    [
      ("UserId", Some (entity_identifier_to_yojson x.user_id));
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
    ]

let get_impersonation_role_effect_request_to_yojson (x : get_impersonation_role_effect_request) =
  assoc_to_yojson
    [
      ("TargetUser", Some (entity_identifier_to_yojson x.target_user));
      ("ImpersonationRoleId", Some (impersonation_role_id_to_yojson x.impersonation_role_id));
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
    ]

let get_impersonation_role_request_to_yojson (x : get_impersonation_role_request) =
  assoc_to_yojson
    [
      ("ImpersonationRoleId", Some (impersonation_role_id_to_yojson x.impersonation_role_id));
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
    ]

let get_default_retention_policy_request_to_yojson (x : get_default_retention_policy_request) =
  assoc_to_yojson [ ("OrganizationId", Some (organization_id_to_yojson x.organization_id)) ]

let ip_address_to_yojson = string_to_yojson

let get_access_control_effect_request_to_yojson (x : get_access_control_effect_request) =
  assoc_to_yojson
    [
      ( "ImpersonationRoleId",
        option_to_yojson impersonation_role_id_to_yojson x.impersonation_role_id );
      ("UserId", option_to_yojson work_mail_identifier_to_yojson x.user_id);
      ("Action", Some (access_control_rule_action_to_yojson x.action));
      ("IpAddress", Some (ip_address_to_yojson x.ip_address));
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
    ]

let disassociate_member_from_group_request_to_yojson (x : disassociate_member_from_group_request) =
  assoc_to_yojson
    [
      ("MemberId", Some (entity_identifier_to_yojson x.member_id));
      ("GroupId", Some (entity_identifier_to_yojson x.group_id));
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
    ]

let disassociate_delegate_from_resource_request_to_yojson
    (x : disassociate_delegate_from_resource_request) =
  assoc_to_yojson
    [
      ("EntityId", Some (entity_identifier_to_yojson x.entity_id));
      ("ResourceId", Some (entity_identifier_to_yojson x.resource_id));
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
    ]

let describe_user_request_to_yojson (x : describe_user_request) =
  assoc_to_yojson
    [
      ("UserId", Some (entity_identifier_to_yojson x.user_id));
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
    ]

let describe_resource_request_to_yojson (x : describe_resource_request) =
  assoc_to_yojson
    [
      ("ResourceId", Some (entity_identifier_to_yojson x.resource_id));
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
    ]

let describe_organization_request_to_yojson (x : describe_organization_request) =
  assoc_to_yojson [ ("OrganizationId", Some (organization_id_to_yojson x.organization_id)) ]

let describe_mailbox_export_job_request_to_yojson (x : describe_mailbox_export_job_request) =
  assoc_to_yojson
    [
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
      ("JobId", Some (mailbox_export_job_id_to_yojson x.job_id));
    ]

let describe_inbound_dmarc_settings_request_to_yojson (x : describe_inbound_dmarc_settings_request)
    =
  assoc_to_yojson [ ("OrganizationId", Some (organization_id_to_yojson x.organization_id)) ]

let describe_identity_provider_configuration_request_to_yojson
    (x : describe_identity_provider_configuration_request) =
  assoc_to_yojson [ ("OrganizationId", Some (organization_id_to_yojson x.organization_id)) ]

let describe_group_request_to_yojson (x : describe_group_request) =
  assoc_to_yojson
    [
      ("GroupId", Some (entity_identifier_to_yojson x.group_id));
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
    ]

let describe_entity_request_to_yojson (x : describe_entity_request) =
  assoc_to_yojson
    [
      ("Email", Some (email_address_to_yojson x.email));
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
    ]

let describe_email_monitoring_configuration_request_to_yojson
    (x : describe_email_monitoring_configuration_request) =
  assoc_to_yojson [ ("OrganizationId", Some (organization_id_to_yojson x.organization_id)) ]

let deregister_mail_domain_request_to_yojson (x : deregister_mail_domain_request) =
  assoc_to_yojson
    [
      ("DomainName", Some (work_mail_domain_name_to_yojson x.domain_name));
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
    ]

let deregister_from_work_mail_request_to_yojson (x : deregister_from_work_mail_request) =
  assoc_to_yojson
    [
      ("EntityId", Some (entity_identifier_to_yojson x.entity_id));
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
    ]

let delete_user_request_to_yojson (x : delete_user_request) =
  assoc_to_yojson
    [
      ("UserId", Some (entity_identifier_to_yojson x.user_id));
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
    ]

let delete_retention_policy_request_to_yojson (x : delete_retention_policy_request) =
  assoc_to_yojson
    [
      ("Id", Some (short_string_to_yojson x.id));
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
    ]

let delete_resource_request_to_yojson (x : delete_resource_request) =
  assoc_to_yojson
    [
      ("ResourceId", Some (entity_identifier_to_yojson x.resource_id));
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
    ]

let delete_personal_access_token_request_to_yojson (x : delete_personal_access_token_request) =
  assoc_to_yojson
    [
      ("PersonalAccessTokenId", Some (personal_access_token_id_to_yojson x.personal_access_token_id));
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
    ]

let delete_organization_request_to_yojson (x : delete_organization_request) =
  assoc_to_yojson
    [
      ( "DeleteIdentityCenterApplication",
        option_to_yojson boolean__to_yojson x.delete_identity_center_application );
      ("ForceDelete", option_to_yojson boolean__to_yojson x.force_delete);
      ("DeleteDirectory", Some (boolean__to_yojson x.delete_directory));
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
      ( "ClientToken",
        Some
          (idempotency_client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
    ]

let delete_mobile_device_access_rule_request_to_yojson
    (x : delete_mobile_device_access_rule_request) =
  assoc_to_yojson
    [
      ( "MobileDeviceAccessRuleId",
        Some (mobile_device_access_rule_id_to_yojson x.mobile_device_access_rule_id) );
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
    ]

let delete_mobile_device_access_override_request_to_yojson
    (x : delete_mobile_device_access_override_request) =
  assoc_to_yojson
    [
      ("DeviceId", Some (device_id_to_yojson x.device_id));
      ("UserId", Some (entity_identifier_to_yojson x.user_id));
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
    ]

let delete_mailbox_permissions_request_to_yojson (x : delete_mailbox_permissions_request) =
  assoc_to_yojson
    [
      ("GranteeId", Some (entity_identifier_to_yojson x.grantee_id));
      ("EntityId", Some (entity_identifier_to_yojson x.entity_id));
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
    ]

let delete_impersonation_role_request_to_yojson (x : delete_impersonation_role_request) =
  assoc_to_yojson
    [
      ("ImpersonationRoleId", Some (impersonation_role_id_to_yojson x.impersonation_role_id));
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
    ]

let delete_identity_provider_configuration_request_to_yojson
    (x : delete_identity_provider_configuration_request) =
  assoc_to_yojson [ ("OrganizationId", Some (organization_id_to_yojson x.organization_id)) ]

let delete_identity_center_application_request_to_yojson
    (x : delete_identity_center_application_request) =
  assoc_to_yojson [ ("ApplicationArn", Some (application_arn_to_yojson x.application_arn)) ]

let delete_group_request_to_yojson (x : delete_group_request) =
  assoc_to_yojson
    [
      ("GroupId", Some (entity_identifier_to_yojson x.group_id));
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
    ]

let delete_email_monitoring_configuration_request_to_yojson
    (x : delete_email_monitoring_configuration_request) =
  assoc_to_yojson [ ("OrganizationId", Some (organization_id_to_yojson x.organization_id)) ]

let delete_availability_configuration_request_to_yojson
    (x : delete_availability_configuration_request) =
  assoc_to_yojson
    [
      ("DomainName", Some (domain_name_to_yojson x.domain_name));
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
    ]

let delete_alias_request_to_yojson (x : delete_alias_request) =
  assoc_to_yojson
    [
      ("Alias", Some (email_address_to_yojson x.alias));
      ("EntityId", Some (work_mail_identifier_to_yojson x.entity_id));
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
    ]

let delete_access_control_rule_request_to_yojson (x : delete_access_control_rule_request) =
  assoc_to_yojson
    [
      ("Name", Some (access_control_rule_name_to_yojson x.name));
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
    ]

let create_user_request_to_yojson (x : create_user_request) =
  assoc_to_yojson
    [
      ( "IdentityProviderUserId",
        option_to_yojson identity_provider_user_id_to_yojson x.identity_provider_user_id );
      ( "HiddenFromGlobalAddressList",
        option_to_yojson boolean__to_yojson x.hidden_from_global_address_list );
      ("LastName", option_to_yojson user_attribute_to_yojson x.last_name);
      ("FirstName", option_to_yojson user_attribute_to_yojson x.first_name);
      ("Role", option_to_yojson user_role_to_yojson x.role);
      ("Password", option_to_yojson password_to_yojson x.password);
      ("DisplayName", Some (user_attribute_to_yojson x.display_name));
      ("Name", Some (user_name_to_yojson x.name));
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
    ]

let create_resource_request_to_yojson (x : create_resource_request) =
  assoc_to_yojson
    [
      ( "HiddenFromGlobalAddressList",
        option_to_yojson boolean__to_yojson x.hidden_from_global_address_list );
      ("Description", option_to_yojson resource_description_to_yojson x.description);
      ("Type", Some (resource_type_to_yojson x.type_));
      ("Name", Some (resource_name_to_yojson x.name));
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
    ]

let directory_id_to_yojson = string_to_yojson
let hosted_zone_id_to_yojson = string_to_yojson

let domain_to_yojson (x : domain) =
  assoc_to_yojson
    [
      ("HostedZoneId", option_to_yojson hosted_zone_id_to_yojson x.hosted_zone_id);
      ("DomainName", Some (domain_name_to_yojson x.domain_name));
    ]

let domains_to_yojson tree = list_to_yojson domain_to_yojson tree

let create_organization_request_to_yojson (x : create_organization_request) =
  assoc_to_yojson
    [
      ("EnableInteroperability", option_to_yojson boolean__to_yojson x.enable_interoperability);
      ("KmsKeyArn", option_to_yojson kms_key_arn_to_yojson x.kms_key_arn);
      ("Domains", option_to_yojson domains_to_yojson x.domains);
      ( "ClientToken",
        Some
          (idempotency_client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("Alias", Some (organization_name_to_yojson x.alias));
      ("DirectoryId", option_to_yojson directory_id_to_yojson x.directory_id);
    ]

let create_mobile_device_access_rule_request_to_yojson
    (x : create_mobile_device_access_rule_request) =
  assoc_to_yojson
    [
      ( "NotDeviceUserAgents",
        option_to_yojson device_user_agent_list_to_yojson x.not_device_user_agents );
      ("DeviceUserAgents", option_to_yojson device_user_agent_list_to_yojson x.device_user_agents);
      ( "NotDeviceOperatingSystems",
        option_to_yojson device_operating_system_list_to_yojson x.not_device_operating_systems );
      ( "DeviceOperatingSystems",
        option_to_yojson device_operating_system_list_to_yojson x.device_operating_systems );
      ("NotDeviceModels", option_to_yojson device_model_list_to_yojson x.not_device_models);
      ("DeviceModels", option_to_yojson device_model_list_to_yojson x.device_models);
      ("NotDeviceTypes", option_to_yojson device_type_list_to_yojson x.not_device_types);
      ("DeviceTypes", option_to_yojson device_type_list_to_yojson x.device_types);
      ("Effect", Some (mobile_device_access_rule_effect_to_yojson x.effect_));
      ("Description", option_to_yojson mobile_device_access_rule_description_to_yojson x.description);
      ("Name", Some (mobile_device_access_rule_name_to_yojson x.name));
      ( "ClientToken",
        Some
          (idempotency_client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
    ]

let create_impersonation_role_request_to_yojson (x : create_impersonation_role_request) =
  assoc_to_yojson
    [
      ("Rules", Some (impersonation_rule_list_to_yojson x.rules));
      ("Description", option_to_yojson impersonation_role_description_to_yojson x.description);
      ("Type", Some (impersonation_role_type_to_yojson x.type_));
      ("Name", Some (impersonation_role_name_to_yojson x.name));
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
      ( "ClientToken",
        Some
          (idempotency_client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
    ]

let identity_center_application_name_to_yojson = string_to_yojson

let create_identity_center_application_request_to_yojson
    (x : create_identity_center_application_request) =
  assoc_to_yojson
    [
      ( "ClientToken",
        Some
          (idempotency_client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("InstanceArn", Some (instance_arn_to_yojson x.instance_arn));
      ("Name", Some (identity_center_application_name_to_yojson x.name));
    ]

let create_group_request_to_yojson (x : create_group_request) =
  assoc_to_yojson
    [
      ( "HiddenFromGlobalAddressList",
        option_to_yojson boolean__to_yojson x.hidden_from_global_address_list );
      ("Name", Some (group_name_to_yojson x.name));
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
    ]

let create_availability_configuration_request_to_yojson
    (x : create_availability_configuration_request) =
  assoc_to_yojson
    [
      ("LambdaProvider", option_to_yojson lambda_availability_provider_to_yojson x.lambda_provider);
      ("EwsProvider", option_to_yojson ews_availability_provider_to_yojson x.ews_provider);
      ("DomainName", Some (domain_name_to_yojson x.domain_name));
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
      ( "ClientToken",
        Some
          (idempotency_client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
    ]

let create_alias_request_to_yojson (x : create_alias_request) =
  assoc_to_yojson
    [
      ("Alias", Some (email_address_to_yojson x.alias));
      ("EntityId", Some (work_mail_identifier_to_yojson x.entity_id));
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
    ]

let cancel_mailbox_export_job_request_to_yojson (x : cancel_mailbox_export_job_request) =
  assoc_to_yojson
    [
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
      ("JobId", Some (mailbox_export_job_id_to_yojson x.job_id));
      ("ClientToken", Some (idempotency_client_token_to_yojson x.client_token));
    ]

let assume_impersonation_role_request_to_yojson (x : assume_impersonation_role_request) =
  assoc_to_yojson
    [
      ("ImpersonationRoleId", Some (impersonation_role_id_to_yojson x.impersonation_role_id));
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
    ]

let associate_member_to_group_request_to_yojson (x : associate_member_to_group_request) =
  assoc_to_yojson
    [
      ("MemberId", Some (entity_identifier_to_yojson x.member_id));
      ("GroupId", Some (entity_identifier_to_yojson x.group_id));
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
    ]

let associate_delegate_to_resource_request_to_yojson (x : associate_delegate_to_resource_request) =
  assoc_to_yojson
    [
      ("EntityId", Some (entity_identifier_to_yojson x.entity_id));
      ("ResourceId", Some (entity_identifier_to_yojson x.resource_id));
      ("OrganizationId", Some (organization_id_to_yojson x.organization_id));
    ]
