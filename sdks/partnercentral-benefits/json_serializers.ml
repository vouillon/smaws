open Smaws_Lib.Json.SerializeHelpers
open Types

let catalog_name_to_yojson = string_to_yojson
let benefit_application_name_to_yojson = string_to_yojson
let benefit_application_description_to_yojson = string_to_yojson
let benefit_application_identifier_to_yojson = string_to_yojson
let contact_email_to_yojson = string_to_yojson
let contact_first_name_to_yojson = string_to_yojson
let contact_last_name_to_yojson = string_to_yojson
let contact_phone_to_yojson = string_to_yojson

let contact_to_yojson (x : contact) =
  assoc_to_yojson
    [
      ("Phone", option_to_yojson contact_phone_to_yojson x.phone);
      ( "BusinessTitle",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.business_title );
      ("LastName", option_to_yojson contact_last_name_to_yojson x.last_name);
      ("FirstName", option_to_yojson contact_first_name_to_yojson x.first_name);
      ("Email", option_to_yojson contact_email_to_yojson x.email);
    ]

let contacts_to_yojson tree = list_to_yojson contact_to_yojson tree
let file_ur_i_to_yojson = string_to_yojson

let file_input_to_yojson (x : file_input) =
  assoc_to_yojson
    [
      ( "BusinessUseCase",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.business_use_case
      );
      ("FileURI", Some (file_ur_i_to_yojson x.file_ur_i));
    ]

let file_input_details_to_yojson tree = list_to_yojson file_input_to_yojson tree

let update_benefit_application_input_to_yojson (x : update_benefit_application_input) =
  assoc_to_yojson
    [
      ("FileDetails", option_to_yojson file_input_details_to_yojson x.file_details);
      ("PartnerContacts", option_to_yojson contacts_to_yojson x.partner_contacts);
      ( "BenefitApplicationDetails",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.document_to_yojson
          x.benefit_application_details );
      ("Revision", Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.revision));
      ("Identifier", Some (benefit_application_identifier_to_yojson x.identifier));
      ("Description", option_to_yojson benefit_application_description_to_yojson x.description);
      ("Name", option_to_yojson benefit_application_name_to_yojson x.name);
      ("ClientToken", Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.client_token));
      ("Catalog", Some (catalog_name_to_yojson x.catalog));
    ]

let taggable_resource_arn_to_yojson = string_to_yojson
let tag_key_to_yojson = string_to_yojson
let tag_key_list_to_yojson tree = list_to_yojson tag_key_to_yojson tree

let untag_resource_request_to_yojson (x : untag_resource_request) =
  assoc_to_yojson
    [
      ("tagKeys", Some (tag_key_list_to_yojson x.tag_keys));
      ("resourceArn", Some (taggable_resource_arn_to_yojson x.resource_arn));
    ]

let tag_value_to_yojson = string_to_yojson

let tag_to_yojson (x : tag) =
  assoc_to_yojson
    [ ("Value", Some (tag_value_to_yojson x.value)); ("Key", Some (tag_key_to_yojson x.key)) ]

let tags_to_yojson tree = list_to_yojson tag_to_yojson tree

let tag_resource_request_to_yojson (x : tag_resource_request) =
  assoc_to_yojson
    [
      ("tags", Some (tags_to_yojson x.tags));
      ("resourceArn", Some (taggable_resource_arn_to_yojson x.resource_arn));
    ]

let submit_benefit_application_input_to_yojson (x : submit_benefit_application_input) =
  assoc_to_yojson
    [
      ("Identifier", Some (benefit_application_identifier_to_yojson x.identifier));
      ("Catalog", Some (catalog_name_to_yojson x.catalog));
    ]

let benefit_application_status_to_yojson (x : benefit_application_status) =
  match x with
  | CANCELED -> `String "CANCELED"
  | REJECTED -> `String "REJECTED"
  | APPROVED -> `String "APPROVED"
  | ACTION_REQUIRED -> `String "ACTION_REQUIRED"
  | IN_REVIEW -> `String "IN_REVIEW"
  | PENDING_SUBMISSION -> `String "PENDING_SUBMISSION"
  | Unknown_value v -> `String v

let statuses_to_yojson tree = list_to_yojson benefit_application_status_to_yojson tree
let benefit_application_stage_to_yojson = string_to_yojson
let stages_to_yojson tree = list_to_yojson benefit_application_stage_to_yojson tree

let resource_type_to_yojson (x : resource_type) =
  match x with
  | BENEFIT_ALLOCATION -> `String "BENEFIT_ALLOCATION"
  | OPPORTUNITY -> `String "OPPORTUNITY"
  | Unknown_value v -> `String v

