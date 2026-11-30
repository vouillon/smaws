open Smaws_Lib.Json.SerializeHelpers
open Types

let verification_type_to_yojson (x : verification_type) =
  match x with
  | REGISTRANT_VERIFICATION -> `String "REGISTRANT_VERIFICATION"
  | BUSINESS_VERIFICATION -> `String "BUSINESS_VERIFICATION"
  | Unknown_value v -> `String v

let legal_name_to_yojson = string_to_yojson
let registration_id_to_yojson = string_to_yojson
let country_code_to_yojson = string_to_yojson
let jurisdiction_code_to_yojson = string_to_yojson

let business_verification_details_to_yojson (x : business_verification_details) =
  assoc_to_yojson
    [
      ( "JurisdictionOfIncorporation",
        option_to_yojson jurisdiction_code_to_yojson x.jurisdiction_of_incorporation );
      ("CountryCode", Some (country_code_to_yojson x.country_code));
      ("RegistrationId", Some (registration_id_to_yojson x.registration_id));
      ("LegalName", Some (legal_name_to_yojson x.legal_name));
    ]

let registrant_verification_details_to_yojson = unit_to_yojson

let verification_details_to_yojson (x : verification_details) =
  match x with
  | RegistrantVerificationDetails arg ->
      assoc_to_yojson
        [ ("RegistrantVerificationDetails", Some (registrant_verification_details_to_yojson arg)) ]
  | BusinessVerificationDetails arg ->
      assoc_to_yojson
        [ ("BusinessVerificationDetails", Some (business_verification_details_to_yojson arg)) ]
  | Unknown_value _ ->
      Stdlib.invalid_arg "verification_details: Unknown_value has no value to serialise"

let url_to_yojson = string_to_yojson
let catalog_to_yojson = string_to_yojson

let access_type_to_yojson (x : access_type) =
  match x with
  | ALLOW_BY_DEFAULT_DENY_SOME -> `String "ALLOW_BY_DEFAULT_DENY_SOME"
  | DENY_ALL -> `String "DENY_ALL"
  | ALLOW_ALL -> `String "ALLOW_ALL"
  | Unknown_value v -> `String v

let participant_identifier_to_yojson = string_to_yojson

let participant_identifier_list_to_yojson tree =
  list_to_yojson participant_identifier_to_yojson tree

let revision_to_yojson = long_to_yojson

let update_connection_preferences_request_to_yojson (x : update_connection_preferences_request) =
  assoc_to_yojson
    [
      ( "ExcludedParticipantIdentifiers",
        option_to_yojson participant_identifier_list_to_yojson x.excluded_participant_identifiers );
      ("AccessType", Some (access_type_to_yojson x.access_type));
      ("Revision", Some (revision_to_yojson x.revision));
      ("Catalog", Some (catalog_to_yojson x.catalog));
    ]

let taggable_resource_arn_to_yojson = string_to_yojson
let tag_key_to_yojson = string_to_yojson
let tag_key_list_to_yojson tree = list_to_yojson tag_key_to_yojson tree

let untag_resource_request_to_yojson (x : untag_resource_request) =
  assoc_to_yojson
    [
      ("TagKeys", Some (tag_key_list_to_yojson x.tag_keys));
      ("ResourceArn", Some (taggable_resource_arn_to_yojson x.resource_arn));
    ]

let unicode_string_including_new_line_to_yojson = string_to_yojson
let unicode_string_to_yojson = string_to_yojson

let primary_solution_type_to_yojson (x : primary_solution_type) =
  match x with
  | TRAINING_SERVICES -> `String "TRAINING_SERVICES"
  | VALUE_ADDED_RESALE_AWS_SERVICES -> `String "VALUE_ADDED_RESALE_AWS_SERVICES"
  | COMMUNICATION_SERVICES -> `String "COMMUNICATION_SERVICES"
  | HARDWARE_PRODUCTS -> `String "HARDWARE_PRODUCTS"
  | MANAGED_SERVICES -> `String "MANAGED_SERVICES"
  | PROFESSIONAL_SERVICES -> `String "PROFESSIONAL_SERVICES"
  | CONSULTING_SERVICES -> `String "CONSULTING_SERVICES"
  | SOFTWARE_PRODUCTS -> `String "SOFTWARE_PRODUCTS"
  | Unknown_value v -> `String v

