open Smaws_Lib.Json.SerializeHelpers
open Types

let pull_through_cache_rule_repository_prefix_to_yojson = string_to_yojson
let registry_id_to_yojson = string_to_yojson
let url_to_yojson = string_to_yojson
let credential_arn_to_yojson = string_to_yojson
let custom_role_arn_to_yojson = string_to_yojson

let validate_pull_through_cache_rule_request_to_yojson
    (x : validate_pull_through_cache_rule_request) =
  assoc_to_yojson
    [
      ("registryId", option_to_yojson registry_id_to_yojson x.registry_id);
      ( "ecrRepositoryPrefix",
        Some (pull_through_cache_rule_repository_prefix_to_yojson x.ecr_repository_prefix) );
    ]

let upstream_registry_to_yojson (x : upstream_registry) =
  match x with
  | Chainguard -> `String "chainguard"
  | GitLabContainerRegistry -> `String "gitlab-container-registry"
  | AzureContainerRegistry -> `String "azure-container-registry"
  | GitHubContainerRegistry -> `String "github-container-registry"
  | DockerHub -> `String "docker-hub"
  | K8s -> `String "k8s"
  | Quay -> `String "quay"
  | EcrPublic -> `String "ecr-public"
  | Ecr -> `String "ecr"
  | Unknown_value v -> `String v

let repository_name_to_yojson = string_to_yojson
let upload_id_to_yojson = string_to_yojson
let part_size_to_yojson = long_to_yojson
let layer_part_blob_to_yojson = blob_to_yojson

let upload_layer_part_request_to_yojson (x : upload_layer_part_request) =
  assoc_to_yojson
    [
      ("layerPartBlob", Some (layer_part_blob_to_yojson x.layer_part_blob));
      ("partLastByte", Some (part_size_to_yojson x.part_last_byte));
      ("partFirstByte", Some (part_size_to_yojson x.part_first_byte));
      ("uploadId", Some (upload_id_to_yojson x.upload_id));
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
      ("registryId", option_to_yojson registry_id_to_yojson x.registry_id);
    ]

let prefix_to_yojson = string_to_yojson
let repository_template_description_to_yojson = string_to_yojson

let encryption_type_to_yojson (x : encryption_type) =
  match x with
  | KMS_DSSE -> `String "KMS_DSSE"
  | KMS -> `String "KMS"
  | AES256 -> `String "AES256"
  | Unknown_value v -> `String v

let kms_key_for_repository_creation_template_to_yojson = string_to_yojson

let encryption_configuration_for_repository_creation_template_to_yojson
    (x : encryption_configuration_for_repository_creation_template) =
  assoc_to_yojson
    [
      ("kmsKey", option_to_yojson kms_key_for_repository_creation_template_to_yojson x.kms_key);
      ("encryptionType", Some (encryption_type_to_yojson x.encryption_type));
    ]

let tag_key_to_yojson = string_to_yojson
let tag_value_to_yojson = string_to_yojson

let tag_to_yojson (x : tag) =
  assoc_to_yojson
    [ ("Value", Some (tag_value_to_yojson x.value)); ("Key", Some (tag_key_to_yojson x.key)) ]

let tag_list_to_yojson tree = list_to_yojson tag_to_yojson tree

