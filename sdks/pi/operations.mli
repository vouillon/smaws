open Types

module Errors : sig
  type t =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceError of internal_service_error
    | `InvalidArgumentException of invalid_argument_exception
    | `NotAuthorizedException of not_authorized_exception ]

  val error_to_string : t -> string
end
[@@ocaml.doc
  "The errors of the service's operations: the protocol's errors and every error that an operation \
   declares. Each operation narrows it to its own [errors]."]

module CreatePerformanceAnalysisReport : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceError of internal_service_error
    | `InvalidArgumentException of invalid_argument_exception
    | `NotAuthorizedException of not_authorized_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( create_performance_analysis_report_request,
      create_performance_analysis_report_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_performance_analysis_report_request ->
    (create_performance_analysis_report_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_performance_analysis_report_request ->
    ( create_performance_analysis_report_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Creates a new performance analysis report for a specific time period for the DB instance."]

module DeletePerformanceAnalysisReport : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceError of internal_service_error
    | `InvalidArgumentException of invalid_argument_exception
    | `NotAuthorizedException of not_authorized_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( delete_performance_analysis_report_request,
      delete_performance_analysis_report_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_performance_analysis_report_request ->
    (delete_performance_analysis_report_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_performance_analysis_report_request ->
    ( delete_performance_analysis_report_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Deletes a performance analysis report."]

module DescribeDimensionKeys : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceError of internal_service_error
    | `InvalidArgumentException of invalid_argument_exception
    | `NotAuthorizedException of not_authorized_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( describe_dimension_keys_request,
      describe_dimension_keys_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_dimension_keys_request ->
    (describe_dimension_keys_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_dimension_keys_request ->
    ( describe_dimension_keys_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result

  val paginator :
    ( describe_dimension_keys_request,
      describe_dimension_keys_response,
      [> errors ] )
    Smaws_Lib.Paginator.t
  [@@ocaml.doc
    " The operation's pages, for any backend's [pages] function (see [Smaws_Lib.Paginator]) "]

  val pages :
    'http_type Smaws_Lib.Context.t ->
    describe_dimension_keys_request ->
    (describe_dimension_keys_response, [> errors ]) result Seq.t
  [@@ocaml.doc
    " The pages from [input] on, fetched as the sequence is read; a failed page is the last\n\
    \        element "]
end
[@@ocaml.doc
  "For a specific time period, retrieve the top [N] dimension keys for a metric. \n\n\
  \  Each response element returns a maximum of 500 bytes. For larger elements, such as SQL \
   statements, only the first 500 bytes are returned."]

module GetDimensionKeyDetails : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceError of internal_service_error
    | `InvalidArgumentException of invalid_argument_exception
    | `NotAuthorizedException of not_authorized_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( get_dimension_key_details_request,
      get_dimension_key_details_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_dimension_key_details_request ->
    (get_dimension_key_details_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_dimension_key_details_request ->
    ( get_dimension_key_details_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Get the attributes of the specified dimension group for a DB instance or data source. For \
   example, if you specify a SQL ID, {!module-GetDimensionKeyDetails} retrieves the full text of \
   the dimension [db.sql.statement] associated with this ID. This operation is useful because \
   {!module-GetResourceMetrics} and {!module-DescribeDimensionKeys} don't support retrieval of \
   large SQL statement text, lock snapshots, and execution plans."]

module GetPerformanceAnalysisReport : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceError of internal_service_error
    | `InvalidArgumentException of invalid_argument_exception
    | `NotAuthorizedException of not_authorized_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( get_performance_analysis_report_request,
      get_performance_analysis_report_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_performance_analysis_report_request ->
    (get_performance_analysis_report_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_performance_analysis_report_request ->
    ( get_performance_analysis_report_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Retrieves the report including the report ID, status, time details, and the insights with \
   recommendations. The report status can be [RUNNING], [SUCCEEDED], or [FAILED]. The insights \
   include the [description] and [recommendation] fields."]

module GetResourceMetadata : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceError of internal_service_error
    | `InvalidArgumentException of invalid_argument_exception
    | `NotAuthorizedException of not_authorized_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( get_resource_metadata_request,
      get_resource_metadata_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_resource_metadata_request ->
    (get_resource_metadata_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_resource_metadata_request ->
    ( get_resource_metadata_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Retrieve the metadata for different features. For example, the metadata might indicate that a \
   feature is turned on or off on a specific DB instance."]

module GetResourceMetrics : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceError of internal_service_error
    | `InvalidArgumentException of invalid_argument_exception
    | `NotAuthorizedException of not_authorized_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (get_resource_metrics_request, get_resource_metrics_response, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_resource_metrics_request ->
    (get_resource_metrics_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_resource_metrics_request ->
    ( get_resource_metrics_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result

  val paginator :
    (get_resource_metrics_request, get_resource_metrics_response, [> errors ]) Smaws_Lib.Paginator.t
  [@@ocaml.doc
    " The operation's pages, for any backend's [pages] function (see [Smaws_Lib.Paginator]) "]

  val pages :
    'http_type Smaws_Lib.Context.t ->
    get_resource_metrics_request ->
    (get_resource_metrics_response, [> errors ]) result Seq.t
  [@@ocaml.doc
    " The pages from [input] on, fetched as the sequence is read; a failed page is the last\n\
    \        element "]
end
[@@ocaml.doc
  "Retrieve Performance Insights metrics for a set of data sources over a time period. You can \
   provide specific dimension groups and dimensions, and provide filtering criteria for each \
   group. You must specify an aggregate function for each metric.\n\n\
  \  Each response element returns a maximum of 500 bytes. For larger elements, such as SQL \
   statements, only the first 500 bytes are returned."]

module ListAvailableResourceDimensions : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceError of internal_service_error
    | `InvalidArgumentException of invalid_argument_exception
    | `NotAuthorizedException of not_authorized_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( list_available_resource_dimensions_request,
      list_available_resource_dimensions_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_available_resource_dimensions_request ->
    (list_available_resource_dimensions_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_available_resource_dimensions_request ->
    ( list_available_resource_dimensions_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result

  val paginator :
    ( list_available_resource_dimensions_request,
      list_available_resource_dimensions_response,
      [> errors ] )
    Smaws_Lib.Paginator.t
  [@@ocaml.doc
    " The operation's pages, for any backend's [pages] function (see [Smaws_Lib.Paginator]) "]

  val pages :
    'http_type Smaws_Lib.Context.t ->
    list_available_resource_dimensions_request ->
    (list_available_resource_dimensions_response, [> errors ]) result Seq.t
  [@@ocaml.doc
    " The pages from [input] on, fetched as the sequence is read; a failed page is the last\n\
    \        element "]
end
[@@ocaml.doc
  "Retrieve the dimensions that can be queried for each specified metric type on a specified DB \
   instance."]

module ListAvailableResourceMetrics : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceError of internal_service_error
    | `InvalidArgumentException of invalid_argument_exception
    | `NotAuthorizedException of not_authorized_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( list_available_resource_metrics_request,
      list_available_resource_metrics_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_available_resource_metrics_request ->
    (list_available_resource_metrics_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_available_resource_metrics_request ->
    ( list_available_resource_metrics_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result

  val paginator :
    ( list_available_resource_metrics_request,
      list_available_resource_metrics_response,
      [> errors ] )
    Smaws_Lib.Paginator.t
  [@@ocaml.doc
    " The operation's pages, for any backend's [pages] function (see [Smaws_Lib.Paginator]) "]

  val pages :
    'http_type Smaws_Lib.Context.t ->
    list_available_resource_metrics_request ->
    (list_available_resource_metrics_response, [> errors ]) result Seq.t
  [@@ocaml.doc
    " The pages from [input] on, fetched as the sequence is read; a failed page is the last\n\
    \        element "]
end
[@@ocaml.doc
  "Retrieve metrics of the specified types that can be queried for a specified DB instance."]

module ListPerformanceAnalysisReportRecommendations : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceError of internal_service_error
    | `InvalidArgumentException of invalid_argument_exception
    | `NotAuthorizedException of not_authorized_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( list_performance_analysis_report_recommendations_request,
      list_performance_analysis_report_recommendations_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_performance_analysis_report_recommendations_request ->
    (list_performance_analysis_report_recommendations_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_performance_analysis_report_recommendations_request ->
    ( list_performance_analysis_report_recommendations_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result

  val paginator :
    ( list_performance_analysis_report_recommendations_request,
      list_performance_analysis_report_recommendations_response,
      [> errors ] )
    Smaws_Lib.Paginator.t
  [@@ocaml.doc
    " The operation's pages, for any backend's [pages] function (see [Smaws_Lib.Paginator]) "]

  val pages :
    'http_type Smaws_Lib.Context.t ->
    list_performance_analysis_report_recommendations_request ->
    (list_performance_analysis_report_recommendations_response, [> errors ]) result Seq.t
  [@@ocaml.doc
    " The pages from [input] on, fetched as the sequence is read; a failed page is the last\n\
    \        element "]

  val items : list_performance_analysis_report_recommendations_response -> recommendation_list
  [@@ocaml.doc " The items of a page ([[]] when it has none) "]
end
[@@ocaml.doc "Retrieves recommendations for a performance analysis report."]

module ListPerformanceAnalysisReports : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceError of internal_service_error
    | `InvalidArgumentException of invalid_argument_exception
    | `NotAuthorizedException of not_authorized_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( list_performance_analysis_reports_request,
      list_performance_analysis_reports_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_performance_analysis_reports_request ->
    (list_performance_analysis_reports_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_performance_analysis_reports_request ->
    ( list_performance_analysis_reports_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result

  val paginator :
    ( list_performance_analysis_reports_request,
      list_performance_analysis_reports_response,
      [> errors ] )
    Smaws_Lib.Paginator.t
  [@@ocaml.doc
    " The operation's pages, for any backend's [pages] function (see [Smaws_Lib.Paginator]) "]

  val pages :
    'http_type Smaws_Lib.Context.t ->
    list_performance_analysis_reports_request ->
    (list_performance_analysis_reports_response, [> errors ]) result Seq.t
  [@@ocaml.doc
    " The pages from [input] on, fetched as the sequence is read; a failed page is the last\n\
    \        element "]
end
[@@ocaml.doc
  "Lists all the analysis reports created for the DB instance. The reports are sorted based on the \
   start time of each report."]

module ListTagsForResource : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceError of internal_service_error
    | `InvalidArgumentException of invalid_argument_exception
    | `NotAuthorizedException of not_authorized_exception ]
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
  "Retrieves all the metadata tags associated with Amazon RDS Performance Insights resource."]

module TagResource : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceError of internal_service_error
    | `InvalidArgumentException of invalid_argument_exception
    | `NotAuthorizedException of not_authorized_exception ]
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
[@@ocaml.doc "Adds metadata tags to the Amazon RDS Performance Insights resource."]

module UntagResource : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceError of internal_service_error
    | `InvalidArgumentException of invalid_argument_exception
    | `NotAuthorizedException of not_authorized_exception ]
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
[@@ocaml.doc "Deletes the metadata tags from the Amazon RDS Performance Insights resource."]
