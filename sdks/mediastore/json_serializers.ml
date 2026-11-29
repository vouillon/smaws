open Smaws_Lib.Json.SerializeHelpers
open Types

let container_ar_n_to_yojson = string_to_yojson
let tag_key_to_yojson = string_to_yojson
let tag_key_list_to_yojson tree = list_to_yojson tag_key_to_yojson tree

let untag_resource_input_to_yojson (x : untag_resource_input) =
  assoc_to_yojson
    [
      ("TagKeys", Some (tag_key_list_to_yojson x.tag_keys));
      ("Resource", Some (container_ar_n_to_yojson x.resource));
    ]

let tag_value_to_yojson = string_to_yojson

let tag_to_yojson (x : tag) =
  assoc_to_yojson
    [
      ("Value", option_to_yojson tag_value_to_yojson x.value);
      ("Key", Some (tag_key_to_yojson x.key));
    ]

let tag_list_to_yojson tree = list_to_yojson tag_to_yojson tree

let tag_resource_input_to_yojson (x : tag_resource_input) =
  assoc_to_yojson
    [
      ("Tags", Some (tag_list_to_yojson x.tags));
      ("Resource", Some (container_ar_n_to_yojson x.resource));
    ]

let container_name_to_yojson = string_to_yojson

let stop_access_logging_input_to_yojson (x : stop_access_logging_input) =
  assoc_to_yojson [ ("ContainerName", Some (container_name_to_yojson x.container_name)) ]

let start_access_logging_input_to_yojson (x : start_access_logging_input) =
  assoc_to_yojson [ ("ContainerName", Some (container_name_to_yojson x.container_name)) ]

let container_level_metrics_to_yojson (x : container_level_metrics) =
  match x with
  | DISABLED -> `String "DISABLED"
  | ENABLED -> `String "ENABLED"
  | Unknown_value v -> `String v

let object_group_to_yojson = string_to_yojson
let object_group_name_to_yojson = string_to_yojson

let metric_policy_rule_to_yojson (x : metric_policy_rule) =
  assoc_to_yojson
    [
      ("ObjectGroupName", Some (object_group_name_to_yojson x.object_group_name));
      ("ObjectGroup", Some (object_group_to_yojson x.object_group));
    ]

let metric_policy_rules_to_yojson tree = list_to_yojson metric_policy_rule_to_yojson tree

let metric_policy_to_yojson (x : metric_policy) =
  assoc_to_yojson
    [
      ("MetricPolicyRules", option_to_yojson metric_policy_rules_to_yojson x.metric_policy_rules);
      ("ContainerLevelMetrics", Some (container_level_metrics_to_yojson x.container_level_metrics));
    ]

let put_metric_policy_input_to_yojson (x : put_metric_policy_input) =
  assoc_to_yojson
    [
      ("MetricPolicy", Some (metric_policy_to_yojson x.metric_policy));
      ("ContainerName", Some (container_name_to_yojson x.container_name));
    ]

let lifecycle_policy_to_yojson = string_to_yojson

let put_lifecycle_policy_input_to_yojson (x : put_lifecycle_policy_input) =
  assoc_to_yojson
    [
      ("LifecyclePolicy", Some (lifecycle_policy_to_yojson x.lifecycle_policy));
      ("ContainerName", Some (container_name_to_yojson x.container_name));
    ]

let origin_to_yojson = string_to_yojson
let allowed_origins_to_yojson tree = list_to_yojson origin_to_yojson tree

let method_name_to_yojson (x : method_name) =
  match x with
  | HEAD -> `String "HEAD"
  | DELETE -> `String "DELETE"
  | GET -> `String "GET"
  | PUT -> `String "PUT"
  | Unknown_value v -> `String v

let allowed_methods_to_yojson tree = list_to_yojson method_name_to_yojson tree
let header_to_yojson = string_to_yojson
let allowed_headers_to_yojson tree = list_to_yojson header_to_yojson tree
let max_age_seconds_to_yojson = int_to_yojson
let expose_headers_to_yojson tree = list_to_yojson header_to_yojson tree

