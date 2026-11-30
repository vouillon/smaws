open Smaws_Lib.Json.SerializeHelpers
open Types

let next_token_to_yojson = string_to_yojson
let alias_to_yojson = string_to_yojson
let policy_store_id_to_yojson = string_to_yojson
let max_results_to_yojson = int_to_yojson

let policy_store_alias_filter_to_yojson (x : policy_store_alias_filter) =
  assoc_to_yojson
    [ ("policyStoreId", option_to_yojson policy_store_id_to_yojson x.policy_store_id) ]

let list_policy_store_aliases_input_to_yojson (x : list_policy_store_aliases_input) =
  assoc_to_yojson
    [
      ("filter", option_to_yojson policy_store_alias_filter_to_yojson x.filter);
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
    ]

let deletion_mode_to_yojson (x : deletion_mode) =
  match x with
  | HARD_DELETE -> `String "HardDelete"
  | SOFT_DELETE -> `String "SoftDelete"
  | Unknown_value v -> `String v

let delete_policy_store_alias_input_to_yojson (x : delete_policy_store_alias_input) =
  assoc_to_yojson
    [
      ("deletionMode", option_to_yojson deletion_mode_to_yojson x.deletion_mode);
      ("aliasName", Some (alias_to_yojson x.alias_name));
    ]

let get_policy_store_alias_input_to_yojson (x : get_policy_store_alias_input) =
  assoc_to_yojson [ ("aliasName", Some (alias_to_yojson x.alias_name)) ]

let create_policy_store_alias_input_to_yojson (x : create_policy_store_alias_input) =
  assoc_to_yojson
    [
      ("policyStoreId", Some (policy_store_id_to_yojson x.policy_store_id));
      ("aliasName", Some (alias_to_yojson x.alias_name));
    ]

let policy_template_id_to_yojson = string_to_yojson
let policy_template_description_to_yojson = string_to_yojson
let policy_template_name_to_yojson = string_to_yojson

let list_policy_templates_input_to_yojson (x : list_policy_templates_input) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("policyStoreId", Some (policy_store_id_to_yojson x.policy_store_id));
    ]

let delete_policy_template_input_to_yojson (x : delete_policy_template_input) =
  assoc_to_yojson
    [
      ("policyTemplateId", Some (policy_template_id_to_yojson x.policy_template_id));
      ("policyStoreId", Some (policy_store_id_to_yojson x.policy_store_id));
    ]

let policy_statement_to_yojson = string_to_yojson

let update_policy_template_input_to_yojson (x : update_policy_template_input) =
  assoc_to_yojson
    [
      ("name", option_to_yojson policy_template_name_to_yojson x.name);
      ("statement", Some (policy_statement_to_yojson x.statement));
      ("description", option_to_yojson policy_template_description_to_yojson x.description);
      ("policyTemplateId", Some (policy_template_id_to_yojson x.policy_template_id));
      ("policyStoreId", Some (policy_store_id_to_yojson x.policy_store_id));
    ]

let get_policy_template_input_to_yojson (x : get_policy_template_input) =
  assoc_to_yojson
    [
      ("policyTemplateId", Some (policy_template_id_to_yojson x.policy_template_id));
      ("policyStoreId", Some (policy_store_id_to_yojson x.policy_store_id));
    ]

let idempotency_token_to_yojson = string_to_yojson

let create_policy_template_input_to_yojson (x : create_policy_template_input) =
  assoc_to_yojson
    [
      ("name", option_to_yojson policy_template_name_to_yojson x.name);
      ("statement", Some (policy_statement_to_yojson x.statement));
      ("description", option_to_yojson policy_template_description_to_yojson x.description);
      ("policyStoreId", Some (policy_store_id_to_yojson x.policy_store_id));
      ( "clientToken",
        Some
          (idempotency_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
    ]

let policy_id_to_yojson = string_to_yojson

let policy_type_to_yojson (x : policy_type) =
  match x with
  | TEMPLATE_LINKED -> `String "TEMPLATE_LINKED"
  | STATIC -> `String "STATIC"
  | Unknown_value v -> `String v

let entity_type_to_yojson = string_to_yojson
let entity_id_to_yojson = string_to_yojson

