open Smaws_Lib.Json.SerializeHelpers
open Types

let year_to_yojson = int_to_yojson
let basic_string_to_yojson = string_to_yojson
let invoice_unit_arn_string_to_yojson = string_to_yojson
let procurement_portal_preference_arn_string_to_yojson = string_to_yojson

let procurement_portal_preference_status_to_yojson (x : procurement_portal_preference_status) =
  match x with
  | SUSPENDED -> `String "SUSPENDED"
  | ACTIVE -> `String "ACTIVE"
  | TEST_FAILED -> `String "TEST_FAILED"
  | TEST_INITIALIZATION_FAILED -> `String "TEST_INITIALIZATION_FAILED"
  | TEST_INITIALIZED -> `String "TEST_INITIALIZED"
  | PENDING_VERIFICATION -> `String "PENDING_VERIFICATION"
  | Unknown_value v -> `String v

let basic_string_without_space_to_yojson = string_to_yojson

let update_procurement_portal_preference_status_request_to_yojson
    (x : update_procurement_portal_preference_status_request) =
  assoc_to_yojson
    [
      ( "ClientToken",
        Some
          (basic_string_without_space_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ( "PurchaseOrderRetrievalPreferenceStatusReason",
        option_to_yojson basic_string_to_yojson x.purchase_order_retrieval_preference_status_reason
      );
      ( "PurchaseOrderRetrievalPreferenceStatus",
        option_to_yojson procurement_portal_preference_status_to_yojson
          x.purchase_order_retrieval_preference_status );
      ( "EinvoiceDeliveryPreferenceStatusReason",
        option_to_yojson basic_string_to_yojson x.einvoice_delivery_preference_status_reason );
      ( "EinvoiceDeliveryPreferenceStatus",
        option_to_yojson procurement_portal_preference_status_to_yojson
          x.einvoice_delivery_preference_status );
      ( "ProcurementPortalPreferenceArn",
        Some
          (procurement_portal_preference_arn_string_to_yojson x.procurement_portal_preference_arn)
      );
    ]

let description_string_to_yojson = string_to_yojson
let tax_inheritance_disabled_flag_to_yojson = bool_to_yojson
let account_id_string_to_yojson = string_to_yojson
let rule_account_id_list_to_yojson tree = list_to_yojson account_id_string_to_yojson tree

let invoice_unit_rule_to_yojson (x : invoice_unit_rule) =
  assoc_to_yojson
    [
      ("BillSourceAccounts", option_to_yojson rule_account_id_list_to_yojson x.bill_source_accounts);
      ("LinkedAccounts", option_to_yojson rule_account_id_list_to_yojson x.linked_accounts);
    ]

let update_invoice_unit_request_to_yojson (x : update_invoice_unit_request) =
  assoc_to_yojson
    [
      ( "ClientToken",
        Some
          (basic_string_without_space_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("Rule", option_to_yojson invoice_unit_rule_to_yojson x.rule);
      ( "TaxInheritanceDisabled",
        option_to_yojson tax_inheritance_disabled_flag_to_yojson x.tax_inheritance_disabled );
      ("Description", option_to_yojson description_string_to_yojson x.description);
      ("InvoiceUnitArn", Some (invoice_unit_arn_string_to_yojson x.invoice_unit_arn));
    ]

let tagris_arn_to_yojson = string_to_yojson
let resource_tag_key_to_yojson = string_to_yojson
let resource_tag_key_list_to_yojson tree = list_to_yojson resource_tag_key_to_yojson tree

let untag_resource_request_to_yojson (x : untag_resource_request) =
  assoc_to_yojson
    [
      ("ResourceTagKeys", Some (resource_tag_key_list_to_yojson x.resource_tag_keys));
      ("ResourceArn", Some (tagris_arn_to_yojson x.resource_arn));
    ]

let buyer_domain_to_yojson (x : buyer_domain) =
  match x with NetworkID -> `String "NetworkID" | Unknown_value v -> `String v

let supplier_domain_to_yojson (x : supplier_domain) =
  match x with NetworkID -> `String "NetworkID" | Unknown_value v -> `String v

let test_env_preference_input_to_yojson (x : test_env_preference_input) =
  assoc_to_yojson
    [
      ( "ProcurementPortalInstanceEndpoint",
        option_to_yojson basic_string_without_space_to_yojson x.procurement_portal_instance_endpoint
      );
      ( "ProcurementPortalSharedSecret",
        option_to_yojson basic_string_without_space_to_yojson x.procurement_portal_shared_secret );
      ("SupplierIdentifier", Some (basic_string_without_space_to_yojson x.supplier_identifier));
      ("SupplierDomain", Some (supplier_domain_to_yojson x.supplier_domain));
      ("BuyerIdentifier", Some (basic_string_without_space_to_yojson x.buyer_identifier));
      ("BuyerDomain", Some (buyer_domain_to_yojson x.buyer_domain));
    ]

let resource_tag_value_to_yojson = string_to_yojson

let resource_tag_to_yojson (x : resource_tag) =
  assoc_to_yojson
    [
      ("Value", Some (resource_tag_value_to_yojson x.value));
      ("Key", Some (resource_tag_key_to_yojson x.key));
    ]

let resource_tag_list_to_yojson tree = list_to_yojson resource_tag_to_yojson tree

let tag_resource_request_to_yojson (x : tag_resource_request) =
  assoc_to_yojson
    [
      ("ResourceTags", Some (resource_tag_list_to_yojson x.resource_tags));
      ("ResourceArn", Some (tagris_arn_to_yojson x.resource_arn));
    ]

let string_without_new_line_to_yojson = string_to_yojson
let sensitive_basic_string_without_space_to_yojson = string_to_yojson
let seller_of_records_to_yojson tree = list_to_yojson basic_string_without_space_to_yojson tree

let receiver_role_to_yojson (x : receiver_role) =
  match x with
  | BUYER -> `String "BUYER"
  | RESELLER -> `String "RESELLER"
  | SELLER -> `String "SELLER"
  | Unknown_value v -> `String v

let invoice_unit_arns_to_yojson tree = list_to_yojson invoice_unit_arn_string_to_yojson tree

let procurement_portal_preference_selector_to_yojson (x : procurement_portal_preference_selector) =
  assoc_to_yojson
    [
      ("SellerOfRecords", option_to_yojson seller_of_records_to_yojson x.seller_of_records);
      ("InvoiceUnitArns", option_to_yojson invoice_unit_arns_to_yojson x.invoice_unit_arns);
    ]

let einvoice_delivery_document_type_to_yojson (x : einvoice_delivery_document_type) =
  match x with
  | AWS_REQUEST_FOR_PAYMENT -> `String "AWS_REQUEST_FOR_PAYMENT"
  | AWS_MARKETPLACE_CREDIT_MEMO -> `String "AWS_MARKETPLACE_CREDIT_MEMO"
  | AWS_MARKETPLACE_INVOICE -> `String "AWS_MARKETPLACE_INVOICE"
  | AWS_CLOUD_CREDIT_MEMO -> `String "AWS_CLOUD_CREDIT_MEMO"
  | AWS_CLOUD_INVOICE -> `String "AWS_CLOUD_INVOICE"
  | Unknown_value v -> `String v

let einvoice_delivery_document_types_to_yojson tree =
  list_to_yojson einvoice_delivery_document_type_to_yojson tree

let einvoice_delivery_attachment_type_to_yojson (x : einvoice_delivery_attachment_type) =
  match x with
  | RFP_PDF -> `String "RFP_PDF"
  | INVOICE_PDF -> `String "INVOICE_PDF"
  | Unknown_value v -> `String v

