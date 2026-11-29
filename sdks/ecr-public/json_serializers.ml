open Smaws_Lib.Json.SerializeHelpers
open Types

let usage_text_to_yojson = string_to_yojson
let registry_id_to_yojson = string_to_yojson
let repository_name_to_yojson = string_to_yojson
let upload_id_to_yojson = string_to_yojson
let part_size_to_yojson = long_to_yojson
let registry_id_or_alias_to_yojson = string_to_yojson
let layer_part_blob_to_yojson = blob_to_yojson

let upload_layer_part_request_to_yojson (x : upload_layer_part_request) =
  assoc_to_yojson
    [
      ("layerPartBlob", Some (layer_part_blob_to_yojson x.layer_part_blob));
      ("partLastByte", Some (part_size_to_yojson x.part_last_byte));
      ("partFirstByte", Some (part_size_to_yojson x.part_first_byte));
      ("uploadId", Some (upload_id_to_yojson x.upload_id));
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
      ("registryId", option_to_yojson registry_id_or_alias_to_yojson x.registry_id);
    ]

let arn_to_yojson = string_to_yojson
let tag_key_to_yojson = string_to_yojson
let tag_key_list_to_yojson tree = list_to_yojson tag_key_to_yojson tree

let untag_resource_request_to_yojson (x : untag_resource_request) =
  assoc_to_yojson
    [
      ("tagKeys", Some (tag_key_list_to_yojson x.tag_keys));
      ("resourceArn", Some (arn_to_yojson x.resource_arn));
    ]

let tag_value_to_yojson = string_to_yojson

let tag_to_yojson (x : tag) =
  assoc_to_yojson
    [
      ("Value", option_to_yojson tag_value_to_yojson x.value);
      ("Key", option_to_yojson tag_key_to_yojson x.key);
    ]

let tag_list_to_yojson tree = list_to_yojson tag_to_yojson tree

let tag_resource_request_to_yojson (x : tag_resource_request) =
  assoc_to_yojson
    [
      ("tags", Some (tag_list_to_yojson x.tags));
      ("resourceArn", Some (arn_to_yojson x.resource_arn));
    ]

let repository_policy_text_to_yojson = string_to_yojson
let force_flag_to_yojson = bool_to_yojson

let set_repository_policy_request_to_yojson (x : set_repository_policy_request) =
  assoc_to_yojson
    [
      ("force", option_to_yojson force_flag_to_yojson x.force);
      ("policyText", Some (repository_policy_text_to_yojson x.policy_text));
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
      ("registryId", option_to_yojson registry_id_to_yojson x.registry_id);
    ]

let repository_description_to_yojson = string_to_yojson
let architecture_to_yojson = string_to_yojson
let architecture_list_to_yojson tree = list_to_yojson architecture_to_yojson tree
let operating_system_to_yojson = string_to_yojson
let operating_system_list_to_yojson tree = list_to_yojson operating_system_to_yojson tree
let about_text_to_yojson = string_to_yojson
let logo_image_blob_to_yojson = blob_to_yojson

let repository_catalog_data_input_to_yojson (x : repository_catalog_data_input) =
  assoc_to_yojson
    [
      ("usageText", option_to_yojson usage_text_to_yojson x.usage_text);
      ("aboutText", option_to_yojson about_text_to_yojson x.about_text);
      ("logoImageBlob", option_to_yojson logo_image_blob_to_yojson x.logo_image_blob);
      ("operatingSystems", option_to_yojson operating_system_list_to_yojson x.operating_systems);
      ("architectures", option_to_yojson architecture_list_to_yojson x.architectures);
      ("description", option_to_yojson repository_description_to_yojson x.description);
    ]

let put_repository_catalog_data_request_to_yojson (x : put_repository_catalog_data_request) =
  assoc_to_yojson
    [
      ("catalogData", Some (repository_catalog_data_input_to_yojson x.catalog_data));
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
      ("registryId", option_to_yojson registry_id_to_yojson x.registry_id);
    ]

let registry_display_name_to_yojson = string_to_yojson

let put_registry_catalog_data_request_to_yojson (x : put_registry_catalog_data_request) =
  assoc_to_yojson
    [ ("displayName", option_to_yojson registry_display_name_to_yojson x.display_name) ]

let image_digest_to_yojson = string_to_yojson
let image_tag_to_yojson = string_to_yojson

let image_identifier_to_yojson (x : image_identifier) =
  assoc_to_yojson
    [
      ("imageTag", option_to_yojson image_tag_to_yojson x.image_tag);
      ("imageDigest", option_to_yojson image_digest_to_yojson x.image_digest);
    ]

let image_manifest_to_yojson = string_to_yojson
let media_type_to_yojson = string_to_yojson