let entity_identifier_to_yojson (x : entity_identifier) =
  assoc_to_yojson
    [
      ("entityId", Some (entity_id_to_yojson x.entity_id));
      ("entityType", Some (entity_type_to_yojson x.entity_type));
    ]

let action_type_to_yojson = string_to_yojson
let action_id_to_yojson = string_to_yojson

let action_identifier_to_yojson (x : action_identifier) =
  assoc_to_yojson
    [
      ("actionId", Some (action_id_to_yojson x.action_id));
      ("actionType", Some (action_type_to_yojson x.action_type));
    ]

let static_policy_description_to_yojson = string_to_yojson
let policy_name_to_yojson = string_to_yojson

let entity_reference_to_yojson (x : entity_reference) =
  match x with
  | Identifier arg -> assoc_to_yojson [ ("identifier", Some (entity_identifier_to_yojson arg)) ]
  | Unspecified arg ->
      assoc_to_yojson
        [ ("unspecified", Some (Smaws_Lib.Smithy_api.Json_serializers.boolean__to_yojson arg)) ]
  | Unknown_value _ ->
      Stdlib.invalid_arg "entity_reference: Unknown_value has no value to serialise"

let policy_filter_to_yojson (x : policy_filter) =
  assoc_to_yojson
    [
      ("policyTemplateId", option_to_yojson policy_template_id_to_yojson x.policy_template_id);
      ("policyType", option_to_yojson policy_type_to_yojson x.policy_type);
      ("resource", option_to_yojson entity_reference_to_yojson x.resource);
      ("principal", option_to_yojson entity_reference_to_yojson x.principal);
    ]

let list_policies_input_to_yojson (x : list_policies_input) =
  assoc_to_yojson
    [
      ("filter", option_to_yojson policy_filter_to_yojson x.filter);
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("policyStoreId", Some (policy_store_id_to_yojson x.policy_store_id));
    ]

let delete_policy_input_to_yojson (x : delete_policy_input) =
  assoc_to_yojson
    [
      ("policyId", Some (policy_id_to_yojson x.policy_id));
      ("policyStoreId", Some (policy_store_id_to_yojson x.policy_store_id));
    ]

let update_static_policy_definition_to_yojson (x : update_static_policy_definition) =
  assoc_to_yojson
    [
      ("statement", Some (policy_statement_to_yojson x.statement));
      ("description", option_to_yojson static_policy_description_to_yojson x.description);
    ]

let update_policy_definition_to_yojson (x : update_policy_definition) =
  match x with
  | Static arg ->
      assoc_to_yojson [ ("static", Some (update_static_policy_definition_to_yojson arg)) ]
  | Unknown_value _ ->
      Stdlib.invalid_arg "update_policy_definition: Unknown_value has no value to serialise"

let update_policy_input_to_yojson (x : update_policy_input) =
  assoc_to_yojson
    [
      ("name", option_to_yojson policy_name_to_yojson x.name);
      ("definition", option_to_yojson update_policy_definition_to_yojson x.definition);
      ("policyId", Some (policy_id_to_yojson x.policy_id));
      ("policyStoreId", Some (policy_store_id_to_yojson x.policy_store_id));
    ]

let get_policy_input_to_yojson (x : get_policy_input) =
  assoc_to_yojson
    [
      ("policyId", Some (policy_id_to_yojson x.policy_id));
      ("policyStoreId", Some (policy_store_id_to_yojson x.policy_store_id));
    ]

let static_policy_definition_to_yojson (x : static_policy_definition) =
  assoc_to_yojson
    [
      ("statement", Some (policy_statement_to_yojson x.statement));
      ("description", option_to_yojson static_policy_description_to_yojson x.description);
    ]

let template_linked_policy_definition_to_yojson (x : template_linked_policy_definition) =
  assoc_to_yojson
    [
      ("resource", option_to_yojson entity_identifier_to_yojson x.resource);
      ("principal", option_to_yojson entity_identifier_to_yojson x.principal);
      ("policyTemplateId", Some (policy_template_id_to_yojson x.policy_template_id));
    ]

