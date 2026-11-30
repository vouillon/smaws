open Smaws_Lib.Json.SerializeHelpers
open Types

let zero_value_integer_to_yojson = int_to_yojson

let payment_request_approval_strategy_to_yojson (x : payment_request_approval_strategy) =
  match x with
  | WAIT_FOR_APPROVAL -> `String "WAIT_FOR_APPROVAL"
  | AUTO_APPROVE_ON_EXPIRATION -> `String "AUTO_APPROVE_ON_EXPIRATION"
  | Unknown_value v -> `String v

let iso8601_duration_to_yojson = string_to_yojson

let variable_payment_term_configuration_to_yojson (x : variable_payment_term_configuration) =
  assoc_to_yojson
    [
      ("expirationDuration", option_to_yojson iso8601_duration_to_yojson x.expiration_duration);
      ( "paymentRequestApprovalStrategy",
        Some (payment_request_approval_strategy_to_yojson x.payment_request_approval_strategy) );
    ]

let term_id_to_yojson = string_to_yojson
let currency_code_to_yojson = string_to_yojson
let bounded_string_to_yojson = string_to_yojson
let timestamp_to_yojson = timestamp_epoch_seconds_to_yojson
let resource_id_to_yojson = string_to_yojson
let charge_revision_to_yojson = long_to_yojson
let purchase_order_reference_to_yojson = string_to_yojson

let purchase_order_to_yojson (x : purchase_order) =
  assoc_to_yojson
    [
      ( "purchaseOrderReference",
        option_to_yojson purchase_order_reference_to_yojson x.purchase_order_reference );
      ("agreementId", option_to_yojson resource_id_to_yojson x.agreement_id);
      ("chargeRevision", option_to_yojson charge_revision_to_yojson x.charge_revision);
      ("chargeId", Some (resource_id_to_yojson x.charge_id));
    ]

let purchase_orders_to_yojson tree = list_to_yojson purchase_order_to_yojson tree

let update_purchase_orders_input_to_yojson (x : update_purchase_orders_input) =
  assoc_to_yojson [ ("purchaseOrders", Some (purchase_orders_to_yojson x.purchase_orders)) ]

let tax_estimation_to_yojson (x : tax_estimation) =
  match x with
  | ENABLED -> `String "ENABLED"
  | DISABLED -> `String "DISABLED"
  | Unknown_value v -> `String v

let tax_configuration_to_yojson (x : tax_configuration) =
  assoc_to_yojson [ ("taxEstimation", option_to_yojson tax_estimation_to_yojson x.tax_estimation) ]

let sort_order_to_yojson (x : sort_order) =
  match x with
  | DESCENDING -> `String "DESCENDING"
  | ASCENDING -> `String "ASCENDING"
  | Unknown_value v -> `String v

let sort_by_to_yojson = string_to_yojson

let sort_to_yojson (x : sort) =
  assoc_to_yojson
    [
      ("sortOrder", option_to_yojson sort_order_to_yojson x.sort_order);
      ("sortBy", option_to_yojson sort_by_to_yojson x.sort_by);
    ]

let payment_request_id_to_yojson = string_to_yojson
let agreement_id_to_yojson = string_to_yojson

let payment_request_status_to_yojson (x : payment_request_status) =
  match x with
  | CANCELLED -> `String "CANCELLED"
  | REJECTED -> `String "REJECTED"
  | APPROVED -> `String "APPROVED"
  | PENDING_APPROVAL -> `String "PENDING_APPROVAL"
  | VALIDATION_FAILED -> `String "VALIDATION_FAILED"
  | VALIDATING -> `String "VALIDATING"
  | Unknown_value v -> `String v

let payment_request_name_to_yojson = string_to_yojson
let payment_request_description_to_yojson = string_to_yojson
let positive_amount_upto8_decimals_to_yojson = string_to_yojson
let client_token_to_yojson = string_to_yojson