let industry_segment_to_yojson (x : industry_segment) =
  match x with
  | WHOLESALE_DISTRIBUTION -> `String "WHOLESALE_DISTRIBUTION"
  | TRAVEL_HOSPITALITY -> `String "TRAVEL_HOSPITALITY"
  | TRANSPORTATION_LOGISTICS -> `String "TRANSPORTATION_LOGISTICS"
  | TELECOMMUNICATIONS -> `String "TELECOMMUNICATIONS"
  | SOFTWARE_INTERNET -> `String "SOFTWARE_INTERNET"
  | SEMICONDUCTOR_ELECTR -> `String "SEMICONDUCTOR_ELECTR"
  | RETAIL_WHOLESALE_DISTRIBUTION -> `String "RETAIL_WHOLESALE_DISTRIBUTION"
  | RETAIL -> `String "RETAIL"
  | REAL_ESTATE_CONSTRUCTION -> `String "REAL_ESTATE_CONSTRUCTION"
  | PROFESSIONAL_SERVICES -> `String "PROFESSIONAL_SERVICES"
  | OTHER -> `String "OTHER"
  | NON_PROFIT_ORGANIZATION -> `String "NON_PROFIT_ORGANIZATION"
  | MEDICAL_HEALTH -> `String "MEDICAL_HEALTH"
  | MEDIA_ENTERTAINMENT -> `String "MEDIA_ENTERTAINMENT"
  | MEDIA_ENTERTAINMENT_LEISURE -> `String "MEDIA_ENTERTAINMENT_LEISURE"
  | MANUFACTURING -> `String "MANUFACTURING"
  | LIFE_SCIENCES -> `String "LIFE_SCIENCES"
  | INTERNET_SPECIFIC -> `String "INTERNET_SPECIFIC"
  | INDUSTRIAL_ENERGY -> `String "INDUSTRIAL_ENERGY"
  | HEALTHCARE_PHARMACEUTICALS_BIOTECH -> `String "HEALTHCARE_PHARMACEUTICALS_BIOTECH"
  | HEALTHCARE -> `String "HEALTHCARE"
  | GOVERNMENT_EDUCATION_PUBLIC_SERVICES -> `String "GOVERNMENT_EDUCATION_PUBLIC_SERVICES"
  | GOVERNMENT -> `String "GOVERNMENT"
  | GAMING -> `String "GAMING"
  | FINANCIAL_SERVICES -> `String "FINANCIAL_SERVICES"
  | ENERGY_UTILITIES -> `String "ENERGY_UTILITIES"
  | EDUCATION -> `String "EDUCATION"
  | CONSUMER_RELATED -> `String "CONSUMER_RELATED"
  | CONSUMER_GOODS -> `String "CONSUMER_GOODS"
  | COMPUTER_SOFTWARE -> `String "COMPUTER_SOFTWARE"
  | COMPUTERS_ELECTRONICS -> `String "COMPUTERS_ELECTRONICS"
  | COMPUTER_HARDWARE -> `String "COMPUTER_HARDWARE"
  | COMMUNICATIONS -> `String "COMMUNICATIONS"
  | BUSINESS_SERV -> `String "BUSINESS_SERV"
  | BUSINESS_CONSUMER_SERVICES -> `String "BUSINESS_CONSUMER_SERVICES"
  | BIOTECHNOLOGY -> `String "BIOTECHNOLOGY"
  | AGRICULTURE_MINING -> `String "AGRICULTURE_MINING"
  | Unknown_value v -> `String v

let industry_segment_list_to_yojson tree = list_to_yojson industry_segment_to_yojson tree
let locale_to_yojson = string_to_yojson

