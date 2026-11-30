open Smaws_Lib.Json.SerializeHelpers
open Types

let extended_key_usage_name_to_yojson (x : extended_key_usage_name) =
  match x with
  | CUSTOM -> `String "CUSTOM"
  | NONE -> `String "NONE"
  | ANY -> `String "ANY"
  | IPSEC_USER -> `String "IPSEC_USER"
  | IPSEC_TUNNEL -> `String "IPSEC_TUNNEL"
  | IPSEC_END_SYSTEM -> `String "IPSEC_END_SYSTEM"
  | OCSP_SIGNING -> `String "OCSP_SIGNING"
  | TIME_STAMPING -> `String "TIME_STAMPING"
  | EMAIL_PROTECTION -> `String "EMAIL_PROTECTION"
  | CODE_SIGNING -> `String "CODE_SIGNING"
  | TLS_WEB_CLIENT_AUTHENTICATION -> `String "TLS_WEB_CLIENT_AUTHENTICATION"
  | TLS_WEB_SERVER_AUTHENTICATION -> `String "TLS_WEB_SERVER_AUTHENTICATION"
  | Unknown_value v -> `String v

let key_algorithm_to_yojson (x : key_algorithm) =
  match x with
  | EC_secp521r1 -> `String "EC_secp521r1"
  | EC_secp384r1 -> `String "EC_secp384r1"
  | EC_prime256v1 -> `String "EC_prime256v1"
  | RSA_4096 -> `String "RSA_4096"
  | RSA_3072 -> `String "RSA_3072"
  | RSA_2048 -> `String "RSA_2048"
  | RSA_1024 -> `String "RSA_1024"
  | Unknown_value v -> `String v

let key_usage_name_to_yojson (x : key_usage_name) =
  match x with
  | CUSTOM -> `String "CUSTOM"
  | ANY -> `String "ANY"
  | DECIPHER_ONLY -> `String "DECIPHER_ONLY"
  | ENCHIPER_ONLY -> `String "ENCIPHER_ONLY"
  | CRL_SIGNING -> `String "CRL_SIGNING"
  | CERTIFICATE_SIGNING -> `String "CERTIFICATE_SIGNING"
  | KEY_AGREEMENT -> `String "KEY_AGREEMENT"
  | DATA_ENCIPHERMENT -> `String "DATA_ENCIPHERMENT"
  | KEY_ENCIPHERMENT -> `String "KEY_ENCIPHERMENT"
  | NON_REPUDATION -> `String "NON_REPUDIATION"
  | DIGITAL_SIGNATURE -> `String "DIGITAL_SIGNATURE"
  | Unknown_value v -> `String v

let serial_number_to_yojson = string_to_yojson
let t_stamp_to_yojson = timestamp_epoch_seconds_to_yojson
let filter_string_to_yojson = string_to_yojson

let comparison_operator_to_yojson (x : comparison_operator) =
  match x with
  | EQUALS -> `String "EQUALS"
  | CONTAINS -> `String "CONTAINS"
  | Unknown_value v -> `String v

let common_name_filter_to_yojson (x : common_name_filter) =
  assoc_to_yojson
    [
      ("ComparisonOperator", Some (comparison_operator_to_yojson x.comparison_operator));
      ("Value", Some (filter_string_to_yojson x.value));
    ]

let subject_filter_to_yojson (x : subject_filter) =
  match x with
  | CommonName arg -> assoc_to_yojson [ ("CommonName", Some (common_name_filter_to_yojson arg)) ]
  | Unknown_value _ -> Stdlib.invalid_arg "subject_filter: Unknown_value has no value to serialise"

let dns_name_filter_to_yojson (x : dns_name_filter) =
  assoc_to_yojson
    [
      ("ComparisonOperator", Some (comparison_operator_to_yojson x.comparison_operator));
      ("Value", Some (filter_string_to_yojson x.value));
    ]

let subject_alternative_name_filter_to_yojson (x : subject_alternative_name_filter) =
  match x with
  | DnsName arg -> assoc_to_yojson [ ("DnsName", Some (dns_name_filter_to_yojson arg)) ]
  | Unknown_value _ ->
      Stdlib.invalid_arg "subject_alternative_name_filter: Unknown_value has no value to serialise"