let send_agreement_payment_request_input_to_yojson (x : send_agreement_payment_request_input) =
  assoc_to_yojson
    [
      ("description", option_to_yojson payment_request_description_to_yojson x.description);
      ("chargeAmount", Some (positive_amount_upto8_decimals_to_yojson x.charge_amount));
      ("name", Some (payment_request_name_to_yojson x.name));
      ("termId", Some (term_id_to_yojson x.term_id));
      ("agreementId", Some (agreement_id_to_yojson x.agreement_id));
      ( "clientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
    ]

let agreement_cancellation_request_id_to_yojson = string_to_yojson

let agreement_cancellation_request_status_to_yojson (x : agreement_cancellation_request_status) =
  match x with
  | VALIDATION_FAILED -> `String "VALIDATION_FAILED"
  | CANCELLED -> `String "CANCELLED"
  | REJECTED -> `String "REJECTED"
  | APPROVED -> `String "APPROVED"
  | PENDING_APPROVAL -> `String "PENDING_APPROVAL"
  | Unknown_value v -> `String v

let agreement_cancellation_request_reason_code_to_yojson
    (x : agreement_cancellation_request_reason_code) =
  match x with
  | OTHER -> `String "OTHER"
  | BUYER_DISSATISFACTION -> `String "BUYER_DISSATISFACTION"
  | UNINTENDED_RENEWAL -> `String "UNINTENDED_RENEWAL"
  | PRODUCT_DISCONTINUED -> `String "PRODUCT_DISCONTINUED"
  | ALTERNATIVE_PROCUREMENT_CHANNEL -> `String "ALTERNATIVE_PROCUREMENT_CHANNEL"
  | TEST_AGREEMENT -> `String "TEST_AGREEMENT"
  | REPLACING_AGREEMENT -> `String "REPLACING_AGREEMENT"
  | INCORRECT_TERMS_ACCEPTED -> `String "INCORRECT_TERMS_ACCEPTED"
  | Unknown_value v -> `String v

let agreement_cancellation_request_description_to_yojson = string_to_yojson

let send_agreement_cancellation_request_input_to_yojson
    (x : send_agreement_cancellation_request_input) =
  assoc_to_yojson
    [
      ( "description",
        option_to_yojson agreement_cancellation_request_description_to_yojson x.description );
      ( "clientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("reasonCode", Some (agreement_cancellation_request_reason_code_to_yojson x.reason_code));
      ("agreementId", Some (agreement_id_to_yojson x.agreement_id));
    ]

let agreement_type_to_yojson = string_to_yojson
let next_token_to_yojson = string_to_yojson
let catalog_to_yojson = string_to_yojson
let filter_name_to_yojson = string_to_yojson
let filter_value_to_yojson = string_to_yojson
let filter_value_list_to_yojson tree = list_to_yojson filter_value_to_yojson tree

let filter_to_yojson (x : filter) =
  assoc_to_yojson
    [
      ("values", option_to_yojson filter_value_list_to_yojson x.values);
      ("name", option_to_yojson filter_name_to_yojson x.name);
    ]

let filter_list_to_yojson tree = list_to_yojson filter_to_yojson tree
let max_results_to_yojson = int_to_yojson

let search_agreements_input_to_yojson (x : search_agreements_input) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("sort", option_to_yojson sort_to_yojson x.sort);
      ("filters", option_to_yojson filter_list_to_yojson x.filters);
      ("catalog", option_to_yojson catalog_to_yojson x.catalog);
    ]

let dimension_to_yojson (x : dimension) =
  assoc_to_yojson
    [
      ("dimensionValue", Some (zero_value_integer_to_yojson x.dimension_value));
      ("dimensionKey", Some (bounded_string_to_yojson x.dimension_key));
    ]

let dimension_list_to_yojson tree = list_to_yojson dimension_to_yojson tree

let configurable_upfront_pricing_term_configuration_to_yojson
    (x : configurable_upfront_pricing_term_configuration) =
  assoc_to_yojson
    [
      ("dimensions", Some (dimension_list_to_yojson x.dimensions));
      ("selectorValue", Some (bounded_string_to_yojson x.selector_value));
    ]

let boolean__to_yojson = bool_to_yojson

let renewal_term_configuration_to_yojson (x : renewal_term_configuration) =
  assoc_to_yojson [ ("enableAutoRenew", Some (boolean__to_yojson x.enable_auto_renew)) ]

let requested_term_configuration_to_yojson (x : requested_term_configuration) =
  match x with
  | VariablePaymentTermConfiguration arg ->
      assoc_to_yojson
        [
          ( "variablePaymentTermConfiguration",
            Some (variable_payment_term_configuration_to_yojson arg) );
        ]
  | RenewalTermConfiguration arg ->
      assoc_to_yojson
        [ ("renewalTermConfiguration", Some (renewal_term_configuration_to_yojson arg)) ]
  | ConfigurableUpfrontPricingTermConfiguration arg ->
      assoc_to_yojson
        [
          ( "configurableUpfrontPricingTermConfiguration",
            Some (configurable_upfront_pricing_term_configuration_to_yojson arg) );
        ]
  | Unknown_value _ ->
      Stdlib.invalid_arg "requested_term_configuration: Unknown_value has no value to serialise"

let requested_term_to_yojson (x : requested_term) =
  assoc_to_yojson
    [
      ("configuration", option_to_yojson requested_term_configuration_to_yojson x.configuration);
      ("id", Some (term_id_to_yojson x.id));
    ]

let requested_term_list_to_yojson tree = list_to_yojson requested_term_to_yojson tree
let payment_request_rejection_reason_to_yojson = string_to_yojson

let reject_agreement_payment_request_input_to_yojson (x : reject_agreement_payment_request_input) =
  assoc_to_yojson
    [
      ( "rejectionReason",
        option_to_yojson payment_request_rejection_reason_to_yojson x.rejection_reason );
      ("agreementId", Some (agreement_id_to_yojson x.agreement_id));
      ("paymentRequestId", Some (payment_request_id_to_yojson x.payment_request_id));
    ]

let agreement_cancellation_request_rejection_reason_to_yojson = string_to_yojson

let reject_agreement_cancellation_request_input_to_yojson
    (x : reject_agreement_cancellation_request_input) =
  assoc_to_yojson
    [
      ( "rejectionReason",
        Some (agreement_cancellation_request_rejection_reason_to_yojson x.rejection_reason) );
      ( "agreementCancellationRequestId",
        Some (agreement_cancellation_request_id_to_yojson x.agreement_cancellation_request_id) );
      ("agreementId", Some (agreement_id_to_yojson x.agreement_id));
    ]

let party_type_to_yojson = string_to_yojson
let billing_adjustment_request_id_to_yojson = string_to_yojson
let invoice_id_to_yojson = string_to_yojson

let billing_adjustment_status_to_yojson (x : billing_adjustment_status) =
  match x with
  | COMPLETED -> `String "COMPLETED"
  | VALIDATION_FAILED -> `String "VALIDATION_FAILED"
  | PENDING -> `String "PENDING"
  | Unknown_value v -> `String v

let list_billing_adjustment_requests_input_to_yojson (x : list_billing_adjustment_requests_input) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("agreementType", option_to_yojson agreement_type_to_yojson x.agreement_type);
      ("catalog", option_to_yojson catalog_to_yojson x.catalog);
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("createdBefore", option_to_yojson timestamp_to_yojson x.created_before);
      ("createdAfter", option_to_yojson timestamp_to_yojson x.created_after);
      ("status", option_to_yojson billing_adjustment_status_to_yojson x.status);
      ("agreementId", option_to_yojson agreement_id_to_yojson x.agreement_id);
    ]

let list_agreement_payment_requests_input_to_yojson (x : list_agreement_payment_requests_input) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("status", option_to_yojson payment_request_status_to_yojson x.status);
      ("agreementId", option_to_yojson agreement_id_to_yojson x.agreement_id);
      ("catalog", option_to_yojson catalog_to_yojson x.catalog);
      ("agreementType", option_to_yojson agreement_type_to_yojson x.agreement_type);
      ("partyType", Some (party_type_to_yojson x.party_type));
    ]

let invoice_billing_period_to_yojson (x : invoice_billing_period) =
  assoc_to_yojson
    [
      ("year", Some (Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.year));
      ("month", Some (Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.month));
    ]

let invoice_type_to_yojson (x : invoice_type) =
  match x with
  | CREDIT_MEMO -> `String "CREDIT_MEMO"
  | INVOICE -> `String "INVOICE"
  | Unknown_value v -> `String v

let line_item_group_by_to_yojson (x : line_item_group_by) =
  match x with INVOICE_ID -> `String "INVOICE_ID" | Unknown_value v -> `String v

let list_agreement_invoice_line_items_input_to_yojson (x : list_agreement_invoice_line_items_input)
    =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("afterIssuedTime", option_to_yojson timestamp_to_yojson x.after_issued_time);
      ("beforeIssuedTime", option_to_yojson timestamp_to_yojson x.before_issued_time);
      ( "invoiceBillingPeriod",
        option_to_yojson invoice_billing_period_to_yojson x.invoice_billing_period );
      ("invoiceType", option_to_yojson invoice_type_to_yojson x.invoice_type);
      ("invoiceId", option_to_yojson resource_id_to_yojson x.invoice_id);
      ("groupBy", Some (line_item_group_by_to_yojson x.group_by));
      ("agreementId", Some (resource_id_to_yojson x.agreement_id));
    ]

