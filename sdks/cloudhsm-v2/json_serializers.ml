open Smaws_Lib.Json.SerializeHelpers
open Types

let resource_id_to_yojson = string_to_yojson
let tag_key_to_yojson = string_to_yojson
let tag_key_list_to_yojson tree = list_to_yojson tag_key_to_yojson tree

let untag_resource_request_to_yojson (x : untag_resource_request) =
  assoc_to_yojson
    [
      ("TagKeyList", Some (tag_key_list_to_yojson x.tag_key_list));
      ("ResourceId", Some (resource_id_to_yojson x.resource_id));
    ]

let tag_value_to_yojson = string_to_yojson

let tag_to_yojson (x : tag) =
  assoc_to_yojson
    [ ("Value", Some (tag_value_to_yojson x.value)); ("Key", Some (tag_key_to_yojson x.key)) ]

let tag_list_to_yojson tree = list_to_yojson tag_to_yojson tree

let tag_resource_request_to_yojson (x : tag_resource_request) =
  assoc_to_yojson
    [
      ("TagList", Some (tag_list_to_yojson x.tag_list));
      ("ResourceId", Some (resource_id_to_yojson x.resource_id));
    ]

let subnet_id_to_yojson = string_to_yojson
let subnet_ids_to_yojson tree = list_to_yojson subnet_id_to_yojson tree
let string__to_yojson = string_to_yojson
let strings_to_yojson tree = list_to_yojson string__to_yojson tree
let backup_id_to_yojson = string_to_yojson
let backup_arn_to_yojson = string_to_yojson
let cluster_id_to_yojson = string_to_yojson
let boolean__to_yojson = bool_to_yojson
let region_to_yojson = string_to_yojson
let hsm_type_to_yojson = string_to_yojson

let cluster_mode_to_yojson (x : cluster_mode) =
  match x with
  | NON_FIPS -> `String "NON_FIPS"
  | FIPS -> `String "FIPS"
  | Unknown_value v -> `String v

let restore_backup_request_to_yojson (x : restore_backup_request) =
  assoc_to_yojson [ ("BackupId", Some (backup_id_to_yojson x.backup_id)) ]

let resource_policy_to_yojson = string_to_yojson
let cloud_hsm_arn_to_yojson = string_to_yojson

let put_resource_policy_request_to_yojson (x : put_resource_policy_request) =
  assoc_to_yojson
    [
      ("Policy", option_to_yojson resource_policy_to_yojson x.policy);
      ("ResourceArn", option_to_yojson cloud_hsm_arn_to_yojson x.resource_arn);
    ]

let next_token_to_yojson = string_to_yojson

let network_type_to_yojson (x : network_type) =
  match x with
  | DUALSTACK -> `String "DUALSTACK"
  | IPV4 -> `String "IPV4"
  | Unknown_value v -> `String v

let backup_retention_type_to_yojson (x : backup_retention_type) =
  match x with DAYS -> `String "DAYS" | Unknown_value v -> `String v

let backup_retention_value_to_yojson = string_to_yojson

let backup_retention_policy_to_yojson (x : backup_retention_policy) =
  assoc_to_yojson
    [
      ("Value", option_to_yojson backup_retention_value_to_yojson x.value);
      ("Type", option_to_yojson backup_retention_type_to_yojson x.type_);
    ]

let external_az_to_yojson = string_to_yojson
let eni_id_to_yojson = string_to_yojson
let ip_address_to_yojson = string_to_yojson
let hsm_id_to_yojson = string_to_yojson
let cert_to_yojson = string_to_yojson

let modify_cluster_request_to_yojson (x : modify_cluster_request) =
  assoc_to_yojson
    [
      ("ClusterId", Some (cluster_id_to_yojson x.cluster_id));
      ( "BackupRetentionPolicy",
        option_to_yojson backup_retention_policy_to_yojson x.backup_retention_policy );
      ("HsmType", option_to_yojson hsm_type_to_yojson x.hsm_type);
    ]

let modify_backup_attributes_request_to_yojson (x : modify_backup_attributes_request) =
  assoc_to_yojson
    [
      ("NeverExpires", Some (boolean__to_yojson x.never_expires));
      ("BackupId", Some (backup_id_to_yojson x.backup_id));
    ]