let timestamp_range_to_yojson (x : timestamp_range) =
  assoc_to_yojson
    [
      ("End", option_to_yojson t_stamp_to_yojson x.end_);
      ("Start", option_to_yojson t_stamp_to_yojson x.start);
    ]

let x509_attribute_filter_to_yojson (x : x509_attribute_filter) =
  match x with
  | NotBefore arg -> assoc_to_yojson [ ("NotBefore", Some (timestamp_range_to_yojson arg)) ]
  | NotAfter arg -> assoc_to_yojson [ ("NotAfter", Some (timestamp_range_to_yojson arg)) ]
  | SerialNumber arg -> assoc_to_yojson [ ("SerialNumber", Some (serial_number_to_yojson arg)) ]
  | KeyAlgorithm arg -> assoc_to_yojson [ ("KeyAlgorithm", Some (key_algorithm_to_yojson arg)) ]
  | KeyUsage arg -> assoc_to_yojson [ ("KeyUsage", Some (key_usage_name_to_yojson arg)) ]
  | ExtendedKeyUsage arg ->
      assoc_to_yojson [ ("ExtendedKeyUsage", Some (extended_key_usage_name_to_yojson arg)) ]
  | SubjectAlternativeName arg ->
      assoc_to_yojson
        [ ("SubjectAlternativeName", Some (subject_alternative_name_filter_to_yojson arg)) ]
  | Subject arg -> assoc_to_yojson [ ("Subject", Some (subject_filter_to_yojson arg)) ]
  | Unknown_value _ ->
      Stdlib.invalid_arg "x509_attribute_filter: Unknown_value has no value to serialise"

let validation_method_to_yojson (x : validation_method) =
  match x with
  | HTTP -> `String "HTTP"
  | DNS -> `String "DNS"
  | EMAIL -> `String "EMAIL"
  | Unknown_value v -> `String v

let arn_to_yojson = string_to_yojson

let certificate_transparency_logging_preference_to_yojson
    (x : certificate_transparency_logging_preference) =
  match x with
  | DISABLED -> `String "DISABLED"
  | ENABLED -> `String "ENABLED"
  | Unknown_value v -> `String v

let certificate_export_to_yojson (x : certificate_export) =
  match x with
  | DISABLED -> `String "DISABLED"
  | ENABLED -> `String "ENABLED"
  | Unknown_value v -> `String v

let certificate_options_to_yojson (x : certificate_options) =
  assoc_to_yojson
    [
      ("Export", option_to_yojson certificate_export_to_yojson x.export_);
      ( "CertificateTransparencyLoggingPreference",
        option_to_yojson certificate_transparency_logging_preference_to_yojson
          x.certificate_transparency_logging_preference );
    ]

let update_certificate_options_request_to_yojson (x : update_certificate_options_request) =
  assoc_to_yojson
    [
      ("Options", Some (certificate_options_to_yojson x.options));
      ("CertificateArn", Some (arn_to_yojson x.certificate_arn));
    ]

let acme_endpoint_arn_to_yojson = string_to_yojson

let acme_authorization_behavior_to_yojson (x : acme_authorization_behavior) =
  match x with PRE_APPROVED -> `String "PRE_APPROVED" | Unknown_value v -> `String v

let acme_contact_to_yojson (x : acme_contact) =
  match x with
  | NOT_REQUIRED -> `String "NOT_REQUIRED"
  | REQUIRED -> `String "REQUIRED"
  | Unknown_value v -> `String v

let public_key_algorithm_to_yojson (x : public_key_algorithm) =
  match x with
  | EC_SECP384_R1 -> `String "EC_secp384r1"
  | EC_PRIME256_V1 -> `String "EC_prime256v1"
  | RSA_2048 -> `String "RSA_2048"
  | Unknown_value v -> `String v

let public_key_algorithm_list_to_yojson tree = list_to_yojson public_key_algorithm_to_yojson tree

let public_certificate_authority_to_yojson (x : public_certificate_authority) =
  assoc_to_yojson
    [
      ( "AllowedKeyAlgorithms",
        option_to_yojson public_key_algorithm_list_to_yojson x.allowed_key_algorithms );
    ]

let certificate_authority_to_yojson (x : certificate_authority) =
  match x with
  | PublicCertificateAuthority arg ->
      assoc_to_yojson
        [ ("PublicCertificateAuthority", Some (public_certificate_authority_to_yojson arg)) ]
  | Unknown_value _ ->
      Stdlib.invalid_arg "certificate_authority: Unknown_value has no value to serialise"

let update_acme_endpoint_request_to_yojson (x : update_acme_endpoint_request) =
  assoc_to_yojson
    [
      ( "CertificateAuthority",
        option_to_yojson certificate_authority_to_yojson x.certificate_authority );
      ("Contact", option_to_yojson acme_contact_to_yojson x.contact);
      ( "AuthorizationBehavior",
        option_to_yojson acme_authorization_behavior_to_yojson x.authorization_behavior );
      ("AcmeEndpointArn", Some (acme_endpoint_arn_to_yojson x.acme_endpoint_arn));
    ]

let acme_domain_validation_arn_to_yojson = string_to_yojson

let domain_scope_option_to_yojson (x : domain_scope_option) =
  match x with
  | DISABLED -> `String "DISABLED"
  | ENABLED -> `String "ENABLED"
  | Unknown_value v -> `String v