let einvoice_delivery_attachment_types_to_yojson tree =
  list_to_yojson einvoice_delivery_attachment_type_to_yojson tree

let protocol_to_yojson (x : protocol) =
  match x with CXML -> `String "CXML" | Unknown_value v -> `String v

let purchase_order_data_source_type_to_yojson (x : purchase_order_data_source_type) =
  match x with
  | PURCHASE_ORDER_NOT_REQUIRED -> `String "PURCHASE_ORDER_NOT_REQUIRED"
  | ASSOCIATED_PURCHASE_ORDER_REQUIRED -> `String "ASSOCIATED_PURCHASE_ORDER_REQUIRED"
  | Unknown_value v -> `String v

let purchase_order_data_source_to_yojson (x : purchase_order_data_source) =
  assoc_to_yojson
    [
      ( "PurchaseOrderDataSourceType",
        option_to_yojson purchase_order_data_source_type_to_yojson x.purchase_order_data_source_type
      );
      ( "EinvoiceDeliveryDocumentType",
        option_to_yojson einvoice_delivery_document_type_to_yojson x.einvoice_delivery_document_type
      );
    ]

let purchase_order_data_sources_to_yojson tree =
  list_to_yojson purchase_order_data_source_to_yojson tree

let connection_testing_method_to_yojson (x : connection_testing_method) =
  match x with
  | TEST_ENV_REPLAY_TEST -> `String "TEST_ENV_REPLAY_TEST"
  | PROD_ENV_DOLLAR_TEST -> `String "PROD_ENV_DOLLAR_TEST"
  | Unknown_value v -> `String v