let image_tag_mutability_to_yojson (x : image_tag_mutability) =
  match x with
  | MUTABLE_WITH_EXCLUSION -> `String "MUTABLE_WITH_EXCLUSION"
  | IMMUTABLE_WITH_EXCLUSION -> `String "IMMUTABLE_WITH_EXCLUSION"
  | IMMUTABLE -> `String "IMMUTABLE"
  | MUTABLE -> `String "MUTABLE"
  | Unknown_value v -> `String v

let image_tag_mutability_exclusion_filter_type_to_yojson
    (x : image_tag_mutability_exclusion_filter_type) =
  match x with WILDCARD -> `String "WILDCARD" | Unknown_value v -> `String v

let image_tag_mutability_exclusion_filter_value_to_yojson = string_to_yojson

let image_tag_mutability_exclusion_filter_to_yojson (x : image_tag_mutability_exclusion_filter) =
  assoc_to_yojson
    [
      ("filter", Some (image_tag_mutability_exclusion_filter_value_to_yojson x.filter));
      ("filterType", Some (image_tag_mutability_exclusion_filter_type_to_yojson x.filter_type));
    ]

let image_tag_mutability_exclusion_filters_to_yojson tree =
  list_to_yojson image_tag_mutability_exclusion_filter_to_yojson tree

let repository_policy_text_to_yojson = string_to_yojson
let lifecycle_policy_text_for_repository_creation_template_to_yojson = string_to_yojson

let rct_applied_for_to_yojson (x : rct_applied_for) =
  match x with
  | CREATE_ON_PUSH -> `String "CREATE_ON_PUSH"
  | PULL_THROUGH_CACHE -> `String "PULL_THROUGH_CACHE"
  | REPLICATION -> `String "REPLICATION"
  | Unknown_value v -> `String v

let rct_applied_for_list_to_yojson tree = list_to_yojson rct_applied_for_to_yojson tree

let update_repository_creation_template_request_to_yojson
    (x : update_repository_creation_template_request) =
  assoc_to_yojson
    [
      ("customRoleArn", option_to_yojson custom_role_arn_to_yojson x.custom_role_arn);
      ("appliedFor", option_to_yojson rct_applied_for_list_to_yojson x.applied_for);
      ( "lifecyclePolicy",
        option_to_yojson lifecycle_policy_text_for_repository_creation_template_to_yojson
          x.lifecycle_policy );
      ("repositoryPolicy", option_to_yojson repository_policy_text_to_yojson x.repository_policy);
      ( "imageTagMutabilityExclusionFilters",
        option_to_yojson image_tag_mutability_exclusion_filters_to_yojson
          x.image_tag_mutability_exclusion_filters );
      ("imageTagMutability", option_to_yojson image_tag_mutability_to_yojson x.image_tag_mutability);
      ("resourceTags", option_to_yojson tag_list_to_yojson x.resource_tags);
      ( "encryptionConfiguration",
        option_to_yojson encryption_configuration_for_repository_creation_template_to_yojson
          x.encryption_configuration );
      ("description", option_to_yojson repository_template_description_to_yojson x.description);
      ("prefix", Some (prefix_to_yojson x.prefix));
    ]

let update_pull_through_cache_rule_request_to_yojson (x : update_pull_through_cache_rule_request) =
  assoc_to_yojson
    [
      ("customRoleArn", option_to_yojson custom_role_arn_to_yojson x.custom_role_arn);
      ("credentialArn", option_to_yojson credential_arn_to_yojson x.credential_arn);
      ( "ecrRepositoryPrefix",
        Some (pull_through_cache_rule_repository_prefix_to_yojson x.ecr_repository_prefix) );
      ("registryId", option_to_yojson registry_id_to_yojson x.registry_id);
    ]

let image_digest_to_yojson = string_to_yojson
let image_tag_to_yojson = string_to_yojson

let image_identifier_to_yojson (x : image_identifier) =
  assoc_to_yojson
    [
      ("imageTag", option_to_yojson image_tag_to_yojson x.image_tag);
      ("imageDigest", option_to_yojson image_digest_to_yojson x.image_digest);
    ]

let target_storage_class_to_yojson (x : target_storage_class) =
  match x with
  | ARCHIVE -> `String "ARCHIVE"
  | STANDARD -> `String "STANDARD"
  | Unknown_value v -> `String v

let update_image_storage_class_request_to_yojson (x : update_image_storage_class_request) =
  assoc_to_yojson
    [
      ("targetStorageClass", Some (target_storage_class_to_yojson x.target_storage_class));
      ("imageId", Some (image_identifier_to_yojson x.image_id));
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
      ("registryId", option_to_yojson registry_id_to_yojson x.registry_id);
    ]

let arn_to_yojson = string_to_yojson
let tag_key_list_to_yojson tree = list_to_yojson tag_key_to_yojson tree

