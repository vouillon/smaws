open Types

module Errors : sig
  type t =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  val error_to_string : t -> string
end
[@@ocaml.doc
  "The errors of the service's operations: the protocol's errors and every error that an operation \
   declares. Each operation narrows it to its own [errors]."]

module GetRecords : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation : (get_records_input, get_records_output, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t -> get_records_input -> (get_records_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_records_input ->
    (get_records_output Smaws_Lib.Response.t, [> errors ] * Smaws_Lib.Response.metadata) result
end
[@@ocaml.doc
  "Retrieves data records from a specified shard in an Amazon Keyspaces data stream. This \
   operation returns a collection of data records from the shard, including the primary key \
   columns and information about modifications made to the captured table data. Each record \
   represents a single data modification in the Amazon Keyspaces table and includes metadata about \
   when the change occurred."]

module GetShardIterator : sig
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
    (get_shard_iterator_input, get_shard_iterator_output, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_shard_iterator_input ->
    (get_shard_iterator_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_shard_iterator_input ->
    ( get_shard_iterator_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns a shard iterator that serves as a bookmark for reading data from a specific position in \
   an Amazon Keyspaces data stream's shard. The shard iterator specifies the shard position from \
   which to start reading data records sequentially. You can specify whether to begin reading at \
   the latest record, the oldest record, or at a particular sequence number within the shard."]

module GetStream : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation : (get_stream_input, get_stream_output, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t -> get_stream_input -> (get_stream_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_stream_input ->
    (get_stream_output Smaws_Lib.Response.t, [> errors ] * Smaws_Lib.Response.metadata) result

  val paginator : (get_stream_input, get_stream_output, [> errors ]) Smaws_Lib.Paginator.t
  [@@ocaml.doc
    " The operation's pages, for any backend's [pages] function (see [Smaws_Lib.Paginator]) "]

  val pages :
    'http_type Smaws_Lib.Context.t ->
    get_stream_input ->
    (get_stream_output, [> errors ]) result Seq.t
  [@@ocaml.doc
    " The pages from [input] on, fetched as the sequence is read; a failed page is the last\n\
    \        element "]

  val items : get_stream_output -> shard_description_list
  [@@ocaml.doc " The items of a page ([[]] when it has none) "]
end
[@@ocaml.doc
  "Returns detailed information about a specific data capture stream for an Amazon Keyspaces \
   table. The information includes the stream's Amazon Resource Name (ARN), creation time, current \
   status, retention period, shard composition, and associated table details. This operation helps \
   you monitor and manage the configuration of your Amazon Keyspaces data streams."]

module ListStreams : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation : (list_streams_input, list_streams_output, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_streams_input ->
    (list_streams_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_streams_input ->
    (list_streams_output Smaws_Lib.Response.t, [> errors ] * Smaws_Lib.Response.metadata) result

  val paginator : (list_streams_input, list_streams_output, [> errors ]) Smaws_Lib.Paginator.t
  [@@ocaml.doc
    " The operation's pages, for any backend's [pages] function (see [Smaws_Lib.Paginator]) "]

  val pages :
    'http_type Smaws_Lib.Context.t ->
    list_streams_input ->
    (list_streams_output, [> errors ]) result Seq.t
  [@@ocaml.doc
    " The pages from [input] on, fetched as the sequence is read; a failed page is the last\n\
    \        element "]

  val items : list_streams_output -> stream_list
  [@@ocaml.doc " The items of a page ([[]] when it has none) "]
end
[@@ocaml.doc
  "Returns a list of all data capture streams associated with your Amazon Keyspaces account or for \
   a specific keyspace or table. The response includes information such as stream ARNs, table \
   associations, creation timestamps, and current status. This operation helps you discover and \
   manage all active data streams in your Amazon Keyspaces environment."]
