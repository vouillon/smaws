open Smaws_Lib.Json.SerializeHelpers
open Types

let saml_user_attribute_to_yojson = string_to_yojson
let saml_metadata_to_yojson = string_to_yojson
let saml_group_attribute_to_yojson = string_to_yojson
let open_search_serverless_entity_id_to_yojson = string_to_yojson
let iam_federation_user_attribute_to_yojson = string_to_yojson
let iam_federation_group_attribute_to_yojson = string_to_yojson
let vpc_id_to_yojson = string_to_yojson
let vpc_endpoint_id_to_yojson = string_to_yojson
let vpc_endpoint_name_to_yojson = string_to_yojson

let vpc_endpoint_status_to_yojson (x : vpc_endpoint_status) =
  match x with
  | PENDING -> `String "PENDING"
  | DELETING -> `String "DELETING"
  | ACTIVE -> `String "ACTIVE"
  | FAILED -> `String "FAILED"
  | Unknown_value v -> `String v

let vpc_endpoint_ids_to_yojson tree = list_to_yojson vpc_endpoint_id_to_yojson tree

let vpc_endpoint_filters_to_yojson (x : vpc_endpoint_filters) =
  assoc_to_yojson [ ("status", option_to_yojson vpc_endpoint_status_to_yojson x.status) ]

let subnet_id_to_yojson = string_to_yojson
let subnet_ids_to_yojson tree = list_to_yojson subnet_id_to_yojson tree
let security_group_id_to_yojson = string_to_yojson
let security_group_ids_to_yojson tree = list_to_yojson security_group_id_to_yojson tree

let list_vpc_endpoints_request_to_yojson (x : list_vpc_endpoints_request) =
  assoc_to_yojson
    [
      ( "maxResults",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.max_results );
      ( "nextToken",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.next_token );
      ("vpcEndpointFilters", option_to_yojson vpc_endpoint_filters_to_yojson x.vpc_endpoint_filters);
    ]

let client_token_to_yojson = string_to_yojson

let delete_vpc_endpoint_request_to_yojson (x : delete_vpc_endpoint_request) =
  assoc_to_yojson
    [
      ( "clientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("id", Some (vpc_endpoint_id_to_yojson x.id));
    ]

let create_vpc_endpoint_request_to_yojson (x : create_vpc_endpoint_request) =
  assoc_to_yojson
    [
      ( "clientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("securityGroupIds", option_to_yojson security_group_ids_to_yojson x.security_group_ids);
      ("subnetIds", Some (subnet_ids_to_yojson x.subnet_ids));
      ("vpcId", Some (vpc_id_to_yojson x.vpc_id));
      ("name", Some (vpc_endpoint_name_to_yojson x.name));
    ]

let serverless_vector_acceleration_status_to_yojson (x : serverless_vector_acceleration_status) =
  match x with
  | ENABLED -> `String "ENABLED"
  | DISABLED -> `String "DISABLED"
  | ALLOWED -> `String "ALLOWED"
  | Unknown_value v -> `String v

let vector_options_to_yojson (x : vector_options) =
  assoc_to_yojson
    [
      ( "ServerlessVectorAcceleration",
        Some (serverless_vector_acceleration_status_to_yojson x.serverless_vector_acceleration) );
    ]

let update_vpc_endpoint_request_to_yojson (x : update_vpc_endpoint_request) =
  assoc_to_yojson
    [
      ( "clientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ( "removeSecurityGroupIds",
        option_to_yojson security_group_ids_to_yojson x.remove_security_group_ids );
      ("addSecurityGroupIds", option_to_yojson security_group_ids_to_yojson x.add_security_group_ids);
      ("removeSubnetIds", option_to_yojson subnet_ids_to_yojson x.remove_subnet_ids);
      ("addSubnetIds", option_to_yojson subnet_ids_to_yojson x.add_subnet_ids);
      ("id", Some (vpc_endpoint_id_to_yojson x.id));
    ]

let security_policy_type_to_yojson (x : security_policy_type) =
  match x with
  | Encryption -> `String "encryption"
  | Network -> `String "network"
  | Unknown_value v -> `String v

let policy_name_to_yojson = string_to_yojson
let policy_version_to_yojson = string_to_yojson
let policy_description_to_yojson = string_to_yojson
let policy_document_to_yojson = string_to_yojson

