open Types

module Errors : sig
  type t =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `ResourceInUseException of resource_in_use_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ValidationException of validation_exception
    | `AccessDeniedException of access_denied_exception
    | `TagsAlreadyExistException of tags_already_exist_exception
    | `BadRequestException of bad_request_exception
    | `TooManyTagsException of too_many_tags_exception ]

  val error_to_string : t -> string
end
[@@ocaml.doc
  "The errors of the service's operations: the protocol's errors and every error that an operation \
   declares. Each operation narrows it to its own [errors]."]

module AddWorkload : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `ResourceInUseException of resource_in_use_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation : (add_workload_request, add_workload_response, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    add_workload_request ->
    (add_workload_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    add_workload_request ->
    (add_workload_response Smaws_Lib.Response.t, [> errors ] * Smaws_Lib.Response.metadata) result
end
[@@ocaml.doc "Adds a workload to a component. Each component can have at most five workloads."]

module CreateApplication : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceInUseException of resource_in_use_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TagsAlreadyExistException of tags_already_exist_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (create_application_request, create_application_response, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_application_request ->
    (create_application_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_application_request ->
    ( create_application_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Adds an application that is created from a resource group."]

module CreateComponent : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `ResourceInUseException of resource_in_use_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (create_component_request, create_component_response, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_component_request ->
    (create_component_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_component_request ->
    ( create_component_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Creates a custom component by grouping similar standalone instances to monitor."]

module CreateLogPattern : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `ResourceInUseException of resource_in_use_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (create_log_pattern_request, create_log_pattern_response, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_log_pattern_request ->
    (create_log_pattern_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_log_pattern_request ->
    ( create_log_pattern_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Adds an log pattern to a [LogPatternSet]."]

module DeleteApplication : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `BadRequestException of bad_request_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (delete_application_request, delete_application_response, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_application_request ->
    (delete_application_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_application_request ->
    ( delete_application_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Removes the specified application from monitoring. Does not delete the application."]

module DeleteComponent : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (delete_component_request, delete_component_response, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_component_request ->
    (delete_component_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_component_request ->
    ( delete_component_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Ungroups a custom component. When you ungroup custom components, all applicable monitors that \
   are set up for the component are removed and the instances revert to their standalone status."]

module DeleteLogPattern : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `BadRequestException of bad_request_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (delete_log_pattern_request, delete_log_pattern_response, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_log_pattern_request ->
    (delete_log_pattern_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_log_pattern_request ->
    ( delete_log_pattern_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Removes the specified log pattern from a [LogPatternSet]."]

module DescribeApplication : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (describe_application_request, describe_application_response, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_application_request ->
    (describe_application_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_application_request ->
    ( describe_application_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Describes the application."]

module DescribeComponent : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (describe_component_request, describe_component_response, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_component_request ->
    (describe_component_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_component_request ->
    ( describe_component_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Describes a component and lists the resources that are grouped together in a component."]

module DescribeComponentConfiguration : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( describe_component_configuration_request,
      describe_component_configuration_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_component_configuration_request ->
    (describe_component_configuration_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_component_configuration_request ->
    ( describe_component_configuration_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Describes the monitoring configuration of the component."]

module DescribeComponentConfigurationRecommendation : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( describe_component_configuration_recommendation_request,
      describe_component_configuration_recommendation_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_component_configuration_recommendation_request ->
    (describe_component_configuration_recommendation_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_component_configuration_recommendation_request ->
    ( describe_component_configuration_recommendation_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Describes the recommended monitoring configuration of the component."]

module DescribeLogPattern : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (describe_log_pattern_request, describe_log_pattern_response, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_log_pattern_request ->
    (describe_log_pattern_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_log_pattern_request ->
    ( describe_log_pattern_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Describe a specific log pattern from a [LogPatternSet]."]

module DescribeObservation : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (describe_observation_request, describe_observation_response, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_observation_request ->
    (describe_observation_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_observation_request ->
    ( describe_observation_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Describes an anomaly or error with the application."]

module DescribeProblem : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (describe_problem_request, describe_problem_response, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_problem_request ->
    (describe_problem_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_problem_request ->
    ( describe_problem_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Describes an application problem."]

module DescribeProblemObservations : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( describe_problem_observations_request,
      describe_problem_observations_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_problem_observations_request ->
    (describe_problem_observations_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_problem_observations_request ->
    ( describe_problem_observations_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Describes the anomalies or errors associated with the problem."]

module DescribeWorkload : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (describe_workload_request, describe_workload_response, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_workload_request ->
    (describe_workload_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_workload_request ->
    ( describe_workload_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Describes a workload and its configuration."]

module ListApplications : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (list_applications_request, list_applications_response, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_applications_request ->
    (list_applications_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_applications_request ->
    ( list_applications_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result

  val paginator :
    (list_applications_request, list_applications_response, [> errors ]) Smaws_Lib.Paginator.t
  [@@ocaml.doc
    " The operation's pages, for any backend's [pages] function (see [Smaws_Lib.Paginator]) "]

  val pages :
    'http_type Smaws_Lib.Context.t ->
    list_applications_request ->
    (list_applications_response, [> errors ]) result Seq.t
  [@@ocaml.doc
    " The pages from [input] on, fetched as the sequence is read; a failed page is the last\n\
    \        element "]
end
[@@ocaml.doc "Lists the IDs of the applications that you are monitoring."]

module ListComponents : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (list_components_request, list_components_response, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_components_request ->
    (list_components_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_components_request ->
    ( list_components_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result

  val paginator :
    (list_components_request, list_components_response, [> errors ]) Smaws_Lib.Paginator.t
  [@@ocaml.doc
    " The operation's pages, for any backend's [pages] function (see [Smaws_Lib.Paginator]) "]

  val pages :
    'http_type Smaws_Lib.Context.t ->
    list_components_request ->
    (list_components_response, [> errors ]) result Seq.t
  [@@ocaml.doc
    " The pages from [input] on, fetched as the sequence is read; a failed page is the last\n\
    \        element "]
end
[@@ocaml.doc "Lists the auto-grouped, standalone, and custom components of the application."]

module ListConfigurationHistory : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( list_configuration_history_request,
      list_configuration_history_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_configuration_history_request ->
    (list_configuration_history_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_configuration_history_request ->
    ( list_configuration_history_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result

  val paginator :
    ( list_configuration_history_request,
      list_configuration_history_response,
      [> errors ] )
    Smaws_Lib.Paginator.t
  [@@ocaml.doc
    " The operation's pages, for any backend's [pages] function (see [Smaws_Lib.Paginator]) "]

  val pages :
    'http_type Smaws_Lib.Context.t ->
    list_configuration_history_request ->
    (list_configuration_history_response, [> errors ]) result Seq.t
  [@@ocaml.doc
    " The pages from [input] on, fetched as the sequence is read; a failed page is the last\n\
    \        element "]
end
[@@ocaml.doc
  "Lists the INFO, WARN, and ERROR events for periodic configuration updates performed by \
   Application Insights. Examples of events represented are: \n\n\
  \ \n\
   {ul {- INFO: creating a new alarm or updating an alarm threshold.} {- WARN: alarm not created \
   due to insufficient data points used to predict thresholds.} {- ERROR: alarm not created due to \
   permission errors or exceeding quotas.}}"]

module ListLogPatternSets : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( list_log_pattern_sets_request,
      list_log_pattern_sets_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_log_pattern_sets_request ->
    (list_log_pattern_sets_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_log_pattern_sets_request ->
    ( list_log_pattern_sets_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result

  val paginator :
    ( list_log_pattern_sets_request,
      list_log_pattern_sets_response,
      [> errors ] )
    Smaws_Lib.Paginator.t
  [@@ocaml.doc
    " The operation's pages, for any backend's [pages] function (see [Smaws_Lib.Paginator]) "]

  val pages :
    'http_type Smaws_Lib.Context.t ->
    list_log_pattern_sets_request ->
    (list_log_pattern_sets_response, [> errors ]) result Seq.t
  [@@ocaml.doc
    " The pages from [input] on, fetched as the sequence is read; a failed page is the last\n\
    \        element "]
end
[@@ocaml.doc "Lists the log pattern sets in the specific application."]

module ListLogPatterns : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (list_log_patterns_request, list_log_patterns_response, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_log_patterns_request ->
    (list_log_patterns_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_log_patterns_request ->
    ( list_log_patterns_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result

  val paginator :
    (list_log_patterns_request, list_log_patterns_response, [> errors ]) Smaws_Lib.Paginator.t
  [@@ocaml.doc
    " The operation's pages, for any backend's [pages] function (see [Smaws_Lib.Paginator]) "]

  val pages :
    'http_type Smaws_Lib.Context.t ->
    list_log_patterns_request ->
    (list_log_patterns_response, [> errors ]) result Seq.t
  [@@ocaml.doc
    " The pages from [input] on, fetched as the sequence is read; a failed page is the last\n\
    \        element "]
end
[@@ocaml.doc "Lists the log patterns in the specific log [LogPatternSet]."]

module ListProblems : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation : (list_problems_request, list_problems_response, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_problems_request ->
    (list_problems_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_problems_request ->
    (list_problems_response Smaws_Lib.Response.t, [> errors ] * Smaws_Lib.Response.metadata) result

  val paginator : (list_problems_request, list_problems_response, [> errors ]) Smaws_Lib.Paginator.t
  [@@ocaml.doc
    " The operation's pages, for any backend's [pages] function (see [Smaws_Lib.Paginator]) "]

  val pages :
    'http_type Smaws_Lib.Context.t ->
    list_problems_request ->
    (list_problems_response, [> errors ]) result Seq.t
  [@@ocaml.doc
    " The pages from [input] on, fetched as the sequence is read; a failed page is the last\n\
    \        element "]
end
[@@ocaml.doc "Lists the problems with your application."]

module ListTagsForResource : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceNotFoundException of resource_not_found_exception
    | `ValidationException of validation_exception ]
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
[@@ocaml.doc
  "Retrieve a list of the tags (keys and values) that are associated with a specified application. \
   A {i tag} is a label that you optionally define and associate with an application. Each tag \
   consists of a required {i tag key} and an optional associated {i tag value}. A tag key is a \
   general label that acts as a category for more specific tag values. A tag value acts as a \
   descriptor within a tag key."]

module ListWorkloads : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (list_workloads_request, list_workloads_response, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_workloads_request ->
    (list_workloads_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_workloads_request ->
    (list_workloads_response Smaws_Lib.Response.t, [> errors ] * Smaws_Lib.Response.metadata) result

  val paginator :
    (list_workloads_request, list_workloads_response, [> errors ]) Smaws_Lib.Paginator.t
  [@@ocaml.doc
    " The operation's pages, for any backend's [pages] function (see [Smaws_Lib.Paginator]) "]

  val pages :
    'http_type Smaws_Lib.Context.t ->
    list_workloads_request ->
    (list_workloads_response, [> errors ]) result Seq.t
  [@@ocaml.doc
    " The pages from [input] on, fetched as the sequence is read; a failed page is the last\n\
    \        element "]
end
[@@ocaml.doc "Lists the workloads that are configured on a given component."]

module RemoveWorkload : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (remove_workload_request, remove_workload_response, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    remove_workload_request ->
    (remove_workload_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    remove_workload_request ->
    ( remove_workload_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Remove workload from a component."]

module TagResource : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyTagsException of too_many_tags_exception
    | `ValidationException of validation_exception ]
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
[@@ocaml.doc
  "Add one or more tags (keys and values) to a specified application. A {i tag} is a label that \
   you optionally define and associate with an application. Tags can help you categorize and \
   manage application in different ways, such as by purpose, owner, environment, or other \
   criteria. \n\n\
  \ Each tag consists of a required {i tag key} and an associated {i tag value}, both of which you \
   define. A tag key is a general label that acts as a category for more specific tag values. A \
   tag value acts as a descriptor within a tag key."]

module UntagResource : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceNotFoundException of resource_not_found_exception
    | `ValidationException of validation_exception ]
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
[@@ocaml.doc "Remove one or more tags (keys and values) from a specified application."]

module UpdateApplication : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (update_application_request, update_application_response, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_application_request ->
    (update_application_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_application_request ->
    ( update_application_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Updates the application."]

module UpdateComponent : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `ResourceInUseException of resource_in_use_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (update_component_request, update_component_response, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_component_request ->
    (update_component_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_component_request ->
    ( update_component_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Updates the custom component name and/or the list of resources that make up the component."]

module UpdateComponentConfiguration : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `ResourceInUseException of resource_in_use_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( update_component_configuration_request,
      update_component_configuration_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_component_configuration_request ->
    (update_component_configuration_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_component_configuration_request ->
    ( update_component_configuration_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Updates the monitoring configurations for the component. The configuration input parameter is \
   an escaped JSON of the configuration and should match the schema of what is returned by \
   {!module-DescribeComponentConfigurationRecommendation}."]

module UpdateLogPattern : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `ResourceInUseException of resource_in_use_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (update_log_pattern_request, update_log_pattern_response, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_log_pattern_request ->
    (update_log_pattern_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_log_pattern_request ->
    ( update_log_pattern_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Adds a log pattern to a [LogPatternSet]."]

module UpdateProblem : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (update_problem_request, update_problem_response, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_problem_request ->
    (update_problem_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_problem_request ->
    (update_problem_response Smaws_Lib.Response.t, [> errors ] * Smaws_Lib.Response.metadata) result
end
[@@ocaml.doc "Updates the visibility of the problem or specifies the problem as [RESOLVED]."]

module UpdateWorkload : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (update_workload_request, update_workload_response, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_workload_request ->
    (update_workload_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_workload_request ->
    ( update_workload_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Adds a workload to a component. Each component can have at most five workloads."]