let localized_content_to_yojson (x : localized_content) =
  assoc_to_yojson
    [
      ("Locale", Some (locale_to_yojson x.locale));
      ("LogoUrl", Some (url_to_yojson x.logo_url));
      ("WebsiteUrl", Some (url_to_yojson x.website_url));
      ("Description", Some (unicode_string_to_yojson x.description));
      ("DisplayName", Some (unicode_string_to_yojson x.display_name));
    ]

let localized_content_list_to_yojson tree = list_to_yojson localized_content_to_yojson tree

let task_details_to_yojson (x : task_details) =
  assoc_to_yojson
    [
      ("LocalizedContents", option_to_yojson localized_content_list_to_yojson x.localized_contents);
      ("TranslationSourceLocale", Some (locale_to_yojson x.translation_source_locale));
      ("IndustrySegments", Some (industry_segment_list_to_yojson x.industry_segments));
      ("PrimarySolutionType", Some (primary_solution_type_to_yojson x.primary_solution_type));
      ("LogoUrl", Some (url_to_yojson x.logo_url));
      ("WebsiteUrl", Some (url_to_yojson x.website_url));
      ("Description", Some (unicode_string_to_yojson x.description));
      ("DisplayName", Some (unicode_string_to_yojson x.display_name));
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
      ("ResourceArn", Some (taggable_resource_arn_to_yojson x.resource_arn));
    ]

let client_token_to_yojson = string_to_yojson

