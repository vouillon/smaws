open Smaws_Lib.Json.SerializeHelpers
open Types

let verbose_to_yojson = bool_to_yojson
let use_previous_value_to_yojson = bool_to_yojson
let tag_option_key_to_yojson = string_to_yojson
let tag_option_value_to_yojson = string_to_yojson
let tag_option_active_to_yojson = bool_to_yojson
let tag_option_id_to_yojson = string_to_yojson

let update_tag_option_input_to_yojson (x : update_tag_option_input) =
  assoc_to_yojson
    [
      ("Active", option_to_yojson tag_option_active_to_yojson x.active);
      ("Value", option_to_yojson tag_option_value_to_yojson x.value);
      ("Id", Some (tag_option_id_to_yojson x.id));
    ]

let id_to_yojson = string_to_yojson
let service_action_name_to_yojson = string_to_yojson
let service_action_description_to_yojson = string_to_yojson

let service_action_definition_type_to_yojson (x : service_action_definition_type) =
  match x with SsmAutomation -> `String "SSM_AUTOMATION" | Unknown_value v -> `String v

let service_action_definition_value_to_yojson = string_to_yojson

let service_action_definition_key_to_yojson (x : service_action_definition_key) =
  match x with
  | Parameters -> `String "Parameters"
  | AssumeRole -> `String "AssumeRole"
  | Version -> `String "Version"
  | Name -> `String "Name"
  | Unknown_value v -> `String v

let service_action_definition_map_to_yojson tree =
  map_to_yojson service_action_definition_key_to_yojson service_action_definition_value_to_yojson
    tree

let accept_language_to_yojson = string_to_yojson

let update_service_action_input_to_yojson (x : update_service_action_input) =
  assoc_to_yojson
    [
      ("AcceptLanguage", option_to_yojson accept_language_to_yojson x.accept_language);
      ("Description", option_to_yojson service_action_description_to_yojson x.description);
      ("Definition", option_to_yojson service_action_definition_map_to_yojson x.definition);
      ("Name", option_to_yojson service_action_name_to_yojson x.name);
      ("Id", Some (id_to_yojson x.id));
    ]

let account_id_to_yojson = string_to_yojson
let stack_set_accounts_to_yojson tree = list_to_yojson account_id_to_yojson tree
let region_to_yojson = string_to_yojson
let stack_set_regions_to_yojson tree = list_to_yojson region_to_yojson tree
let stack_set_failure_tolerance_count_to_yojson = int_to_yojson
let stack_set_failure_tolerance_percentage_to_yojson = int_to_yojson
let stack_set_max_concurrency_count_to_yojson = int_to_yojson
let stack_set_max_concurrency_percentage_to_yojson = int_to_yojson

let stack_set_operation_type_to_yojson (x : stack_set_operation_type) =
  match x with
  | DELETE -> `String "DELETE"
  | UPDATE -> `String "UPDATE"
  | CREATE -> `String "CREATE"
  | Unknown_value v -> `String v

let update_provisioning_preferences_to_yojson (x : update_provisioning_preferences) =
  assoc_to_yojson
    [
      ( "StackSetOperationType",
        option_to_yojson stack_set_operation_type_to_yojson x.stack_set_operation_type );
      ( "StackSetMaxConcurrencyPercentage",
        option_to_yojson stack_set_max_concurrency_percentage_to_yojson
          x.stack_set_max_concurrency_percentage );
      ( "StackSetMaxConcurrencyCount",
        option_to_yojson stack_set_max_concurrency_count_to_yojson x.stack_set_max_concurrency_count
      );
      ( "StackSetFailureTolerancePercentage",
        option_to_yojson stack_set_failure_tolerance_percentage_to_yojson
          x.stack_set_failure_tolerance_percentage );
      ( "StackSetFailureToleranceCount",
        option_to_yojson stack_set_failure_tolerance_count_to_yojson
          x.stack_set_failure_tolerance_count );
      ("StackSetRegions", option_to_yojson stack_set_regions_to_yojson x.stack_set_regions);
      ("StackSetAccounts", option_to_yojson stack_set_accounts_to_yojson x.stack_set_accounts);
    ]

let parameter_key_to_yojson = string_to_yojson
let parameter_value_to_yojson = string_to_yojson

let update_provisioning_parameter_to_yojson (x : update_provisioning_parameter) =
  assoc_to_yojson
    [
      ("UsePreviousValue", option_to_yojson use_previous_value_to_yojson x.use_previous_value);
      ("Value", option_to_yojson parameter_value_to_yojson x.value);
      ("Key", option_to_yojson parameter_key_to_yojson x.key);
    ]

let update_provisioning_parameters_to_yojson tree =
  list_to_yojson update_provisioning_parameter_to_yojson tree

let provisioning_artifact_name_to_yojson = string_to_yojson

let provisioning_artifact_type_to_yojson (x : provisioning_artifact_type) =
  match x with
  | EXTERNAL -> `String "EXTERNAL"
  | TERRAFORM_CLOUD -> `String "TERRAFORM_CLOUD"
  | TERRAFORM_OPEN_SOURCE -> `String "TERRAFORM_OPEN_SOURCE"
  | MARKETPLACE_CAR -> `String "MARKETPLACE_CAR"
  | MARKETPLACE_AMI -> `String "MARKETPLACE_AMI"
  | CLOUD_FORMATION_TEMPLATE -> `String "CLOUD_FORMATION_TEMPLATE"
  | Unknown_value v -> `String v

let provisioning_artifact_active_to_yojson = bool_to_yojson

let provisioning_artifact_guidance_to_yojson (x : provisioning_artifact_guidance) =
  match x with
  | DEPRECATED -> `String "DEPRECATED"
  | DEFAULT -> `String "DEFAULT"
  | Unknown_value v -> `String v

let provisioning_artifact_info_value_to_yojson = string_to_yojson
let provisioning_artifact_info_key_to_yojson = string_to_yojson

let provisioning_artifact_info_to_yojson tree =
  map_to_yojson provisioning_artifact_info_key_to_yojson provisioning_artifact_info_value_to_yojson
    tree

let provisioning_artifact_description_to_yojson = string_to_yojson

let update_provisioning_artifact_input_to_yojson (x : update_provisioning_artifact_input) =
  assoc_to_yojson
    [
      ("Guidance", option_to_yojson provisioning_artifact_guidance_to_yojson x.guidance);
      ("Active", option_to_yojson provisioning_artifact_active_to_yojson x.active);
      ("Description", option_to_yojson provisioning_artifact_description_to_yojson x.description);
      ("Name", option_to_yojson provisioning_artifact_name_to_yojson x.name);
      ("ProvisioningArtifactId", Some (id_to_yojson x.provisioning_artifact_id));
      ("ProductId", Some (id_to_yojson x.product_id));
      ("AcceptLanguage", option_to_yojson accept_language_to_yojson x.accept_language);
    ]

let property_value_to_yojson = string_to_yojson

let property_key_to_yojson (x : property_key) =
  match x with
  | LaunchRole -> `String "LAUNCH_ROLE"
  | Owner -> `String "OWNER"
  | Unknown_value v -> `String v

let provisioned_product_properties_to_yojson tree =
  map_to_yojson property_key_to_yojson property_value_to_yojson tree

let idempotency_token_to_yojson = string_to_yojson

let update_provisioned_product_properties_input_to_yojson
    (x : update_provisioned_product_properties_input) =
  assoc_to_yojson
    [
      ("IdempotencyToken", Some (idempotency_token_to_yojson x.idempotency_token));
      ( "ProvisionedProductProperties",
        Some (provisioned_product_properties_to_yojson x.provisioned_product_properties) );
      ("ProvisionedProductId", Some (id_to_yojson x.provisioned_product_id));
      ("AcceptLanguage", option_to_yojson accept_language_to_yojson x.accept_language);
    ]

let provisioned_product_name_to_yojson = string_to_yojson
let provisioned_product_name_or_arn_to_yojson = string_to_yojson
let product_view_name_to_yojson = string_to_yojson
let portfolio_display_name_to_yojson = string_to_yojson
let tag_key_to_yojson = string_to_yojson
let tag_value_to_yojson = string_to_yojson