let einvoice_delivery_preference_to_yojson (x : einvoice_delivery_preference) =
  assoc_to_yojson
    [
      ( "EinvoiceDeliveryActivationDate",
        Some
          (Smaws_Lib.Smithy_api.Json_serializers.timestamp_epoch_seconds_to_yojson
             x.einvoice_delivery_activation_date) );
      ( "ConnectionTestingMethod",
        Some (connection_testing_method_to_yojson x.connection_testing_method) );
      ( "PurchaseOrderDataSources",
        Some (purchase_order_data_sources_to_yojson x.purchase_order_data_sources) );
      ("Protocol", Some (protocol_to_yojson x.protocol));
      ( "EinvoiceDeliveryAttachmentTypes",
        option_to_yojson einvoice_delivery_attachment_types_to_yojson
          x.einvoice_delivery_attachment_types );
      ( "EinvoiceDeliveryDocumentTypes",
        Some (einvoice_delivery_document_types_to_yojson x.einvoice_delivery_document_types) );
    ]

let email_string_to_yojson = string_to_yojson

let contact_to_yojson (x : contact) =
  assoc_to_yojson
    [
      ("Email", option_to_yojson email_string_to_yojson x.email);
      ("Name", option_to_yojson basic_string_to_yojson x.name);
    ]

let contacts_to_yojson tree = list_to_yojson contact_to_yojson tree

