open Types

module Errors : sig
  type t =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception
    | `ResourceNotFoundException of resource_not_found_exception ]

  val error_to_string : t -> string
end
[@@ocaml.doc
  "The errors of the service's operations: the protocol's errors and every error that an operation \
   declares. Each operation narrows it to its own [errors]."]

module GetExecution : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation : (get_execution_request, get_execution_response, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_execution_request ->
    (get_execution_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_execution_request ->
    (get_execution_response Smaws_Lib.Response.t, [> errors ] * Smaws_Lib.Response.metadata) result
end
[@@ocaml.doc "Exports data based on the source data update."]

module GetTable : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation : (get_table_request, get_table_response, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t -> get_table_request -> (get_table_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_table_request ->
    (get_table_response Smaws_Lib.Response.t, [> errors ] * Smaws_Lib.Response.metadata) result
end
[@@ocaml.doc
  "Returns the metadata for the specified table and table properties. This includes the list of \
   columns in the table schema, their data types, and column descriptions."]

module ListExecutions : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (list_executions_request, list_executions_response, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_executions_request ->
    (list_executions_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_executions_request ->
    ( list_executions_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result

  val paginator :
    (list_executions_request, list_executions_response, [> errors ]) Smaws_Lib.Paginator.t
  [@@ocaml.doc
    " The operation's pages, for any backend's [pages] function (see [Smaws_Lib.Paginator]) "]

  val pages :
    'http_type Smaws_Lib.Context.t ->
    list_executions_request ->
    (list_executions_response, [> errors ]) result Seq.t
  [@@ocaml.doc
    " The pages from [input] on, fetched as the sequence is read; a failed page is the last\n\
    \        element "]

  val items : list_executions_response -> execution_reference_list
  [@@ocaml.doc " The items of a page ([[]] when it has none) "]
end
[@@ocaml.doc "Lists the historical executions for the export."]

module ListTables : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation : (list_tables_request, list_tables_response, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_tables_request ->
    (list_tables_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_tables_request ->
    (list_tables_response Smaws_Lib.Response.t, [> errors ] * Smaws_Lib.Response.metadata) result

  val paginator : (list_tables_request, list_tables_response, [> errors ]) Smaws_Lib.Paginator.t
  [@@ocaml.doc
    " The operation's pages, for any backend's [pages] function (see [Smaws_Lib.Paginator]) "]

  val pages :
    'http_type Smaws_Lib.Context.t ->
    list_tables_request ->
    (list_tables_response, [> errors ]) result Seq.t
  [@@ocaml.doc
    " The pages from [input] on, fetched as the sequence is read; a failed page is the last\n\
    \        element "]

  val items : list_tables_response -> table_list
  [@@ocaml.doc " The items of a page ([[]] when it has none) "]
end
[@@ocaml.doc "Lists all available tables in data exports."]

module ListTagsForResource : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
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
[@@ocaml.doc "List tags associated with an existing data export."]

module TagResource : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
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
[@@ocaml.doc "Adds tags for an existing data export definition."]

module UntagResource : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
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
[@@ocaml.doc "Deletes tags associated with an existing data export definition."]

[@@@ocaml.text "{2:resource-dataexport DataExport}"]

module CreateExport : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation : (create_export_request, create_export_response, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_export_request ->
    (create_export_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_export_request ->
    (create_export_response Smaws_Lib.Response.t, [> errors ] * Smaws_Lib.Response.metadata) result
end
[@@ocaml.doc
  "Creates a data export and specifies the data query, the delivery preference, and any optional \
   resource tags.\n\n\
  \ A {!Types.type-data_query} consists of both a {!Types.type-query_statement} and \
   {!Types.type-table_configurations}.\n\n\
  \ The {!Types.type-query_statement} is an SQL statement. Data Exports only supports a limited \
   subset of the SQL syntax. For more information on the SQL syntax that is supported, see {{: \
   https://docs.aws.amazon.com/cur/latest/userguide/de-data-query.html }Data query}. To view the \
   available tables and columns, see the {{: \
   https://docs.aws.amazon.com/cur/latest/userguide/de-table-dictionary.html }Data Exports table \
   dictionary}.\n\n\
  \ The {!Types.type-table_configurations} is a collection of specified \
   {!Types.type-table_properties} for the table being queried in the \
   {!Types.type-query_statement}. TableProperties are additional configurations you can provide to \
   change the data and schema of a table. Each table can have different TableProperties. However, \
   tables are not required to have any TableProperties. Each table property has a default value \
   that it assumes if not specified. For more information on table configurations, see {{: \
   https://docs.aws.amazon.com/cur/latest/userguide/de-data-query.html }Data query}. To view the \
   table properties available for each table, see the {{: \
   https://docs.aws.amazon.com/cur/latest/userguide/de-table-dictionary.html }Data Exports table \
   dictionary} or use the {!module-ListTables} API to get a response of all tables and their \
   available properties."]

module DeleteExport : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation : (delete_export_request, delete_export_response, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_export_request ->
    (delete_export_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_export_request ->
    (delete_export_response Smaws_Lib.Response.t, [> errors ] * Smaws_Lib.Response.metadata) result
end
[@@ocaml.doc "Deletes an existing data export."]

module GetExport : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation : (get_export_request, get_export_response, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_export_request ->
    (get_export_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_export_request ->
    (get_export_response Smaws_Lib.Response.t, [> errors ] * Smaws_Lib.Response.metadata) result
end
[@@ocaml.doc "Views the definition of an existing data export."]

module ListExports : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation : (list_exports_request, list_exports_response, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_exports_request ->
    (list_exports_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_exports_request ->
    (list_exports_response Smaws_Lib.Response.t, [> errors ] * Smaws_Lib.Response.metadata) result

  val paginator : (list_exports_request, list_exports_response, [> errors ]) Smaws_Lib.Paginator.t
  [@@ocaml.doc
    " The operation's pages, for any backend's [pages] function (see [Smaws_Lib.Paginator]) "]

  val pages :
    'http_type Smaws_Lib.Context.t ->
    list_exports_request ->
    (list_exports_response, [> errors ]) result Seq.t
  [@@ocaml.doc
    " The pages from [input] on, fetched as the sequence is read; a failed page is the last\n\
    \        element "]

  val items : list_exports_response -> export_reference_list
  [@@ocaml.doc " The items of a page ([[]] when it has none) "]
end
[@@ocaml.doc "Lists all data export definitions."]

module UpdateExport : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation : (update_export_request, update_export_response, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_export_request ->
    (update_export_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_export_request ->
    (update_export_response Smaws_Lib.Response.t, [> errors ] * Smaws_Lib.Response.metadata) result
end
[@@ocaml.doc
  "Updates an existing data export by overwriting all export parameters. All export parameters \
   must be provided in the UpdateExport request."]