let tag_to_yojson (x : tag) =
  assoc_to_yojson
    [ ("Value", Some (tag_value_to_yojson x.value)); ("Key", Some (tag_key_to_yojson x.key)) ]

let tags_to_yojson tree = list_to_yojson tag_to_yojson tree

let update_provisioned_product_input_to_yojson (x : update_provisioned_product_input) =
  assoc_to_yojson
    [
      ("UpdateToken", Some (idempotency_token_to_yojson x.update_token));
      ("Tags", option_to_yojson tags_to_yojson x.tags);
      ( "ProvisioningPreferences",
        option_to_yojson update_provisioning_preferences_to_yojson x.provisioning_preferences );
      ( "ProvisioningParameters",
        option_to_yojson update_provisioning_parameters_to_yojson x.provisioning_parameters );
      ("PathName", option_to_yojson portfolio_display_name_to_yojson x.path_name);
      ("PathId", option_to_yojson id_to_yojson x.path_id);
      ( "ProvisioningArtifactName",
        option_to_yojson provisioning_artifact_name_to_yojson x.provisioning_artifact_name );
      ("ProvisioningArtifactId", option_to_yojson id_to_yojson x.provisioning_artifact_id);
      ("ProductName", option_to_yojson product_view_name_to_yojson x.product_name);
      ("ProductId", option_to_yojson id_to_yojson x.product_id);
      ("ProvisionedProductId", option_to_yojson id_to_yojson x.provisioned_product_id);
      ( "ProvisionedProductName",
        option_to_yojson provisioned_product_name_or_arn_to_yojson x.provisioned_product_name );
      ("AcceptLanguage", option_to_yojson accept_language_to_yojson x.accept_language);
    ]

let product_view_owner_to_yojson = string_to_yojson
let product_view_short_description_to_yojson = string_to_yojson

let product_type_to_yojson (x : product_type) =
  match x with
  | EXTERNAL -> `String "EXTERNAL"
  | TERRAFORM_CLOUD -> `String "TERRAFORM_CLOUD"
  | TERRAFORM_OPEN_SOURCE -> `String "TERRAFORM_OPEN_SOURCE"
  | MARKETPLACE -> `String "MARKETPLACE"
  | CLOUD_FORMATION_TEMPLATE -> `String "CLOUD_FORMATION_TEMPLATE"
  | Unknown_value v -> `String v

let support_email_to_yojson = string_to_yojson
let support_description_to_yojson = string_to_yojson
let support_url_to_yojson = string_to_yojson

let source_type_to_yojson (x : source_type) =
  match x with CODESTAR -> `String "CODESTAR" | Unknown_value v -> `String v

let code_star_connection_arn_to_yojson = string_to_yojson
let repository_to_yojson = string_to_yojson
let repository_branch_to_yojson = string_to_yojson
let repository_artifact_path_to_yojson = string_to_yojson

let code_star_parameters_to_yojson (x : code_star_parameters) =
  assoc_to_yojson
    [
      ("ArtifactPath", Some (repository_artifact_path_to_yojson x.artifact_path));
      ("Branch", Some (repository_branch_to_yojson x.branch));
      ("Repository", Some (repository_to_yojson x.repository));
      ("ConnectionArn", Some (code_star_connection_arn_to_yojson x.connection_arn));
    ]

let source_connection_parameters_to_yojson (x : source_connection_parameters) =
  assoc_to_yojson [ ("CodeStar", option_to_yojson code_star_parameters_to_yojson x.code_star) ]

let add_tags_to_yojson tree = list_to_yojson tag_to_yojson tree
let tag_keys_to_yojson tree = list_to_yojson tag_key_to_yojson tree

let source_connection_to_yojson (x : source_connection) =
  assoc_to_yojson
    [
      ("ConnectionParameters", Some (source_connection_parameters_to_yojson x.connection_parameters));
      ("Type", option_to_yojson source_type_to_yojson x.type_);
    ]

let update_product_input_to_yojson (x : update_product_input) =
  assoc_to_yojson
    [
      ("SourceConnection", option_to_yojson source_connection_to_yojson x.source_connection);
      ("RemoveTags", option_to_yojson tag_keys_to_yojson x.remove_tags);
      ("AddTags", option_to_yojson add_tags_to_yojson x.add_tags);
      ("SupportUrl", option_to_yojson support_url_to_yojson x.support_url);
      ("SupportEmail", option_to_yojson support_email_to_yojson x.support_email);
      ("SupportDescription", option_to_yojson support_description_to_yojson x.support_description);
      ("Distributor", option_to_yojson product_view_owner_to_yojson x.distributor);
      ("Description", option_to_yojson product_view_short_description_to_yojson x.description);
      ("Owner", option_to_yojson product_view_owner_to_yojson x.owner);
      ("Name", option_to_yojson product_view_name_to_yojson x.name);
      ("Id", Some (id_to_yojson x.id));
      ("AcceptLanguage", option_to_yojson accept_language_to_yojson x.accept_language);
    ]

let organization_node_type_to_yojson (x : organization_node_type) =
  match x with
  | ACCOUNT -> `String "ACCOUNT"
  | ORGANIZATIONAL_UNIT -> `String "ORGANIZATIONAL_UNIT"
  | ORGANIZATION -> `String "ORGANIZATION"
  | Unknown_value v -> `String v

let organization_node_value_to_yojson = string_to_yojson

let organization_node_to_yojson (x : organization_node) =
  assoc_to_yojson
    [
      ("Value", option_to_yojson organization_node_value_to_yojson x.value);
      ("Type", option_to_yojson organization_node_type_to_yojson x.type_);
    ]

let nullable_boolean_to_yojson = bool_to_yojson

let update_portfolio_share_input_to_yojson (x : update_portfolio_share_input) =
  assoc_to_yojson
    [
      ("SharePrincipals", option_to_yojson nullable_boolean_to_yojson x.share_principals);
      ("ShareTagOptions", option_to_yojson nullable_boolean_to_yojson x.share_tag_options);
      ("OrganizationNode", option_to_yojson organization_node_to_yojson x.organization_node);
      ("AccountId", option_to_yojson account_id_to_yojson x.account_id);
      ("PortfolioId", Some (id_to_yojson x.portfolio_id));
      ("AcceptLanguage", option_to_yojson accept_language_to_yojson x.accept_language);
    ]

let portfolio_description_to_yojson = string_to_yojson
let provider_name_to_yojson = string_to_yojson

let update_portfolio_input_to_yojson (x : update_portfolio_input) =
  assoc_to_yojson
    [
      ("RemoveTags", option_to_yojson tag_keys_to_yojson x.remove_tags);
      ("AddTags", option_to_yojson add_tags_to_yojson x.add_tags);
      ("ProviderName", option_to_yojson provider_name_to_yojson x.provider_name);
      ("Description", option_to_yojson portfolio_description_to_yojson x.description);
      ("DisplayName", option_to_yojson portfolio_display_name_to_yojson x.display_name);
      ("Id", Some (id_to_yojson x.id));
      ("AcceptLanguage", option_to_yojson accept_language_to_yojson x.accept_language);
    ]

let constraint_type_to_yojson = string_to_yojson
let constraint_description_to_yojson = string_to_yojson
let constraint_parameters_to_yojson = string_to_yojson

let update_constraint_input_to_yojson (x : update_constraint_input) =
  assoc_to_yojson
    [
      ("Parameters", option_to_yojson constraint_parameters_to_yojson x.parameters);
      ("Description", option_to_yojson constraint_description_to_yojson x.description);
      ("Id", Some (id_to_yojson x.id));
      ("AcceptLanguage", option_to_yojson accept_language_to_yojson x.accept_language);
    ]

let unique_tag_value_to_yojson = string_to_yojson
let unique_tag_key_to_yojson = string_to_yojson

let unique_tag_resource_identifier_to_yojson (x : unique_tag_resource_identifier) =
  assoc_to_yojson
    [
      ("Value", option_to_yojson unique_tag_value_to_yojson x.value);
      ("Key", option_to_yojson unique_tag_key_to_yojson x.key);
    ]

let ignore_errors_to_yojson = bool_to_yojson
let retain_physical_resources_to_yojson = bool_to_yojson