let policy_definition_to_yojson (x : policy_definition) =
  match x with
  | TemplateLinked arg ->
      assoc_to_yojson [ ("templateLinked", Some (template_linked_policy_definition_to_yojson arg)) ]
  | Static arg -> assoc_to_yojson [ ("static", Some (static_policy_definition_to_yojson arg)) ]
  | Unknown_value _ ->
      Stdlib.invalid_arg "policy_definition: Unknown_value has no value to serialise"

let create_policy_input_to_yojson (x : create_policy_input) =
  assoc_to_yojson
    [
      ("name", option_to_yojson policy_name_to_yojson x.name);
      ("definition", Some (policy_definition_to_yojson x.definition));
      ("policyStoreId", Some (policy_store_id_to_yojson x.policy_store_id));
      ( "clientToken",
        Some
          (idempotency_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
    ]

let client_id_to_yojson = string_to_yojson
let client_ids_to_yojson tree = list_to_yojson client_id_to_yojson tree
let user_pool_arn_to_yojson = string_to_yojson
let identity_source_id_to_yojson = string_to_yojson
let principal_entity_type_to_yojson = string_to_yojson
let issuer_to_yojson = string_to_yojson
let group_entity_type_to_yojson = string_to_yojson
let entity_id_prefix_to_yojson = string_to_yojson
let claim_to_yojson = string_to_yojson
let audience_to_yojson = string_to_yojson
let audiences_to_yojson tree = list_to_yojson audience_to_yojson tree
let list_identity_sources_max_results_to_yojson = int_to_yojson

let identity_source_filter_to_yojson (x : identity_source_filter) =
  assoc_to_yojson
    [
      ( "principalEntityType",
        option_to_yojson principal_entity_type_to_yojson x.principal_entity_type );
    ]

let identity_source_filters_to_yojson tree = list_to_yojson identity_source_filter_to_yojson tree

let list_identity_sources_input_to_yojson (x : list_identity_sources_input) =
  assoc_to_yojson
    [
      ("filters", option_to_yojson identity_source_filters_to_yojson x.filters);
      ("maxResults", option_to_yojson list_identity_sources_max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("policyStoreId", Some (policy_store_id_to_yojson x.policy_store_id));
    ]

let delete_identity_source_input_to_yojson (x : delete_identity_source_input) =
  assoc_to_yojson
    [
      ("identitySourceId", Some (identity_source_id_to_yojson x.identity_source_id));
      ("policyStoreId", Some (policy_store_id_to_yojson x.policy_store_id));
    ]

let update_cognito_group_configuration_to_yojson (x : update_cognito_group_configuration) =
  assoc_to_yojson [ ("groupEntityType", Some (group_entity_type_to_yojson x.group_entity_type)) ]

let update_cognito_user_pool_configuration_to_yojson (x : update_cognito_user_pool_configuration) =
  assoc_to_yojson
    [
      ( "groupConfiguration",
        option_to_yojson update_cognito_group_configuration_to_yojson x.group_configuration );
      ("clientIds", option_to_yojson client_ids_to_yojson x.client_ids);
      ("userPoolArn", Some (user_pool_arn_to_yojson x.user_pool_arn));
    ]

let update_open_id_connect_group_configuration_to_yojson
    (x : update_open_id_connect_group_configuration) =
  assoc_to_yojson
    [
      ("groupEntityType", Some (group_entity_type_to_yojson x.group_entity_type));
      ("groupClaim", Some (claim_to_yojson x.group_claim));
    ]

let update_open_id_connect_access_token_configuration_to_yojson
    (x : update_open_id_connect_access_token_configuration) =
  assoc_to_yojson
    [
      ("audiences", option_to_yojson audiences_to_yojson x.audiences);
      ("principalIdClaim", option_to_yojson claim_to_yojson x.principal_id_claim);
    ]

let update_open_id_connect_identity_token_configuration_to_yojson
    (x : update_open_id_connect_identity_token_configuration) =
  assoc_to_yojson
    [
      ("clientIds", option_to_yojson client_ids_to_yojson x.client_ids);
      ("principalIdClaim", option_to_yojson claim_to_yojson x.principal_id_claim);
    ]

let update_open_id_connect_token_selection_to_yojson (x : update_open_id_connect_token_selection) =
  match x with
  | IdentityTokenOnly arg ->
      assoc_to_yojson
        [
          ( "identityTokenOnly",
            Some (update_open_id_connect_identity_token_configuration_to_yojson arg) );
        ]
  | AccessTokenOnly arg ->
      assoc_to_yojson
        [
          ("accessTokenOnly", Some (update_open_id_connect_access_token_configuration_to_yojson arg));
        ]
  | Unknown_value _ ->
      Stdlib.invalid_arg
        "update_open_id_connect_token_selection: Unknown_value has no value to serialise"

let update_open_id_connect_configuration_to_yojson (x : update_open_id_connect_configuration) =
  assoc_to_yojson
    [
      ("tokenSelection", Some (update_open_id_connect_token_selection_to_yojson x.token_selection));
      ( "groupConfiguration",
        option_to_yojson update_open_id_connect_group_configuration_to_yojson x.group_configuration
      );
      ("entityIdPrefix", option_to_yojson entity_id_prefix_to_yojson x.entity_id_prefix);
      ("issuer", Some (issuer_to_yojson x.issuer));
    ]

let update_configuration_to_yojson (x : update_configuration) =
  match x with
  | OpenIdConnectConfiguration arg ->
      assoc_to_yojson
        [
          ("openIdConnectConfiguration", Some (update_open_id_connect_configuration_to_yojson arg));
        ]
  | CognitoUserPoolConfiguration arg ->
      assoc_to_yojson
        [
          ( "cognitoUserPoolConfiguration",
            Some (update_cognito_user_pool_configuration_to_yojson arg) );
        ]
  | Unknown_value _ ->
      Stdlib.invalid_arg "update_configuration: Unknown_value has no value to serialise"

let update_identity_source_input_to_yojson (x : update_identity_source_input) =
  assoc_to_yojson
    [
      ( "principalEntityType",
        option_to_yojson principal_entity_type_to_yojson x.principal_entity_type );
      ("updateConfiguration", Some (update_configuration_to_yojson x.update_configuration));
      ("identitySourceId", Some (identity_source_id_to_yojson x.identity_source_id));
      ("policyStoreId", Some (policy_store_id_to_yojson x.policy_store_id));
    ]

let get_identity_source_input_to_yojson (x : get_identity_source_input) =
  assoc_to_yojson
    [
      ("identitySourceId", Some (identity_source_id_to_yojson x.identity_source_id));
      ("policyStoreId", Some (policy_store_id_to_yojson x.policy_store_id));
    ]

let cognito_group_configuration_to_yojson (x : cognito_group_configuration) =
  assoc_to_yojson [ ("groupEntityType", Some (group_entity_type_to_yojson x.group_entity_type)) ]

let cognito_user_pool_configuration_to_yojson (x : cognito_user_pool_configuration) =
  assoc_to_yojson
    [
      ( "groupConfiguration",
        option_to_yojson cognito_group_configuration_to_yojson x.group_configuration );
      ("clientIds", option_to_yojson client_ids_to_yojson x.client_ids);
      ("userPoolArn", Some (user_pool_arn_to_yojson x.user_pool_arn));
    ]

let open_id_connect_group_configuration_to_yojson (x : open_id_connect_group_configuration) =
  assoc_to_yojson
    [
      ("groupEntityType", Some (group_entity_type_to_yojson x.group_entity_type));
      ("groupClaim", Some (claim_to_yojson x.group_claim));
    ]

let open_id_connect_access_token_configuration_to_yojson
    (x : open_id_connect_access_token_configuration) =
  assoc_to_yojson
    [
      ("audiences", option_to_yojson audiences_to_yojson x.audiences);
      ("principalIdClaim", option_to_yojson claim_to_yojson x.principal_id_claim);
    ]

let open_id_connect_identity_token_configuration_to_yojson
    (x : open_id_connect_identity_token_configuration) =
  assoc_to_yojson
    [
      ("clientIds", option_to_yojson client_ids_to_yojson x.client_ids);
      ("principalIdClaim", option_to_yojson claim_to_yojson x.principal_id_claim);
    ]

let open_id_connect_token_selection_to_yojson (x : open_id_connect_token_selection) =
  match x with
  | IdentityTokenOnly arg ->
      assoc_to_yojson
        [ ("identityTokenOnly", Some (open_id_connect_identity_token_configuration_to_yojson arg)) ]
  | AccessTokenOnly arg ->
      assoc_to_yojson
        [ ("accessTokenOnly", Some (open_id_connect_access_token_configuration_to_yojson arg)) ]
  | Unknown_value _ ->
      Stdlib.invalid_arg "open_id_connect_token_selection: Unknown_value has no value to serialise"

let open_id_connect_configuration_to_yojson (x : open_id_connect_configuration) =
  assoc_to_yojson
    [
      ("tokenSelection", Some (open_id_connect_token_selection_to_yojson x.token_selection));
      ( "groupConfiguration",
        option_to_yojson open_id_connect_group_configuration_to_yojson x.group_configuration );
      ("entityIdPrefix", option_to_yojson entity_id_prefix_to_yojson x.entity_id_prefix);
      ("issuer", Some (issuer_to_yojson x.issuer));
    ]

let configuration_to_yojson (x : configuration) =
  match x with
  | OpenIdConnectConfiguration arg ->
      assoc_to_yojson
        [ ("openIdConnectConfiguration", Some (open_id_connect_configuration_to_yojson arg)) ]
  | CognitoUserPoolConfiguration arg ->
      assoc_to_yojson
        [ ("cognitoUserPoolConfiguration", Some (cognito_user_pool_configuration_to_yojson arg)) ]
  | Unknown_value _ -> Stdlib.invalid_arg "configuration: Unknown_value has no value to serialise"

let create_identity_source_input_to_yojson (x : create_identity_source_input) =
  assoc_to_yojson
    [
      ( "principalEntityType",
        option_to_yojson principal_entity_type_to_yojson x.principal_entity_type );
      ("configuration", Some (configuration_to_yojson x.configuration));
      ("policyStoreId", Some (policy_store_id_to_yojson x.policy_store_id));
      ( "clientToken",
        Some
          (idempotency_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
    ]

let batch_get_policy_input_item_to_yojson (x : batch_get_policy_input_item) =
  assoc_to_yojson
    [
      ("policyId", Some (policy_id_to_yojson x.policy_id));
      ("policyStoreId", Some (policy_store_id_to_yojson x.policy_store_id));
    ]

let batch_get_policy_input_list_to_yojson tree =
  list_to_yojson batch_get_policy_input_item_to_yojson tree

let batch_get_policy_input_to_yojson (x : batch_get_policy_input) =
  assoc_to_yojson [ ("requests", Some (batch_get_policy_input_list_to_yojson x.requests)) ]

let schema_json_to_yojson = string_to_yojson

let schema_definition_to_yojson (x : schema_definition) =
  match x with
  | CedarJson arg -> assoc_to_yojson [ ("cedarJson", Some (schema_json_to_yojson arg)) ]
  | Unknown_value _ ->
      Stdlib.invalid_arg "schema_definition: Unknown_value has no value to serialise"

let put_schema_input_to_yojson (x : put_schema_input) =
  assoc_to_yojson
    [
      ("definition", Some (schema_definition_to_yojson x.definition));
      ("policyStoreId", Some (policy_store_id_to_yojson x.policy_store_id));
    ]

let token_to_yojson = string_to_yojson
let boolean_attribute_to_yojson = bool_to_yojson
let long_attribute_to_yojson = long_to_yojson
let string_attribute_to_yojson = string_to_yojson
let ip_addr_to_yojson = string_to_yojson
let decimal_to_yojson = string_to_yojson
let datetime_attribute_to_yojson = string_to_yojson
let duration_to_yojson = string_to_yojson

let rec attribute_value_to_yojson (x : attribute_value) =
  match x with
  | Duration arg -> assoc_to_yojson [ ("duration", Some (duration_to_yojson arg)) ]
  | Datetime arg -> assoc_to_yojson [ ("datetime", Some (datetime_attribute_to_yojson arg)) ]
  | Decimal arg -> assoc_to_yojson [ ("decimal", Some (decimal_to_yojson arg)) ]
  | Ipaddr arg -> assoc_to_yojson [ ("ipaddr", Some (ip_addr_to_yojson arg)) ]
  | Record arg -> assoc_to_yojson [ ("record", Some (record_attribute_to_yojson arg)) ]
  | Set arg -> assoc_to_yojson [ ("set", Some (set_attribute_to_yojson arg)) ]
  | String arg -> assoc_to_yojson [ ("string", Some (string_attribute_to_yojson arg)) ]
  | Long arg -> assoc_to_yojson [ ("long", Some (long_attribute_to_yojson arg)) ]
  | EntityIdentifier arg ->
      assoc_to_yojson [ ("entityIdentifier", Some (entity_identifier_to_yojson arg)) ]
  | Boolean arg -> assoc_to_yojson [ ("boolean", Some (boolean_attribute_to_yojson arg)) ]
  | Unknown_value _ -> Stdlib.invalid_arg "attribute_value: Unknown_value has no value to serialise"

and record_attribute_to_yojson tree =
  map_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson attribute_value_to_yojson
    tree

and set_attribute_to_yojson tree = list_to_yojson attribute_value_to_yojson tree

let context_map_to_yojson tree =
  map_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson attribute_value_to_yojson
    tree

let cedar_json_to_yojson = string_to_yojson

let context_definition_to_yojson (x : context_definition) =
  match x with
  | CedarJson arg -> assoc_to_yojson [ ("cedarJson", Some (cedar_json_to_yojson arg)) ]
  | ContextMap arg -> assoc_to_yojson [ ("contextMap", Some (context_map_to_yojson arg)) ]
  | Unknown_value _ ->
      Stdlib.invalid_arg "context_definition: Unknown_value has no value to serialise"

let entity_attributes_to_yojson tree =
  map_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson attribute_value_to_yojson
    tree

let parent_list_to_yojson tree = list_to_yojson entity_identifier_to_yojson tree

let rec cedar_tag_record_attribute_to_yojson tree =
  map_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson cedar_tag_value_to_yojson
    tree

and cedar_tag_set_attribute_to_yojson tree = list_to_yojson cedar_tag_value_to_yojson tree

and cedar_tag_value_to_yojson (x : cedar_tag_value) =
  match x with
  | Duration arg -> assoc_to_yojson [ ("duration", Some (duration_to_yojson arg)) ]
  | Datetime arg -> assoc_to_yojson [ ("datetime", Some (datetime_attribute_to_yojson arg)) ]
  | Decimal arg -> assoc_to_yojson [ ("decimal", Some (decimal_to_yojson arg)) ]
  | Ipaddr arg -> assoc_to_yojson [ ("ipaddr", Some (ip_addr_to_yojson arg)) ]
  | Record arg -> assoc_to_yojson [ ("record", Some (cedar_tag_record_attribute_to_yojson arg)) ]
  | Set arg -> assoc_to_yojson [ ("set", Some (cedar_tag_set_attribute_to_yojson arg)) ]
  | String arg -> assoc_to_yojson [ ("string", Some (string_attribute_to_yojson arg)) ]
  | Long arg -> assoc_to_yojson [ ("long", Some (long_attribute_to_yojson arg)) ]
  | EntityIdentifier arg ->
      assoc_to_yojson [ ("entityIdentifier", Some (entity_identifier_to_yojson arg)) ]
  | Boolean arg -> assoc_to_yojson [ ("boolean", Some (boolean_attribute_to_yojson arg)) ]
  | Unknown_value _ -> Stdlib.invalid_arg "cedar_tag_value: Unknown_value has no value to serialise"

let entity_cedar_tags_to_yojson tree =
  map_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson cedar_tag_value_to_yojson
    tree

let entity_item_to_yojson (x : entity_item) =
  assoc_to_yojson
    [
      ("tags", option_to_yojson entity_cedar_tags_to_yojson x.tags);
      ("parents", option_to_yojson parent_list_to_yojson x.parents);
      ("attributes", option_to_yojson entity_attributes_to_yojson x.attributes);
      ("identifier", Some (entity_identifier_to_yojson x.identifier));
    ]

let entity_list_to_yojson tree = list_to_yojson entity_item_to_yojson tree

let entities_definition_to_yojson (x : entities_definition) =
  match x with
  | CedarJson arg -> assoc_to_yojson [ ("cedarJson", Some (cedar_json_to_yojson arg)) ]
  | EntityList arg -> assoc_to_yojson [ ("entityList", Some (entity_list_to_yojson arg)) ]
  | Unknown_value _ ->
      Stdlib.invalid_arg "entities_definition: Unknown_value has no value to serialise"

let is_authorized_with_token_input_to_yojson (x : is_authorized_with_token_input) =
  assoc_to_yojson
    [
      ("entities", option_to_yojson entities_definition_to_yojson x.entities);
      ("context", option_to_yojson context_definition_to_yojson x.context);
      ("resource", option_to_yojson entity_identifier_to_yojson x.resource);
      ("action", option_to_yojson action_identifier_to_yojson x.action);
      ("accessToken", option_to_yojson token_to_yojson x.access_token);
      ("identityToken", option_to_yojson token_to_yojson x.identity_token);
      ("policyStoreId", Some (policy_store_id_to_yojson x.policy_store_id));
    ]

let is_authorized_input_to_yojson (x : is_authorized_input) =
  assoc_to_yojson
    [
      ("entities", option_to_yojson entities_definition_to_yojson x.entities);
      ("context", option_to_yojson context_definition_to_yojson x.context);
      ("resource", option_to_yojson entity_identifier_to_yojson x.resource);
      ("action", option_to_yojson action_identifier_to_yojson x.action);
      ("principal", option_to_yojson entity_identifier_to_yojson x.principal);
      ("policyStoreId", Some (policy_store_id_to_yojson x.policy_store_id));
    ]

let get_schema_input_to_yojson (x : get_schema_input) =
  assoc_to_yojson [ ("policyStoreId", Some (policy_store_id_to_yojson x.policy_store_id)) ]

let batch_is_authorized_with_token_input_item_to_yojson
    (x : batch_is_authorized_with_token_input_item) =
  assoc_to_yojson
    [
      ("context", option_to_yojson context_definition_to_yojson x.context);
      ("resource", option_to_yojson entity_identifier_to_yojson x.resource);
      ("action", option_to_yojson action_identifier_to_yojson x.action);
    ]

let batch_is_authorized_with_token_input_list_to_yojson tree =
  list_to_yojson batch_is_authorized_with_token_input_item_to_yojson tree

let batch_is_authorized_with_token_input_to_yojson (x : batch_is_authorized_with_token_input) =
  assoc_to_yojson
    [
      ("requests", Some (batch_is_authorized_with_token_input_list_to_yojson x.requests));
      ("entities", option_to_yojson entities_definition_to_yojson x.entities);
      ("accessToken", option_to_yojson token_to_yojson x.access_token);
      ("identityToken", option_to_yojson token_to_yojson x.identity_token);
      ("policyStoreId", Some (policy_store_id_to_yojson x.policy_store_id));
    ]

let batch_is_authorized_input_item_to_yojson (x : batch_is_authorized_input_item) =
  assoc_to_yojson
    [
      ("context", option_to_yojson context_definition_to_yojson x.context);
      ("resource", option_to_yojson entity_identifier_to_yojson x.resource);
      ("action", option_to_yojson action_identifier_to_yojson x.action);
      ("principal", option_to_yojson entity_identifier_to_yojson x.principal);
    ]

let batch_is_authorized_input_list_to_yojson tree =
  list_to_yojson batch_is_authorized_input_item_to_yojson tree

let batch_is_authorized_input_to_yojson (x : batch_is_authorized_input) =
  assoc_to_yojson
    [
      ("requests", Some (batch_is_authorized_input_list_to_yojson x.requests));
      ("entities", option_to_yojson entities_definition_to_yojson x.entities);
      ("policyStoreId", Some (policy_store_id_to_yojson x.policy_store_id));
    ]

let policy_store_description_to_yojson = string_to_yojson

let list_policy_stores_input_to_yojson (x : list_policy_stores_input) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
    ]

let delete_policy_store_input_to_yojson (x : delete_policy_store_input) =
  assoc_to_yojson [ ("policyStoreId", Some (policy_store_id_to_yojson x.policy_store_id)) ]

let validation_mode_to_yojson (x : validation_mode) =
  match x with STRICT -> `String "STRICT" | OFF -> `String "OFF" | Unknown_value v -> `String v

let validation_settings_to_yojson (x : validation_settings) =
  assoc_to_yojson [ ("mode", Some (validation_mode_to_yojson x.mode)) ]

let deletion_protection_to_yojson (x : deletion_protection) =
  match x with
  | DISABLED -> `String "DISABLED"
  | ENABLED -> `String "ENABLED"
  | Unknown_value v -> `String v

let update_policy_store_input_to_yojson (x : update_policy_store_input) =
  assoc_to_yojson
    [
      ("description", option_to_yojson policy_store_description_to_yojson x.description);
      ("deletionProtection", option_to_yojson deletion_protection_to_yojson x.deletion_protection);
      ("validationSettings", Some (validation_settings_to_yojson x.validation_settings));
      ("policyStoreId", Some (policy_store_id_to_yojson x.policy_store_id));
    ]

let kms_key_to_yojson = string_to_yojson
let encryption_context_value_to_yojson = string_to_yojson
let encryption_context_key_to_yojson = string_to_yojson

let encryption_context_to_yojson tree =
  map_to_yojson encryption_context_key_to_yojson encryption_context_value_to_yojson tree

let tag_value_to_yojson = string_to_yojson
let tag_key_to_yojson = string_to_yojson
let tag_map_to_yojson tree = map_to_yojson tag_key_to_yojson tag_value_to_yojson tree

let get_policy_store_input_to_yojson (x : get_policy_store_input) =
  assoc_to_yojson
    [
      ("tags", option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.boolean__to_yojson x.tags);
      ("policyStoreId", Some (policy_store_id_to_yojson x.policy_store_id));
    ]

let kms_encryption_settings_to_yojson (x : kms_encryption_settings) =
  assoc_to_yojson
    [
      ("encryptionContext", option_to_yojson encryption_context_to_yojson x.encryption_context);
      ("key", Some (kms_key_to_yojson x.key));
    ]

let encryption_settings_to_yojson (x : encryption_settings) =
  match x with
  | Default arg ->
      assoc_to_yojson
        [ ("default", Some (Smaws_Lib.Smithy_api.Json_serializers.unit__to_yojson arg)) ]
  | KmsEncryptionSettings arg ->
      assoc_to_yojson [ ("kmsEncryptionSettings", Some (kms_encryption_settings_to_yojson arg)) ]
  | Unknown_value _ ->
      Stdlib.invalid_arg "encryption_settings: Unknown_value has no value to serialise"

let create_policy_store_input_to_yojson (x : create_policy_store_input) =
  assoc_to_yojson
    [
      ("tags", option_to_yojson tag_map_to_yojson x.tags);
      ("encryptionSettings", option_to_yojson encryption_settings_to_yojson x.encryption_settings);
      ("deletionProtection", option_to_yojson deletion_protection_to_yojson x.deletion_protection);
      ("description", option_to_yojson policy_store_description_to_yojson x.description);
      ("validationSettings", Some (validation_settings_to_yojson x.validation_settings));
      ( "clientToken",
        Some
          (idempotency_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
    ]

let amazon_resource_name_to_yojson = string_to_yojson
let tag_key_list_to_yojson tree = list_to_yojson tag_key_to_yojson tree

let untag_resource_input_to_yojson (x : untag_resource_input) =
  assoc_to_yojson
    [
      ("tagKeys", Some (tag_key_list_to_yojson x.tag_keys));
      ("resourceArn", Some (amazon_resource_name_to_yojson x.resource_arn));
    ]

let tag_resource_input_to_yojson (x : tag_resource_input) =
  assoc_to_yojson
    [
      ("tags", Some (tag_map_to_yojson x.tags));
      ("resourceArn", Some (amazon_resource_name_to_yojson x.resource_arn));
    ]

let list_tags_for_resource_input_to_yojson (x : list_tags_for_resource_input) =
  assoc_to_yojson [ ("resourceArn", Some (amazon_resource_name_to_yojson x.resource_arn)) ]
