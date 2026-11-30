open Smaws_Lib.Json.SerializeHelpers
open Types

let order_string_to_yojson (x : order_string) =
  match x with DESC -> `String "DESC" | ASC -> `String "ASC" | Unknown_value v -> `String v

let user_preferred_region_to_yojson = string_to_yojson
let usage_metric_percentage_adjust_to_yojson = double_to_yojson
let usage_metric_basis_name_to_yojson = string_to_yojson

let usage_metric_basis_to_yojson (x : usage_metric_basis) =
  assoc_to_yojson
    [
      ( "percentageAdjust",
        option_to_yojson usage_metric_percentage_adjust_to_yojson x.percentage_adjust );
      ("name", option_to_yojson usage_metric_basis_name_to_yojson x.name);
    ]

let application_id_to_yojson = string_to_yojson
let application_name_to_yojson = string_to_yojson
let application_description_to_yojson = string_to_yojson
let application_wave_to_yojson = string_to_yojson

let update_application_request_to_yojson (x : update_application_request) =
  assoc_to_yojson
    [
      ("wave", option_to_yojson application_wave_to_yojson x.wave);
      ("description", option_to_yojson application_description_to_yojson x.description);
      ("name", option_to_yojson application_name_to_yojson x.name);
      ("configurationId", Some (application_id_to_yojson x.configuration_id));
    ]

let uui_d_to_yojson = string_to_yojson
let import_task_identifier_to_yojson = string_to_yojson
let to_delete_identifier_list_to_yojson tree = list_to_yojson import_task_identifier_to_yojson tree
let time_stamp_to_yojson = timestamp_epoch_seconds_to_yojson

let term_length_to_yojson (x : term_length) =
  match x with
  | THREE_YEAR -> `String "THREE_YEAR"
  | ONE_YEAR -> `String "ONE_YEAR"
  | Unknown_value v -> `String v

let tenancy_to_yojson (x : tenancy) =
  match x with
  | SHARED -> `String "SHARED"
  | DEDICATED -> `String "DEDICATED"
  | Unknown_value v -> `String v

let tag_value_to_yojson = string_to_yojson
let tag_key_to_yojson = string_to_yojson

let tag_to_yojson (x : tag) =
  assoc_to_yojson
    [ ("value", Some (tag_value_to_yojson x.value)); ("key", Some (tag_key_to_yojson x.key)) ]

let tag_set_to_yojson tree = list_to_yojson tag_to_yojson tree
let filter_name_to_yojson = string_to_yojson
let filter_value_to_yojson = string_to_yojson
let filter_values_to_yojson tree = list_to_yojson filter_value_to_yojson tree

let tag_filter_to_yojson (x : tag_filter) =
  assoc_to_yojson
    [
      ("values", Some (filter_values_to_yojson x.values));
      ("name", Some (filter_name_to_yojson x.name));
    ]

let tag_filters_to_yojson tree = list_to_yojson tag_filter_to_yojson tree
let string__to_yojson = string_to_yojson
let boolean__to_yojson = bool_to_yojson
let agent_id_to_yojson = string_to_yojson
let agent_ids_to_yojson tree = list_to_yojson agent_id_to_yojson tree

let stop_data_collection_by_agent_ids_request_to_yojson
    (x : stop_data_collection_by_agent_ids_request) =
  assoc_to_yojson [ ("agentIds", Some (agent_ids_to_yojson x.agent_ids)) ]

let configurations_export_id_to_yojson = string_to_yojson

let stop_continuous_export_request_to_yojson (x : stop_continuous_export_request) =
  assoc_to_yojson [ ("exportId", Some (configurations_export_id_to_yojson x.export_id)) ]

let client_request_token_to_yojson = string_to_yojson
let import_task_name_to_yojson = string_to_yojson
let import_ur_l_to_yojson = string_to_yojson
let integer_to_yojson = int_to_yojson

let start_import_task_request_to_yojson (x : start_import_task_request) =
  assoc_to_yojson
    [
      ("importUrl", Some (import_ur_l_to_yojson x.import_url));
      ("name", Some (import_task_name_to_yojson x.name));
      ( "clientRequestToken",
        Some
          (client_request_token_to_yojson
             (match x.client_request_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ()))
      );
    ]

let export_data_format_to_yojson (x : export_data_format) =
  match x with CSV -> `String "CSV" | Unknown_value v -> `String v

let export_data_formats_to_yojson tree = list_to_yojson export_data_format_to_yojson tree
let condition_to_yojson = string_to_yojson

let export_filter_to_yojson (x : export_filter) =
  assoc_to_yojson
    [
      ("condition", Some (condition_to_yojson x.condition));
      ("values", Some (filter_values_to_yojson x.values));
      ("name", Some (filter_name_to_yojson x.name));
    ]

let export_filters_to_yojson tree = list_to_yojson export_filter_to_yojson tree
let export_enabled_to_yojson = bool_to_yojson
let ec2_instance_type_to_yojson = string_to_yojson
let excluded_instance_types_to_yojson tree = list_to_yojson ec2_instance_type_to_yojson tree

let purchasing_option_to_yojson (x : purchasing_option) =
  match x with
  | NO_UPFRONT -> `String "NO_UPFRONT"
  | PARTIAL_UPFRONT -> `String "PARTIAL_UPFRONT"
  | ALL_UPFRONT -> `String "ALL_UPFRONT"
  | Unknown_value v -> `String v

let offering_class_to_yojson (x : offering_class) =
  match x with
  | CONVERTIBLE -> `String "CONVERTIBLE"
  | STANDARD -> `String "STANDARD"
  | Unknown_value v -> `String v