let terminate_provisioned_product_input_to_yojson (x : terminate_provisioned_product_input) =
  assoc_to_yojson
    [
      ( "RetainPhysicalResources",
        option_to_yojson retain_physical_resources_to_yojson x.retain_physical_resources );
      ("AcceptLanguage", option_to_yojson accept_language_to_yojson x.accept_language);
      ("IgnoreErrors", option_to_yojson ignore_errors_to_yojson x.ignore_errors);
      ("TerminateToken", Some (idempotency_token_to_yojson x.terminate_token));
      ("ProvisionedProductId", option_to_yojson id_to_yojson x.provisioned_product_id);
      ( "ProvisionedProductName",
        option_to_yojson provisioned_product_name_or_arn_to_yojson x.provisioned_product_name );
    ]

let provisioning_artifact_property_value_to_yojson = string_to_yojson

let provisioning_artifact_property_name_to_yojson (x : provisioning_artifact_property_name) =
  match x with Id -> `String "Id" | Unknown_value v -> `String v

let source_provisioning_artifact_properties_map_to_yojson tree =
  map_to_yojson provisioning_artifact_property_name_to_yojson
    provisioning_artifact_property_value_to_yojson tree

let source_provisioning_artifact_properties_to_yojson tree =
  list_to_yojson source_provisioning_artifact_properties_map_to_yojson tree

let sort_order_to_yojson (x : sort_order) =
  match x with
  | DESCENDING -> `String "DESCENDING"
  | ASCENDING -> `String "ASCENDING"
  | Unknown_value v -> `String v

let sort_field_to_yojson = string_to_yojson

let service_action_association_to_yojson (x : service_action_association) =
  assoc_to_yojson
    [
      ("ProvisioningArtifactId", Some (id_to_yojson x.provisioning_artifact_id));
      ("ProductId", Some (id_to_yojson x.product_id));
      ("ServiceActionId", Some (id_to_yojson x.service_action_id));
    ]

let service_action_associations_to_yojson tree =
  list_to_yojson service_action_association_to_yojson tree

let search_provisioned_products_page_size_to_yojson = int_to_yojson
let physical_id_to_yojson = string_to_yojson
let page_token_to_yojson = string_to_yojson

let access_level_filter_key_to_yojson (x : access_level_filter_key) =
  match x with
  | USER -> `String "User"
  | ROLE -> `String "Role"
  | ACCOUNT -> `String "Account"
  | Unknown_value v -> `String v

let access_level_filter_value_to_yojson = string_to_yojson

let access_level_filter_to_yojson (x : access_level_filter) =
  assoc_to_yojson
    [
      ("Value", option_to_yojson access_level_filter_value_to_yojson x.value);
      ("Key", option_to_yojson access_level_filter_key_to_yojson x.key);
    ]

let provisioned_product_view_filter_value_to_yojson = string_to_yojson

let provisioned_product_view_filter_values_to_yojson tree =
  list_to_yojson provisioned_product_view_filter_value_to_yojson tree

let provisioned_product_view_filter_by_to_yojson (x : provisioned_product_view_filter_by) =
  match x with SearchQuery -> `String "SearchQuery" | Unknown_value v -> `String v

let provisioned_product_filters_to_yojson tree =
  map_to_yojson provisioned_product_view_filter_by_to_yojson
    provisioned_product_view_filter_values_to_yojson tree

let search_provisioned_products_input_to_yojson (x : search_provisioned_products_input) =
  assoc_to_yojson
    [
      ("PageToken", option_to_yojson page_token_to_yojson x.page_token);
      ("PageSize", option_to_yojson search_provisioned_products_page_size_to_yojson x.page_size);
      ("SortOrder", option_to_yojson sort_order_to_yojson x.sort_order);
      ("SortBy", option_to_yojson sort_field_to_yojson x.sort_by);
      ("Filters", option_to_yojson provisioned_product_filters_to_yojson x.filters);
      ("AccessLevelFilter", option_to_yojson access_level_filter_to_yojson x.access_level_filter);
      ("AcceptLanguage", option_to_yojson accept_language_to_yojson x.accept_language);
    ]

let product_view_filter_value_to_yojson = string_to_yojson

let product_view_filter_values_to_yojson tree =
  list_to_yojson product_view_filter_value_to_yojson tree

let product_view_filter_by_to_yojson (x : product_view_filter_by) =
  match x with
  | SourceProductId -> `String "SourceProductId"
  | ProductType -> `String "ProductType"
  | Owner -> `String "Owner"
  | FullTextSearch -> `String "FullTextSearch"
  | Unknown_value v -> `String v

let product_view_filters_to_yojson tree =
  map_to_yojson product_view_filter_by_to_yojson product_view_filter_values_to_yojson tree

let page_size_max100_to_yojson = int_to_yojson

let product_view_sort_by_to_yojson (x : product_view_sort_by) =
  match x with
  | CreationDate -> `String "CreationDate"
  | VersionCount -> `String "VersionCount"
  | Title -> `String "Title"
  | Unknown_value v -> `String v

let search_products_input_to_yojson (x : search_products_input) =
  assoc_to_yojson
    [
      ("PageToken", option_to_yojson page_token_to_yojson x.page_token);
      ("SortOrder", option_to_yojson sort_order_to_yojson x.sort_order);
      ("SortBy", option_to_yojson product_view_sort_by_to_yojson x.sort_by);
      ("PageSize", option_to_yojson page_size_max100_to_yojson x.page_size);
      ("Filters", option_to_yojson product_view_filters_to_yojson x.filters);
      ("AcceptLanguage", option_to_yojson accept_language_to_yojson x.accept_language);
    ]

let page_size_to_yojson = int_to_yojson

let product_source_to_yojson (x : product_source) =
  match x with ACCOUNT -> `String "ACCOUNT" | Unknown_value v -> `String v

let search_products_as_admin_input_to_yojson (x : search_products_as_admin_input) =
  assoc_to_yojson
    [
      ("ProductSource", option_to_yojson product_source_to_yojson x.product_source);
      ("PageSize", option_to_yojson page_size_to_yojson x.page_size);
      ("PageToken", option_to_yojson page_token_to_yojson x.page_token);
      ("SortOrder", option_to_yojson sort_order_to_yojson x.sort_order);
      ("SortBy", option_to_yojson product_view_sort_by_to_yojson x.sort_by);
      ("Filters", option_to_yojson product_view_filters_to_yojson x.filters);
      ("PortfolioId", option_to_yojson id_to_yojson x.portfolio_id);
      ("AcceptLanguage", option_to_yojson accept_language_to_yojson x.accept_language);
    ]

let search_filter_value_to_yojson = string_to_yojson
let search_filter_key_to_yojson = string_to_yojson

let scan_provisioned_products_input_to_yojson (x : scan_provisioned_products_input) =
  assoc_to_yojson
    [
      ("PageToken", option_to_yojson page_token_to_yojson x.page_token);
      ("PageSize", option_to_yojson page_size_to_yojson x.page_size);
      ("AccessLevelFilter", option_to_yojson access_level_filter_to_yojson x.access_level_filter);
      ("AcceptLanguage", option_to_yojson accept_language_to_yojson x.accept_language);
    ]

let resource_type_to_yojson = string_to_yojson
let resource_id_to_yojson = string_to_yojson

let portfolio_share_type_to_yojson (x : portfolio_share_type) =
  match x with
  | AWS_ORGANIZATIONS -> `String "AWS_ORGANIZATIONS"
  | AWS_SERVICECATALOG -> `String "AWS_SERVICECATALOG"
  | IMPORTED -> `String "IMPORTED"
  | Unknown_value v -> `String v

let reject_portfolio_share_input_to_yojson (x : reject_portfolio_share_input) =
  assoc_to_yojson
    [
      ("PortfolioShareType", option_to_yojson portfolio_share_type_to_yojson x.portfolio_share_type);
      ("PortfolioId", Some (id_to_yojson x.portfolio_id));
      ("AcceptLanguage", option_to_yojson accept_language_to_yojson x.accept_language);
    ]

let output_key_to_yojson = string_to_yojson
let output_value_to_yojson = string_to_yojson
let description_to_yojson = string_to_yojson

