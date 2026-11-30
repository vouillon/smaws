open Smaws_Lib.Json.SerializeHelpers
open Types

let version_integer_to_yojson = int_to_yojson
let timestamp_to_yojson = timestamp_epoch_seconds_to_yojson
let customer_identifier_to_yojson = string_to_yojson
let usage_dimension_to_yojson = string_to_yojson
let usage_quantity_to_yojson = int_to_yojson
let allocated_usage_quantity_to_yojson = int_to_yojson
let tag_key_to_yojson = string_to_yojson
let tag_value_to_yojson = string_to_yojson

let tag_to_yojson (x : tag) =
  assoc_to_yojson
    [ ("Value", Some (tag_value_to_yojson x.value)); ("Key", Some (tag_key_to_yojson x.key)) ]

let tag_list_to_yojson tree = list_to_yojson tag_to_yojson tree

let usage_allocation_to_yojson (x : usage_allocation) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ( "AllocatedUsageQuantity",
        Some (allocated_usage_quantity_to_yojson x.allocated_usage_quantity) );
    ]

let usage_allocations_to_yojson tree = list_to_yojson usage_allocation_to_yojson tree
let customer_aws_account_id_to_yojson = string_to_yojson
let license_arn_to_yojson = string_to_yojson

let usage_record_to_yojson (x : usage_record) =
  assoc_to_yojson
    [
      ("LicenseArn", option_to_yojson license_arn_to_yojson x.license_arn);
      ( "CustomerAWSAccountId",
        option_to_yojson customer_aws_account_id_to_yojson x.customer_aws_account_id );
      ("UsageAllocations", option_to_yojson usage_allocations_to_yojson x.usage_allocations);
      ("Quantity", option_to_yojson usage_quantity_to_yojson x.quantity);
      ("Dimension", Some (usage_dimension_to_yojson x.dimension));
      ("CustomerIdentifier", option_to_yojson customer_identifier_to_yojson x.customer_identifier);
      ("Timestamp", Some (timestamp_to_yojson x.timestamp));
    ]

let usage_record_list_to_yojson tree = list_to_yojson usage_record_to_yojson tree
let product_code_to_yojson = string_to_yojson
let non_empty_string_to_yojson = string_to_yojson

let resolve_customer_request_to_yojson (x : resolve_customer_request) =
  assoc_to_yojson [ ("RegistrationToken", Some (non_empty_string_to_yojson x.registration_token)) ]

let nonce_to_yojson = string_to_yojson

let register_usage_request_to_yojson (x : register_usage_request) =
  assoc_to_yojson
    [
      ("Nonce", option_to_yojson nonce_to_yojson x.nonce);
      ("PublicKeyVersion", Some (version_integer_to_yojson x.public_key_version));
      ("ProductCode", Some (product_code_to_yojson x.product_code));
    ]

let boolean__to_yojson = bool_to_yojson
let client_token_to_yojson = string_to_yojson

let meter_usage_request_to_yojson (x : meter_usage_request) =
  assoc_to_yojson
    [
      ( "ClientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("UsageAllocations", option_to_yojson usage_allocations_to_yojson x.usage_allocations);
      ("DryRun", option_to_yojson boolean__to_yojson x.dry_run);
      ("UsageQuantity", option_to_yojson usage_quantity_to_yojson x.usage_quantity);
      ("UsageDimension", Some (usage_dimension_to_yojson x.usage_dimension));
      ("Timestamp", Some (timestamp_to_yojson x.timestamp));
      ("ProductCode", Some (product_code_to_yojson x.product_code));
    ]

let batch_meter_usage_request_to_yojson (x : batch_meter_usage_request) =
  assoc_to_yojson
    [
      ("ProductCode", option_to_yojson product_code_to_yojson x.product_code);
      ("UsageRecords", Some (usage_record_list_to_yojson x.usage_records));
    ]
