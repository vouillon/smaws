open Smaws_Lib.Json.SerializeHelpers
open Types

let arn_to_yojson = string_to_yojson

let routing_control_state_to_yojson (x : routing_control_state) =
  match x with Off -> `String "Off" | On -> `String "On" | Unknown_value v -> `String v

let update_routing_control_state_entry_to_yojson (x : update_routing_control_state_entry) =
  assoc_to_yojson
    [
      ("RoutingControlState", Some (routing_control_state_to_yojson x.routing_control_state));
      ("RoutingControlArn", Some (arn_to_yojson x.routing_control_arn));
    ]

let update_routing_control_state_entries_to_yojson tree =
  list_to_yojson update_routing_control_state_entry_to_yojson tree

let arns_to_yojson tree = list_to_yojson arn_to_yojson tree

let update_routing_control_states_request_to_yojson (x : update_routing_control_states_request) =
  assoc_to_yojson
    [
      ("SafetyRulesToOverride", option_to_yojson arns_to_yojson x.safety_rules_to_override);
      ( "UpdateRoutingControlStateEntries",
        Some (update_routing_control_state_entries_to_yojson x.update_routing_control_state_entries)
      );
    ]

let update_routing_control_state_request_to_yojson (x : update_routing_control_state_request) =
  assoc_to_yojson
    [
      ("SafetyRulesToOverride", option_to_yojson arns_to_yojson x.safety_rules_to_override);
      ("RoutingControlState", Some (routing_control_state_to_yojson x.routing_control_state));
      ("RoutingControlArn", Some (arn_to_yojson x.routing_control_arn));
    ]

let page_token_to_yojson = string_to_yojson
let max_results_to_yojson = int_to_yojson

let list_routing_controls_request_to_yojson (x : list_routing_controls_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson page_token_to_yojson x.next_token);
      ("ControlPanelArn", option_to_yojson arn_to_yojson x.control_panel_arn);
    ]

let get_routing_control_state_request_to_yojson (x : get_routing_control_state_request) =
  assoc_to_yojson [ ("RoutingControlArn", Some (arn_to_yojson x.routing_control_arn)) ]