let record_output_to_yojson (x : record_output) =
  assoc_to_yojson
    [
      ("Description", option_to_yojson description_to_yojson x.description);
      ("OutputValue", option_to_yojson output_value_to_yojson x.output_value);
      ("OutputKey", option_to_yojson output_key_to_yojson x.output_key);
    ]

let record_outputs_to_yojson tree = list_to_yojson record_output_to_yojson tree

let provisioning_preferences_to_yojson (x : provisioning_preferences) =
  assoc_to_yojson
    [
      ( "StackSetMaxConcurrencyPercentage",
        option_to_yojson stack_set_max_concurrency_percentage_to_yojson
          x.stack_set_max_concurrency_percentage );
      ( "StackSetMaxConcurrencyCount",
        option_to_yojson stack_set_max_concurrency_count_to_yojson x.stack_set_max_concurrency_count
      );
      ( "StackSetFailureTolerancePercentage",
        option_to_yojson stack_set_failure_tolerance_percentage_to_yojson
          x.stack_set_failure_tolerance_percentage );
      ( "StackSetFailureToleranceCount",
        option_to_yojson stack_set_failure_tolerance_count_to_yojson
          x.stack_set_failure_tolerance_count );
      ("StackSetRegions", option_to_yojson stack_set_regions_to_yojson x.stack_set_regions);
      ("StackSetAccounts", option_to_yojson stack_set_accounts_to_yojson x.stack_set_accounts);
    ]

let provisioning_parameter_to_yojson (x : provisioning_parameter) =
  assoc_to_yojson
    [
      ("Value", option_to_yojson parameter_value_to_yojson x.value);
      ("Key", option_to_yojson parameter_key_to_yojson x.key);
    ]

let provisioning_parameters_to_yojson tree = list_to_yojson provisioning_parameter_to_yojson tree
let disable_template_validation_to_yojson = bool_to_yojson

let provisioning_artifact_properties_to_yojson (x : provisioning_artifact_properties) =
  assoc_to_yojson
    [
      ( "DisableTemplateValidation",
        option_to_yojson disable_template_validation_to_yojson x.disable_template_validation );
      ("Type", option_to_yojson provisioning_artifact_type_to_yojson x.type_);
      ("Info", option_to_yojson provisioning_artifact_info_to_yojson x.info);
      ("Description", option_to_yojson provisioning_artifact_description_to_yojson x.description);
      ("Name", option_to_yojson provisioning_artifact_name_to_yojson x.name);
    ]

let provisioned_product_plan_name_to_yojson = string_to_yojson

let provisioned_product_plan_type_to_yojson (x : provisioned_product_plan_type) =
  match x with CLOUDFORMATION -> `String "CLOUDFORMATION" | Unknown_value v -> `String v

let notification_arn_to_yojson = string_to_yojson
let notification_arns_to_yojson tree = list_to_yojson notification_arn_to_yojson tree

let provision_product_input_to_yojson (x : provision_product_input) =
  assoc_to_yojson
    [
      ("ProvisionToken", Some (idempotency_token_to_yojson x.provision_token));
      ("NotificationArns", option_to_yojson notification_arns_to_yojson x.notification_arns);
      ("Tags", option_to_yojson tags_to_yojson x.tags);
      ( "ProvisioningPreferences",
        option_to_yojson provisioning_preferences_to_yojson x.provisioning_preferences );
      ( "ProvisioningParameters",
        option_to_yojson provisioning_parameters_to_yojson x.provisioning_parameters );
      ( "ProvisionedProductName",
        Some (provisioned_product_name_to_yojson x.provisioned_product_name) );
      ("PathName", option_to_yojson portfolio_display_name_to_yojson x.path_name);
      ("PathId", option_to_yojson id_to_yojson x.path_id);
      ( "ProvisioningArtifactName",
        option_to_yojson provisioning_artifact_name_to_yojson x.provisioning_artifact_name );
      ("ProvisioningArtifactId", option_to_yojson id_to_yojson x.provisioning_artifact_id);
      ("ProductName", option_to_yojson product_view_name_to_yojson x.product_name);
      ("ProductId", option_to_yojson id_to_yojson x.product_id);
      ("AcceptLanguage", option_to_yojson accept_language_to_yojson x.accept_language);
    ]

let product_arn_to_yojson = string_to_yojson
let principal_ar_n_to_yojson = string_to_yojson

let principal_type_to_yojson (x : principal_type) =
  match x with
  | IAM_PATTERN -> `String "IAM_PATTERN"
  | IAM -> `String "IAM"
  | Unknown_value v -> `String v

let describe_portfolio_share_type_to_yojson (x : describe_portfolio_share_type) =
  match x with
  | ORGANIZATION_MEMBER_ACCOUNT -> `String "ORGANIZATION_MEMBER_ACCOUNT"
  | ORGANIZATIONAL_UNIT -> `String "ORGANIZATIONAL_UNIT"
  | ORGANIZATION -> `String "ORGANIZATION"
  | ACCOUNT -> `String "ACCOUNT"
  | Unknown_value v -> `String v

let boolean__to_yojson = bool_to_yojson
let output_keys_to_yojson tree = list_to_yojson output_key_to_yojson tree
let engine_workflow_token_to_yojson = string_to_yojson