let update_security_policy_request_to_yojson (x : update_security_policy_request) =
  assoc_to_yojson
    [
      ( "clientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("policy", option_to_yojson policy_document_to_yojson x.policy);
      ("description", option_to_yojson policy_description_to_yojson x.description);
      ("policyVersion", Some (policy_version_to_yojson x.policy_version));
      ("name", Some (policy_name_to_yojson x.name));
      ("type", Some (security_policy_type_to_yojson x.type_));
    ]

let security_config_id_to_yojson = string_to_yojson

let security_config_type_to_yojson (x : security_config_type) =
  match x with
  | Saml -> `String "saml"
  | Iamidentitycenter -> `String "iamidentitycenter"
  | Iamfederation -> `String "iamfederation"
  | Unknown_value v -> `String v

let config_description_to_yojson = string_to_yojson

let saml_config_options_to_yojson (x : saml_config_options) =
  assoc_to_yojson
    [
      ( "sessionTimeout",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.session_timeout
      );
      ( "openSearchServerlessEntityId",
        option_to_yojson open_search_serverless_entity_id_to_yojson
          x.open_search_serverless_entity_id );
      ("groupAttribute", option_to_yojson saml_group_attribute_to_yojson x.group_attribute);
      ("userAttribute", option_to_yojson saml_user_attribute_to_yojson x.user_attribute);
      ("metadata", Some (saml_metadata_to_yojson x.metadata));
    ]

let iam_identity_center_instance_arn_to_yojson = string_to_yojson

let iam_identity_center_user_attribute_to_yojson (x : iam_identity_center_user_attribute) =
  match x with
  | UserId -> `String "UserId"
  | UserName -> `String "UserName"
  | Email -> `String "Email"
  | Unknown_value v -> `String v

let iam_identity_center_group_attribute_to_yojson (x : iam_identity_center_group_attribute) =
  match x with
  | GroupId -> `String "GroupId"
  | GroupName -> `String "GroupName"
  | Unknown_value v -> `String v

let iam_federation_config_options_to_yojson (x : iam_federation_config_options) =
  assoc_to_yojson
    [
      ("userAttribute", option_to_yojson iam_federation_user_attribute_to_yojson x.user_attribute);
      ("groupAttribute", option_to_yojson iam_federation_group_attribute_to_yojson x.group_attribute);
    ]

let update_iam_identity_center_config_options_to_yojson
    (x : update_iam_identity_center_config_options) =
  assoc_to_yojson
    [
      ( "groupAttribute",
        option_to_yojson iam_identity_center_group_attribute_to_yojson x.group_attribute );
      ( "userAttribute",
        option_to_yojson iam_identity_center_user_attribute_to_yojson x.user_attribute );
    ]

let update_security_config_request_to_yojson (x : update_security_config_request) =
  assoc_to_yojson
    [
      ( "clientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ( "iamFederationOptions",
        option_to_yojson iam_federation_config_options_to_yojson x.iam_federation_options );
      ( "iamIdentityCenterOptionsUpdates",
        option_to_yojson update_iam_identity_center_config_options_to_yojson
          x.iam_identity_center_options_updates );
      ("samlOptions", option_to_yojson saml_config_options_to_yojson x.saml_options);
      ("description", option_to_yojson config_description_to_yojson x.description);
      ("configVersion", Some (policy_version_to_yojson x.config_version));
      ("id", Some (security_config_id_to_yojson x.id));
    ]

let lifecycle_policy_type_to_yojson (x : lifecycle_policy_type) =
  match x with Retention -> `String "retention" | Unknown_value v -> `String v

let update_lifecycle_policy_request_to_yojson (x : update_lifecycle_policy_request) =
  assoc_to_yojson
    [
      ( "clientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("policy", option_to_yojson policy_document_to_yojson x.policy);
      ("description", option_to_yojson policy_description_to_yojson x.description);
      ("policyVersion", Some (policy_version_to_yojson x.policy_version));
      ("name", Some (policy_name_to_yojson x.name));
      ("type", Some (lifecycle_policy_type_to_yojson x.type_));
    ]

let collection_id_to_yojson = string_to_yojson
let index_name_to_yojson = string_to_yojson
let index_schema_to_yojson = json_to_yojson

let update_index_request_to_yojson (x : update_index_request) =
  assoc_to_yojson
    [
      ("indexSchema", option_to_yojson index_schema_to_yojson x.index_schema);
      ("indexName", Some (index_name_to_yojson x.index_name));
      ("id", Some (collection_id_to_yojson x.id));
    ]

let collection_name_to_yojson = string_to_yojson

let collection_status_to_yojson (x : collection_status) =
  match x with
  | CREATING -> `String "CREATING"
  | UPDATING -> `String "UPDATING"
  | DELETING -> `String "DELETING"
  | ACTIVE -> `String "ACTIVE"
  | FAILED -> `String "FAILED"
  | UPDATE_FAILED -> `String "UPDATE_FAILED"
  | Unknown_value v -> `String v

let collection_type_to_yojson (x : collection_type) =
  match x with
  | SEARCH -> `String "SEARCH"
  | TIMESERIES -> `String "TIMESERIES"
  | VECTORSEARCH -> `String "VECTORSEARCH"
  | Unknown_value v -> `String v

let deletion_protection_to_yojson (x : deletion_protection) =
  match x with
  | ENABLED -> `String "ENABLED"
  | DISABLED -> `String "DISABLED"
  | Unknown_value v -> `String v

let update_collection_request_to_yojson (x : update_collection_request) =
  assoc_to_yojson
    [
      ( "clientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("deletionProtection", option_to_yojson deletion_protection_to_yojson x.deletion_protection);
      ("vectorOptions", option_to_yojson vector_options_to_yojson x.vector_options);
      ( "description",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.description );
      ("id", Some (collection_id_to_yojson x.id));
    ]

let collection_group_id_to_yojson = string_to_yojson
let collection_group_name_to_yojson = string_to_yojson
let collection_group_max_indexing_capacity_value_to_yojson = float_to_yojson
let collection_group_max_search_capacity_value_to_yojson = float_to_yojson
let collection_group_min_indexing_capacity_value_to_yojson = float_to_yojson
let collection_group_min_search_capacity_value_to_yojson = float_to_yojson

let collection_group_capacity_limits_to_yojson (x : collection_group_capacity_limits) =
  assoc_to_yojson
    [
      ( "minSearchCapacityInOCU",
        option_to_yojson collection_group_min_search_capacity_value_to_yojson
          x.min_search_capacity_in_oc_u );
      ( "minIndexingCapacityInOCU",
        option_to_yojson collection_group_min_indexing_capacity_value_to_yojson
          x.min_indexing_capacity_in_oc_u );
      ( "maxSearchCapacityInOCU",
        option_to_yojson collection_group_max_search_capacity_value_to_yojson
          x.max_search_capacity_in_oc_u );
      ( "maxIndexingCapacityInOCU",
        option_to_yojson collection_group_max_indexing_capacity_value_to_yojson
          x.max_indexing_capacity_in_oc_u );
    ]

let serverless_generation_to_yojson (x : serverless_generation) =
  match x with
  | CLASSIC -> `String "CLASSIC"
  | NEXTGEN -> `String "NEXTGEN"
  | Unknown_value v -> `String v

let update_collection_group_request_to_yojson (x : update_collection_group_request) =
  assoc_to_yojson
    [
      ( "clientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ( "capacityLimits",
        option_to_yojson collection_group_capacity_limits_to_yojson x.capacity_limits );
      ( "description",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.description );
      ("id", Some (collection_group_id_to_yojson x.id));
    ]

let indexing_capacity_value_to_yojson = int_to_yojson
let search_capacity_value_to_yojson = int_to_yojson

let capacity_limits_to_yojson (x : capacity_limits) =
  assoc_to_yojson
    [
      ( "maxSearchCapacityInOCU",
        option_to_yojson search_capacity_value_to_yojson x.max_search_capacity_in_oc_u );
      ( "maxIndexingCapacityInOCU",
        option_to_yojson indexing_capacity_value_to_yojson x.max_indexing_capacity_in_oc_u );
    ]

let update_account_settings_request_to_yojson (x : update_account_settings_request) =
  assoc_to_yojson
    [ ("capacityLimits", option_to_yojson capacity_limits_to_yojson x.capacity_limits) ]

let access_policy_type_to_yojson (x : access_policy_type) =
  match x with Data -> `String "data" | Unknown_value v -> `String v

let update_access_policy_request_to_yojson (x : update_access_policy_request) =
  assoc_to_yojson
    [
      ( "clientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("policy", option_to_yojson policy_document_to_yojson x.policy);
      ("description", option_to_yojson policy_description_to_yojson x.description);
      ("policyVersion", Some (policy_version_to_yojson x.policy_version));
      ("name", Some (policy_name_to_yojson x.name));
      ("type", Some (access_policy_type_to_yojson x.type_));
    ]

let arn_to_yojson = string_to_yojson
let tag_key_to_yojson = string_to_yojson
let tag_keys_to_yojson tree = list_to_yojson tag_key_to_yojson tree

let untag_resource_request_to_yojson (x : untag_resource_request) =
  assoc_to_yojson
    [
      ("tagKeys", Some (tag_keys_to_yojson x.tag_keys));
      ("resourceArn", Some (arn_to_yojson x.resource_arn));
    ]

let tag_value_to_yojson = string_to_yojson

let tag_to_yojson (x : tag) =
  assoc_to_yojson
    [ ("value", Some (tag_value_to_yojson x.value)); ("key", Some (tag_key_to_yojson x.key)) ]

let tags_to_yojson tree = list_to_yojson tag_to_yojson tree

let tag_resource_request_to_yojson (x : tag_resource_request) =
  assoc_to_yojson
    [ ("tags", Some (tags_to_yojson x.tags)); ("resourceArn", Some (arn_to_yojson x.resource_arn)) ]

let standby_replicas_to_yojson (x : standby_replicas) =
  match x with
  | ENABLED -> `String "ENABLED"
  | DISABLED -> `String "DISABLED"
  | Unknown_value v -> `String v

let resource_to_yojson = string_to_yojson
let resource_filter_to_yojson tree = list_to_yojson resource_to_yojson tree

let list_security_policies_request_to_yojson (x : list_security_policies_request) =
  assoc_to_yojson
    [
      ( "maxResults",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.max_results );
      ( "nextToken",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.next_token );
      ("resource", option_to_yojson resource_filter_to_yojson x.resource);
      ("type", Some (security_policy_type_to_yojson x.type_));
    ]

let delete_security_policy_request_to_yojson (x : delete_security_policy_request) =
  assoc_to_yojson
    [
      ( "clientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("name", Some (policy_name_to_yojson x.name));
      ("type", Some (security_policy_type_to_yojson x.type_));
    ]

let get_security_policy_request_to_yojson (x : get_security_policy_request) =
  assoc_to_yojson
    [
      ("name", Some (policy_name_to_yojson x.name));
      ("type", Some (security_policy_type_to_yojson x.type_));
    ]

let list_security_configs_request_to_yojson (x : list_security_configs_request) =
  assoc_to_yojson
    [
      ( "maxResults",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.max_results );
      ( "nextToken",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.next_token );
      ("type", Some (security_config_type_to_yojson x.type_));
    ]

let delete_security_config_request_to_yojson (x : delete_security_config_request) =
  assoc_to_yojson
    [
      ( "clientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("id", Some (security_config_id_to_yojson x.id));
    ]

let get_security_config_request_to_yojson (x : get_security_config_request) =
  assoc_to_yojson [ ("id", Some (security_config_id_to_yojson x.id)) ]

let config_name_to_yojson = string_to_yojson

let create_iam_identity_center_config_options_to_yojson
    (x : create_iam_identity_center_config_options) =
  assoc_to_yojson
    [
      ( "groupAttribute",
        option_to_yojson iam_identity_center_group_attribute_to_yojson x.group_attribute );
      ( "userAttribute",
        option_to_yojson iam_identity_center_user_attribute_to_yojson x.user_attribute );
      ("instanceArn", Some (iam_identity_center_instance_arn_to_yojson x.instance_arn));
    ]

let create_security_config_request_to_yojson (x : create_security_config_request) =
  assoc_to_yojson
    [
      ( "clientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ( "iamFederationOptions",
        option_to_yojson iam_federation_config_options_to_yojson x.iam_federation_options );
      ( "iamIdentityCenterOptions",
        option_to_yojson create_iam_identity_center_config_options_to_yojson
          x.iam_identity_center_options );
      ("samlOptions", option_to_yojson saml_config_options_to_yojson x.saml_options);
      ("description", option_to_yojson config_description_to_yojson x.description);
      ("name", Some (config_name_to_yojson x.name));
      ("type", Some (security_config_type_to_yojson x.type_));
    ]

let resource_name_to_yojson = string_to_yojson
let lifecycle_resource_to_yojson = string_to_yojson
let lifecycle_resource_filter_to_yojson tree = list_to_yojson lifecycle_resource_to_yojson tree

let list_lifecycle_policies_request_to_yojson (x : list_lifecycle_policies_request) =
  assoc_to_yojson
    [
      ( "maxResults",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.max_results );
      ( "nextToken",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.next_token );
      ("resources", option_to_yojson lifecycle_resource_filter_to_yojson x.resources);
      ("type", Some (lifecycle_policy_type_to_yojson x.type_));
    ]

let delete_lifecycle_policy_request_to_yojson (x : delete_lifecycle_policy_request) =
  assoc_to_yojson
    [
      ( "clientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("name", Some (policy_name_to_yojson x.name));
      ("type", Some (lifecycle_policy_type_to_yojson x.type_));
    ]

let delete_index_request_to_yojson (x : delete_index_request) =
  assoc_to_yojson
    [
      ("indexName", Some (index_name_to_yojson x.index_name));
      ("id", Some (collection_id_to_yojson x.id));
    ]

let get_index_request_to_yojson (x : get_index_request) =
  assoc_to_yojson
    [
      ("indexName", Some (index_name_to_yojson x.index_name));
      ("id", Some (collection_id_to_yojson x.id));
    ]

let create_index_request_to_yojson (x : create_index_request) =
  assoc_to_yojson
    [
      ("indexSchema", option_to_yojson index_schema_to_yojson x.index_schema);
      ("indexName", Some (index_name_to_yojson x.index_name));
      ("id", Some (collection_id_to_yojson x.id));
    ]

let list_collection_groups_request_to_yojson (x : list_collection_groups_request) =
  assoc_to_yojson
    [
      ( "maxResults",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.max_results );
      ( "nextToken",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.next_token );
    ]

let delete_collection_group_request_to_yojson (x : delete_collection_group_request) =
  assoc_to_yojson
    [
      ( "clientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("id", Some (collection_group_id_to_yojson x.id));
    ]

let create_collection_group_request_to_yojson (x : create_collection_group_request) =
  assoc_to_yojson
    [
      ( "clientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("generation", option_to_yojson serverless_generation_to_yojson x.generation);
      ( "capacityLimits",
        option_to_yojson collection_group_capacity_limits_to_yojson x.capacity_limits );
      ("tags", option_to_yojson tags_to_yojson x.tags);
      ( "description",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.description );
      ("standbyReplicas", Some (standby_replicas_to_yojson x.standby_replicas));
      ("name", Some (collection_group_name_to_yojson x.name));
    ]

let collection_filters_to_yojson (x : collection_filters) =
  assoc_to_yojson
    [
      ( "collectionGroupName",
        option_to_yojson collection_group_name_to_yojson x.collection_group_name );
      ("status", option_to_yojson collection_status_to_yojson x.status);
      ("name", option_to_yojson collection_name_to_yojson x.name);
    ]

let list_collections_request_to_yojson (x : list_collections_request) =
  assoc_to_yojson
    [
      ( "maxResults",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.max_results );
      ( "nextToken",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.next_token );
      ("collectionFilters", option_to_yojson collection_filters_to_yojson x.collection_filters);
    ]

let delete_collection_request_to_yojson (x : delete_collection_request) =
  assoc_to_yojson
    [
      ( "clientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("id", Some (collection_id_to_yojson x.id));
    ]

let encryption_config_to_yojson (x : encryption_config) =
  assoc_to_yojson
    [
      ( "kmsKeyArn",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.kms_key_arn );
      ( "aWSOwnedKey",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.boolean__to_yojson x.a_ws_owned_key
      );
    ]

let create_collection_request_to_yojson (x : create_collection_request) =
  assoc_to_yojson
    [
      ( "clientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("deletionProtection", option_to_yojson deletion_protection_to_yojson x.deletion_protection);
      ("encryptionConfig", option_to_yojson encryption_config_to_yojson x.encryption_config);
      ( "collectionGroupName",
        option_to_yojson collection_group_name_to_yojson x.collection_group_name );
      ("vectorOptions", option_to_yojson vector_options_to_yojson x.vector_options);
      ("standbyReplicas", option_to_yojson standby_replicas_to_yojson x.standby_replicas);
      ("tags", option_to_yojson tags_to_yojson x.tags);
      ( "description",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.description );
      ("type", option_to_yojson collection_type_to_yojson x.type_);
      ("name", Some (collection_name_to_yojson x.name));
    ]

let list_access_policies_request_to_yojson (x : list_access_policies_request) =
  assoc_to_yojson
    [
      ( "maxResults",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.max_results );
      ( "nextToken",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.next_token );
      ("resource", option_to_yojson resource_filter_to_yojson x.resource);
      ("type", Some (access_policy_type_to_yojson x.type_));
    ]

let delete_access_policy_request_to_yojson (x : delete_access_policy_request) =
  assoc_to_yojson
    [
      ( "clientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("name", Some (policy_name_to_yojson x.name));
      ("type", Some (access_policy_type_to_yojson x.type_));
    ]

let get_access_policy_request_to_yojson (x : get_access_policy_request) =
  assoc_to_yojson
    [
      ("name", Some (policy_name_to_yojson x.name));
      ("type", Some (access_policy_type_to_yojson x.type_));
    ]

let create_access_policy_request_to_yojson (x : create_access_policy_request) =
  assoc_to_yojson
    [
      ( "clientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("policy", Some (policy_document_to_yojson x.policy));
      ("description", option_to_yojson policy_description_to_yojson x.description);
      ("name", Some (policy_name_to_yojson x.name));
      ("type", Some (access_policy_type_to_yojson x.type_));
    ]

let list_tags_for_resource_request_to_yojson (x : list_tags_for_resource_request) =
  assoc_to_yojson [ ("resourceArn", Some (arn_to_yojson x.resource_arn)) ]

let get_policies_stats_request_to_yojson = unit_to_yojson
let get_account_settings_request_to_yojson = unit_to_yojson

let create_security_policy_request_to_yojson (x : create_security_policy_request) =
  assoc_to_yojson
    [
      ( "clientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("policy", Some (policy_document_to_yojson x.policy));
      ("description", option_to_yojson policy_description_to_yojson x.description);
      ("name", Some (policy_name_to_yojson x.name));
      ("type", Some (security_policy_type_to_yojson x.type_));
    ]

let create_lifecycle_policy_request_to_yojson (x : create_lifecycle_policy_request) =
  assoc_to_yojson
    [
      ( "clientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("policy", Some (policy_document_to_yojson x.policy));
      ("description", option_to_yojson policy_description_to_yojson x.description);
      ("name", Some (policy_name_to_yojson x.name));
      ("type", Some (lifecycle_policy_type_to_yojson x.type_));
    ]

let batch_get_vpc_endpoint_request_to_yojson (x : batch_get_vpc_endpoint_request) =
  assoc_to_yojson [ ("ids", Some (vpc_endpoint_ids_to_yojson x.ids)) ]

let lifecycle_policy_identifier_to_yojson (x : lifecycle_policy_identifier) =
  assoc_to_yojson
    [
      ("name", Some (policy_name_to_yojson x.name));
      ("type", Some (lifecycle_policy_type_to_yojson x.type_));
    ]

let lifecycle_policy_identifiers_to_yojson tree =
  list_to_yojson lifecycle_policy_identifier_to_yojson tree

let batch_get_lifecycle_policy_request_to_yojson (x : batch_get_lifecycle_policy_request) =
  assoc_to_yojson [ ("identifiers", Some (lifecycle_policy_identifiers_to_yojson x.identifiers)) ]

let lifecycle_policy_resource_identifier_to_yojson (x : lifecycle_policy_resource_identifier) =
  assoc_to_yojson
    [
      ("resource", Some (resource_name_to_yojson x.resource));
      ("type", Some (lifecycle_policy_type_to_yojson x.type_));
    ]

let lifecycle_policy_resource_identifiers_to_yojson tree =
  list_to_yojson lifecycle_policy_resource_identifier_to_yojson tree

let batch_get_effective_lifecycle_policy_request_to_yojson
    (x : batch_get_effective_lifecycle_policy_request) =
  assoc_to_yojson
    [
      ( "resourceIdentifiers",
        Some (lifecycle_policy_resource_identifiers_to_yojson x.resource_identifiers) );
    ]

let collection_group_ids_to_yojson tree = list_to_yojson collection_group_id_to_yojson tree
let collection_group_names_to_yojson tree = list_to_yojson collection_group_name_to_yojson tree

let batch_get_collection_group_request_to_yojson (x : batch_get_collection_group_request) =
  assoc_to_yojson
    [
      ("names", option_to_yojson collection_group_names_to_yojson x.names);
      ("ids", option_to_yojson collection_group_ids_to_yojson x.ids);
    ]

let collection_ids_to_yojson tree = list_to_yojson collection_id_to_yojson tree
let collection_names_to_yojson tree = list_to_yojson collection_name_to_yojson tree

let batch_get_collection_request_to_yojson (x : batch_get_collection_request) =
  assoc_to_yojson
    [
      ("names", option_to_yojson collection_names_to_yojson x.names);
      ("ids", option_to_yojson collection_ids_to_yojson x.ids);
    ]