let untag_resource_request_to_yojson (x : untag_resource_request) =
  assoc_to_yojson
    [
      ("tagKeys", Some (tag_key_list_to_yojson x.tag_keys));
      ("resourceArn", Some (arn_to_yojson x.resource_arn));
    ]

let tag_status_to_yojson (x : tag_status) =
  match x with
  | ANY -> `String "ANY"
  | UNTAGGED -> `String "UNTAGGED"
  | TAGGED -> `String "TAGGED"
  | Unknown_value v -> `String v

let tag_resource_request_to_yojson (x : tag_resource_request) =
  assoc_to_yojson
    [
      ("tags", Some (tag_list_to_yojson x.tags));
      ("resourceArn", Some (arn_to_yojson x.resource_arn));
    ]

let subject_identifier_to_yojson (x : subject_identifier) =
  assoc_to_yojson [ ("imageDigest", Some (image_digest_to_yojson x.image_digest)) ]

let lifecycle_policy_text_to_yojson = string_to_yojson

let start_lifecycle_policy_preview_request_to_yojson (x : start_lifecycle_policy_preview_request) =
  assoc_to_yojson
    [
      ( "lifecyclePolicyText",
        option_to_yojson lifecycle_policy_text_to_yojson x.lifecycle_policy_text );
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
      ("registryId", option_to_yojson registry_id_to_yojson x.registry_id);
    ]

let start_image_scan_request_to_yojson (x : start_image_scan_request) =
  assoc_to_yojson
    [
      ("imageId", Some (image_identifier_to_yojson x.image_id));
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
      ("registryId", option_to_yojson registry_id_to_yojson x.registry_id);
    ]

let signing_profile_arn_to_yojson = string_to_yojson
let signing_repository_filter_value_to_yojson = string_to_yojson

let signing_repository_filter_type_to_yojson (x : signing_repository_filter_type) =
  match x with WILDCARD_MATCH -> `String "WILDCARD_MATCH" | Unknown_value v -> `String v

let signing_repository_filter_to_yojson (x : signing_repository_filter) =
  assoc_to_yojson
    [
      ("filterType", Some (signing_repository_filter_type_to_yojson x.filter_type));
      ("filter", Some (signing_repository_filter_value_to_yojson x.filter));
    ]

let signing_repository_filter_list_to_yojson tree =
  list_to_yojson signing_repository_filter_to_yojson tree

let signing_rule_to_yojson (x : signing_rule) =
  assoc_to_yojson
    [
      ( "repositoryFilters",
        option_to_yojson signing_repository_filter_list_to_yojson x.repository_filters );
      ("signingProfileArn", Some (signing_profile_arn_to_yojson x.signing_profile_arn));
    ]

let signing_rule_list_to_yojson tree = list_to_yojson signing_rule_to_yojson tree

let signing_configuration_to_yojson (x : signing_configuration) =
  assoc_to_yojson [ ("rules", Some (signing_rule_list_to_yojson x.rules)) ]

let force_flag_to_yojson = bool_to_yojson

let set_repository_policy_request_to_yojson (x : set_repository_policy_request) =
  assoc_to_yojson
    [
      ("force", option_to_yojson force_flag_to_yojson x.force);
      ("policyText", Some (repository_policy_text_to_yojson x.policy_text));
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
      ("registryId", option_to_yojson registry_id_to_yojson x.registry_id);
    ]

let scanning_repository_filter_value_to_yojson = string_to_yojson

let scanning_repository_filter_type_to_yojson (x : scanning_repository_filter_type) =
  match x with WILDCARD -> `String "WILDCARD" | Unknown_value v -> `String v

let scanning_repository_filter_to_yojson (x : scanning_repository_filter) =
  assoc_to_yojson
    [
      ("filterType", Some (scanning_repository_filter_type_to_yojson x.filter_type));
      ("filter", Some (scanning_repository_filter_value_to_yojson x.filter));
    ]

let scanning_repository_filter_list_to_yojson tree =
  list_to_yojson scanning_repository_filter_to_yojson tree

let scanning_configuration_repository_name_list_to_yojson tree =
  list_to_yojson repository_name_to_yojson tree