let domain_scope_to_yojson (x : domain_scope) =
  assoc_to_yojson
    [
      ("Wildcards", option_to_yojson domain_scope_option_to_yojson x.wildcards);
      ("Subdomains", option_to_yojson domain_scope_option_to_yojson x.subdomains);
      ("ExactDomain", option_to_yojson domain_scope_option_to_yojson x.exact_domain);
    ]

let hosted_zone_id_to_yojson = string_to_yojson

let dns_prevalidation_options_to_yojson (x : dns_prevalidation_options) =
  assoc_to_yojson
    [
      ("HostedZoneId", option_to_yojson hosted_zone_id_to_yojson x.hosted_zone_id);
      ("DomainScope", option_to_yojson domain_scope_to_yojson x.domain_scope);
    ]

let prevalidation_options_to_yojson (x : prevalidation_options) =
  match x with
  | DnsPrevalidation arg ->
      assoc_to_yojson [ ("DnsPrevalidation", Some (dns_prevalidation_options_to_yojson arg)) ]
  | Unknown_value _ ->
      Stdlib.invalid_arg "prevalidation_options: Unknown_value has no value to serialise"

let update_acme_domain_validation_request_to_yojson (x : update_acme_domain_validation_request) =
  assoc_to_yojson
    [
      ( "PrevalidationOptions",
        option_to_yojson prevalidation_options_to_yojson x.prevalidation_options );
      ( "AcmeDomainValidationArn",
        Some (acme_domain_validation_arn_to_yojson x.acme_domain_validation_arn) );
    ]

let tag_key_to_yojson = string_to_yojson
let tag_key_list_to_yojson tree = list_to_yojson tag_key_to_yojson tree

let untag_resource_request_to_yojson (x : untag_resource_request) =
  assoc_to_yojson
    [
      ("TagKeys", Some (tag_key_list_to_yojson x.tag_keys));
      ("ResourceArn", Some (arn_to_yojson x.resource_arn));
    ]

let time_type_to_yojson (x : time_type) =
  match x with
  | DAYS -> `String "DAYS"
  | HOURS -> `String "HOURS"
  | MINUTES -> `String "MINUTES"
  | Unknown_value v -> `String v

let tag_value_to_yojson = string_to_yojson

let tag_to_yojson (x : tag) =
  assoc_to_yojson
    [
      ("Value", option_to_yojson tag_value_to_yojson x.value);
      ("Key", Some (tag_key_to_yojson x.key));
    ]

let tag_list_to_yojson tree = list_to_yojson tag_to_yojson tree

let tag_resource_request_to_yojson (x : tag_resource_request) =
  assoc_to_yojson
    [
      ("Tags", Some (tag_list_to_yojson x.tags));
      ("ResourceArn", Some (arn_to_yojson x.resource_arn));
    ]

let sort_order_to_yojson (x : sort_order) =
  match x with
  | DESCENDING -> `String "DESCENDING"
  | ASCENDING -> `String "ASCENDING"
  | Unknown_value v -> `String v

let sort_by_to_yojson (x : sort_by) =
  match x with CREATED_AT -> `String "CREATED_AT" | Unknown_value v -> `String v

let search_max_results_to_yojson = int_to_yojson

let search_certificates_sort_order_to_yojson (x : search_certificates_sort_order) =
  match x with
  | DESCENDING -> `String "DESCENDING"
  | ASCENDING -> `String "ASCENDING"
  | Unknown_value v -> `String v