let recall_benefit_application_input_to_yojson (x : recall_benefit_application_input) =
  assoc_to_yojson
    [
      ("Reason", Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.reason));
      ("Identifier", Some (benefit_application_identifier_to_yojson x.identifier));
      ( "ClientToken",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.client_token );
      ("Catalog", Some (catalog_name_to_yojson x.catalog));
    ]

let program_to_yojson = string_to_yojson
let programs_to_yojson tree = list_to_yojson program_to_yojson tree

let list_tags_for_resource_request_to_yojson (x : list_tags_for_resource_request) =
  assoc_to_yojson [ ("resourceArn", Some (taggable_resource_arn_to_yojson x.resource_arn)) ]

let fulfillment_type_to_yojson (x : fulfillment_type) =
  match x with
  | ACCESS -> `String "ACCESS"
  | CASH -> `String "CASH"
  | CREDITS -> `String "CREDITS"
  | Unknown_value v -> `String v

let fulfillment_types_to_yojson tree = list_to_yojson fulfillment_type_to_yojson tree

let benefit_status_to_yojson (x : benefit_status) =
  match x with
  | INACTIVE -> `String "INACTIVE"
  | ACTIVE -> `String "ACTIVE"
  | Unknown_value v -> `String v

let benefit_statuses_to_yojson tree = list_to_yojson benefit_status_to_yojson tree

let list_benefits_input_to_yojson (x : list_benefits_input) =
  assoc_to_yojson
    [
      ( "NextToken",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.next_token );
      ( "MaxResults",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.max_results );
      ("Status", option_to_yojson benefit_statuses_to_yojson x.status);
      ("FulfillmentTypes", option_to_yojson fulfillment_types_to_yojson x.fulfillment_types);
      ("Programs", option_to_yojson programs_to_yojson x.programs);
      ("Catalog", Some (catalog_name_to_yojson x.catalog));
    ]

let benefit_id_to_yojson = string_to_yojson
let arn_to_yojson = string_to_yojson
let arns_to_yojson tree = list_to_yojson arn_to_yojson tree
let benefit_identifiers_to_yojson tree = list_to_yojson benefit_id_to_yojson tree

let associated_resource_to_yojson (x : associated_resource) =
  assoc_to_yojson
    [
      ("ResourceArn", option_to_yojson arn_to_yojson x.resource_arn);
      ( "ResourceIdentifier",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson
          x.resource_identifier );
      ("ResourceType", option_to_yojson resource_type_to_yojson x.resource_type);
    ]

let associated_resources_to_yojson tree = list_to_yojson associated_resource_to_yojson tree

let list_benefit_applications_input_to_yojson (x : list_benefit_applications_input) =
  assoc_to_yojson
    [
      ( "NextToken",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.next_token );
      ( "MaxResults",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.max_results );
      ("AssociatedResourceArns", option_to_yojson arns_to_yojson x.associated_resource_arns);
      ("AssociatedResources", option_to_yojson associated_resources_to_yojson x.associated_resources);
      ("Stages", option_to_yojson stages_to_yojson x.stages);
      ("Status", option_to_yojson statuses_to_yojson x.status);
      ("BenefitIdentifiers", option_to_yojson benefit_identifiers_to_yojson x.benefit_identifiers);
      ("FulfillmentTypes", option_to_yojson fulfillment_types_to_yojson x.fulfillment_types);
      ("Programs", option_to_yojson programs_to_yojson x.programs);
      ("Catalog", Some (catalog_name_to_yojson x.catalog));
    ]

let benefit_allocation_status_to_yojson (x : benefit_allocation_status) =
  match x with
  | FULFILLED -> `String "FULFILLED"
  | INACTIVE -> `String "INACTIVE"
  | ACTIVE -> `String "ACTIVE"
  | Unknown_value v -> `String v

let benefit_application_identifier_list_to_yojson tree =
  list_to_yojson benefit_application_identifier_to_yojson tree

let benefit_allocation_status_list_to_yojson tree =
  list_to_yojson benefit_allocation_status_to_yojson tree

let list_benefit_allocations_input_to_yojson (x : list_benefit_allocations_input) =
  assoc_to_yojson
    [
      ( "NextToken",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.next_token );
      ( "MaxResults",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.max_results );
      ("Status", option_to_yojson benefit_allocation_status_list_to_yojson x.status);
      ( "BenefitApplicationIdentifiers",
        option_to_yojson benefit_application_identifier_list_to_yojson
          x.benefit_application_identifiers );
      ("BenefitIdentifiers", option_to_yojson benefit_identifiers_to_yojson x.benefit_identifiers);
      ("FulfillmentTypes", option_to_yojson fulfillment_types_to_yojson x.fulfillment_types);
      ("Catalog", Some (catalog_name_to_yojson x.catalog));
    ]

let get_benefit_application_input_to_yojson (x : get_benefit_application_input) =
  assoc_to_yojson
    [
      ("Identifier", Some (benefit_application_identifier_to_yojson x.identifier));
      ("Catalog", Some (catalog_name_to_yojson x.catalog));
    ]

let benefit_allocation_identifier_to_yojson = string_to_yojson

let get_benefit_allocation_input_to_yojson (x : get_benefit_allocation_input) =
  assoc_to_yojson
    [
      ("Identifier", Some (benefit_allocation_identifier_to_yojson x.identifier));
      ("Catalog", Some (catalog_name_to_yojson x.catalog));
    ]

let get_benefit_input_to_yojson (x : get_benefit_input) =
  assoc_to_yojson
    [
      ("Identifier", Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.identifier));
      ("Catalog", Some (catalog_name_to_yojson x.catalog));
    ]

let disassociate_benefit_application_resource_input_to_yojson
    (x : disassociate_benefit_application_resource_input) =
  assoc_to_yojson
    [
      ("ResourceArn", Some (arn_to_yojson x.resource_arn));
      ( "BenefitApplicationIdentifier",
        Some (benefit_application_identifier_to_yojson x.benefit_application_identifier) );
      ("Catalog", Some (catalog_name_to_yojson x.catalog));
    ]

let create_benefit_application_input_to_yojson (x : create_benefit_application_input) =
  assoc_to_yojson
    [
      ("FileDetails", option_to_yojson file_input_details_to_yojson x.file_details);
      ("PartnerContacts", option_to_yojson contacts_to_yojson x.partner_contacts);
      ("AssociatedResources", option_to_yojson arns_to_yojson x.associated_resources);
      ("Tags", option_to_yojson tags_to_yojson x.tags);
      ( "BenefitApplicationDetails",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.document_to_yojson
          x.benefit_application_details );
      ("FulfillmentTypes", option_to_yojson fulfillment_types_to_yojson x.fulfillment_types);
      ( "BenefitIdentifier",
        Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.benefit_identifier) );
      ("Description", option_to_yojson benefit_application_description_to_yojson x.description);
      ("Name", option_to_yojson benefit_application_name_to_yojson x.name);
      ("ClientToken", Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.client_token));
      ("Catalog", Some (catalog_name_to_yojson x.catalog));
    ]

let cancel_benefit_application_input_to_yojson (x : cancel_benefit_application_input) =
  assoc_to_yojson
    [
      ("Reason", option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.reason);
      ("Identifier", Some (benefit_application_identifier_to_yojson x.identifier));
      ("ClientToken", Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.client_token));
      ("Catalog", Some (catalog_name_to_yojson x.catalog));
    ]

let associate_benefit_application_resource_input_to_yojson
    (x : associate_benefit_application_resource_input) =
  assoc_to_yojson
    [
      ("ResourceArn", Some (arn_to_yojson x.resource_arn));
      ( "BenefitApplicationIdentifier",
        Some (benefit_application_identifier_to_yojson x.benefit_application_identifier) );
      ("Catalog", Some (catalog_name_to_yojson x.catalog));
    ]

let amendment_to_yojson (x : amendment) =
  assoc_to_yojson
    [
      ("NewValue", Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.new_value));
      ("FieldPath", Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.field_path));
    ]

let amendment_list_to_yojson tree = list_to_yojson amendment_to_yojson tree

let amend_benefit_application_input_to_yojson (x : amend_benefit_application_input) =
  assoc_to_yojson
    [
      ("Amendments", Some (amendment_list_to_yojson x.amendments));
      ( "AmendmentReason",
        Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.amendment_reason) );
      ("Identifier", Some (benefit_application_identifier_to_yojson x.identifier));
      ("Revision", Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.revision));
      ("ClientToken", Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.client_token));
      ("Catalog", Some (catalog_name_to_yojson x.catalog));
    ]