let reserved_instance_options_to_yojson (x : reserved_instance_options) =
  assoc_to_yojson
    [
      ("termLength", Some (term_length_to_yojson x.term_length));
      ("offeringClass", Some (offering_class_to_yojson x.offering_class));
      ("purchasingOption", Some (purchasing_option_to_yojson x.purchasing_option));
    ]

let ec2_recommendations_export_preferences_to_yojson (x : ec2_recommendations_export_preferences) =
  assoc_to_yojson
    [
      ( "reservedInstanceOptions",
        option_to_yojson reserved_instance_options_to_yojson x.reserved_instance_options );
      ("preferredRegion", option_to_yojson user_preferred_region_to_yojson x.preferred_region);
      ( "excludedInstanceTypes",
        option_to_yojson excluded_instance_types_to_yojson x.excluded_instance_types );
      ("tenancy", option_to_yojson tenancy_to_yojson x.tenancy);
      ( "ramPerformanceMetricBasis",
        option_to_yojson usage_metric_basis_to_yojson x.ram_performance_metric_basis );
      ( "cpuPerformanceMetricBasis",
        option_to_yojson usage_metric_basis_to_yojson x.cpu_performance_metric_basis );
      ("enabled", option_to_yojson export_enabled_to_yojson x.enabled);
    ]

let export_preferences_to_yojson (x : export_preferences) =
  match x with
  | Ec2RecommendationsPreferences arg ->
      assoc_to_yojson
        [
          ( "ec2RecommendationsPreferences",
            Some (ec2_recommendations_export_preferences_to_yojson arg) );
        ]
  | Unknown_value _ ->
      Stdlib.invalid_arg "export_preferences: Unknown_value has no value to serialise"

let start_export_task_request_to_yojson (x : start_export_task_request) =
  assoc_to_yojson
    [
      ("preferences", option_to_yojson export_preferences_to_yojson x.preferences);
      ("endTime", option_to_yojson time_stamp_to_yojson x.end_time);
      ("startTime", option_to_yojson time_stamp_to_yojson x.start_time);
      ("filters", option_to_yojson export_filters_to_yojson x.filters);
      ("exportDataFormat", option_to_yojson export_data_formats_to_yojson x.export_data_format);
    ]

let start_data_collection_by_agent_ids_request_to_yojson
    (x : start_data_collection_by_agent_ids_request) =
  assoc_to_yojson [ ("agentIds", Some (agent_ids_to_yojson x.agent_ids)) ]

let start_continuous_export_request_to_yojson = unit_to_yojson

let deletion_configuration_item_type_to_yojson (x : deletion_configuration_item_type) =
  match x with SERVER -> `String "SERVER" | Unknown_value v -> `String v

let configuration_id_to_yojson = string_to_yojson
let configuration_id_list_to_yojson tree = list_to_yojson configuration_id_to_yojson tree