let scan_type_to_yojson (x : scan_type) =
  match x with
  | ENHANCED -> `String "ENHANCED"
  | BASIC -> `String "BASIC"
  | Unknown_value v -> `String v

let scan_on_push_flag_to_yojson = bool_to_yojson

let scan_frequency_to_yojson (x : scan_frequency) =
  match x with
  | MANUAL -> `String "MANUAL"
  | CONTINUOUS_SCAN -> `String "CONTINUOUS_SCAN"
  | SCAN_ON_PUSH -> `String "SCAN_ON_PUSH"
  | Unknown_value v -> `String v

let repository_name_list_to_yojson tree = list_to_yojson repository_name_to_yojson tree

let image_scanning_configuration_to_yojson (x : image_scanning_configuration) =
  assoc_to_yojson [ ("scanOnPush", option_to_yojson scan_on_push_flag_to_yojson x.scan_on_push) ]

let kms_key_to_yojson = string_to_yojson

let encryption_configuration_to_yojson (x : encryption_configuration) =
  assoc_to_yojson
    [
      ("kmsKey", option_to_yojson kms_key_to_yojson x.kms_key);
      ("encryptionType", Some (encryption_type_to_yojson x.encryption_type));
    ]

let repository_filter_value_to_yojson = string_to_yojson

let repository_filter_type_to_yojson (x : repository_filter_type) =
  match x with PREFIX_MATCH -> `String "PREFIX_MATCH" | Unknown_value v -> `String v

let repository_filter_to_yojson (x : repository_filter) =
  assoc_to_yojson
    [
      ("filterType", Some (repository_filter_type_to_yojson x.filter_type));
      ("filter", Some (repository_filter_value_to_yojson x.filter));
    ]

let repository_filter_list_to_yojson tree = list_to_yojson repository_filter_to_yojson tree
let region_to_yojson = string_to_yojson

let replication_destination_to_yojson (x : replication_destination) =
  assoc_to_yojson
    [
      ("registryId", Some (registry_id_to_yojson x.registry_id));
      ("region", Some (region_to_yojson x.region));
    ]

let replication_destination_list_to_yojson tree =
  list_to_yojson replication_destination_to_yojson tree

let replication_rule_to_yojson (x : replication_rule) =
  assoc_to_yojson
    [
      ("repositoryFilters", option_to_yojson repository_filter_list_to_yojson x.repository_filters);
      ("destinations", Some (replication_destination_list_to_yojson x.destinations));
    ]

let replication_rule_list_to_yojson tree = list_to_yojson replication_rule_to_yojson tree

let replication_configuration_to_yojson (x : replication_configuration) =
  assoc_to_yojson [ ("rules", Some (replication_rule_list_to_yojson x.rules)) ]

let registry_scanning_rule_to_yojson (x : registry_scanning_rule) =
  assoc_to_yojson
    [
      ("repositoryFilters", Some (scanning_repository_filter_list_to_yojson x.repository_filters));
      ("scanFrequency", Some (scan_frequency_to_yojson x.scan_frequency));
    ]

let registry_scanning_rule_list_to_yojson tree =
  list_to_yojson registry_scanning_rule_to_yojson tree

let registry_policy_text_to_yojson = string_to_yojson
let principal_arn_to_yojson = string_to_yojson

let register_pull_time_update_exclusion_request_to_yojson
    (x : register_pull_time_update_exclusion_request) =
  assoc_to_yojson [ ("principalArn", Some (principal_arn_to_yojson x.principal_arn)) ]

let put_signing_configuration_request_to_yojson (x : put_signing_configuration_request) =
  assoc_to_yojson
    [ ("signingConfiguration", Some (signing_configuration_to_yojson x.signing_configuration)) ]

let put_replication_configuration_request_to_yojson (x : put_replication_configuration_request) =
  assoc_to_yojson
    [
      ( "replicationConfiguration",
        Some (replication_configuration_to_yojson x.replication_configuration) );
    ]

let put_registry_scanning_configuration_request_to_yojson
    (x : put_registry_scanning_configuration_request) =
  assoc_to_yojson
    [
      ("rules", option_to_yojson registry_scanning_rule_list_to_yojson x.rules);
      ("scanType", option_to_yojson scan_type_to_yojson x.scan_type);
    ]

let put_registry_policy_request_to_yojson (x : put_registry_policy_request) =
  assoc_to_yojson [ ("policyText", Some (registry_policy_text_to_yojson x.policy_text)) ]

let put_lifecycle_policy_request_to_yojson (x : put_lifecycle_policy_request) =
  assoc_to_yojson
    [
      ("lifecyclePolicyText", Some (lifecycle_policy_text_to_yojson x.lifecycle_policy_text));
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
      ("registryId", option_to_yojson registry_id_to_yojson x.registry_id);
    ]

let put_image_tag_mutability_request_to_yojson (x : put_image_tag_mutability_request) =
  assoc_to_yojson
    [
      ( "imageTagMutabilityExclusionFilters",
        option_to_yojson image_tag_mutability_exclusion_filters_to_yojson
          x.image_tag_mutability_exclusion_filters );
      ("imageTagMutability", Some (image_tag_mutability_to_yojson x.image_tag_mutability));
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
      ("registryId", option_to_yojson registry_id_to_yojson x.registry_id);
    ]

let put_image_scanning_configuration_request_to_yojson
    (x : put_image_scanning_configuration_request) =
  assoc_to_yojson
    [
      ( "imageScanningConfiguration",
        Some (image_scanning_configuration_to_yojson x.image_scanning_configuration) );
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
      ("registryId", option_to_yojson registry_id_to_yojson x.registry_id);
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
      ("registryId", option_to_yojson registry_id_to_yojson x.registry_id);
    ]

let account_setting_name_to_yojson = string_to_yojson
let account_setting_value_to_yojson = string_to_yojson

let put_account_setting_request_to_yojson (x : put_account_setting_request) =
  assoc_to_yojson
    [
      ("value", Some (account_setting_value_to_yojson x.value));
      ("name", Some (account_setting_name_to_yojson x.name));
    ]

let pull_through_cache_rule_repository_prefix_list_to_yojson tree =
  list_to_yojson pull_through_cache_rule_repository_prefix_to_yojson tree

let prefix_list_to_yojson tree = list_to_yojson prefix_to_yojson tree
let next_token_to_yojson = string_to_yojson
let media_type_list_to_yojson tree = list_to_yojson media_type_to_yojson tree
let max_results_to_yojson = int_to_yojson

let list_tags_for_resource_request_to_yojson (x : list_tags_for_resource_request) =
  assoc_to_yojson [ ("resourceArn", Some (arn_to_yojson x.resource_arn)) ]

let list_pull_time_update_exclusions_request_to_yojson
    (x : list_pull_time_update_exclusions_request) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
    ]

let image_identifier_list_to_yojson tree = list_to_yojson image_identifier_to_yojson tree

let image_status_filter_to_yojson (x : image_status_filter) =
  match x with
  | ANY -> `String "ANY"
  | ACTIVATING -> `String "ACTIVATING"
  | ARCHIVED -> `String "ARCHIVED"
  | ACTIVE -> `String "ACTIVE"
  | Unknown_value v -> `String v