let cors_rule_to_yojson (x : cors_rule) =
  assoc_to_yojson
    [
      ("ExposeHeaders", option_to_yojson expose_headers_to_yojson x.expose_headers);
      ("MaxAgeSeconds", option_to_yojson max_age_seconds_to_yojson x.max_age_seconds);
      ("AllowedHeaders", Some (allowed_headers_to_yojson x.allowed_headers));
      ("AllowedMethods", option_to_yojson allowed_methods_to_yojson x.allowed_methods);
      ("AllowedOrigins", Some (allowed_origins_to_yojson x.allowed_origins));
    ]

let cors_policy_to_yojson tree = list_to_yojson cors_rule_to_yojson tree

let put_cors_policy_input_to_yojson (x : put_cors_policy_input) =
  assoc_to_yojson
    [
      ("CorsPolicy", Some (cors_policy_to_yojson x.cors_policy));
      ("ContainerName", Some (container_name_to_yojson x.container_name));
    ]

let container_policy_to_yojson = string_to_yojson

let put_container_policy_input_to_yojson (x : put_container_policy_input) =
  assoc_to_yojson
    [
      ("Policy", Some (container_policy_to_yojson x.policy));
      ("ContainerName", Some (container_name_to_yojson x.container_name));
    ]

let pagination_token_to_yojson = string_to_yojson

let list_tags_for_resource_input_to_yojson (x : list_tags_for_resource_input) =
  assoc_to_yojson [ ("Resource", Some (container_ar_n_to_yojson x.resource)) ]

let container_list_limit_to_yojson = int_to_yojson

let list_containers_input_to_yojson (x : list_containers_input) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson container_list_limit_to_yojson x.max_results);
      ("NextToken", option_to_yojson pagination_token_to_yojson x.next_token);
    ]

let get_metric_policy_input_to_yojson (x : get_metric_policy_input) =
  assoc_to_yojson [ ("ContainerName", Some (container_name_to_yojson x.container_name)) ]

let get_lifecycle_policy_input_to_yojson (x : get_lifecycle_policy_input) =
  assoc_to_yojson [ ("ContainerName", Some (container_name_to_yojson x.container_name)) ]

let get_cors_policy_input_to_yojson (x : get_cors_policy_input) =
  assoc_to_yojson [ ("ContainerName", Some (container_name_to_yojson x.container_name)) ]

let get_container_policy_input_to_yojson (x : get_container_policy_input) =
  assoc_to_yojson [ ("ContainerName", Some (container_name_to_yojson x.container_name)) ]

let describe_container_input_to_yojson (x : describe_container_input) =
  assoc_to_yojson [ ("ContainerName", option_to_yojson container_name_to_yojson x.container_name) ]

let delete_metric_policy_input_to_yojson (x : delete_metric_policy_input) =
  assoc_to_yojson [ ("ContainerName", Some (container_name_to_yojson x.container_name)) ]

let delete_lifecycle_policy_input_to_yojson (x : delete_lifecycle_policy_input) =
  assoc_to_yojson [ ("ContainerName", Some (container_name_to_yojson x.container_name)) ]

let delete_cors_policy_input_to_yojson (x : delete_cors_policy_input) =
  assoc_to_yojson [ ("ContainerName", Some (container_name_to_yojson x.container_name)) ]

let delete_container_policy_input_to_yojson (x : delete_container_policy_input) =
  assoc_to_yojson [ ("ContainerName", Some (container_name_to_yojson x.container_name)) ]

let delete_container_input_to_yojson (x : delete_container_input) =
  assoc_to_yojson [ ("ContainerName", Some (container_name_to_yojson x.container_name)) ]

let create_container_input_to_yojson (x : create_container_input) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ("ContainerName", Some (container_name_to_yojson x.container_name));
    ]