let start_batch_delete_configuration_task_request_to_yojson
    (x : start_batch_delete_configuration_task_request) =
  assoc_to_yojson
    [
      ("configurationIds", Some (configuration_id_list_to_yojson x.configuration_ids));
      ("configurationType", Some (deletion_configuration_item_type_to_yojson x.configuration_type));
    ]

let order_by_element_field_name_to_yojson = string_to_yojson

let order_by_element_to_yojson (x : order_by_element) =
  assoc_to_yojson
    [
      ("sortOrder", option_to_yojson order_string_to_yojson x.sort_order);
      ("fieldName", Some (order_by_element_field_name_to_yojson x.field_name));
    ]

let order_by_list_to_yojson tree = list_to_yojson order_by_element_to_yojson tree
let next_token_to_yojson = string_to_yojson

let list_server_neighbors_request_to_yojson (x : list_server_neighbors_request) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson string__to_yojson x.next_token);
      ("maxResults", option_to_yojson integer_to_yojson x.max_results);
      ( "neighborConfigurationIds",
        option_to_yojson configuration_id_list_to_yojson x.neighbor_configuration_ids );
      ("portInformationNeeded", option_to_yojson boolean__to_yojson x.port_information_needed);
      ("configurationId", Some (configuration_id_to_yojson x.configuration_id));
    ]

let configuration_item_type_to_yojson (x : configuration_item_type) =
  match x with
  | APPLICATION -> `String "APPLICATION"
  | CONNECTIONS -> `String "CONNECTION"
  | PROCESS -> `String "PROCESS"
  | SERVER -> `String "SERVER"
  | Unknown_value v -> `String v

let filter_to_yojson (x : filter) =
  assoc_to_yojson
    [
      ("condition", Some (condition_to_yojson x.condition));
      ("values", Some (filter_values_to_yojson x.values));
      ("name", Some (string__to_yojson x.name));
    ]

let filters_to_yojson tree = list_to_yojson filter_to_yojson tree

let list_configurations_request_to_yojson (x : list_configurations_request) =
  assoc_to_yojson
    [
      ("orderBy", option_to_yojson order_by_list_to_yojson x.order_by);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("maxResults", option_to_yojson integer_to_yojson x.max_results);
      ("filters", option_to_yojson filters_to_yojson x.filters);
      ("configurationType", Some (configuration_item_type_to_yojson x.configuration_type));
    ]

let import_task_filter_value_to_yojson = string_to_yojson

let import_task_filter_value_list_to_yojson tree =
  list_to_yojson import_task_filter_value_to_yojson tree

let import_task_filter_name_to_yojson (x : import_task_filter_name) =
  match x with
  | FILE_CLASSIFICATION -> `String "FILE_CLASSIFICATION"
  | NAME -> `String "NAME"
  | STATUS -> `String "STATUS"
  | IMPORT_TASK_ID -> `String "IMPORT_TASK_ID"
  | Unknown_value v -> `String v

let import_task_filter_to_yojson (x : import_task_filter) =
  assoc_to_yojson
    [
      ("values", option_to_yojson import_task_filter_value_list_to_yojson x.values);
      ("name", option_to_yojson import_task_filter_name_to_yojson x.name);
    ]

let get_discovery_summary_request_to_yojson = unit_to_yojson
let export_ids_to_yojson tree = list_to_yojson configurations_export_id_to_yojson tree

let disassociate_configuration_items_from_application_request_to_yojson
    (x : disassociate_configuration_items_from_application_request) =
  assoc_to_yojson
    [
      ("configurationIds", Some (configuration_id_list_to_yojson x.configuration_ids));
      ("applicationConfigurationId", Some (application_id_to_yojson x.application_configuration_id));
    ]

let describe_tags_request_to_yojson (x : describe_tags_request) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("maxResults", option_to_yojson integer_to_yojson x.max_results);
      ("filters", option_to_yojson tag_filters_to_yojson x.filters);
    ]

let describe_import_tasks_filter_list_to_yojson tree =
  list_to_yojson import_task_filter_to_yojson tree

let describe_import_tasks_max_results_to_yojson = int_to_yojson