let engine_workflow_status_to_yojson (x : engine_workflow_status) =
  match x with
  | FAILED -> `String "FAILED"
  | SUCCEEDED -> `String "SUCCEEDED"
  | Unknown_value v -> `String v

let engine_workflow_failure_reason_to_yojson = string_to_yojson

let notify_update_provisioned_product_engine_workflow_result_input_to_yojson
    (x : notify_update_provisioned_product_engine_workflow_result_input) =
  assoc_to_yojson
    [
      ("IdempotencyToken", Some (idempotency_token_to_yojson x.idempotency_token));
      ("Outputs", option_to_yojson record_outputs_to_yojson x.outputs);
      ("FailureReason", option_to_yojson engine_workflow_failure_reason_to_yojson x.failure_reason);
      ("Status", Some (engine_workflow_status_to_yojson x.status));
      ("RecordId", Some (id_to_yojson x.record_id));
      ("WorkflowToken", Some (engine_workflow_token_to_yojson x.workflow_token));
    ]

let notify_terminate_provisioned_product_engine_workflow_result_input_to_yojson
    (x : notify_terminate_provisioned_product_engine_workflow_result_input) =
  assoc_to_yojson
    [
      ("IdempotencyToken", Some (idempotency_token_to_yojson x.idempotency_token));
      ("FailureReason", option_to_yojson engine_workflow_failure_reason_to_yojson x.failure_reason);
      ("Status", Some (engine_workflow_status_to_yojson x.status));
      ("RecordId", Some (id_to_yojson x.record_id));
      ("WorkflowToken", Some (engine_workflow_token_to_yojson x.workflow_token));
    ]

let engine_workflow_resource_identifier_to_yojson (x : engine_workflow_resource_identifier) =
  assoc_to_yojson
    [ ("UniqueTag", option_to_yojson unique_tag_resource_identifier_to_yojson x.unique_tag) ]

let notify_provision_product_engine_workflow_result_input_to_yojson
    (x : notify_provision_product_engine_workflow_result_input) =
  assoc_to_yojson
    [
      ("IdempotencyToken", Some (idempotency_token_to_yojson x.idempotency_token));
      ("Outputs", option_to_yojson record_outputs_to_yojson x.outputs);
      ( "ResourceIdentifier",
        option_to_yojson engine_workflow_resource_identifier_to_yojson x.resource_identifier );
      ("FailureReason", option_to_yojson engine_workflow_failure_reason_to_yojson x.failure_reason);
      ("Status", Some (engine_workflow_status_to_yojson x.status));
      ("RecordId", Some (id_to_yojson x.record_id));
      ("WorkflowToken", Some (engine_workflow_token_to_yojson x.workflow_token));
    ]

let list_tag_options_filters_to_yojson (x : list_tag_options_filters) =
  assoc_to_yojson
    [
      ("Active", option_to_yojson tag_option_active_to_yojson x.active);
      ("Value", option_to_yojson tag_option_value_to_yojson x.value);
      ("Key", option_to_yojson tag_option_key_to_yojson x.key);
    ]

let list_tag_options_input_to_yojson (x : list_tag_options_input) =
  assoc_to_yojson
    [
      ("PageToken", option_to_yojson page_token_to_yojson x.page_token);
      ("PageSize", option_to_yojson page_size_to_yojson x.page_size);
      ("Filters", option_to_yojson list_tag_options_filters_to_yojson x.filters);
    ]

let list_stack_instances_for_provisioned_product_input_to_yojson
    (x : list_stack_instances_for_provisioned_product_input) =
  assoc_to_yojson
    [
      ("PageSize", option_to_yojson page_size_to_yojson x.page_size);
      ("PageToken", option_to_yojson page_token_to_yojson x.page_token);
      ("ProvisionedProductId", Some (id_to_yojson x.provisioned_product_id));
      ("AcceptLanguage", option_to_yojson accept_language_to_yojson x.accept_language);
    ]

let list_service_actions_input_to_yojson (x : list_service_actions_input) =
  assoc_to_yojson
    [
      ("PageToken", option_to_yojson page_token_to_yojson x.page_token);
      ("PageSize", option_to_yojson page_size_to_yojson x.page_size);
      ("AcceptLanguage", option_to_yojson accept_language_to_yojson x.accept_language);
    ]

let list_service_actions_for_provisioning_artifact_input_to_yojson
    (x : list_service_actions_for_provisioning_artifact_input) =
  assoc_to_yojson
    [
      ("AcceptLanguage", option_to_yojson accept_language_to_yojson x.accept_language);
      ("PageToken", option_to_yojson page_token_to_yojson x.page_token);
      ("PageSize", option_to_yojson page_size_to_yojson x.page_size);
      ("ProvisioningArtifactId", Some (id_to_yojson x.provisioning_artifact_id));
      ("ProductId", Some (id_to_yojson x.product_id));
    ]

let list_resources_for_tag_option_input_to_yojson (x : list_resources_for_tag_option_input) =
  assoc_to_yojson
    [
      ("PageToken", option_to_yojson page_token_to_yojson x.page_token);
      ("PageSize", option_to_yojson page_size_to_yojson x.page_size);
      ("ResourceType", option_to_yojson resource_type_to_yojson x.resource_type);
      ("TagOptionId", Some (tag_option_id_to_yojson x.tag_option_id));
    ]

let list_record_history_search_filter_to_yojson (x : list_record_history_search_filter) =
  assoc_to_yojson
    [
      ("Value", option_to_yojson search_filter_value_to_yojson x.value);
      ("Key", option_to_yojson search_filter_key_to_yojson x.key);
    ]

let list_record_history_input_to_yojson (x : list_record_history_input) =
  assoc_to_yojson
    [
      ("PageToken", option_to_yojson page_token_to_yojson x.page_token);
      ("PageSize", option_to_yojson page_size_to_yojson x.page_size);
      ("SearchFilter", option_to_yojson list_record_history_search_filter_to_yojson x.search_filter);
      ("AccessLevelFilter", option_to_yojson access_level_filter_to_yojson x.access_level_filter);
      ("AcceptLanguage", option_to_yojson accept_language_to_yojson x.accept_language);
    ]

let list_provisioning_artifacts_input_to_yojson (x : list_provisioning_artifacts_input) =
  assoc_to_yojson
    [
      ("ProductId", Some (id_to_yojson x.product_id));
      ("AcceptLanguage", option_to_yojson accept_language_to_yojson x.accept_language);
    ]

let list_provisioning_artifacts_for_service_action_input_to_yojson
    (x : list_provisioning_artifacts_for_service_action_input) =
  assoc_to_yojson
    [
      ("AcceptLanguage", option_to_yojson accept_language_to_yojson x.accept_language);
      ("PageToken", option_to_yojson page_token_to_yojson x.page_token);
      ("PageSize", option_to_yojson page_size_to_yojson x.page_size);
      ("ServiceActionId", Some (id_to_yojson x.service_action_id));
    ]

let list_provisioned_product_plans_input_to_yojson (x : list_provisioned_product_plans_input) =
  assoc_to_yojson
    [
      ("AccessLevelFilter", option_to_yojson access_level_filter_to_yojson x.access_level_filter);
      ("PageToken", option_to_yojson page_token_to_yojson x.page_token);
      ("PageSize", option_to_yojson page_size_to_yojson x.page_size);
      ("ProvisionProductId", option_to_yojson id_to_yojson x.provision_product_id);
      ("AcceptLanguage", option_to_yojson accept_language_to_yojson x.accept_language);
    ]

let list_principals_for_portfolio_input_to_yojson (x : list_principals_for_portfolio_input) =
  assoc_to_yojson
    [
      ("PageToken", option_to_yojson page_token_to_yojson x.page_token);
      ("PageSize", option_to_yojson page_size_to_yojson x.page_size);
      ("PortfolioId", Some (id_to_yojson x.portfolio_id));
      ("AcceptLanguage", option_to_yojson accept_language_to_yojson x.accept_language);
    ]

let list_portfolios_input_to_yojson (x : list_portfolios_input) =
  assoc_to_yojson
    [
      ("PageSize", option_to_yojson page_size_max100_to_yojson x.page_size);
      ("PageToken", option_to_yojson page_token_to_yojson x.page_token);
      ("AcceptLanguage", option_to_yojson accept_language_to_yojson x.accept_language);
    ]

let list_portfolios_for_product_input_to_yojson (x : list_portfolios_for_product_input) =
  assoc_to_yojson
    [
      ("PageSize", option_to_yojson page_size_max100_to_yojson x.page_size);
      ("PageToken", option_to_yojson page_token_to_yojson x.page_token);
      ("ProductId", Some (id_to_yojson x.product_id));
      ("AcceptLanguage", option_to_yojson accept_language_to_yojson x.accept_language);
    ]

let list_portfolio_access_input_to_yojson (x : list_portfolio_access_input) =
  assoc_to_yojson
    [
      ("PageSize", option_to_yojson page_size_max100_to_yojson x.page_size);
      ("PageToken", option_to_yojson page_token_to_yojson x.page_token);
      ("OrganizationParentId", option_to_yojson id_to_yojson x.organization_parent_id);
      ("PortfolioId", Some (id_to_yojson x.portfolio_id));
      ("AcceptLanguage", option_to_yojson accept_language_to_yojson x.accept_language);
    ]

let list_organization_portfolio_access_input_to_yojson
    (x : list_organization_portfolio_access_input) =
  assoc_to_yojson
    [
      ("PageSize", option_to_yojson page_size_to_yojson x.page_size);
      ("PageToken", option_to_yojson page_token_to_yojson x.page_token);
      ("OrganizationNodeType", Some (organization_node_type_to_yojson x.organization_node_type));
      ("PortfolioId", Some (id_to_yojson x.portfolio_id));
      ("AcceptLanguage", option_to_yojson accept_language_to_yojson x.accept_language);
    ]

let list_launch_paths_input_to_yojson (x : list_launch_paths_input) =
  assoc_to_yojson
    [
      ("PageToken", option_to_yojson page_token_to_yojson x.page_token);
      ("PageSize", option_to_yojson page_size_to_yojson x.page_size);
      ("ProductId", Some (id_to_yojson x.product_id));
      ("AcceptLanguage", option_to_yojson accept_language_to_yojson x.accept_language);
    ]

let list_constraints_for_portfolio_input_to_yojson (x : list_constraints_for_portfolio_input) =
  assoc_to_yojson
    [
      ("PageToken", option_to_yojson page_token_to_yojson x.page_token);
      ("PageSize", option_to_yojson page_size_to_yojson x.page_size);
      ("ProductId", option_to_yojson id_to_yojson x.product_id);
      ("PortfolioId", Some (id_to_yojson x.portfolio_id));
      ("AcceptLanguage", option_to_yojson accept_language_to_yojson x.accept_language);
    ]

let budget_name_to_yojson = string_to_yojson

let list_budgets_for_resource_input_to_yojson (x : list_budgets_for_resource_input) =
  assoc_to_yojson
    [
      ("PageToken", option_to_yojson page_token_to_yojson x.page_token);
      ("PageSize", option_to_yojson page_size_to_yojson x.page_size);
      ("ResourceId", Some (id_to_yojson x.resource_id));
      ("AcceptLanguage", option_to_yojson accept_language_to_yojson x.accept_language);
    ]

let list_accepted_portfolio_shares_input_to_yojson (x : list_accepted_portfolio_shares_input) =
  assoc_to_yojson
    [
      ("PortfolioShareType", option_to_yojson portfolio_share_type_to_yojson x.portfolio_share_type);
      ("PageSize", option_to_yojson page_size_max100_to_yojson x.page_size);
      ("PageToken", option_to_yojson page_token_to_yojson x.page_token);
      ("AcceptLanguage", option_to_yojson accept_language_to_yojson x.accept_language);
    ]

let import_as_provisioned_product_input_to_yojson (x : import_as_provisioned_product_input) =
  assoc_to_yojson
    [
      ("IdempotencyToken", Some (idempotency_token_to_yojson x.idempotency_token));
      ("PhysicalId", Some (physical_id_to_yojson x.physical_id));
      ( "ProvisionedProductName",
        Some (provisioned_product_name_to_yojson x.provisioned_product_name) );
      ("ProvisioningArtifactId", Some (id_to_yojson x.provisioning_artifact_id));
      ("ProductId", Some (id_to_yojson x.product_id));
      ("AcceptLanguage", option_to_yojson accept_language_to_yojson x.accept_language);
    ]

let get_provisioned_product_outputs_input_to_yojson (x : get_provisioned_product_outputs_input) =
  assoc_to_yojson
    [
      ("PageToken", option_to_yojson page_token_to_yojson x.page_token);
      ("PageSize", option_to_yojson page_size_to_yojson x.page_size);
      ("OutputKeys", option_to_yojson output_keys_to_yojson x.output_keys);
      ( "ProvisionedProductName",
        option_to_yojson provisioned_product_name_to_yojson x.provisioned_product_name );
      ("ProvisionedProductId", option_to_yojson id_to_yojson x.provisioned_product_id);
      ("AcceptLanguage", option_to_yojson accept_language_to_yojson x.accept_language);
    ]

let get_aws_organizations_access_status_input_to_yojson = unit_to_yojson
let execution_parameter_key_to_yojson = string_to_yojson
let execution_parameter_value_to_yojson = string_to_yojson

let execution_parameter_value_list_to_yojson tree =
  list_to_yojson execution_parameter_value_to_yojson tree

let execution_parameter_map_to_yojson tree =
  map_to_yojson execution_parameter_key_to_yojson execution_parameter_value_list_to_yojson tree

let execute_provisioned_product_service_action_input_to_yojson
    (x : execute_provisioned_product_service_action_input) =
  assoc_to_yojson
    [
      ("Parameters", option_to_yojson execution_parameter_map_to_yojson x.parameters);
      ("AcceptLanguage", option_to_yojson accept_language_to_yojson x.accept_language);
      ("ExecuteToken", Some (idempotency_token_to_yojson x.execute_token));
      ("ServiceActionId", Some (id_to_yojson x.service_action_id));
      ("ProvisionedProductId", Some (id_to_yojson x.provisioned_product_id));
    ]

let execute_provisioned_product_plan_input_to_yojson (x : execute_provisioned_product_plan_input) =
  assoc_to_yojson
    [
      ("IdempotencyToken", Some (idempotency_token_to_yojson x.idempotency_token));
      ("PlanId", Some (id_to_yojson x.plan_id));
      ("AcceptLanguage", option_to_yojson accept_language_to_yojson x.accept_language);
    ]

let enable_aws_organizations_access_input_to_yojson = unit_to_yojson

let disassociate_tag_option_from_resource_input_to_yojson
    (x : disassociate_tag_option_from_resource_input) =
  assoc_to_yojson
    [
      ("TagOptionId", Some (tag_option_id_to_yojson x.tag_option_id));
      ("ResourceId", Some (resource_id_to_yojson x.resource_id));
    ]

let disassociate_service_action_from_provisioning_artifact_input_to_yojson
    (x : disassociate_service_action_from_provisioning_artifact_input) =
  assoc_to_yojson
    [
      ( "IdempotencyToken",
        Some
          (idempotency_token_to_yojson
             (match x.idempotency_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("AcceptLanguage", option_to_yojson accept_language_to_yojson x.accept_language);
      ("ServiceActionId", Some (id_to_yojson x.service_action_id));
      ("ProvisioningArtifactId", Some (id_to_yojson x.provisioning_artifact_id));
      ("ProductId", Some (id_to_yojson x.product_id));
    ]

let disassociate_product_from_portfolio_input_to_yojson
    (x : disassociate_product_from_portfolio_input) =
  assoc_to_yojson
    [
      ("PortfolioId", Some (id_to_yojson x.portfolio_id));
      ("ProductId", Some (id_to_yojson x.product_id));
      ("AcceptLanguage", option_to_yojson accept_language_to_yojson x.accept_language);
    ]

let disassociate_principal_from_portfolio_input_to_yojson
    (x : disassociate_principal_from_portfolio_input) =
  assoc_to_yojson
    [
      ("PrincipalType", option_to_yojson principal_type_to_yojson x.principal_type);
      ("PrincipalARN", Some (principal_ar_n_to_yojson x.principal_ar_n));
      ("PortfolioId", Some (id_to_yojson x.portfolio_id));
      ("AcceptLanguage", option_to_yojson accept_language_to_yojson x.accept_language);
    ]

let disassociate_budget_from_resource_input_to_yojson (x : disassociate_budget_from_resource_input)
    =
  assoc_to_yojson
    [
      ("ResourceId", Some (id_to_yojson x.resource_id));
      ("BudgetName", Some (budget_name_to_yojson x.budget_name));
    ]

let disable_aws_organizations_access_input_to_yojson = unit_to_yojson

let describe_tag_option_input_to_yojson (x : describe_tag_option_input) =
  assoc_to_yojson [ ("Id", Some (tag_option_id_to_yojson x.id)) ]

let describe_service_action_input_to_yojson (x : describe_service_action_input) =
  assoc_to_yojson
    [
      ("AcceptLanguage", option_to_yojson accept_language_to_yojson x.accept_language);
      ("Id", Some (id_to_yojson x.id));
    ]

let describe_service_action_execution_parameters_input_to_yojson
    (x : describe_service_action_execution_parameters_input) =
  assoc_to_yojson
    [
      ("AcceptLanguage", option_to_yojson accept_language_to_yojson x.accept_language);
      ("ServiceActionId", Some (id_to_yojson x.service_action_id));
      ("ProvisionedProductId", Some (id_to_yojson x.provisioned_product_id));
    ]

let describe_record_input_to_yojson (x : describe_record_input) =
  assoc_to_yojson
    [
      ("PageSize", option_to_yojson page_size_to_yojson x.page_size);
      ("PageToken", option_to_yojson page_token_to_yojson x.page_token);
      ("Id", Some (id_to_yojson x.id));
      ("AcceptLanguage", option_to_yojson accept_language_to_yojson x.accept_language);
    ]

let describe_provisioning_parameters_input_to_yojson (x : describe_provisioning_parameters_input) =
  assoc_to_yojson
    [
      ("PathName", option_to_yojson portfolio_display_name_to_yojson x.path_name);
      ("PathId", option_to_yojson id_to_yojson x.path_id);
      ( "ProvisioningArtifactName",
        option_to_yojson provisioning_artifact_name_to_yojson x.provisioning_artifact_name );
      ("ProvisioningArtifactId", option_to_yojson id_to_yojson x.provisioning_artifact_id);
      ("ProductName", option_to_yojson product_view_name_to_yojson x.product_name);
      ("ProductId", option_to_yojson id_to_yojson x.product_id);
      ("AcceptLanguage", option_to_yojson accept_language_to_yojson x.accept_language);
    ]

let describe_provisioning_artifact_input_to_yojson (x : describe_provisioning_artifact_input) =
  assoc_to_yojson
    [
      ( "IncludeProvisioningArtifactParameters",
        option_to_yojson boolean__to_yojson x.include_provisioning_artifact_parameters );
      ("Verbose", option_to_yojson verbose_to_yojson x.verbose);
      ("ProductName", option_to_yojson product_view_name_to_yojson x.product_name);
      ( "ProvisioningArtifactName",
        option_to_yojson provisioning_artifact_name_to_yojson x.provisioning_artifact_name );
      ("ProductId", option_to_yojson id_to_yojson x.product_id);
      ("ProvisioningArtifactId", option_to_yojson id_to_yojson x.provisioning_artifact_id);
      ("AcceptLanguage", option_to_yojson accept_language_to_yojson x.accept_language);
    ]

let describe_provisioned_product_plan_input_to_yojson (x : describe_provisioned_product_plan_input)
    =
  assoc_to_yojson
    [
      ("PageToken", option_to_yojson page_token_to_yojson x.page_token);
      ("PageSize", option_to_yojson page_size_to_yojson x.page_size);
      ("PlanId", Some (id_to_yojson x.plan_id));
      ("AcceptLanguage", option_to_yojson accept_language_to_yojson x.accept_language);
    ]

let describe_provisioned_product_input_to_yojson (x : describe_provisioned_product_input) =
  assoc_to_yojson
    [
      ("Name", option_to_yojson provisioned_product_name_to_yojson x.name);
      ("Id", option_to_yojson id_to_yojson x.id);
      ("AcceptLanguage", option_to_yojson accept_language_to_yojson x.accept_language);
    ]

let describe_product_view_input_to_yojson (x : describe_product_view_input) =
  assoc_to_yojson
    [
      ("Id", Some (id_to_yojson x.id));
      ("AcceptLanguage", option_to_yojson accept_language_to_yojson x.accept_language);
    ]

let describe_product_input_to_yojson (x : describe_product_input) =
  assoc_to_yojson
    [
      ("Name", option_to_yojson product_view_name_to_yojson x.name);
      ("Id", option_to_yojson id_to_yojson x.id);
      ("AcceptLanguage", option_to_yojson accept_language_to_yojson x.accept_language);
    ]

let describe_product_as_admin_input_to_yojson (x : describe_product_as_admin_input) =
  assoc_to_yojson
    [
      ("SourcePortfolioId", option_to_yojson id_to_yojson x.source_portfolio_id);
      ("Name", option_to_yojson product_view_name_to_yojson x.name);
      ("Id", option_to_yojson id_to_yojson x.id);
      ("AcceptLanguage", option_to_yojson accept_language_to_yojson x.accept_language);
    ]

let describe_portfolio_shares_input_to_yojson (x : describe_portfolio_shares_input) =
  assoc_to_yojson
    [
      ("PageSize", option_to_yojson page_size_max100_to_yojson x.page_size);
      ("PageToken", option_to_yojson page_token_to_yojson x.page_token);
      ("Type", Some (describe_portfolio_share_type_to_yojson x.type_));
      ("PortfolioId", Some (id_to_yojson x.portfolio_id));
    ]

let describe_portfolio_share_status_input_to_yojson (x : describe_portfolio_share_status_input) =
  assoc_to_yojson [ ("PortfolioShareToken", Some (id_to_yojson x.portfolio_share_token)) ]

let describe_portfolio_input_to_yojson (x : describe_portfolio_input) =
  assoc_to_yojson
    [
      ("Id", Some (id_to_yojson x.id));
      ("AcceptLanguage", option_to_yojson accept_language_to_yojson x.accept_language);
    ]

let describe_copy_product_status_input_to_yojson (x : describe_copy_product_status_input) =
  assoc_to_yojson
    [
      ("CopyProductToken", Some (id_to_yojson x.copy_product_token));
      ("AcceptLanguage", option_to_yojson accept_language_to_yojson x.accept_language);
    ]

let describe_constraint_input_to_yojson (x : describe_constraint_input) =
  assoc_to_yojson
    [
      ("Id", Some (id_to_yojson x.id));
      ("AcceptLanguage", option_to_yojson accept_language_to_yojson x.accept_language);
    ]

let delete_tag_option_input_to_yojson (x : delete_tag_option_input) =
  assoc_to_yojson [ ("Id", Some (tag_option_id_to_yojson x.id)) ]

let delete_service_action_input_to_yojson (x : delete_service_action_input) =
  assoc_to_yojson
    [
      ( "IdempotencyToken",
        Some
          (idempotency_token_to_yojson
             (match x.idempotency_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("AcceptLanguage", option_to_yojson accept_language_to_yojson x.accept_language);
      ("Id", Some (id_to_yojson x.id));
    ]

let delete_provisioning_artifact_input_to_yojson (x : delete_provisioning_artifact_input) =
  assoc_to_yojson
    [
      ("ProvisioningArtifactId", Some (id_to_yojson x.provisioning_artifact_id));
      ("ProductId", Some (id_to_yojson x.product_id));
      ("AcceptLanguage", option_to_yojson accept_language_to_yojson x.accept_language);
    ]

let delete_provisioned_product_plan_input_to_yojson (x : delete_provisioned_product_plan_input) =
  assoc_to_yojson
    [
      ("IgnoreErrors", option_to_yojson ignore_errors_to_yojson x.ignore_errors);
      ("PlanId", Some (id_to_yojson x.plan_id));
      ("AcceptLanguage", option_to_yojson accept_language_to_yojson x.accept_language);
    ]

let delete_product_input_to_yojson (x : delete_product_input) =
  assoc_to_yojson
    [
      ("Id", Some (id_to_yojson x.id));
      ("AcceptLanguage", option_to_yojson accept_language_to_yojson x.accept_language);
    ]

let delete_portfolio_share_input_to_yojson (x : delete_portfolio_share_input) =
  assoc_to_yojson
    [
      ("OrganizationNode", option_to_yojson organization_node_to_yojson x.organization_node);
      ("AccountId", option_to_yojson account_id_to_yojson x.account_id);
      ("PortfolioId", Some (id_to_yojson x.portfolio_id));
      ("AcceptLanguage", option_to_yojson accept_language_to_yojson x.accept_language);
    ]

let delete_portfolio_input_to_yojson (x : delete_portfolio_input) =
  assoc_to_yojson
    [
      ("Id", Some (id_to_yojson x.id));
      ("AcceptLanguage", option_to_yojson accept_language_to_yojson x.accept_language);
    ]

let delete_constraint_input_to_yojson (x : delete_constraint_input) =
  assoc_to_yojson
    [
      ("Id", Some (id_to_yojson x.id));
      ("AcceptLanguage", option_to_yojson accept_language_to_yojson x.accept_language);
    ]

let create_tag_option_input_to_yojson (x : create_tag_option_input) =
  assoc_to_yojson
    [
      ("Value", Some (tag_option_value_to_yojson x.value));
      ("Key", Some (tag_option_key_to_yojson x.key));
    ]

let create_service_action_input_to_yojson (x : create_service_action_input) =
  assoc_to_yojson
    [
      ("IdempotencyToken", Some (idempotency_token_to_yojson x.idempotency_token));
      ("AcceptLanguage", option_to_yojson accept_language_to_yojson x.accept_language);
      ("Description", option_to_yojson service_action_description_to_yojson x.description);
      ("Definition", Some (service_action_definition_map_to_yojson x.definition));
      ("DefinitionType", Some (service_action_definition_type_to_yojson x.definition_type));
      ("Name", Some (service_action_name_to_yojson x.name));
    ]

let create_provisioning_artifact_input_to_yojson (x : create_provisioning_artifact_input) =
  assoc_to_yojson
    [
      ("IdempotencyToken", Some (idempotency_token_to_yojson x.idempotency_token));
      ("Parameters", Some (provisioning_artifact_properties_to_yojson x.parameters));
      ("ProductId", Some (id_to_yojson x.product_id));
      ("AcceptLanguage", option_to_yojson accept_language_to_yojson x.accept_language);
    ]

let create_provisioned_product_plan_input_to_yojson (x : create_provisioned_product_plan_input) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tags_to_yojson x.tags);
      ("IdempotencyToken", Some (idempotency_token_to_yojson x.idempotency_token));
      ( "ProvisioningParameters",
        option_to_yojson update_provisioning_parameters_to_yojson x.provisioning_parameters );
      ("ProvisioningArtifactId", Some (id_to_yojson x.provisioning_artifact_id));
      ( "ProvisionedProductName",
        Some (provisioned_product_name_to_yojson x.provisioned_product_name) );
      ("ProductId", Some (id_to_yojson x.product_id));
      ("PathId", option_to_yojson id_to_yojson x.path_id);
      ("NotificationArns", option_to_yojson notification_arns_to_yojson x.notification_arns);
      ("PlanType", Some (provisioned_product_plan_type_to_yojson x.plan_type));
      ("PlanName", Some (provisioned_product_plan_name_to_yojson x.plan_name));
      ("AcceptLanguage", option_to_yojson accept_language_to_yojson x.accept_language);
    ]

let create_product_input_to_yojson (x : create_product_input) =
  assoc_to_yojson
    [
      ("SourceConnection", option_to_yojson source_connection_to_yojson x.source_connection);
      ("IdempotencyToken", Some (idempotency_token_to_yojson x.idempotency_token));
      ( "ProvisioningArtifactParameters",
        option_to_yojson provisioning_artifact_properties_to_yojson
          x.provisioning_artifact_parameters );
      ("Tags", option_to_yojson add_tags_to_yojson x.tags);
      ("ProductType", Some (product_type_to_yojson x.product_type));
      ("SupportUrl", option_to_yojson support_url_to_yojson x.support_url);
      ("SupportEmail", option_to_yojson support_email_to_yojson x.support_email);
      ("SupportDescription", option_to_yojson support_description_to_yojson x.support_description);
      ("Distributor", option_to_yojson product_view_owner_to_yojson x.distributor);
      ("Description", option_to_yojson product_view_short_description_to_yojson x.description);
      ("Owner", Some (product_view_owner_to_yojson x.owner));
      ("Name", Some (product_view_name_to_yojson x.name));
      ("AcceptLanguage", option_to_yojson accept_language_to_yojson x.accept_language);
    ]

let create_portfolio_share_input_to_yojson (x : create_portfolio_share_input) =
  assoc_to_yojson
    [
      ("SharePrincipals", option_to_yojson boolean__to_yojson x.share_principals);
      ("ShareTagOptions", option_to_yojson boolean__to_yojson x.share_tag_options);
      ("OrganizationNode", option_to_yojson organization_node_to_yojson x.organization_node);
      ("AccountId", option_to_yojson account_id_to_yojson x.account_id);
      ("PortfolioId", Some (id_to_yojson x.portfolio_id));
      ("AcceptLanguage", option_to_yojson accept_language_to_yojson x.accept_language);
    ]

let create_portfolio_input_to_yojson (x : create_portfolio_input) =
  assoc_to_yojson
    [
      ("IdempotencyToken", Some (idempotency_token_to_yojson x.idempotency_token));
      ("Tags", option_to_yojson add_tags_to_yojson x.tags);
      ("ProviderName", Some (provider_name_to_yojson x.provider_name));
      ("Description", option_to_yojson portfolio_description_to_yojson x.description);
      ("DisplayName", Some (portfolio_display_name_to_yojson x.display_name));
      ("AcceptLanguage", option_to_yojson accept_language_to_yojson x.accept_language);
    ]

let create_constraint_input_to_yojson (x : create_constraint_input) =
  assoc_to_yojson
    [
      ("IdempotencyToken", Some (idempotency_token_to_yojson x.idempotency_token));
      ("Description", option_to_yojson constraint_description_to_yojson x.description);
      ("Type", Some (constraint_type_to_yojson x.type_));
      ("Parameters", Some (constraint_parameters_to_yojson x.parameters));
      ("ProductId", Some (id_to_yojson x.product_id));
      ("PortfolioId", Some (id_to_yojson x.portfolio_id));
      ("AcceptLanguage", option_to_yojson accept_language_to_yojson x.accept_language);
    ]

let copy_option_to_yojson (x : copy_option) =
  match x with CopyTags -> `String "CopyTags" | Unknown_value v -> `String v

let copy_options_to_yojson tree = list_to_yojson copy_option_to_yojson tree

let copy_product_input_to_yojson (x : copy_product_input) =
  assoc_to_yojson
    [
      ("IdempotencyToken", Some (idempotency_token_to_yojson x.idempotency_token));
      ("CopyOptions", option_to_yojson copy_options_to_yojson x.copy_options);
      ( "SourceProvisioningArtifactIdentifiers",
        option_to_yojson source_provisioning_artifact_properties_to_yojson
          x.source_provisioning_artifact_identifiers );
      ("TargetProductName", option_to_yojson product_view_name_to_yojson x.target_product_name);
      ("TargetProductId", option_to_yojson id_to_yojson x.target_product_id);
      ("SourceProductArn", Some (product_arn_to_yojson x.source_product_arn));
      ("AcceptLanguage", option_to_yojson accept_language_to_yojson x.accept_language);
    ]

let batch_disassociate_service_action_from_provisioning_artifact_input_to_yojson
    (x : batch_disassociate_service_action_from_provisioning_artifact_input) =
  assoc_to_yojson
    [
      ("AcceptLanguage", option_to_yojson accept_language_to_yojson x.accept_language);
      ( "ServiceActionAssociations",
        Some (service_action_associations_to_yojson x.service_action_associations) );
    ]

let batch_associate_service_action_with_provisioning_artifact_input_to_yojson
    (x : batch_associate_service_action_with_provisioning_artifact_input) =
  assoc_to_yojson
    [
      ("AcceptLanguage", option_to_yojson accept_language_to_yojson x.accept_language);
      ( "ServiceActionAssociations",
        Some (service_action_associations_to_yojson x.service_action_associations) );
    ]

let associate_tag_option_with_resource_input_to_yojson
    (x : associate_tag_option_with_resource_input) =
  assoc_to_yojson
    [
      ("TagOptionId", Some (tag_option_id_to_yojson x.tag_option_id));
      ("ResourceId", Some (resource_id_to_yojson x.resource_id));
    ]

let associate_service_action_with_provisioning_artifact_input_to_yojson
    (x : associate_service_action_with_provisioning_artifact_input) =
  assoc_to_yojson
    [
      ( "IdempotencyToken",
        Some
          (idempotency_token_to_yojson
             (match x.idempotency_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("AcceptLanguage", option_to_yojson accept_language_to_yojson x.accept_language);
      ("ServiceActionId", Some (id_to_yojson x.service_action_id));
      ("ProvisioningArtifactId", Some (id_to_yojson x.provisioning_artifact_id));
      ("ProductId", Some (id_to_yojson x.product_id));
    ]

let associate_product_with_portfolio_input_to_yojson (x : associate_product_with_portfolio_input) =
  assoc_to_yojson
    [
      ("SourcePortfolioId", option_to_yojson id_to_yojson x.source_portfolio_id);
      ("PortfolioId", Some (id_to_yojson x.portfolio_id));
      ("ProductId", Some (id_to_yojson x.product_id));
      ("AcceptLanguage", option_to_yojson accept_language_to_yojson x.accept_language);
    ]

let associate_principal_with_portfolio_input_to_yojson
    (x : associate_principal_with_portfolio_input) =
  assoc_to_yojson
    [
      ("PrincipalType", Some (principal_type_to_yojson x.principal_type));
      ("PrincipalARN", Some (principal_ar_n_to_yojson x.principal_ar_n));
      ("PortfolioId", Some (id_to_yojson x.portfolio_id));
      ("AcceptLanguage", option_to_yojson accept_language_to_yojson x.accept_language);
    ]

let associate_budget_with_resource_input_to_yojson (x : associate_budget_with_resource_input) =
  assoc_to_yojson
    [
      ("ResourceId", Some (id_to_yojson x.resource_id));
      ("BudgetName", Some (budget_name_to_yojson x.budget_name));
    ]

let accept_portfolio_share_input_to_yojson (x : accept_portfolio_share_input) =
  assoc_to_yojson
    [
      ("PortfolioShareType", option_to_yojson portfolio_share_type_to_yojson x.portfolio_share_type);
      ("PortfolioId", Some (id_to_yojson x.portfolio_id));
      ("AcceptLanguage", option_to_yojson accept_language_to_yojson x.accept_language);
    ]
