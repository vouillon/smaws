open Types

module Errors : sig
  type t =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `DataUnavailableException of data_unavailable_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception ]

  val error_to_string : t -> string
end
[@@ocaml.doc
  "The errors of the service's operations: the protocol's errors and every error that an operation \
   declares. Each operation narrows it to its own [errors]."]

module GetPreferences : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error | `DataUnavailableException of data_unavailable_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (get_preferences_request, get_preferences_response, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_preferences_request ->
    (get_preferences_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_preferences_request ->
    ( get_preferences_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Retrieves the current preferences for Pricing Calculator."]

module ListTagsForResource : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceNotFoundException of resource_not_found_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( list_tags_for_resource_request,
      list_tags_for_resource_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_tags_for_resource_request ->
    (list_tags_for_resource_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_tags_for_resource_request ->
    ( list_tags_for_resource_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Lists all tags associated with a specified resource."]

module TagResource : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation : (tag_resource_request, tag_resource_response, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    tag_resource_request ->
    (tag_resource_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    tag_resource_request ->
    (tag_resource_response Smaws_Lib.Response.t, [> errors ] * Smaws_Lib.Response.metadata) result
end
[@@ocaml.doc "Adds one or more tags to a specified resource."]

module UntagResource : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceNotFoundException of resource_not_found_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (untag_resource_request, untag_resource_response, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    untag_resource_request ->
    (untag_resource_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    untag_resource_request ->
    (untag_resource_response Smaws_Lib.Response.t, [> errors ] * Smaws_Lib.Response.metadata) result
end
[@@ocaml.doc "Removes one or more tags from a specified resource."]

module UpdatePreferences : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DataUnavailableException of data_unavailable_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (update_preferences_request, update_preferences_response, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_preferences_request ->
    (update_preferences_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_preferences_request ->
    ( update_preferences_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Updates the preferences for Pricing Calculator."]

[@@@ocaml.text "{2:resource-billestimate BillEstimate}"]

module CreateBillEstimate : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `DataUnavailableException of data_unavailable_exception
    | `ResourceNotFoundException of resource_not_found_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (create_bill_estimate_request, create_bill_estimate_response, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_bill_estimate_request ->
    (create_bill_estimate_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_bill_estimate_request ->
    ( create_bill_estimate_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Create a Bill estimate from a Bill scenario. In the Bill scenario you can model usage addition, \
   usage changes, and usage removal. You can also model commitment addition and commitment \
   removal. After all changes in a Bill scenario is made satisfactorily, you can call this API \
   with a Bill scenario ID to generate the Bill estimate. Bill estimate calculates the pre-tax \
   cost for your consolidated billing family, incorporating all modeled usage and commitments \
   alongside existing usage and commitments from your most recent completed anniversary bill, with \
   any applicable discounts applied."]

module DeleteBillEstimate : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `DataUnavailableException of data_unavailable_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (delete_bill_estimate_request, delete_bill_estimate_response, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_bill_estimate_request ->
    (delete_bill_estimate_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_bill_estimate_request ->
    ( delete_bill_estimate_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Deletes an existing bill estimate."]

module GetBillEstimate : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DataUnavailableException of data_unavailable_exception
    | `ResourceNotFoundException of resource_not_found_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (get_bill_estimate_request, get_bill_estimate_response, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_bill_estimate_request ->
    (get_bill_estimate_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_bill_estimate_request ->
    ( get_bill_estimate_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Retrieves details of a specific bill estimate."]

module ListBillEstimates : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error | `DataUnavailableException of data_unavailable_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (list_bill_estimates_request, list_bill_estimates_response, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_bill_estimates_request ->
    (list_bill_estimates_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_bill_estimates_request ->
    ( list_bill_estimates_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result

  val paginator :
    (list_bill_estimates_request, list_bill_estimates_response, [> errors ]) Smaws_Lib.Paginator.t
  [@@ocaml.doc
    " The operation's pages, for any backend's [pages] function (see [Smaws_Lib.Paginator]) "]

  val pages :
    'http_type Smaws_Lib.Context.t ->
    list_bill_estimates_request ->
    (list_bill_estimates_response, [> errors ]) result Seq.t
  [@@ocaml.doc
    " The pages from [input] on, fetched as the sequence is read; a failed page is the last\n\
    \        element "]

  val items : list_bill_estimates_response -> bill_estimate_summaries
  [@@ocaml.doc " The items of a page ([[]] when it has none) "]
end
[@@ocaml.doc "Lists all bill estimates for the account."]

module UpdateBillEstimate : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `DataUnavailableException of data_unavailable_exception
    | `ResourceNotFoundException of resource_not_found_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (update_bill_estimate_request, update_bill_estimate_response, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_bill_estimate_request ->
    (update_bill_estimate_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_bill_estimate_request ->
    ( update_bill_estimate_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Updates an existing bill estimate."]

[@@@ocaml.text "{2:resource-billestimatecommitment BillEstimateCommitment}"]

module ListBillEstimateCommitments : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DataUnavailableException of data_unavailable_exception
    | `ResourceNotFoundException of resource_not_found_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( list_bill_estimate_commitments_request,
      list_bill_estimate_commitments_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_bill_estimate_commitments_request ->
    (list_bill_estimate_commitments_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_bill_estimate_commitments_request ->
    ( list_bill_estimate_commitments_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result

  val paginator :
    ( list_bill_estimate_commitments_request,
      list_bill_estimate_commitments_response,
      [> errors ] )
    Smaws_Lib.Paginator.t
  [@@ocaml.doc
    " The operation's pages, for any backend's [pages] function (see [Smaws_Lib.Paginator]) "]

  val pages :
    'http_type Smaws_Lib.Context.t ->
    list_bill_estimate_commitments_request ->
    (list_bill_estimate_commitments_response, [> errors ]) result Seq.t
  [@@ocaml.doc
    " The pages from [input] on, fetched as the sequence is read; a failed page is the last\n\
    \        element "]

  val items : list_bill_estimate_commitments_response -> bill_estimate_commitment_summaries
  [@@ocaml.doc " The items of a page ([[]] when it has none) "]
end
[@@ocaml.doc "Lists the commitments associated with a bill estimate."]

[@@@ocaml.text
"{2:resource-billestimateinputcommitmentmodification BillEstimateInputCommitmentModification}"]

module ListBillEstimateInputCommitmentModifications : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DataUnavailableException of data_unavailable_exception
    | `ResourceNotFoundException of resource_not_found_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( list_bill_estimate_input_commitment_modifications_request,
      list_bill_estimate_input_commitment_modifications_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_bill_estimate_input_commitment_modifications_request ->
    (list_bill_estimate_input_commitment_modifications_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_bill_estimate_input_commitment_modifications_request ->
    ( list_bill_estimate_input_commitment_modifications_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result

  val paginator :
    ( list_bill_estimate_input_commitment_modifications_request,
      list_bill_estimate_input_commitment_modifications_response,
      [> errors ] )
    Smaws_Lib.Paginator.t
  [@@ocaml.doc
    " The operation's pages, for any backend's [pages] function (see [Smaws_Lib.Paginator]) "]

  val pages :
    'http_type Smaws_Lib.Context.t ->
    list_bill_estimate_input_commitment_modifications_request ->
    (list_bill_estimate_input_commitment_modifications_response, [> errors ]) result Seq.t
  [@@ocaml.doc
    " The pages from [input] on, fetched as the sequence is read; a failed page is the last\n\
    \        element "]

  val items :
    list_bill_estimate_input_commitment_modifications_response ->
    bill_estimate_input_commitment_modification_summaries
  [@@ocaml.doc " The items of a page ([[]] when it has none) "]
end
[@@ocaml.doc "Lists the input commitment modifications associated with a bill estimate."]

[@@@ocaml.text "{2:resource-billestimateinputusagemodification BillEstimateInputUsageModification}"]

module ListBillEstimateInputUsageModifications : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DataUnavailableException of data_unavailable_exception
    | `ResourceNotFoundException of resource_not_found_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( list_bill_estimate_input_usage_modifications_request,
      list_bill_estimate_input_usage_modifications_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_bill_estimate_input_usage_modifications_request ->
    (list_bill_estimate_input_usage_modifications_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_bill_estimate_input_usage_modifications_request ->
    ( list_bill_estimate_input_usage_modifications_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result

  val paginator :
    ( list_bill_estimate_input_usage_modifications_request,
      list_bill_estimate_input_usage_modifications_response,
      [> errors ] )
    Smaws_Lib.Paginator.t
  [@@ocaml.doc
    " The operation's pages, for any backend's [pages] function (see [Smaws_Lib.Paginator]) "]

  val pages :
    'http_type Smaws_Lib.Context.t ->
    list_bill_estimate_input_usage_modifications_request ->
    (list_bill_estimate_input_usage_modifications_response, [> errors ]) result Seq.t
  [@@ocaml.doc
    " The pages from [input] on, fetched as the sequence is read; a failed page is the last\n\
    \        element "]

  val items :
    list_bill_estimate_input_usage_modifications_response ->
    bill_estimate_input_usage_modification_summaries
  [@@ocaml.doc " The items of a page ([[]] when it has none) "]
end
[@@ocaml.doc "Lists the input usage modifications associated with a bill estimate."]

[@@@ocaml.text "{2:resource-billestimatelineitem BillEstimateLineItem}"]

module ListBillEstimateLineItems : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DataUnavailableException of data_unavailable_exception
    | `ResourceNotFoundException of resource_not_found_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( list_bill_estimate_line_items_request,
      list_bill_estimate_line_items_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_bill_estimate_line_items_request ->
    (list_bill_estimate_line_items_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_bill_estimate_line_items_request ->
    ( list_bill_estimate_line_items_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result

  val paginator :
    ( list_bill_estimate_line_items_request,
      list_bill_estimate_line_items_response,
      [> errors ] )
    Smaws_Lib.Paginator.t
  [@@ocaml.doc
    " The operation's pages, for any backend's [pages] function (see [Smaws_Lib.Paginator]) "]

  val pages :
    'http_type Smaws_Lib.Context.t ->
    list_bill_estimate_line_items_request ->
    (list_bill_estimate_line_items_response, [> errors ]) result Seq.t
  [@@ocaml.doc
    " The pages from [input] on, fetched as the sequence is read; a failed page is the last\n\
    \        element "]

  val items : list_bill_estimate_line_items_response -> bill_estimate_line_item_summaries
  [@@ocaml.doc " The items of a page ([[]] when it has none) "]
end
[@@ocaml.doc "Lists the line items associated with a bill estimate."]

[@@@ocaml.text "{2:resource-billscenario BillScenario}"]

module CreateBillScenario : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `DataUnavailableException of data_unavailable_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (create_bill_scenario_request, create_bill_scenario_response, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_bill_scenario_request ->
    (create_bill_scenario_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_bill_scenario_request ->
    ( create_bill_scenario_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Creates a new bill scenario to model potential changes to Amazon Web Services usage and costs."]

module DeleteBillScenario : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `DataUnavailableException of data_unavailable_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (delete_bill_scenario_request, delete_bill_scenario_response, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_bill_scenario_request ->
    (delete_bill_scenario_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_bill_scenario_request ->
    ( delete_bill_scenario_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Deletes an existing bill scenario."]

module GetBillScenario : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DataUnavailableException of data_unavailable_exception
    | `ResourceNotFoundException of resource_not_found_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (get_bill_scenario_request, get_bill_scenario_response, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_bill_scenario_request ->
    (get_bill_scenario_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_bill_scenario_request ->
    ( get_bill_scenario_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Retrieves details of a specific bill scenario."]

module ListBillScenarios : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error | `DataUnavailableException of data_unavailable_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (list_bill_scenarios_request, list_bill_scenarios_response, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_bill_scenarios_request ->
    (list_bill_scenarios_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_bill_scenarios_request ->
    ( list_bill_scenarios_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result

  val paginator :
    (list_bill_scenarios_request, list_bill_scenarios_response, [> errors ]) Smaws_Lib.Paginator.t
  [@@ocaml.doc
    " The operation's pages, for any backend's [pages] function (see [Smaws_Lib.Paginator]) "]

  val pages :
    'http_type Smaws_Lib.Context.t ->
    list_bill_scenarios_request ->
    (list_bill_scenarios_response, [> errors ]) result Seq.t
  [@@ocaml.doc
    " The pages from [input] on, fetched as the sequence is read; a failed page is the last\n\
    \        element "]

  val items : list_bill_scenarios_response -> bill_scenario_summaries
  [@@ocaml.doc " The items of a page ([[]] when it has none) "]
end
[@@ocaml.doc "Lists all bill scenarios for the account."]

module UpdateBillScenario : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `DataUnavailableException of data_unavailable_exception
    | `ResourceNotFoundException of resource_not_found_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (update_bill_scenario_request, update_bill_scenario_response, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_bill_scenario_request ->
    (update_bill_scenario_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_bill_scenario_request ->
    ( update_bill_scenario_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Updates an existing bill scenario."]

[@@@ocaml.text "{2:resource-billscenariocommitmentmodification BillScenarioCommitmentModification}"]

module BatchCreateBillScenarioCommitmentModification : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `DataUnavailableException of data_unavailable_exception
    | `ResourceNotFoundException of resource_not_found_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( batch_create_bill_scenario_commitment_modification_request,
      batch_create_bill_scenario_commitment_modification_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    batch_create_bill_scenario_commitment_modification_request ->
    (batch_create_bill_scenario_commitment_modification_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    batch_create_bill_scenario_commitment_modification_request ->
    ( batch_create_bill_scenario_commitment_modification_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Create Compute Savings Plans, EC2 Instance Savings Plans, or EC2 Reserved Instances commitments \
   that you want to model in a Bill Scenario. \n\n\
  \  The {!module-BatchCreateBillScenarioCommitmentModification} operation doesn't have its own \
   IAM permission. To authorize this operation for Amazon Web Services principals, include the \
   permission [bcm-pricing-calculator:CreateBillScenarioCommitmentModification] in your policies."]

module BatchDeleteBillScenarioCommitmentModification : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `DataUnavailableException of data_unavailable_exception
    | `ResourceNotFoundException of resource_not_found_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( batch_delete_bill_scenario_commitment_modification_request,
      batch_delete_bill_scenario_commitment_modification_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    batch_delete_bill_scenario_commitment_modification_request ->
    (batch_delete_bill_scenario_commitment_modification_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    batch_delete_bill_scenario_commitment_modification_request ->
    ( batch_delete_bill_scenario_commitment_modification_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Delete commitment that you have created in a Bill Scenario. You can only delete a commitment \
   that you had added and cannot model deletion (or removal) of a existing commitment. If you want \
   model deletion of an existing commitment, see the negate {{: \
   https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_AWSBCMPricingCalculator_BillScenarioCommitmentModificationAction.html \
   } BillScenarioCommitmentModificationAction} of {{: \
   https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_AWSBCMPricingCalculator_BatchCreateBillScenarioUsageModification.html \
   } BatchCreateBillScenarioCommitmentModification} operation. \n\n\
  \  The {!module-BatchDeleteBillScenarioCommitmentModification} operation doesn't have its own \
   IAM permission. To authorize this operation for Amazon Web Services principals, include the \
   permission [bcm-pricing-calculator:DeleteBillScenarioCommitmentModification] in your policies."]

module BatchUpdateBillScenarioCommitmentModification : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `DataUnavailableException of data_unavailable_exception
    | `ResourceNotFoundException of resource_not_found_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( batch_update_bill_scenario_commitment_modification_request,
      batch_update_bill_scenario_commitment_modification_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    batch_update_bill_scenario_commitment_modification_request ->
    (batch_update_bill_scenario_commitment_modification_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    batch_update_bill_scenario_commitment_modification_request ->
    ( batch_update_bill_scenario_commitment_modification_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Update a newly added or existing commitment. You can update the commitment group based on a \
   commitment ID and a Bill scenario ID. \n\n\
  \  The {!module-BatchUpdateBillScenarioCommitmentModification} operation doesn't have its own \
   IAM permission. To authorize this operation for Amazon Web Services principals, include the \
   permission [bcm-pricing-calculator:UpdateBillScenarioCommitmentModification] in your policies."]

module ListBillScenarioCommitmentModifications : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DataUnavailableException of data_unavailable_exception
    | `ResourceNotFoundException of resource_not_found_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( list_bill_scenario_commitment_modifications_request,
      list_bill_scenario_commitment_modifications_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_bill_scenario_commitment_modifications_request ->
    (list_bill_scenario_commitment_modifications_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_bill_scenario_commitment_modifications_request ->
    ( list_bill_scenario_commitment_modifications_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result

  val paginator :
    ( list_bill_scenario_commitment_modifications_request,
      list_bill_scenario_commitment_modifications_response,
      [> errors ] )
    Smaws_Lib.Paginator.t
  [@@ocaml.doc
    " The operation's pages, for any backend's [pages] function (see [Smaws_Lib.Paginator]) "]

  val pages :
    'http_type Smaws_Lib.Context.t ->
    list_bill_scenario_commitment_modifications_request ->
    (list_bill_scenario_commitment_modifications_response, [> errors ]) result Seq.t
  [@@ocaml.doc
    " The pages from [input] on, fetched as the sequence is read; a failed page is the last\n\
    \        element "]

  val items :
    list_bill_scenario_commitment_modifications_response ->
    bill_scenario_commitment_modification_items
  [@@ocaml.doc " The items of a page ([[]] when it has none) "]
end
[@@ocaml.doc "Lists the commitment modifications associated with a bill scenario."]

[@@@ocaml.text "{2:resource-billscenariousagemodification BillScenarioUsageModification}"]

module BatchCreateBillScenarioUsageModification : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `DataUnavailableException of data_unavailable_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( batch_create_bill_scenario_usage_modification_request,
      batch_create_bill_scenario_usage_modification_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    batch_create_bill_scenario_usage_modification_request ->
    (batch_create_bill_scenario_usage_modification_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    batch_create_bill_scenario_usage_modification_request ->
    ( batch_create_bill_scenario_usage_modification_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Create Amazon Web Services service usage that you want to model in a Bill Scenario. \n\n\
  \  The {!module-BatchCreateBillScenarioUsageModification} operation doesn't have its own IAM \
   permission. To authorize this operation for Amazon Web Services principals, include the \
   permission [bcm-pricing-calculator:CreateBillScenarioUsageModification] in your policies."]

module BatchDeleteBillScenarioUsageModification : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `DataUnavailableException of data_unavailable_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( batch_delete_bill_scenario_usage_modification_request,
      batch_delete_bill_scenario_usage_modification_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    batch_delete_bill_scenario_usage_modification_request ->
    (batch_delete_bill_scenario_usage_modification_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    batch_delete_bill_scenario_usage_modification_request ->
    ( batch_delete_bill_scenario_usage_modification_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Delete usage that you have created in a Bill Scenario. You can only delete usage that you had \
   added and cannot model deletion (or removal) of a existing usage. If you want model removal of \
   an existing usage, see {{: \
   https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_AWSBCMPricingCalculator_BatchUpdateBillScenarioUsageModification.html \
   } BatchUpdateBillScenarioUsageModification}. \n\n\
  \  The {!module-BatchDeleteBillScenarioUsageModification} operation doesn't have its own IAM \
   permission. To authorize this operation for Amazon Web Services principals, include the \
   permission [bcm-pricing-calculator:DeleteBillScenarioUsageModification] in your policies."]

module BatchUpdateBillScenarioUsageModification : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `DataUnavailableException of data_unavailable_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( batch_update_bill_scenario_usage_modification_request,
      batch_update_bill_scenario_usage_modification_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    batch_update_bill_scenario_usage_modification_request ->
    (batch_update_bill_scenario_usage_modification_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    batch_update_bill_scenario_usage_modification_request ->
    ( batch_update_bill_scenario_usage_modification_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Update a newly added or existing usage lines. You can update the usage amounts, usage hour, and \
   usage group based on a usage ID and a Bill scenario ID. \n\n\
  \  The {!module-BatchUpdateBillScenarioUsageModification} operation doesn't have its own IAM \
   permission. To authorize this operation for Amazon Web Services principals, include the \
   permission [bcm-pricing-calculator:UpdateBillScenarioUsageModification] in your policies."]

module ListBillScenarioUsageModifications : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DataUnavailableException of data_unavailable_exception
    | `ResourceNotFoundException of resource_not_found_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( list_bill_scenario_usage_modifications_request,
      list_bill_scenario_usage_modifications_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_bill_scenario_usage_modifications_request ->
    (list_bill_scenario_usage_modifications_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_bill_scenario_usage_modifications_request ->
    ( list_bill_scenario_usage_modifications_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result

  val paginator :
    ( list_bill_scenario_usage_modifications_request,
      list_bill_scenario_usage_modifications_response,
      [> errors ] )
    Smaws_Lib.Paginator.t
  [@@ocaml.doc
    " The operation's pages, for any backend's [pages] function (see [Smaws_Lib.Paginator]) "]

  val pages :
    'http_type Smaws_Lib.Context.t ->
    list_bill_scenario_usage_modifications_request ->
    (list_bill_scenario_usage_modifications_response, [> errors ]) result Seq.t
  [@@ocaml.doc
    " The pages from [input] on, fetched as the sequence is read; a failed page is the last\n\
    \        element "]

  val items :
    list_bill_scenario_usage_modifications_response -> bill_scenario_usage_modification_items
  [@@ocaml.doc " The items of a page ([[]] when it has none) "]
end
[@@ocaml.doc "Lists the usage modifications associated with a bill scenario."]

[@@@ocaml.text "{2:resource-workloadestimate WorkloadEstimate}"]

module CreateWorkloadEstimate : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `DataUnavailableException of data_unavailable_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( create_workload_estimate_request,
      create_workload_estimate_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_workload_estimate_request ->
    (create_workload_estimate_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_workload_estimate_request ->
    ( create_workload_estimate_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Creates a new workload estimate to model costs for a specific workload."]

module GetWorkloadEstimate : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DataUnavailableException of data_unavailable_exception
    | `ResourceNotFoundException of resource_not_found_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( get_workload_estimate_request,
      get_workload_estimate_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_workload_estimate_request ->
    (get_workload_estimate_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_workload_estimate_request ->
    ( get_workload_estimate_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Retrieves details of a specific workload estimate."]

module UpdateWorkloadEstimate : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `DataUnavailableException of data_unavailable_exception
    | `ResourceNotFoundException of resource_not_found_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( update_workload_estimate_request,
      update_workload_estimate_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_workload_estimate_request ->
    (update_workload_estimate_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_workload_estimate_request ->
    ( update_workload_estimate_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Updates an existing workload estimate."]

module DeleteWorkloadEstimate : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error | `DataUnavailableException of data_unavailable_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( delete_workload_estimate_request,
      delete_workload_estimate_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_workload_estimate_request ->
    (delete_workload_estimate_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_workload_estimate_request ->
    ( delete_workload_estimate_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Deletes an existing workload estimate."]

module ListWorkloadEstimates : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error | `DataUnavailableException of data_unavailable_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( list_workload_estimates_request,
      list_workload_estimates_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_workload_estimates_request ->
    (list_workload_estimates_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_workload_estimates_request ->
    ( list_workload_estimates_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result

  val paginator :
    ( list_workload_estimates_request,
      list_workload_estimates_response,
      [> errors ] )
    Smaws_Lib.Paginator.t
  [@@ocaml.doc
    " The operation's pages, for any backend's [pages] function (see [Smaws_Lib.Paginator]) "]

  val pages :
    'http_type Smaws_Lib.Context.t ->
    list_workload_estimates_request ->
    (list_workload_estimates_response, [> errors ]) result Seq.t
  [@@ocaml.doc
    " The pages from [input] on, fetched as the sequence is read; a failed page is the last\n\
    \        element "]

  val items : list_workload_estimates_response -> workload_estimate_summaries
  [@@ocaml.doc " The items of a page ([[]] when it has none) "]
end
[@@ocaml.doc "Lists all workload estimates for the account."]

[@@@ocaml.text "{2:resource-workloadestimateusage WorkloadEstimateUsage}"]

module ListWorkloadEstimateUsage : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DataUnavailableException of data_unavailable_exception
    | `ResourceNotFoundException of resource_not_found_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( list_workload_estimate_usage_request,
      list_workload_estimate_usage_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_workload_estimate_usage_request ->
    (list_workload_estimate_usage_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_workload_estimate_usage_request ->
    ( list_workload_estimate_usage_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result

  val paginator :
    ( list_workload_estimate_usage_request,
      list_workload_estimate_usage_response,
      [> errors ] )
    Smaws_Lib.Paginator.t
  [@@ocaml.doc
    " The operation's pages, for any backend's [pages] function (see [Smaws_Lib.Paginator]) "]

  val pages :
    'http_type Smaws_Lib.Context.t ->
    list_workload_estimate_usage_request ->
    (list_workload_estimate_usage_response, [> errors ]) result Seq.t
  [@@ocaml.doc
    " The pages from [input] on, fetched as the sequence is read; a failed page is the last\n\
    \        element "]

  val items : list_workload_estimate_usage_response -> workload_estimate_usage_items
  [@@ocaml.doc " The items of a page ([[]] when it has none) "]
end
[@@ocaml.doc "Lists the usage associated with a workload estimate."]

module BatchCreateWorkloadEstimateUsage : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `DataUnavailableException of data_unavailable_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( batch_create_workload_estimate_usage_request,
      batch_create_workload_estimate_usage_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    batch_create_workload_estimate_usage_request ->
    (batch_create_workload_estimate_usage_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    batch_create_workload_estimate_usage_request ->
    ( batch_create_workload_estimate_usage_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Create Amazon Web Services service usage that you want to model in a Workload Estimate. \n\n\
  \  The {!module-BatchCreateWorkloadEstimateUsage} operation doesn't have its own IAM permission. \
   To authorize this operation for Amazon Web Services principals, include the permission \
   [bcm-pricing-calculator:CreateWorkloadEstimateUsage] in your policies."]

module BatchDeleteWorkloadEstimateUsage : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DataUnavailableException of data_unavailable_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( batch_delete_workload_estimate_usage_request,
      batch_delete_workload_estimate_usage_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    batch_delete_workload_estimate_usage_request ->
    (batch_delete_workload_estimate_usage_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    batch_delete_workload_estimate_usage_request ->
    ( batch_delete_workload_estimate_usage_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Delete usage that you have created in a Workload estimate. You can only delete usage that you \
   had added and cannot model deletion (or removal) of a existing usage. If you want model removal \
   of an existing usage, see {{: \
   https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_AWSBCMPricingCalculator_BatchUpdateWorkloadEstimateUsage.html \
   } BatchUpdateWorkloadEstimateUsage}. \n\n\
  \  The {!module-BatchDeleteWorkloadEstimateUsage} operation doesn't have its own IAM permission. \
   To authorize this operation for Amazon Web Services principals, include the permission \
   [bcm-pricing-calculator:DeleteWorkloadEstimateUsage] in your policies."]

module BatchUpdateWorkloadEstimateUsage : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DataUnavailableException of data_unavailable_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( batch_update_workload_estimate_usage_request,
      batch_update_workload_estimate_usage_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    batch_update_workload_estimate_usage_request ->
    (batch_update_workload_estimate_usage_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    batch_update_workload_estimate_usage_request ->
    ( batch_update_workload_estimate_usage_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Update a newly added or existing usage lines. You can update the usage amounts and usage group \
   based on a usage ID and a Workload estimate ID. \n\n\
  \  The {!module-BatchUpdateWorkloadEstimateUsage} operation doesn't have its own IAM permission. \
   To authorize this operation for Amazon Web Services principals, include the permission \
   [bcm-pricing-calculator:UpdateWorkloadEstimateUsage] in your policies."]