let start_verification_request_to_yojson (x : start_verification_request) =
  assoc_to_yojson
    [
      ("VerificationDetails", option_to_yojson verification_details_to_yojson x.verification_details);
      ( "ClientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
    ]

let profile_task_id_to_yojson = string_to_yojson
let partner_identifier_to_yojson = string_to_yojson

let start_profile_update_task_request_to_yojson (x : start_profile_update_task_request) =
  assoc_to_yojson
    [
      ("TaskDetails", Some (task_details_to_yojson x.task_details));
      ( "ClientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("Identifier", Some (partner_identifier_to_yojson x.identifier));
      ("Catalog", Some (catalog_to_yojson x.catalog));
    ]

let sensitive_unicode_string_to_yojson = string_to_yojson
let email_to_yojson = string_to_yojson

let send_email_verification_code_request_to_yojson (x : send_email_verification_code_request) =
  assoc_to_yojson
    [ ("Email", Some (email_to_yojson x.email)); ("Catalog", Some (catalog_to_yojson x.catalog)) ]

let connection_invitation_id_to_yojson = string_to_yojson
let connection_id_to_yojson = string_to_yojson

let connection_type_to_yojson (x : connection_type) =
  match x with
  | SUBSIDIARY -> `String "SUBSIDIARY"
  | OPPORTUNITY_COLLABORATION -> `String "OPPORTUNITY_COLLABORATION"
  | Unknown_value v -> `String v

let participant_type_to_yojson (x : participant_type) =
  match x with
  | RECEIVER -> `String "RECEIVER"
  | SENDER -> `String "SENDER"
  | Unknown_value v -> `String v

let invitation_status_to_yojson (x : invitation_status) =
  match x with
  | EXPIRED -> `String "EXPIRED"
  | CANCELED -> `String "CANCELED"
  | REJECTED -> `String "REJECTED"
  | ACCEPTED -> `String "ACCEPTED"
  | PENDING -> `String "PENDING"
  | Unknown_value v -> `String v

let reject_connection_invitation_request_to_yojson (x : reject_connection_invitation_request) =
  assoc_to_yojson
    [
      ("Reason", option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.reason);
      ("ClientToken", Some (client_token_to_yojson x.client_token));
      ("Identifier", Some (connection_invitation_id_to_yojson x.identifier));
      ("Catalog", Some (catalog_to_yojson x.catalog));
    ]

let profile_visibility_to_yojson (x : profile_visibility) =
  match x with
  | PUBLIC -> `String "PUBLIC"
  | PRIVATE -> `String "PRIVATE"
  | Unknown_value v -> `String v

let put_profile_visibility_request_to_yojson (x : put_profile_visibility_request) =
  assoc_to_yojson
    [
      ("Visibility", Some (profile_visibility_to_yojson x.visibility));
      ("Identifier", Some (partner_identifier_to_yojson x.identifier));
      ("Catalog", Some (catalog_to_yojson x.catalog));
    ]

let alliance_lead_contact_to_yojson (x : alliance_lead_contact) =
  assoc_to_yojson
    [
      ("BusinessTitle", Some (sensitive_unicode_string_to_yojson x.business_title));
      ("Email", Some (email_to_yojson x.email));
      ("LastName", Some (sensitive_unicode_string_to_yojson x.last_name));
      ("FirstName", Some (sensitive_unicode_string_to_yojson x.first_name));
    ]

let email_verification_code_to_yojson = string_to_yojson

let put_alliance_lead_contact_request_to_yojson (x : put_alliance_lead_contact_request) =
  assoc_to_yojson
    [
      ( "EmailVerificationCode",
        option_to_yojson email_verification_code_to_yojson x.email_verification_code );
      ("AllianceLeadContact", Some (alliance_lead_contact_to_yojson x.alliance_lead_contact));
      ("Identifier", Some (partner_identifier_to_yojson x.identifier));
      ("Catalog", Some (catalog_to_yojson x.catalog));
    ]

let domain_name_to_yojson = string_to_yojson

let get_profile_visibility_request_to_yojson (x : get_profile_visibility_request) =
  assoc_to_yojson
    [
      ("Identifier", Some (partner_identifier_to_yojson x.identifier));
      ("Catalog", Some (catalog_to_yojson x.catalog));
    ]

let get_profile_update_task_request_to_yojson (x : get_profile_update_task_request) =
  assoc_to_yojson
    [
      ("Identifier", Some (partner_identifier_to_yojson x.identifier));
      ("Catalog", Some (catalog_to_yojson x.catalog));
    ]

let get_alliance_lead_contact_request_to_yojson (x : get_alliance_lead_contact_request) =
  assoc_to_yojson
    [
      ("Identifier", Some (partner_identifier_to_yojson x.identifier));
      ("Catalog", Some (catalog_to_yojson x.catalog));
    ]

let disassociate_aws_training_certification_email_domain_request_to_yojson
    (x : disassociate_aws_training_certification_email_domain_request) =
  assoc_to_yojson
    [
      ("DomainName", Some (domain_name_to_yojson x.domain_name));
      ( "ClientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("Identifier", Some (partner_identifier_to_yojson x.identifier));
      ("Catalog", Some (catalog_to_yojson x.catalog));
    ]

let cancel_profile_update_task_request_to_yojson (x : cancel_profile_update_task_request) =
  assoc_to_yojson
    [
      ("TaskId", Some (profile_task_id_to_yojson x.task_id));
      ( "ClientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("Identifier", Some (partner_identifier_to_yojson x.identifier));
      ("Catalog", Some (catalog_to_yojson x.catalog));
    ]

let associate_aws_training_certification_email_domain_request_to_yojson
    (x : associate_aws_training_certification_email_domain_request) =
  assoc_to_yojson
    [
      ("EmailVerificationCode", Some (email_verification_code_to_yojson x.email_verification_code));
      ("Email", Some (email_to_yojson x.email));
      ( "ClientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("Identifier", Some (partner_identifier_to_yojson x.identifier));
      ("Catalog", Some (catalog_to_yojson x.catalog));
    ]

let next_token_to_yojson = string_to_yojson

let list_partners_request_to_yojson (x : list_partners_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("Catalog", Some (catalog_to_yojson x.catalog));
    ]

let get_partner_request_to_yojson (x : get_partner_request) =
  assoc_to_yojson
    [
      ("Identifier", Some (partner_identifier_to_yojson x.identifier));
      ("Catalog", Some (catalog_to_yojson x.catalog));
    ]

let create_partner_request_to_yojson (x : create_partner_request) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ("EmailVerificationCode", Some (email_verification_code_to_yojson x.email_verification_code));
      ("AllianceLeadContact", Some (alliance_lead_contact_to_yojson x.alliance_lead_contact));
      ("PrimarySolutionType", Some (primary_solution_type_to_yojson x.primary_solution_type));
      ("LegalName", Some (sensitive_unicode_string_to_yojson x.legal_name));
      ( "ClientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("Catalog", Some (catalog_to_yojson x.catalog));
    ]

let cancel_connection_request_to_yojson (x : cancel_connection_request) =
  assoc_to_yojson
    [
      ("ClientToken", Some (client_token_to_yojson x.client_token));
      ("Reason", Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.reason));
      ("ConnectionType", Some (connection_type_to_yojson x.connection_type));
      ("Identifier", Some (connection_id_to_yojson x.identifier));
      ("Catalog", Some (catalog_to_yojson x.catalog));
    ]

let connection_type_filter_to_yojson = string_to_yojson
let max_results_to_yojson = int_to_yojson

let list_connections_request_to_yojson (x : list_connections_request) =
  assoc_to_yojson
    [
      ( "OtherParticipantIdentifiers",
        option_to_yojson participant_identifier_list_to_yojson x.other_participant_identifiers );
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("ConnectionType", option_to_yojson connection_type_filter_to_yojson x.connection_type);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("Catalog", Some (catalog_to_yojson x.catalog));
    ]

let get_connection_request_to_yojson (x : get_connection_request) =
  assoc_to_yojson
    [
      ("Identifier", Some (connection_id_to_yojson x.identifier));
      ("Catalog", Some (catalog_to_yojson x.catalog));
    ]

let get_connection_preferences_request_to_yojson (x : get_connection_preferences_request) =
  assoc_to_yojson [ ("Catalog", Some (catalog_to_yojson x.catalog)) ]

let cancel_connection_invitation_request_to_yojson (x : cancel_connection_invitation_request) =
  assoc_to_yojson
    [
      ("ClientToken", Some (client_token_to_yojson x.client_token));
      ("Identifier", Some (connection_invitation_id_to_yojson x.identifier));
      ("Catalog", Some (catalog_to_yojson x.catalog));
    ]

let accept_connection_invitation_request_to_yojson (x : accept_connection_invitation_request) =
  assoc_to_yojson
    [
      ("ClientToken", Some (client_token_to_yojson x.client_token));
      ("Identifier", Some (connection_invitation_id_to_yojson x.identifier));
      ("Catalog", Some (catalog_to_yojson x.catalog));
    ]

let list_connection_invitations_request_to_yojson (x : list_connection_invitations_request) =
  assoc_to_yojson
    [
      ("Status", option_to_yojson invitation_status_to_yojson x.status);
      ("ParticipantType", option_to_yojson participant_type_to_yojson x.participant_type);
      ( "OtherParticipantIdentifiers",
        option_to_yojson participant_identifier_list_to_yojson x.other_participant_identifiers );
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("ConnectionType", option_to_yojson connection_type_to_yojson x.connection_type);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("Catalog", Some (catalog_to_yojson x.catalog));
    ]

let get_connection_invitation_request_to_yojson (x : get_connection_invitation_request) =
  assoc_to_yojson
    [
      ("Identifier", Some (connection_invitation_id_to_yojson x.identifier));
      ("Catalog", Some (catalog_to_yojson x.catalog));
    ]

let create_connection_invitation_request_to_yojson (x : create_connection_invitation_request) =
  assoc_to_yojson
    [
      ("ReceiverIdentifier", Some (participant_identifier_to_yojson x.receiver_identifier));
      ("Name", Some (sensitive_unicode_string_to_yojson x.name));
      ("Message", Some (unicode_string_including_new_line_to_yojson x.message));
      ("Email", Some (email_to_yojson x.email));
      ("ConnectionType", Some (connection_type_to_yojson x.connection_type));
      ("ClientToken", Some (client_token_to_yojson x.client_token));
      ("Catalog", Some (catalog_to_yojson x.catalog));
    ]

let list_tags_for_resource_request_to_yojson (x : list_tags_for_resource_request) =
  assoc_to_yojson [ ("ResourceArn", Some (taggable_resource_arn_to_yojson x.resource_arn)) ]

let get_verification_request_to_yojson (x : get_verification_request) =
  assoc_to_yojson [ ("VerificationType", Some (verification_type_to_yojson x.verification_type)) ]