let list_agreement_charges_input_to_yojson (x : list_agreement_charges_input) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("agreementType", option_to_yojson agreement_type_to_yojson x.agreement_type);
      ("agreementId", option_to_yojson resource_id_to_yojson x.agreement_id);
      ("catalog", option_to_yojson catalog_to_yojson x.catalog);
    ]

let list_agreement_cancellation_requests_input_to_yojson
    (x : list_agreement_cancellation_requests_input) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("catalog", option_to_yojson catalog_to_yojson x.catalog);
      ("agreementType", option_to_yojson agreement_type_to_yojson x.agreement_type);
      ("status", option_to_yojson agreement_cancellation_request_status_to_yojson x.status);
      ("agreementId", option_to_yojson agreement_id_to_yojson x.agreement_id);
      ("partyType", Some (party_type_to_yojson x.party_type));
    ]

let intent_to_yojson (x : intent) =
  match x with
  | REPLACE -> `String "REPLACE"
  | AMEND -> `String "AMEND"
  | NEW -> `String "NEW"
  | Unknown_value v -> `String v

let billing_adjustment_reason_code_to_yojson (x : billing_adjustment_reason_code) =
  match x with
  | OTHER -> `String "OTHER"
  | BUYER_DISSATISFACTION -> `String "BUYER_DISSATISFACTION"
  | UNINTENDED_RENEWAL -> `String "UNINTENDED_RENEWAL"
  | ALTERNATIVE_PROCUREMENT_CHANNEL -> `String "ALTERNATIVE_PROCUREMENT_CHANNEL"
  | TEST_ENVIRONMENT_CHARGES -> `String "TEST_ENVIRONMENT_CHARGES"
  | INCORRECT_METERING -> `String "INCORRECT_METERING"
  | INCORRECT_TERMS_ACCEPTED -> `String "INCORRECT_TERMS_ACCEPTED"
  | Unknown_value v -> `String v