let put_procurement_portal_preference_request_to_yojson
    (x : put_procurement_portal_preference_request) =
  assoc_to_yojson
    [
      ( "ClientToken",
        Some
          (basic_string_without_space_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("Contacts", Some (contacts_to_yojson x.contacts));
      ( "PurchaseOrderRetrievalEnabled",
        Some
          (Smaws_Lib.Smithy_api.Json_serializers.boolean__to_yojson
             x.purchase_order_retrieval_enabled) );
      ( "EinvoiceDeliveryPreference",
        option_to_yojson einvoice_delivery_preference_to_yojson x.einvoice_delivery_preference );
      ( "EinvoiceDeliveryEnabled",
        Some (Smaws_Lib.Smithy_api.Json_serializers.boolean__to_yojson x.einvoice_delivery_enabled)
      );
      ( "TestEnvPreference",
        option_to_yojson test_env_preference_input_to_yojson x.test_env_preference );
      ( "ProcurementPortalInstanceEndpoint",
        option_to_yojson basic_string_without_space_to_yojson x.procurement_portal_instance_endpoint
      );
      ( "ProcurementPortalSharedSecret",
        option_to_yojson sensitive_basic_string_without_space_to_yojson
          x.procurement_portal_shared_secret );
      ("Selector", option_to_yojson procurement_portal_preference_selector_to_yojson x.selector);
      ( "ProcurementPortalPreferenceArn",
        Some
          (procurement_portal_preference_arn_string_to_yojson x.procurement_portal_preference_arn)
      );
    ]

let procurement_portal_name_to_yojson (x : procurement_portal_name) =
  match x with
  | COUPA -> `String "COUPA"
  | SAP_BUSINESS_NETWORK -> `String "SAP_BUSINESS_NETWORK"
  | Unknown_value v -> `String v

let next_token_string_to_yojson = string_to_yojson
let month_to_yojson = int_to_yojson
let max_results_integer_to_yojson = int_to_yojson
let max_results_to_yojson = int_to_yojson

let list_tags_for_resource_request_to_yojson (x : list_tags_for_resource_request) =
  assoc_to_yojson [ ("ResourceArn", Some (tagris_arn_to_yojson x.resource_arn)) ]

let list_procurement_portal_preferences_request_to_yojson
    (x : list_procurement_portal_preferences_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson basic_string_without_space_to_yojson x.next_token);
    ]

let invoice_unit_name_to_yojson = string_to_yojson
let invoice_unit_names_to_yojson tree = list_to_yojson invoice_unit_name_to_yojson tree
let account_id_list_to_yojson tree = list_to_yojson account_id_string_to_yojson tree

let filters_to_yojson (x : filters) =
  assoc_to_yojson
    [
      ("BillSourceAccounts", option_to_yojson account_id_list_to_yojson x.bill_source_accounts);
      ("Accounts", option_to_yojson account_id_list_to_yojson x.accounts);
      ("InvoiceReceivers", option_to_yojson account_id_list_to_yojson x.invoice_receivers);
      ("Names", option_to_yojson invoice_unit_names_to_yojson x.names);
    ]

let as_of_timestamp_to_yojson = timestamp_epoch_seconds_to_yojson

let list_invoice_units_request_to_yojson (x : list_invoice_units_request) =
  assoc_to_yojson
    [
      ("AsOf", option_to_yojson as_of_timestamp_to_yojson x.as_of);
      ("MaxResults", option_to_yojson max_results_integer_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_string_to_yojson x.next_token);
      ("Filters", option_to_yojson filters_to_yojson x.filters);
    ]

let billing_period_to_yojson (x : billing_period) =
  assoc_to_yojson
    [ ("Year", Some (year_to_yojson x.year)); ("Month", Some (month_to_yojson x.month)) ]

let list_invoice_summaries_resource_type_to_yojson (x : list_invoice_summaries_resource_type) =
  match x with
  | INVOICE_ID -> `String "INVOICE_ID"
  | ACCOUNT_ID -> `String "ACCOUNT_ID"
  | Unknown_value v -> `String v

let invoice_summaries_selector_to_yojson (x : invoice_summaries_selector) =
  assoc_to_yojson
    [
      ("Value", Some (string_without_new_line_to_yojson x.value));
      ("ResourceType", Some (list_invoice_summaries_resource_type_to_yojson x.resource_type));
    ]

let date_interval_to_yojson (x : date_interval) =
  assoc_to_yojson
    [
      ( "EndDate",
        Some (Smaws_Lib.Smithy_api.Json_serializers.timestamp_epoch_seconds_to_yojson x.end_date) );
      ( "StartDate",
        Some (Smaws_Lib.Smithy_api.Json_serializers.timestamp_epoch_seconds_to_yojson x.start_date)
      );
    ]

let invoice_summaries_filter_to_yojson (x : invoice_summaries_filter) =
  assoc_to_yojson
    [
      ("ReceiverRole", option_to_yojson receiver_role_to_yojson x.receiver_role);
      ("InvoicingEntity", option_to_yojson basic_string_to_yojson x.invoicing_entity);
      ("BillingPeriod", option_to_yojson billing_period_to_yojson x.billing_period);
      ("TimeInterval", option_to_yojson date_interval_to_yojson x.time_interval);
    ]

let invoice_summaries_max_results_to_yojson = int_to_yojson

let list_invoice_summaries_request_to_yojson (x : list_invoice_summaries_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson invoice_summaries_max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_string_to_yojson x.next_token);
      ("Filter", option_to_yojson invoice_summaries_filter_to_yojson x.filter);
      ("Selector", Some (invoice_summaries_selector_to_yojson x.selector));
    ]

let get_procurement_portal_preference_request_to_yojson
    (x : get_procurement_portal_preference_request) =
  assoc_to_yojson
    [
      ( "ProcurementPortalPreferenceArn",
        Some
          (procurement_portal_preference_arn_string_to_yojson x.procurement_portal_preference_arn)
      );
    ]

let get_invoice_unit_request_to_yojson (x : get_invoice_unit_request) =
  assoc_to_yojson
    [
      ("AsOf", option_to_yojson as_of_timestamp_to_yojson x.as_of);
      ("InvoiceUnitArn", Some (invoice_unit_arn_string_to_yojson x.invoice_unit_arn));
    ]

let get_invoice_pdf_request_to_yojson (x : get_invoice_pdf_request) =
  assoc_to_yojson [ ("InvoiceId", Some (string_without_new_line_to_yojson x.invoice_id)) ]

let delete_procurement_portal_preference_request_to_yojson
    (x : delete_procurement_portal_preference_request) =
  assoc_to_yojson
    [
      ( "ClientToken",
        Some
          (basic_string_without_space_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ( "ProcurementPortalPreferenceArn",
        Some
          (procurement_portal_preference_arn_string_to_yojson x.procurement_portal_preference_arn)
      );
    ]

let delete_invoice_unit_request_to_yojson (x : delete_invoice_unit_request) =
  assoc_to_yojson
    [
      ( "ClientToken",
        Some
          (basic_string_without_space_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("InvoiceUnitArn", Some (invoice_unit_arn_string_to_yojson x.invoice_unit_arn));
    ]

let create_procurement_portal_preference_request_to_yojson
    (x : create_procurement_portal_preference_request) =
  assoc_to_yojson
    [
      ( "ClientToken",
        Some
          (basic_string_without_space_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("ResourceTags", option_to_yojson resource_tag_list_to_yojson x.resource_tags);
      ("Contacts", Some (contacts_to_yojson x.contacts));
      ( "PurchaseOrderRetrievalEnabled",
        Some
          (Smaws_Lib.Smithy_api.Json_serializers.boolean__to_yojson
             x.purchase_order_retrieval_enabled) );
      ( "EinvoiceDeliveryPreference",
        option_to_yojson einvoice_delivery_preference_to_yojson x.einvoice_delivery_preference );
      ( "EinvoiceDeliveryEnabled",
        Some (Smaws_Lib.Smithy_api.Json_serializers.boolean__to_yojson x.einvoice_delivery_enabled)
      );
      ( "TestEnvPreference",
        option_to_yojson test_env_preference_input_to_yojson x.test_env_preference );
      ( "ProcurementPortalInstanceEndpoint",
        option_to_yojson basic_string_without_space_to_yojson x.procurement_portal_instance_endpoint
      );
      ( "ProcurementPortalSharedSecret",
        option_to_yojson sensitive_basic_string_without_space_to_yojson
          x.procurement_portal_shared_secret );
      ("Selector", option_to_yojson procurement_portal_preference_selector_to_yojson x.selector);
      ("SupplierIdentifier", Some (basic_string_without_space_to_yojson x.supplier_identifier));
      ("SupplierDomain", Some (supplier_domain_to_yojson x.supplier_domain));
      ("BuyerIdentifier", Some (basic_string_without_space_to_yojson x.buyer_identifier));
      ("BuyerDomain", Some (buyer_domain_to_yojson x.buyer_domain));
      ("ProcurementPortalName", Some (procurement_portal_name_to_yojson x.procurement_portal_name));
    ]

let create_invoice_unit_request_to_yojson (x : create_invoice_unit_request) =
  assoc_to_yojson
    [
      ( "ClientToken",
        Some
          (basic_string_without_space_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("ResourceTags", option_to_yojson resource_tag_list_to_yojson x.resource_tags);
      ("Rule", Some (invoice_unit_rule_to_yojson x.rule));
      ( "TaxInheritanceDisabled",
        option_to_yojson tax_inheritance_disabled_flag_to_yojson x.tax_inheritance_disabled );
      ("Description", option_to_yojson description_string_to_yojson x.description);
      ("InvoiceReceiver", Some (account_id_string_to_yojson x.invoice_receiver));
      ("Name", Some (invoice_unit_name_to_yojson x.name));
    ]

let batch_get_invoice_profile_request_to_yojson (x : batch_get_invoice_profile_request) =
  assoc_to_yojson [ ("AccountIds", Some (account_id_list_to_yojson x.account_ids)) ]