let search_certificates_sort_by_to_yojson (x : search_certificates_sort_by) =
  match x with
  | CERTIFICATE_KEY_PAIR_ORIGIN -> `String "CERTIFICATE_KEY_PAIR_ORIGIN"
  | ACME_ACCOUNT_ID -> `String "ACME_ACCOUNT_ID"
  | ACME_ENDPOINT_ARN -> `String "ACME_ENDPOINT_ARN"
  | IMPORTED_AT -> `String "IMPORTED_AT"
  | VALIDATION_METHOD -> `String "VALIDATION_METHOD"
  | EXPORT_OPTION -> `String "EXPORT_OPTION"
  | MANAGED_BY -> `String "MANAGED_BY"
  | ISSUED_AT -> `String "ISSUED_AT"
  | RENEWAL_ELIGIBILITY -> `String "RENEWAL_ELIGIBILITY"
  | REVOKED_AT -> `String "REVOKED_AT"
  | COMMON_NAME -> `String "COMMON_NAME"
  | CERTIFICATE_ARN -> `String "CERTIFICATE_ARN"
  | TYPE -> `String "TYPE"
  | KEY_ALGORITHM -> `String "KEY_ALGORITHM"
  | NOT_BEFORE -> `String "NOT_BEFORE"
  | IN_USE -> `String "IN_USE"
  | EXPORTED -> `String "EXPORTED"
  | RENEWAL_STATUS -> `String "RENEWAL_STATUS"
  | STATUS -> `String "STATUS"
  | NOT_AFTER -> `String "NOT_AFTER"
  | CREATED_AT -> `String "CREATED_AT"
  | Unknown_value v -> `String v

let nullable_boolean_to_yojson = bool_to_yojson

let certificate_status_to_yojson (x : certificate_status) =
  match x with
  | FAILED -> `String "FAILED"
  | REVOKED -> `String "REVOKED"
  | VALIDATION_TIMED_OUT -> `String "VALIDATION_TIMED_OUT"
  | EXPIRED -> `String "EXPIRED"
  | INACTIVE -> `String "INACTIVE"
  | ISSUED -> `String "ISSUED"
  | PENDING_VALIDATION -> `String "PENDING_VALIDATION"
  | Unknown_value v -> `String v