let max_size_to_yojson = int_to_yojson

let list_tags_request_to_yojson (x : list_tags_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_size_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("ResourceId", Some (resource_id_to_yojson x.resource_id));
    ]

let initialize_cluster_request_to_yojson (x : initialize_cluster_request) =
  assoc_to_yojson
    [
      ("TrustAnchor", Some (cert_to_yojson x.trust_anchor));
      ("SignedCert", Some (cert_to_yojson x.signed_cert));
      ("ClusterId", Some (cluster_id_to_yojson x.cluster_id));
    ]

let get_resource_policy_request_to_yojson (x : get_resource_policy_request) =
  assoc_to_yojson [ ("ResourceArn", option_to_yojson cloud_hsm_arn_to_yojson x.resource_arn) ]

let field_to_yojson = string_to_yojson
let filters_to_yojson tree = map_to_yojson field_to_yojson strings_to_yojson tree
let clusters_max_size_to_yojson = int_to_yojson

let describe_clusters_request_to_yojson (x : describe_clusters_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson clusters_max_size_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("Filters", option_to_yojson filters_to_yojson x.filters);
    ]

let backups_max_size_to_yojson = int_to_yojson

let describe_backups_request_to_yojson (x : describe_backups_request) =
  assoc_to_yojson
    [
      ("SortAscending", option_to_yojson boolean__to_yojson x.sort_ascending);
      ("Shared", option_to_yojson boolean__to_yojson x.shared);
      ("Filters", option_to_yojson filters_to_yojson x.filters);
      ("MaxResults", option_to_yojson backups_max_size_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
    ]

let delete_resource_policy_request_to_yojson (x : delete_resource_policy_request) =
  assoc_to_yojson [ ("ResourceArn", option_to_yojson cloud_hsm_arn_to_yojson x.resource_arn) ]

let delete_hsm_request_to_yojson (x : delete_hsm_request) =
  assoc_to_yojson
    [
      ("EniIp", option_to_yojson ip_address_to_yojson x.eni_ip);
      ("EniId", option_to_yojson eni_id_to_yojson x.eni_id);
      ("HsmId", option_to_yojson hsm_id_to_yojson x.hsm_id);
      ("ClusterId", Some (cluster_id_to_yojson x.cluster_id));
    ]

let delete_cluster_request_to_yojson (x : delete_cluster_request) =
  assoc_to_yojson [ ("ClusterId", Some (cluster_id_to_yojson x.cluster_id)) ]

let delete_backup_request_to_yojson (x : delete_backup_request) =
  assoc_to_yojson [ ("BackupId", Some (backup_id_to_yojson x.backup_id)) ]

let create_hsm_request_to_yojson (x : create_hsm_request) =
  assoc_to_yojson
    [
      ("IpAddress", option_to_yojson ip_address_to_yojson x.ip_address);
      ("AvailabilityZone", Some (external_az_to_yojson x.availability_zone));
      ("ClusterId", Some (cluster_id_to_yojson x.cluster_id));
    ]

let create_cluster_request_to_yojson (x : create_cluster_request) =
  assoc_to_yojson
    [
      ("Mode", option_to_yojson cluster_mode_to_yojson x.mode);
      ("TagList", option_to_yojson tag_list_to_yojson x.tag_list);
      ("NetworkType", option_to_yojson network_type_to_yojson x.network_type);
      ("SubnetIds", Some (subnet_ids_to_yojson x.subnet_ids));
      ("SourceBackupId", option_to_yojson backup_arn_to_yojson x.source_backup_id);
      ("HsmType", Some (hsm_type_to_yojson x.hsm_type));
      ( "BackupRetentionPolicy",
        option_to_yojson backup_retention_policy_to_yojson x.backup_retention_policy );
    ]

let copy_backup_to_region_request_to_yojson (x : copy_backup_to_region_request) =
  assoc_to_yojson
    [
      ("TagList", option_to_yojson tag_list_to_yojson x.tag_list);
      ("BackupId", Some (backup_id_to_yojson x.backup_id));
      ("DestinationRegion", Some (region_to_yojson x.destination_region));
    ]