let describe_import_tasks_request_to_yojson (x : describe_import_tasks_request) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("maxResults", option_to_yojson describe_import_tasks_max_results_to_yojson x.max_results);
      ("filters", option_to_yojson describe_import_tasks_filter_list_to_yojson x.filters);
    ]

let describe_export_tasks_request_to_yojson (x : describe_export_tasks_request) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("maxResults", option_to_yojson integer_to_yojson x.max_results);
      ("filters", option_to_yojson export_filters_to_yojson x.filters);
      ("exportIds", option_to_yojson export_ids_to_yojson x.export_ids);
    ]

let describe_export_configurations_request_to_yojson (x : describe_export_configurations_request) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("maxResults", option_to_yojson integer_to_yojson x.max_results);
      ("exportIds", option_to_yojson export_ids_to_yojson x.export_ids);
    ]

let continuous_export_ids_to_yojson tree = list_to_yojson configurations_export_id_to_yojson tree
let describe_continuous_exports_max_results_to_yojson = int_to_yojson

let describe_continuous_exports_request_to_yojson (x : describe_continuous_exports_request) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ( "maxResults",
        option_to_yojson describe_continuous_exports_max_results_to_yojson x.max_results );
      ("exportIds", option_to_yojson continuous_export_ids_to_yojson x.export_ids);
    ]

let describe_configurations_request_to_yojson (x : describe_configurations_request) =
  assoc_to_yojson
    [ ("configurationIds", Some (configuration_id_list_to_yojson x.configuration_ids)) ]

let describe_batch_delete_configuration_task_request_to_yojson
    (x : describe_batch_delete_configuration_task_request) =
  assoc_to_yojson [ ("taskId", Some (uui_d_to_yojson x.task_id)) ]

let describe_agents_request_to_yojson (x : describe_agents_request) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("maxResults", option_to_yojson integer_to_yojson x.max_results);
      ("filters", option_to_yojson filters_to_yojson x.filters);
      ("agentIds", option_to_yojson agent_ids_to_yojson x.agent_ids);
    ]

let delete_tags_request_to_yojson (x : delete_tags_request) =
  assoc_to_yojson
    [
      ("tags", option_to_yojson tag_set_to_yojson x.tags);
      ("configurationIds", Some (configuration_id_list_to_yojson x.configuration_ids));
    ]

let application_ids_list_to_yojson tree = list_to_yojson application_id_to_yojson tree

let delete_applications_request_to_yojson (x : delete_applications_request) =
  assoc_to_yojson
    [ ("configurationIds", Some (application_ids_list_to_yojson x.configuration_ids)) ]

let delete_agent_to_yojson (x : delete_agent) =
  assoc_to_yojson
    [
      ("force", option_to_yojson boolean__to_yojson x.force);
      ("agentId", Some (agent_id_to_yojson x.agent_id));
    ]

let delete_agents_to_yojson tree = list_to_yojson delete_agent_to_yojson tree

let create_tags_request_to_yojson (x : create_tags_request) =
  assoc_to_yojson
    [
      ("tags", Some (tag_set_to_yojson x.tags));
      ("configurationIds", Some (configuration_id_list_to_yojson x.configuration_ids));
    ]

let create_application_request_to_yojson (x : create_application_request) =
  assoc_to_yojson
    [
      ("wave", option_to_yojson application_wave_to_yojson x.wave);
      ("description", option_to_yojson application_description_to_yojson x.description);
      ("name", Some (application_name_to_yojson x.name));
    ]

let batch_delete_import_data_request_to_yojson (x : batch_delete_import_data_request) =
  assoc_to_yojson
    [
      ("deleteHistory", option_to_yojson boolean__to_yojson x.delete_history);
      ("importTaskIds", Some (to_delete_identifier_list_to_yojson x.import_task_ids));
    ]

let batch_delete_agents_request_to_yojson (x : batch_delete_agents_request) =
  assoc_to_yojson [ ("deleteAgents", Some (delete_agents_to_yojson x.delete_agents)) ]

let associate_configuration_items_to_application_request_to_yojson
    (x : associate_configuration_items_to_application_request) =
  assoc_to_yojson
    [
      ("configurationIds", Some (configuration_id_list_to_yojson x.configuration_ids));
      ("applicationConfigurationId", Some (application_id_to_yojson x.application_configuration_id));
    ]