let renewal_status_to_yojson (x : renewal_status) =
  match x with
  | FAILED -> `String "FAILED"
  | SUCCESS -> `String "SUCCESS"
  | PENDING_VALIDATION -> `String "PENDING_VALIDATION"
  | PENDING_AUTO_RENEWAL -> `String "PENDING_AUTO_RENEWAL"
  | Unknown_value v -> `String v

let certificate_type_to_yojson (x : certificate_type) =
  match x with
  | PRIVATE -> `String "PRIVATE"
  | AMAZON_ISSUED -> `String "AMAZON_ISSUED"
  | IMPORTED -> `String "IMPORTED"
  | Unknown_value v -> `String v

let certificate_managed_by_to_yojson (x : certificate_managed_by) =
  match x with CLOUDFRONT -> `String "CLOUDFRONT" | Unknown_value v -> `String v

let certificate_key_pair_origin_to_yojson (x : certificate_key_pair_origin) =
  match x with
  | CUSTOMER_PROVIDED -> `String "CUSTOMER_PROVIDED"
  | ACME -> `String "ACME"
  | AWS_MANAGED -> `String "AWS_MANAGED"
  | Unknown_value v -> `String v

let acme_account_id_to_yojson = string_to_yojson
let next_token_to_yojson = string_to_yojson

let acm_certificate_metadata_filter_to_yojson (x : acm_certificate_metadata_filter) =
  match x with
  | AcmeAccountId arg -> assoc_to_yojson [ ("AcmeAccountId", Some (acme_account_id_to_yojson arg)) ]
  | AcmeEndpointArn arg -> assoc_to_yojson [ ("AcmeEndpointArn", Some (arn_to_yojson arg)) ]
  | CertificateKeyPairOrigin arg ->
      assoc_to_yojson
        [ ("CertificateKeyPairOrigin", Some (certificate_key_pair_origin_to_yojson arg)) ]
  | ValidationMethod arg ->
      assoc_to_yojson [ ("ValidationMethod", Some (validation_method_to_yojson arg)) ]
  | ManagedBy arg -> assoc_to_yojson [ ("ManagedBy", Some (certificate_managed_by_to_yojson arg)) ]
  | ExportOption arg ->
      assoc_to_yojson [ ("ExportOption", Some (certificate_export_to_yojson arg)) ]
  | Exported arg -> assoc_to_yojson [ ("Exported", Some (nullable_boolean_to_yojson arg)) ]
  | InUse arg -> assoc_to_yojson [ ("InUse", Some (nullable_boolean_to_yojson arg)) ]
  | Type arg -> assoc_to_yojson [ ("Type", Some (certificate_type_to_yojson arg)) ]
  | RenewalStatus arg -> assoc_to_yojson [ ("RenewalStatus", Some (renewal_status_to_yojson arg)) ]
  | Status arg -> assoc_to_yojson [ ("Status", Some (certificate_status_to_yojson arg)) ]
  | Unknown_value _ ->
      Stdlib.invalid_arg "acm_certificate_metadata_filter: Unknown_value has no value to serialise"

let certificate_filter_to_yojson (x : certificate_filter) =
  match x with
  | AcmCertificateMetadataFilter arg ->
      assoc_to_yojson
        [ ("AcmCertificateMetadataFilter", Some (acm_certificate_metadata_filter_to_yojson arg)) ]
  | X509AttributeFilter arg ->
      assoc_to_yojson [ ("X509AttributeFilter", Some (x509_attribute_filter_to_yojson arg)) ]
  | CertificateArn arg -> assoc_to_yojson [ ("CertificateArn", Some (arn_to_yojson arg)) ]
  | Unknown_value _ ->
      Stdlib.invalid_arg "certificate_filter: Unknown_value has no value to serialise"

let rec certificate_filter_statement_to_yojson (x : certificate_filter_statement) =
  match x with
  | Filter arg -> assoc_to_yojson [ ("Filter", Some (certificate_filter_to_yojson arg)) ]
  | Not arg -> assoc_to_yojson [ ("Not", Some (certificate_filter_statement_to_yojson arg)) ]
  | Or arg -> assoc_to_yojson [ ("Or", Some (certificate_filter_statement_list_to_yojson arg)) ]
  | And arg -> assoc_to_yojson [ ("And", Some (certificate_filter_statement_list_to_yojson arg)) ]
  | Unknown_value _ ->
      Stdlib.invalid_arg "certificate_filter_statement: Unknown_value has no value to serialise"

and certificate_filter_statement_list_to_yojson tree =
  list_to_yojson certificate_filter_statement_to_yojson tree

let search_certificates_request_to_yojson (x : search_certificates_request) =
  assoc_to_yojson
    [
      ("SortOrder", option_to_yojson search_certificates_sort_order_to_yojson x.sort_order);
      ("SortBy", option_to_yojson search_certificates_sort_by_to_yojson x.sort_by);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson search_max_results_to_yojson x.max_results);
      ("FilterStatement", option_to_yojson certificate_filter_statement_to_yojson x.filter_statement);
    ]

let role_arn_to_yojson = string_to_yojson

let revocation_reason_to_yojson (x : revocation_reason) =
  match x with
  | A_A_COMPROMISE -> `String "A_A_COMPROMISE"
  | PRIVILEGE_WITHDRAWN -> `String "PRIVILEGE_WITHDRAWN"
  | REMOVE_FROM_CRL -> `String "REMOVE_FROM_CRL"
  | CERTIFICATE_HOLD -> `String "CERTIFICATE_HOLD"
  | CESSATION_OF_OPERATION -> `String "CESSATION_OF_OPERATION"
  | SUPERSEDED -> `String "SUPERSEDED"
  | SUPERCEDED -> `String "SUPERCEDED"
  | AFFILIATION_CHANGED -> `String "AFFILIATION_CHANGED"
  | CA_COMPROMISE -> `String "CA_COMPROMISE"
  | KEY_COMPROMISE -> `String "KEY_COMPROMISE"
  | UNSPECIFIED -> `String "UNSPECIFIED"
  | Unknown_value v -> `String v

let revoke_certificate_request_to_yojson (x : revoke_certificate_request) =
  assoc_to_yojson
    [
      ("RevocationReason", Some (revocation_reason_to_yojson x.revocation_reason));
      ("CertificateArn", Some (arn_to_yojson x.certificate_arn));
    ]

let acme_external_account_binding_arn_to_yojson = string_to_yojson

let revoke_acme_external_account_binding_request_to_yojson
    (x : revoke_acme_external_account_binding_request) =
  assoc_to_yojson
    [
      ( "AcmeExternalAccountBindingArn",
        Some (acme_external_account_binding_arn_to_yojson x.acme_external_account_binding_arn) );
    ]

let revoke_acme_account_request_to_yojson (x : revoke_acme_account_request) =
  assoc_to_yojson
    [
      ("AccountUrl", Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.account_url));
      ("AcmeEndpointArn", Some (acme_endpoint_arn_to_yojson x.acme_endpoint_arn));
    ]

let domain_name_string_to_yojson = string_to_yojson

let resend_validation_email_request_to_yojson (x : resend_validation_email_request) =
  assoc_to_yojson
    [
      ("ValidationDomain", Some (domain_name_string_to_yojson x.validation_domain));
      ("Domain", Some (domain_name_string_to_yojson x.domain));
      ("CertificateArn", Some (arn_to_yojson x.certificate_arn));
    ]

let domain_list_to_yojson tree = list_to_yojson domain_name_string_to_yojson tree
let idempotency_token_to_yojson = string_to_yojson

let domain_validation_option_to_yojson (x : domain_validation_option) =
  assoc_to_yojson
    [
      ("ValidationDomain", Some (domain_name_string_to_yojson x.validation_domain));
      ("DomainName", Some (domain_name_string_to_yojson x.domain_name));
    ]

let domain_validation_option_list_to_yojson tree =
  list_to_yojson domain_validation_option_to_yojson tree

let pca_arn_to_yojson = string_to_yojson

let request_certificate_request_to_yojson (x : request_certificate_request) =
  assoc_to_yojson
    [
      ("ManagedBy", option_to_yojson certificate_managed_by_to_yojson x.managed_by);
      ("KeyAlgorithm", option_to_yojson key_algorithm_to_yojson x.key_algorithm);
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ("CertificateAuthorityArn", option_to_yojson pca_arn_to_yojson x.certificate_authority_arn);
      ("Options", option_to_yojson certificate_options_to_yojson x.options);
      ( "DomainValidationOptions",
        option_to_yojson domain_validation_option_list_to_yojson x.domain_validation_options );
      ("IdempotencyToken", option_to_yojson idempotency_token_to_yojson x.idempotency_token);
      ("SubjectAlternativeNames", option_to_yojson domain_list_to_yojson x.subject_alternative_names);
      ("ValidationMethod", option_to_yojson validation_method_to_yojson x.validation_method);
      ("DomainName", Some (domain_name_string_to_yojson x.domain_name));
    ]

let renew_certificate_request_to_yojson (x : renew_certificate_request) =
  assoc_to_yojson [ ("CertificateArn", Some (arn_to_yojson x.certificate_arn)) ]

let remove_tags_from_certificate_request_to_yojson (x : remove_tags_from_certificate_request) =
  assoc_to_yojson
    [
      ("Tags", Some (tag_list_to_yojson x.tags));
      ("CertificateArn", Some (arn_to_yojson x.certificate_arn));
    ]

let positive_integer_to_yojson = int_to_yojson

let expiry_events_configuration_to_yojson (x : expiry_events_configuration) =
  assoc_to_yojson
    [ ("DaysBeforeExpiry", option_to_yojson positive_integer_to_yojson x.days_before_expiry) ]

let put_account_configuration_request_to_yojson (x : put_account_configuration_request) =
  assoc_to_yojson
    [
      ("IdempotencyToken", Some (idempotency_token_to_yojson x.idempotency_token));
      ("ExpiryEvents", option_to_yojson expiry_events_configuration_to_yojson x.expiry_events);
    ]

let private_key_blob_to_yojson = blob_to_yojson
let passphrase_blob_to_yojson = blob_to_yojson
let max_items_to_yojson = int_to_yojson

let list_tags_for_resource_request_to_yojson (x : list_tags_for_resource_request) =
  assoc_to_yojson [ ("ResourceArn", Some (arn_to_yojson x.resource_arn)) ]

let list_tags_for_certificate_request_to_yojson (x : list_tags_for_certificate_request) =
  assoc_to_yojson [ ("CertificateArn", Some (arn_to_yojson x.certificate_arn)) ]

let certificate_statuses_to_yojson tree = list_to_yojson certificate_status_to_yojson tree

let certificate_key_pair_origins_to_yojson tree =
  list_to_yojson certificate_key_pair_origin_to_yojson tree

let extended_key_usage_filter_list_to_yojson tree =
  list_to_yojson extended_key_usage_name_to_yojson tree

let key_usage_filter_list_to_yojson tree = list_to_yojson key_usage_name_to_yojson tree
let key_algorithm_list_to_yojson tree = list_to_yojson key_algorithm_to_yojson tree

let filters_to_yojson (x : filters) =
  assoc_to_yojson
    [
      ("managedBy", option_to_yojson certificate_managed_by_to_yojson x.managed_by);
      ("exportOption", option_to_yojson certificate_export_to_yojson x.export_option);
      ("keyTypes", option_to_yojson key_algorithm_list_to_yojson x.key_types);
      ("keyUsage", option_to_yojson key_usage_filter_list_to_yojson x.key_usage);
      ( "extendedKeyUsage",
        option_to_yojson extended_key_usage_filter_list_to_yojson x.extended_key_usage );
    ]

let list_certificates_request_to_yojson (x : list_certificates_request) =
  assoc_to_yojson
    [
      ("SortOrder", option_to_yojson sort_order_to_yojson x.sort_order);
      ("SortBy", option_to_yojson sort_by_to_yojson x.sort_by);
      ("MaxItems", option_to_yojson max_items_to_yojson x.max_items);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("Includes", option_to_yojson filters_to_yojson x.includes);
      ( "CertificateKeyPairOrigins",
        option_to_yojson certificate_key_pair_origins_to_yojson x.certificate_key_pair_origins );
      ("CertificateStatuses", option_to_yojson certificate_statuses_to_yojson x.certificate_statuses);
    ]

let list_acme_external_account_bindings_request_to_yojson
    (x : list_acme_external_account_bindings_request) =
  assoc_to_yojson
    [
      ("AcmeEndpointArn", Some (acme_endpoint_arn_to_yojson x.acme_endpoint_arn));
      ( "MaxResults",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.max_results );
      ( "NextToken",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.next_token );
    ]

let list_acme_endpoints_request_to_yojson (x : list_acme_endpoints_request) =
  assoc_to_yojson
    [
      ( "MaxResults",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.max_results );
      ( "NextToken",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.next_token );
    ]

let domain_name_to_yojson = string_to_yojson

let list_acme_domain_validations_request_to_yojson (x : list_acme_domain_validations_request) =
  assoc_to_yojson
    [
      ("AcmeEndpointArn", Some (acme_endpoint_arn_to_yojson x.acme_endpoint_arn));
      ( "MaxResults",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.max_results );
      ( "NextToken",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.next_token );
    ]

let list_acme_accounts_request_to_yojson (x : list_acme_accounts_request) =
  assoc_to_yojson
    [
      ("AcmeEndpointArn", Some (acme_endpoint_arn_to_yojson x.acme_endpoint_arn));
      ( "MaxResults",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.max_results );
      ( "NextToken",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.next_token );
    ]

let certificate_body_blob_to_yojson = blob_to_yojson
let certificate_chain_blob_to_yojson = blob_to_yojson

let import_certificate_request_to_yojson (x : import_certificate_request) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ("CertificateChain", option_to_yojson certificate_chain_blob_to_yojson x.certificate_chain);
      ("PrivateKey", Some (private_key_blob_to_yojson x.private_key));
      ("Certificate", Some (certificate_body_blob_to_yojson x.certificate));
      ("CertificateArn", option_to_yojson arn_to_yojson x.certificate_arn);
    ]

let get_certificate_request_to_yojson (x : get_certificate_request) =
  assoc_to_yojson [ ("CertificateArn", Some (arn_to_yojson x.certificate_arn)) ]

let get_acme_external_account_binding_credentials_request_to_yojson
    (x : get_acme_external_account_binding_credentials_request) =
  assoc_to_yojson
    [
      ( "AcmeExternalAccountBindingArn",
        Some (acme_external_account_binding_arn_to_yojson x.acme_external_account_binding_arn) );
    ]

let export_certificate_request_to_yojson (x : export_certificate_request) =
  assoc_to_yojson
    [
      ("Passphrase", Some (passphrase_blob_to_yojson x.passphrase));
      ("CertificateArn", Some (arn_to_yojson x.certificate_arn));
    ]

let expiration_to_yojson (x : expiration) =
  assoc_to_yojson
    [
      ("Type", Some (time_type_to_yojson x.type_));
      ("Value", Some (Smaws_Lib.Smithy_api.Json_serializers.long_to_yojson x.value));
    ]

let describe_certificate_request_to_yojson (x : describe_certificate_request) =
  assoc_to_yojson [ ("CertificateArn", Some (arn_to_yojson x.certificate_arn)) ]

let describe_acme_external_account_binding_request_to_yojson
    (x : describe_acme_external_account_binding_request) =
  assoc_to_yojson
    [
      ( "AcmeExternalAccountBindingArn",
        Some (acme_external_account_binding_arn_to_yojson x.acme_external_account_binding_arn) );
    ]

let describe_acme_endpoint_request_to_yojson (x : describe_acme_endpoint_request) =
  assoc_to_yojson [ ("AcmeEndpointArn", Some (acme_endpoint_arn_to_yojson x.acme_endpoint_arn)) ]

let describe_acme_domain_validation_request_to_yojson (x : describe_acme_domain_validation_request)
    =
  assoc_to_yojson
    [
      ( "AcmeDomainValidationArn",
        Some (acme_domain_validation_arn_to_yojson x.acme_domain_validation_arn) );
    ]

let describe_acme_account_request_to_yojson (x : describe_acme_account_request) =
  assoc_to_yojson
    [
      ("AccountUrl", Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.account_url));
      ("AcmeEndpointArn", Some (acme_endpoint_arn_to_yojson x.acme_endpoint_arn));
    ]

let delete_certificate_request_to_yojson (x : delete_certificate_request) =
  assoc_to_yojson [ ("CertificateArn", Some (arn_to_yojson x.certificate_arn)) ]

let delete_acme_external_account_binding_request_to_yojson
    (x : delete_acme_external_account_binding_request) =
  assoc_to_yojson
    [
      ( "AcmeExternalAccountBindingArn",
        Some (acme_external_account_binding_arn_to_yojson x.acme_external_account_binding_arn) );
    ]

let delete_acme_endpoint_request_to_yojson (x : delete_acme_endpoint_request) =
  assoc_to_yojson [ ("AcmeEndpointArn", Some (acme_endpoint_arn_to_yojson x.acme_endpoint_arn)) ]

let delete_acme_domain_validation_request_to_yojson (x : delete_acme_domain_validation_request) =
  assoc_to_yojson
    [
      ( "AcmeDomainValidationArn",
        Some (acme_domain_validation_arn_to_yojson x.acme_domain_validation_arn) );
    ]

let create_acme_external_account_binding_request_to_yojson
    (x : create_acme_external_account_binding_request) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ("Expiration", option_to_yojson expiration_to_yojson x.expiration);
      ("RoleArn", Some (role_arn_to_yojson x.role_arn));
      ("AcmeEndpointArn", Some (acme_endpoint_arn_to_yojson x.acme_endpoint_arn));
      ( "IdempotencyToken",
        Some
          (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson
             (match x.idempotency_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
    ]

let create_acme_endpoint_request_to_yojson (x : create_acme_endpoint_request) =
  assoc_to_yojson
    [
      ("CertificateTags", option_to_yojson tag_list_to_yojson x.certificate_tags);
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ("CertificateAuthority", Some (certificate_authority_to_yojson x.certificate_authority));
      ("Contact", option_to_yojson acme_contact_to_yojson x.contact);
      ( "AuthorizationBehavior",
        Some (acme_authorization_behavior_to_yojson x.authorization_behavior) );
      ( "IdempotencyToken",
        Some
          (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson
             (match x.idempotency_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
    ]

let create_acme_domain_validation_request_to_yojson (x : create_acme_domain_validation_request) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ("PrevalidationOptions", Some (prevalidation_options_to_yojson x.prevalidation_options));
      ("DomainName", Some (domain_name_to_yojson x.domain_name));
      ("AcmeEndpointArn", Some (acme_endpoint_arn_to_yojson x.acme_endpoint_arn));
      ( "IdempotencyToken",
        Some
          (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson
             (match x.idempotency_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
    ]

let add_tags_to_certificate_request_to_yojson (x : add_tags_to_certificate_request) =
  assoc_to_yojson
    [
      ("Tags", Some (tag_list_to_yojson x.tags));
      ("CertificateArn", Some (arn_to_yojson x.certificate_arn));
    ]