let get_billing_adjustment_request_input_to_yojson (x : get_billing_adjustment_request_input) =
  assoc_to_yojson
    [
      ( "billingAdjustmentRequestId",
        Some (billing_adjustment_request_id_to_yojson x.billing_adjustment_request_id) );
      ("agreementId", Some (agreement_id_to_yojson x.agreement_id));
    ]

let get_agreement_terms_input_to_yojson (x : get_agreement_terms_input) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("agreementId", Some (resource_id_to_yojson x.agreement_id));
    ]

let get_agreement_payment_request_input_to_yojson (x : get_agreement_payment_request_input) =
  assoc_to_yojson
    [
      ("agreementId", Some (agreement_id_to_yojson x.agreement_id));
      ("paymentRequestId", Some (payment_request_id_to_yojson x.payment_request_id));
    ]

let get_agreement_entitlements_input_to_yojson (x : get_agreement_entitlements_input) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("agreementId", Some (resource_id_to_yojson x.agreement_id));
    ]

let get_agreement_cancellation_request_input_to_yojson
    (x : get_agreement_cancellation_request_input) =
  assoc_to_yojson
    [
      ("agreementId", Some (agreement_id_to_yojson x.agreement_id));
      ( "agreementCancellationRequestId",
        Some (agreement_cancellation_request_id_to_yojson x.agreement_cancellation_request_id) );
    ]

let describe_agreement_input_to_yojson (x : describe_agreement_input) =
  assoc_to_yojson [ ("agreementId", Some (resource_id_to_yojson x.agreement_id)) ]

let agreement_request_id_to_yojson = string_to_yojson
let agreement_proposal_id_to_yojson = string_to_yojson

