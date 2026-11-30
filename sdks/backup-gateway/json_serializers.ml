open Smaws_Lib.Json.SerializeHelpers
open Types

let vmware_category_to_yojson = string_to_yojson
let vmware_tag_name_to_yojson = string_to_yojson
let tag_key_to_yojson = string_to_yojson
let tag_value_to_yojson = string_to_yojson

let vmware_to_aws_tag_mapping_to_yojson (x : vmware_to_aws_tag_mapping) =
  assoc_to_yojson
    [
      ("AwsTagValue", Some (tag_value_to_yojson x.aws_tag_value));
      ("AwsTagKey", Some (tag_key_to_yojson x.aws_tag_key));
      ("VmwareTagName", Some (vmware_tag_name_to_yojson x.vmware_tag_name));
      ("VmwareCategory", Some (vmware_category_to_yojson x.vmware_category));
    ]

let vmware_to_aws_tag_mappings_to_yojson tree =
  list_to_yojson vmware_to_aws_tag_mapping_to_yojson tree

let name_to_yojson = string_to_yojson
let resource_arn_to_yojson = string_to_yojson
let next_token_to_yojson = string_to_yojson
let server_arn_to_yojson = string_to_yojson
let max_results_to_yojson = int_to_yojson

let list_virtual_machines_input_to_yojson (x : list_virtual_machines_input) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("HypervisorArn", option_to_yojson server_arn_to_yojson x.hypervisor_arn);
    ]

let get_virtual_machine_input_to_yojson (x : get_virtual_machine_input) =
  assoc_to_yojson [ ("ResourceArn", Some (resource_arn_to_yojson x.resource_arn)) ]

let username_to_yojson = string_to_yojson
let host_to_yojson = string_to_yojson
let password_to_yojson = string_to_yojson
let log_group_arn_to_yojson = string_to_yojson

let update_hypervisor_input_to_yojson (x : update_hypervisor_input) =
  assoc_to_yojson
    [
      ("LogGroupArn", option_to_yojson log_group_arn_to_yojson x.log_group_arn);
      ("Name", option_to_yojson name_to_yojson x.name);
      ("Password", option_to_yojson password_to_yojson x.password);
      ("Username", option_to_yojson username_to_yojson x.username);
      ("Host", option_to_yojson host_to_yojson x.host);
      ("HypervisorArn", Some (server_arn_to_yojson x.hypervisor_arn));
    ]

let gateway_arn_to_yojson = string_to_yojson

let update_gateway_software_now_input_to_yojson (x : update_gateway_software_now_input) =
  assoc_to_yojson [ ("GatewayArn", Some (gateway_arn_to_yojson x.gateway_arn)) ]

let update_gateway_information_input_to_yojson (x : update_gateway_information_input) =
  assoc_to_yojson
    [
      ("GatewayDisplayName", option_to_yojson name_to_yojson x.gateway_display_name);
      ("GatewayArn", Some (gateway_arn_to_yojson x.gateway_arn));
    ]

let tag_keys_to_yojson tree = list_to_yojson tag_key_to_yojson tree

let untag_resource_input_to_yojson (x : untag_resource_input) =
  assoc_to_yojson
    [
      ("TagKeys", Some (tag_keys_to_yojson x.tag_keys));
      ("ResourceARN", Some (resource_arn_to_yojson x.resource_ar_n));
    ]

let test_hypervisor_configuration_input_to_yojson (x : test_hypervisor_configuration_input) =
  assoc_to_yojson
    [
      ("Password", option_to_yojson password_to_yojson x.password);
      ("Username", option_to_yojson username_to_yojson x.username);
      ("Host", Some (host_to_yojson x.host));
      ("GatewayArn", Some (gateway_arn_to_yojson x.gateway_arn));
    ]

let tag_to_yojson (x : tag) =
  assoc_to_yojson
    [ ("Value", Some (tag_value_to_yojson x.value)); ("Key", Some (tag_key_to_yojson x.key)) ]

let tags_to_yojson tree = list_to_yojson tag_to_yojson tree

let tag_resource_input_to_yojson (x : tag_resource_input) =
  assoc_to_yojson
    [
      ("Tags", Some (tags_to_yojson x.tags));
      ("ResourceARN", Some (resource_arn_to_yojson x.resource_ar_n));
    ]

let start_virtual_machines_metadata_sync_input_to_yojson
    (x : start_virtual_machines_metadata_sync_input) =
  assoc_to_yojson [ ("HypervisorArn", Some (server_arn_to_yojson x.hypervisor_arn)) ]

let hour_of_day_to_yojson = int_to_yojson
let minute_of_hour_to_yojson = int_to_yojson
let day_of_week_to_yojson = int_to_yojson
let day_of_month_to_yojson = int_to_yojson

let put_maintenance_start_time_input_to_yojson (x : put_maintenance_start_time_input) =
  assoc_to_yojson
    [
      ("DayOfMonth", option_to_yojson day_of_month_to_yojson x.day_of_month);
      ("DayOfWeek", option_to_yojson day_of_week_to_yojson x.day_of_week);
      ("MinuteOfHour", Some (minute_of_hour_to_yojson x.minute_of_hour));
      ("HourOfDay", Some (hour_of_day_to_yojson x.hour_of_day));
      ("GatewayArn", Some (gateway_arn_to_yojson x.gateway_arn));
    ]

