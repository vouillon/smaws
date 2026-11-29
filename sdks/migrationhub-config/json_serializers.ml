open Smaws_Lib.Json.SerializeHelpers
open Types

let token_to_yojson = string_to_yojson

let target_type_to_yojson (x : target_type) =
  match x with ACCOUNT -> `String "ACCOUNT" | Unknown_value v -> `String v

let target_id_to_yojson = string_to_yojson

let target_to_yojson (x : target) =
  assoc_to_yojson
    [
      ("Id", option_to_yojson target_id_to_yojson x.id);
      ("Type", Some (target_type_to_yojson x.type_));
    ]

let control_id_to_yojson = string_to_yojson
let home_region_to_yojson = string_to_yojson
let get_home_region_request_to_yojson = unit_to_yojson
let dry_run_to_yojson = bool_to_yojson
let describe_home_region_controls_max_results_to_yojson = int_to_yojson

let describe_home_region_controls_request_to_yojson (x : describe_home_region_controls_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson token_to_yojson x.next_token);
      ( "MaxResults",
        option_to_yojson describe_home_region_controls_max_results_to_yojson x.max_results );
      ("Target", option_to_yojson target_to_yojson x.target);
      ("HomeRegion", option_to_yojson home_region_to_yojson x.home_region);
      ("ControlId", option_to_yojson control_id_to_yojson x.control_id);
    ]

let delete_home_region_control_request_to_yojson (x : delete_home_region_control_request) =
  assoc_to_yojson [ ("ControlId", Some (control_id_to_yojson x.control_id)) ]

let create_home_region_control_request_to_yojson (x : create_home_region_control_request) =
  assoc_to_yojson
    [
      ("DryRun", option_to_yojson dry_run_to_yojson x.dry_run);
      ("Target", Some (target_to_yojson x.target));
      ("HomeRegion", Some (home_region_to_yojson x.home_region));
    ]