let put_image_request_to_yojson (x : put_image_request) =
  assoc_to_yojson
    [
      ("imageDigest", option_to_yojson image_digest_to_yojson x.image_digest);
      ("imageTag", option_to_yojson image_tag_to_yojson x.image_tag);
      ("imageManifestMediaType", option_to_yojson media_type_to_yojson x.image_manifest_media_type);
      ("imageManifest", Some (image_manifest_to_yojson x.image_manifest));
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
      ("registryId", option_to_yojson registry_id_or_alias_to_yojson x.registry_id);
    ]

let list_tags_for_resource_request_to_yojson (x : list_tags_for_resource_request) =
  assoc_to_yojson [ ("resourceArn", Some (arn_to_yojson x.resource_arn)) ]

let initiate_layer_upload_request_to_yojson (x : initiate_layer_upload_request) =
  assoc_to_yojson
    [
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
      ("registryId", option_to_yojson registry_id_or_alias_to_yojson x.registry_id);
    ]

let get_repository_policy_request_to_yojson (x : get_repository_policy_request) =
  assoc_to_yojson
    [
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
      ("registryId", option_to_yojson registry_id_to_yojson x.registry_id);
    ]

let get_repository_catalog_data_request_to_yojson (x : get_repository_catalog_data_request) =
  assoc_to_yojson
    [
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
      ("registryId", option_to_yojson registry_id_to_yojson x.registry_id);
    ]

let get_registry_catalog_data_request_to_yojson = unit_to_yojson
let get_authorization_token_request_to_yojson = unit_to_yojson
let next_token_to_yojson = string_to_yojson
let repository_name_list_to_yojson tree = list_to_yojson repository_name_to_yojson tree
let max_results_to_yojson = int_to_yojson

let describe_repositories_request_to_yojson (x : describe_repositories_request) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("repositoryNames", option_to_yojson repository_name_list_to_yojson x.repository_names);
      ("registryId", option_to_yojson registry_id_to_yojson x.registry_id);
    ]

let describe_registries_request_to_yojson (x : describe_registries_request) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
    ]

let describe_image_tags_request_to_yojson (x : describe_image_tags_request) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
      ("registryId", option_to_yojson registry_id_to_yojson x.registry_id);
    ]

let image_identifier_list_to_yojson tree = list_to_yojson image_identifier_to_yojson tree

let describe_images_request_to_yojson (x : describe_images_request) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("imageIds", option_to_yojson image_identifier_list_to_yojson x.image_ids);
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
      ("registryId", option_to_yojson registry_id_to_yojson x.registry_id);
    ]

let delete_repository_policy_request_to_yojson (x : delete_repository_policy_request) =
  assoc_to_yojson
    [
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
      ("registryId", option_to_yojson registry_id_to_yojson x.registry_id);
    ]

let delete_repository_request_to_yojson (x : delete_repository_request) =
  assoc_to_yojson
    [
      ("force", option_to_yojson force_flag_to_yojson x.force);
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
      ("registryId", option_to_yojson registry_id_to_yojson x.registry_id);
    ]

let create_repository_request_to_yojson (x : create_repository_request) =
  assoc_to_yojson
    [
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ("catalogData", option_to_yojson repository_catalog_data_input_to_yojson x.catalog_data);
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
    ]

let layer_digest_to_yojson = string_to_yojson
let layer_digest_list_to_yojson tree = list_to_yojson layer_digest_to_yojson tree

let complete_layer_upload_request_to_yojson (x : complete_layer_upload_request) =
  assoc_to_yojson
    [
      ("layerDigests", Some (layer_digest_list_to_yojson x.layer_digests));
      ("uploadId", Some (upload_id_to_yojson x.upload_id));
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
      ("registryId", option_to_yojson registry_id_or_alias_to_yojson x.registry_id);
    ]

let batch_delete_image_request_to_yojson (x : batch_delete_image_request) =
  assoc_to_yojson
    [
      ("imageIds", Some (image_identifier_list_to_yojson x.image_ids));
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
      ("registryId", option_to_yojson registry_id_or_alias_to_yojson x.registry_id);
    ]

let batched_operation_layer_digest_to_yojson = string_to_yojson

let batched_operation_layer_digest_list_to_yojson tree =
  list_to_yojson batched_operation_layer_digest_to_yojson tree

let batch_check_layer_availability_request_to_yojson (x : batch_check_layer_availability_request) =
  assoc_to_yojson
    [
      ("layerDigests", Some (batched_operation_layer_digest_list_to_yojson x.layer_digests));
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
      ("registryId", option_to_yojson registry_id_or_alias_to_yojson x.registry_id);
    ]