let list_images_filter_to_yojson (x : list_images_filter) =
  assoc_to_yojson
    [
      ("imageStatus", option_to_yojson image_status_filter_to_yojson x.image_status);
      ("tagStatus", option_to_yojson tag_status_to_yojson x.tag_status);
    ]

let list_images_request_to_yojson (x : list_images_request) =
  assoc_to_yojson
    [
      ("filter", option_to_yojson list_images_filter_to_yojson x.filter);
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
      ("registryId", option_to_yojson registry_id_to_yojson x.registry_id);
    ]

let artifact_type_to_yojson = string_to_yojson
let artifact_type_list_to_yojson tree = list_to_yojson artifact_type_to_yojson tree

let artifact_status_filter_to_yojson (x : artifact_status_filter) =
  match x with
  | ANY -> `String "ANY"
  | ACTIVATING -> `String "ACTIVATING"
  | ARCHIVED -> `String "ARCHIVED"
  | ACTIVE -> `String "ACTIVE"
  | Unknown_value v -> `String v

let list_image_referrers_filter_to_yojson (x : list_image_referrers_filter) =
  assoc_to_yojson
    [
      ("artifactStatus", option_to_yojson artifact_status_filter_to_yojson x.artifact_status);
      ("artifactTypes", option_to_yojson artifact_type_list_to_yojson x.artifact_types);
    ]

let fifty_max_results_to_yojson = int_to_yojson

let list_image_referrers_request_to_yojson (x : list_image_referrers_request) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson fifty_max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("filter", option_to_yojson list_image_referrers_filter_to_yojson x.filter);
      ("subjectId", Some (subject_identifier_to_yojson x.subject_id));
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
      ("registryId", option_to_yojson registry_id_to_yojson x.registry_id);
    ]

let lifecycle_preview_max_results_to_yojson = int_to_yojson

let lifecycle_policy_preview_filter_to_yojson (x : lifecycle_policy_preview_filter) =
  assoc_to_yojson [ ("tagStatus", option_to_yojson tag_status_to_yojson x.tag_status) ]

let layer_digest_to_yojson = string_to_yojson
let batched_operation_layer_digest_to_yojson = string_to_yojson
let layer_digest_list_to_yojson tree = list_to_yojson layer_digest_to_yojson tree

let initiate_layer_upload_request_to_yojson (x : initiate_layer_upload_request) =
  assoc_to_yojson
    [
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
      ("registryId", option_to_yojson registry_id_to_yojson x.registry_id);
    ]

let get_signing_configuration_request_to_yojson = unit_to_yojson

let get_repository_policy_request_to_yojson (x : get_repository_policy_request) =
  assoc_to_yojson
    [
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
      ("registryId", option_to_yojson registry_id_to_yojson x.registry_id);
    ]

let get_registry_scanning_configuration_request_to_yojson = unit_to_yojson
let get_registry_policy_request_to_yojson = unit_to_yojson

let get_lifecycle_policy_request_to_yojson (x : get_lifecycle_policy_request) =
  assoc_to_yojson
    [
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
      ("registryId", option_to_yojson registry_id_to_yojson x.registry_id);
    ]

let get_lifecycle_policy_preview_request_to_yojson (x : get_lifecycle_policy_preview_request) =
  assoc_to_yojson
    [
      ("filter", option_to_yojson lifecycle_policy_preview_filter_to_yojson x.filter);
      ("maxResults", option_to_yojson lifecycle_preview_max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("imageIds", option_to_yojson image_identifier_list_to_yojson x.image_ids);
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
      ("registryId", option_to_yojson registry_id_to_yojson x.registry_id);
    ]

let get_download_url_for_layer_request_to_yojson (x : get_download_url_for_layer_request) =
  assoc_to_yojson
    [
      ("layerDigest", Some (layer_digest_to_yojson x.layer_digest));
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
      ("registryId", option_to_yojson registry_id_to_yojson x.registry_id);
    ]

let get_authorization_token_registry_id_list_to_yojson tree =
  list_to_yojson registry_id_to_yojson tree

let get_authorization_token_request_to_yojson (x : get_authorization_token_request) =
  assoc_to_yojson
    [
      ( "registryIds",
        option_to_yojson get_authorization_token_registry_id_list_to_yojson x.registry_ids );
    ]

let get_account_setting_request_to_yojson (x : get_account_setting_request) =
  assoc_to_yojson [ ("name", Some (account_setting_name_to_yojson x.name)) ]

let describe_repository_creation_templates_request_to_yojson
    (x : describe_repository_creation_templates_request) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("prefixes", option_to_yojson prefix_list_to_yojson x.prefixes);
    ]

let describe_repositories_request_to_yojson (x : describe_repositories_request) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("repositoryNames", option_to_yojson repository_name_list_to_yojson x.repository_names);
      ("registryId", option_to_yojson registry_id_to_yojson x.registry_id);
    ]

let describe_registry_request_to_yojson = unit_to_yojson

let describe_pull_through_cache_rules_request_to_yojson
    (x : describe_pull_through_cache_rules_request) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ( "ecrRepositoryPrefixes",
        option_to_yojson pull_through_cache_rule_repository_prefix_list_to_yojson
          x.ecr_repository_prefixes );
      ("registryId", option_to_yojson registry_id_to_yojson x.registry_id);
    ]

let describe_images_filter_to_yojson (x : describe_images_filter) =
  assoc_to_yojson
    [
      ("imageStatus", option_to_yojson image_status_filter_to_yojson x.image_status);
      ("tagStatus", option_to_yojson tag_status_to_yojson x.tag_status);
    ]

let describe_images_request_to_yojson (x : describe_images_request) =
  assoc_to_yojson
    [
      ("filter", option_to_yojson describe_images_filter_to_yojson x.filter);
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("imageIds", option_to_yojson image_identifier_list_to_yojson x.image_ids);
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
      ("registryId", option_to_yojson registry_id_to_yojson x.registry_id);
    ]

let describe_image_signing_status_request_to_yojson (x : describe_image_signing_status_request) =
  assoc_to_yojson
    [
      ("registryId", option_to_yojson registry_id_to_yojson x.registry_id);
      ("imageId", Some (image_identifier_to_yojson x.image_id));
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
    ]

let describe_image_scan_findings_request_to_yojson (x : describe_image_scan_findings_request) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("imageId", Some (image_identifier_to_yojson x.image_id));
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
      ("registryId", option_to_yojson registry_id_to_yojson x.registry_id);
    ]

let describe_image_replication_status_request_to_yojson
    (x : describe_image_replication_status_request) =
  assoc_to_yojson
    [
      ("registryId", option_to_yojson registry_id_to_yojson x.registry_id);
      ("imageId", Some (image_identifier_to_yojson x.image_id));
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
    ]

let deregister_pull_time_update_exclusion_request_to_yojson
    (x : deregister_pull_time_update_exclusion_request) =
  assoc_to_yojson [ ("principalArn", Some (principal_arn_to_yojson x.principal_arn)) ]

let delete_signing_configuration_request_to_yojson = unit_to_yojson

let delete_repository_request_to_yojson (x : delete_repository_request) =
  assoc_to_yojson
    [
      ("force", option_to_yojson force_flag_to_yojson x.force);
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
      ("registryId", option_to_yojson registry_id_to_yojson x.registry_id);
    ]

let delete_repository_policy_request_to_yojson (x : delete_repository_policy_request) =
  assoc_to_yojson
    [
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
      ("registryId", option_to_yojson registry_id_to_yojson x.registry_id);
    ]

let delete_repository_creation_template_request_to_yojson
    (x : delete_repository_creation_template_request) =
  assoc_to_yojson [ ("prefix", Some (prefix_to_yojson x.prefix)) ]

let delete_registry_policy_request_to_yojson = unit_to_yojson

let delete_pull_through_cache_rule_request_to_yojson (x : delete_pull_through_cache_rule_request) =
  assoc_to_yojson
    [
      ("registryId", option_to_yojson registry_id_to_yojson x.registry_id);
      ( "ecrRepositoryPrefix",
        Some (pull_through_cache_rule_repository_prefix_to_yojson x.ecr_repository_prefix) );
    ]

let delete_lifecycle_policy_request_to_yojson (x : delete_lifecycle_policy_request) =
  assoc_to_yojson
    [
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
      ("registryId", option_to_yojson registry_id_to_yojson x.registry_id);
    ]

let create_repository_request_to_yojson (x : create_repository_request) =
  assoc_to_yojson
    [
      ( "encryptionConfiguration",
        option_to_yojson encryption_configuration_to_yojson x.encryption_configuration );
      ( "imageScanningConfiguration",
        option_to_yojson image_scanning_configuration_to_yojson x.image_scanning_configuration );
      ( "imageTagMutabilityExclusionFilters",
        option_to_yojson image_tag_mutability_exclusion_filters_to_yojson
          x.image_tag_mutability_exclusion_filters );
      ("imageTagMutability", option_to_yojson image_tag_mutability_to_yojson x.image_tag_mutability);
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
      ("registryId", option_to_yojson registry_id_to_yojson x.registry_id);
    ]

let create_repository_creation_template_request_to_yojson
    (x : create_repository_creation_template_request) =
  assoc_to_yojson
    [
      ("customRoleArn", option_to_yojson custom_role_arn_to_yojson x.custom_role_arn);
      ("appliedFor", Some (rct_applied_for_list_to_yojson x.applied_for));
      ( "lifecyclePolicy",
        option_to_yojson lifecycle_policy_text_for_repository_creation_template_to_yojson
          x.lifecycle_policy );
      ("repositoryPolicy", option_to_yojson repository_policy_text_to_yojson x.repository_policy);
      ( "imageTagMutabilityExclusionFilters",
        option_to_yojson image_tag_mutability_exclusion_filters_to_yojson
          x.image_tag_mutability_exclusion_filters );
      ("imageTagMutability", option_to_yojson image_tag_mutability_to_yojson x.image_tag_mutability);
      ("resourceTags", option_to_yojson tag_list_to_yojson x.resource_tags);
      ( "encryptionConfiguration",
        option_to_yojson encryption_configuration_for_repository_creation_template_to_yojson
          x.encryption_configuration );
      ("description", option_to_yojson repository_template_description_to_yojson x.description);
      ("prefix", Some (prefix_to_yojson x.prefix));
    ]

let create_pull_through_cache_rule_request_to_yojson (x : create_pull_through_cache_rule_request) =
  assoc_to_yojson
    [
      ( "upstreamRepositoryPrefix",
        option_to_yojson pull_through_cache_rule_repository_prefix_to_yojson
          x.upstream_repository_prefix );
      ("customRoleArn", option_to_yojson custom_role_arn_to_yojson x.custom_role_arn);
      ("credentialArn", option_to_yojson credential_arn_to_yojson x.credential_arn);
      ("upstreamRegistry", option_to_yojson upstream_registry_to_yojson x.upstream_registry);
      ("registryId", option_to_yojson registry_id_to_yojson x.registry_id);
      ("upstreamRegistryUrl", Some (url_to_yojson x.upstream_registry_url));
      ( "ecrRepositoryPrefix",
        Some (pull_through_cache_rule_repository_prefix_to_yojson x.ecr_repository_prefix) );
    ]

let complete_layer_upload_request_to_yojson (x : complete_layer_upload_request) =
  assoc_to_yojson
    [
      ("layerDigests", Some (layer_digest_list_to_yojson x.layer_digests));
      ("uploadId", Some (upload_id_to_yojson x.upload_id));
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
      ("registryId", option_to_yojson registry_id_to_yojson x.registry_id);
    ]

let batched_operation_layer_digest_list_to_yojson tree =
  list_to_yojson batched_operation_layer_digest_to_yojson tree

let batch_get_repository_scanning_configuration_request_to_yojson
    (x : batch_get_repository_scanning_configuration_request) =
  assoc_to_yojson
    [
      ( "repositoryNames",
        Some (scanning_configuration_repository_name_list_to_yojson x.repository_names) );
    ]

let batch_get_image_request_to_yojson (x : batch_get_image_request) =
  assoc_to_yojson
    [
      ("acceptedMediaTypes", option_to_yojson media_type_list_to_yojson x.accepted_media_types);
      ("imageIds", Some (image_identifier_list_to_yojson x.image_ids));
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
      ("registryId", option_to_yojson registry_id_to_yojson x.registry_id);
    ]

let batch_delete_image_request_to_yojson (x : batch_delete_image_request) =
  assoc_to_yojson
    [
      ("imageIds", Some (image_identifier_list_to_yojson x.image_ids));
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
      ("registryId", option_to_yojson registry_id_to_yojson x.registry_id);
    ]

let batch_check_layer_availability_request_to_yojson (x : batch_check_layer_availability_request) =
  assoc_to_yojson
    [
      ("layerDigests", Some (batched_operation_layer_digest_list_to_yojson x.layer_digests));
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
      ("registryId", option_to_yojson registry_id_to_yojson x.registry_id);
    ]