let create_agreement_request_input_to_yojson (x : create_agreement_request_input) =
  assoc_to_yojson
    [
      ("taxConfiguration", option_to_yojson tax_configuration_to_yojson x.tax_configuration);
      ( "agreementProposalIdentifier",
        option_to_yojson agreement_proposal_id_to_yojson x.agreement_proposal_identifier );
      ( "sourceAgreementIdentifier",
        option_to_yojson resource_id_to_yojson x.source_agreement_identifier );
      ("requestedTerms", Some (requested_term_list_to_yojson x.requested_terms));
      ("intent", Some (intent_to_yojson x.intent));
      ( "clientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
    ]

let cancel_agreement_payment_request_input_to_yojson (x : cancel_agreement_payment_request_input) =
  assoc_to_yojson
    [
      ("agreementId", Some (agreement_id_to_yojson x.agreement_id));
      ("paymentRequestId", Some (payment_request_id_to_yojson x.payment_request_id));
    ]

let cancel_agreement_input_to_yojson (x : cancel_agreement_input) =
  assoc_to_yojson [ ("agreementId", Some (resource_id_to_yojson x.agreement_id)) ]

let agreement_cancellation_request_cancellation_reason_to_yojson = string_to_yojson

let cancel_agreement_cancellation_request_input_to_yojson
    (x : cancel_agreement_cancellation_request_input) =
  assoc_to_yojson
    [
      ( "cancellationReason",
        Some (agreement_cancellation_request_cancellation_reason_to_yojson x.cancellation_reason) );
      ( "agreementCancellationRequestId",
        Some (agreement_cancellation_request_id_to_yojson x.agreement_cancellation_request_id) );
      ("agreementId", Some (agreement_id_to_yojson x.agreement_id));
    ]

let billing_adjustment_description_to_yojson = string_to_yojson

let batch_create_billing_adjustment_request_entry_to_yojson
    (x : batch_create_billing_adjustment_request_entry) =
  assoc_to_yojson
    [
      ("clientToken", Some (client_token_to_yojson x.client_token));
      ("description", option_to_yojson billing_adjustment_description_to_yojson x.description);
      ( "adjustmentReasonCode",
        Some (billing_adjustment_reason_code_to_yojson x.adjustment_reason_code) );
      ("currencyCode", Some (currency_code_to_yojson x.currency_code));
      ("adjustmentAmount", Some (positive_amount_upto8_decimals_to_yojson x.adjustment_amount));
      ("originalInvoiceId", Some (invoice_id_to_yojson x.original_invoice_id));
      ("agreementId", Some (agreement_id_to_yojson x.agreement_id));
    ]

let batch_create_billing_adjustment_request_entry_list_to_yojson tree =
  list_to_yojson batch_create_billing_adjustment_request_entry_to_yojson tree

let batch_create_billing_adjustment_request_input_to_yojson
    (x : batch_create_billing_adjustment_request_input) =
  assoc_to_yojson
    [
      ( "billingAdjustmentRequestEntries",
        Some
          (batch_create_billing_adjustment_request_entry_list_to_yojson
             x.billing_adjustment_request_entries) );
    ]

let accept_agreement_request_input_to_yojson (x : accept_agreement_request_input) =
  assoc_to_yojson
    [
      ("purchaseOrders", option_to_yojson purchase_orders_to_yojson x.purchase_orders);
      ("agreementRequestId", Some (agreement_request_id_to_yojson x.agreement_request_id));
    ]

let accept_agreement_payment_request_input_to_yojson (x : accept_agreement_payment_request_input) =
  assoc_to_yojson
    [
      ( "purchaseOrderReference",
        option_to_yojson purchase_order_reference_to_yojson x.purchase_order_reference );
      ("agreementId", Some (agreement_id_to_yojson x.agreement_id));
      ("paymentRequestId", Some (payment_request_id_to_yojson x.payment_request_id));
    ]

let accept_agreement_cancellation_request_input_to_yojson
    (x : accept_agreement_cancellation_request_input) =
  assoc_to_yojson
    [
      ( "agreementCancellationRequestId",
        Some (agreement_cancellation_request_id_to_yojson x.agreement_cancellation_request_id) );
      ("agreementId", Some (agreement_id_to_yojson x.agreement_id));
    ]