let iam_role_arn_to_yojson = string_to_yojson

let put_hypervisor_property_mappings_input_to_yojson (x : put_hypervisor_property_mappings_input) =
  assoc_to_yojson
    [
      ("IamRoleArn", Some (iam_role_arn_to_yojson x.iam_role_arn));
      ( "VmwareToAwsTagMappings",
        Some (vmware_to_aws_tag_mappings_to_yojson x.vmware_to_aws_tag_mappings) );
      ("HypervisorArn", Some (server_arn_to_yojson x.hypervisor_arn));
    ]

let average_upload_rate_limit_to_yojson = long_to_yojson
let days_of_week_to_yojson tree = list_to_yojson day_of_week_to_yojson tree

let bandwidth_rate_limit_interval_to_yojson (x : bandwidth_rate_limit_interval) =
  assoc_to_yojson
    [
      ("DaysOfWeek", Some (days_of_week_to_yojson x.days_of_week));
      ("EndMinuteOfHour", Some (minute_of_hour_to_yojson x.end_minute_of_hour));
      ("StartMinuteOfHour", Some (minute_of_hour_to_yojson x.start_minute_of_hour));
      ("EndHourOfDay", Some (hour_of_day_to_yojson x.end_hour_of_day));
      ("StartHourOfDay", Some (hour_of_day_to_yojson x.start_hour_of_day));
      ( "AverageUploadRateLimitInBitsPerSec",
        option_to_yojson average_upload_rate_limit_to_yojson
          x.average_upload_rate_limit_in_bits_per_sec );
    ]

let bandwidth_rate_limit_intervals_to_yojson tree =
  list_to_yojson bandwidth_rate_limit_interval_to_yojson tree

let put_bandwidth_rate_limit_schedule_input_to_yojson (x : put_bandwidth_rate_limit_schedule_input)
    =
  assoc_to_yojson
    [
      ( "BandwidthRateLimitIntervals",
        Some (bandwidth_rate_limit_intervals_to_yojson x.bandwidth_rate_limit_intervals) );
      ("GatewayArn", Some (gateway_arn_to_yojson x.gateway_arn));
    ]

let list_tags_for_resource_input_to_yojson (x : list_tags_for_resource_input) =
  assoc_to_yojson [ ("ResourceArn", Some (resource_arn_to_yojson x.resource_arn)) ]

let kms_key_arn_to_yojson = string_to_yojson

let list_hypervisors_input_to_yojson (x : list_hypervisors_input) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
    ]

let gateway_type_to_yojson (x : gateway_type) =
  match x with BACKUP_VM -> `String "BACKUP_VM" | Unknown_value v -> `String v

let list_gateways_input_to_yojson (x : list_gateways_input) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
    ]

let import_hypervisor_configuration_input_to_yojson (x : import_hypervisor_configuration_input) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tags_to_yojson x.tags);
      ("KmsKeyArn", option_to_yojson kms_key_arn_to_yojson x.kms_key_arn);
      ("Password", option_to_yojson password_to_yojson x.password);
      ("Username", option_to_yojson username_to_yojson x.username);
      ("Host", Some (host_to_yojson x.host));
      ("Name", Some (name_to_yojson x.name));
    ]

let get_hypervisor_property_mappings_input_to_yojson (x : get_hypervisor_property_mappings_input) =
  assoc_to_yojson [ ("HypervisorArn", Some (server_arn_to_yojson x.hypervisor_arn)) ]

let delete_hypervisor_input_to_yojson (x : delete_hypervisor_input) =
  assoc_to_yojson [ ("HypervisorArn", Some (server_arn_to_yojson x.hypervisor_arn)) ]

let get_hypervisor_input_to_yojson (x : get_hypervisor_input) =
  assoc_to_yojson [ ("HypervisorArn", Some (server_arn_to_yojson x.hypervisor_arn)) ]

let get_gateway_input_to_yojson (x : get_gateway_input) =
  assoc_to_yojson [ ("GatewayArn", Some (gateway_arn_to_yojson x.gateway_arn)) ]

let get_bandwidth_rate_limit_schedule_input_to_yojson (x : get_bandwidth_rate_limit_schedule_input)
    =
  assoc_to_yojson [ ("GatewayArn", Some (gateway_arn_to_yojson x.gateway_arn)) ]

let disassociate_gateway_from_server_input_to_yojson (x : disassociate_gateway_from_server_input) =
  assoc_to_yojson [ ("GatewayArn", Some (gateway_arn_to_yojson x.gateway_arn)) ]

let associate_gateway_to_server_input_to_yojson (x : associate_gateway_to_server_input) =
  assoc_to_yojson
    [
      ("ServerArn", Some (server_arn_to_yojson x.server_arn));
      ("GatewayArn", Some (gateway_arn_to_yojson x.gateway_arn));
    ]

let delete_gateway_input_to_yojson (x : delete_gateway_input) =
  assoc_to_yojson [ ("GatewayArn", Some (gateway_arn_to_yojson x.gateway_arn)) ]

let activation_key_to_yojson = string_to_yojson

let create_gateway_input_to_yojson (x : create_gateway_input) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tags_to_yojson x.tags);
      ("GatewayType", Some (gateway_type_to_yojson x.gateway_type));
      ("GatewayDisplayName", Some (name_to_yojson x.gateway_display_name));
      ("ActivationKey", Some (activation_key_to_yojson x.activation_key));
    ]
