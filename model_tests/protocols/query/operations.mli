open Types

module Errors : sig
  type t =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `ComplexError of complex_error
    | `CustomCodeError of custom_code_error
    | `InvalidGreeting of invalid_greeting ]

  val error_to_string : t -> string
end
[@@ocaml.doc
  "The errors of the service's operations: the protocol's errors and every error that an operation \
   declares. Each operation narrows it to its own [errors]."]

module DatetimeOffsets : sig
  type errors = [ | Smaws_Lib.Protocols.AwsQuery.error ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (Smaws_Lib.Smithy_api.Types.unit_, datetime_offsets_output, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    (datetime_offsets_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    (datetime_offsets_output Smaws_Lib.Response.t, [> errors ] * Smaws_Lib.Response.metadata) result
end
[@@ocaml.doc ""]

module EmptyInputAndEmptyOutput : sig
  type errors = [ | Smaws_Lib.Protocols.AwsQuery.error ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( empty_input_and_empty_output_input,
      empty_input_and_empty_output_output,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    empty_input_and_empty_output_input ->
    (empty_input_and_empty_output_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    empty_input_and_empty_output_input ->
    ( empty_input_and_empty_output_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "The example tests how requests and responses are serialized when there's no request or response \
   members. While this should be rare, code generators must support this."]

module EndpointOperation : sig
  type errors = [ | Smaws_Lib.Protocols.AwsQuery.error ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( Smaws_Lib.Smithy_api.Types.unit_,
      Smaws_Lib.Smithy_api.Types.unit_,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    (Smaws_Lib.Smithy_api.Types.unit_, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc ""]

module EndpointWithHostLabelOperation : sig
  type errors = [ | Smaws_Lib.Protocols.AwsQuery.error ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (host_label_input, Smaws_Lib.Smithy_api.Types.unit_, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    host_label_input ->
    (Smaws_Lib.Smithy_api.Types.unit_, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    host_label_input ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc ""]

module FlattenedXmlMap : sig
  type errors = [ | Smaws_Lib.Protocols.AwsQuery.error ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (Smaws_Lib.Smithy_api.Types.unit_, flattened_xml_map_output, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    (flattened_xml_map_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    ( flattened_xml_map_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Flattened maps"]

module FlattenedXmlMapWithXmlName : sig
  type errors = [ | Smaws_Lib.Protocols.AwsQuery.error ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( Smaws_Lib.Smithy_api.Types.unit_,
      flattened_xml_map_with_xml_name_output,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    (flattened_xml_map_with_xml_name_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    ( flattened_xml_map_with_xml_name_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Flattened maps with \\@xmlName"]

module FlattenedXmlMapWithXmlNamespace : sig
  type errors = [ | Smaws_Lib.Protocols.AwsQuery.error ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( Smaws_Lib.Smithy_api.Types.unit_,
      flattened_xml_map_with_xml_namespace_output,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    (flattened_xml_map_with_xml_namespace_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    ( flattened_xml_map_with_xml_namespace_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Flattened maps with \\@xmlNamespace and \\@xmlName"]

module FractionalSeconds : sig
  type errors = [ | Smaws_Lib.Protocols.AwsQuery.error ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (Smaws_Lib.Smithy_api.Types.unit_, fractional_seconds_output, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    (fractional_seconds_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    ( fractional_seconds_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc ""]

module GreetingWithErrors : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `ComplexError of complex_error
    | `CustomCodeError of custom_code_error
    | `InvalidGreeting of invalid_greeting ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( Smaws_Lib.Smithy_api.Types.unit_,
      greeting_with_errors_output,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    (greeting_with_errors_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    ( greeting_with_errors_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This operation has three possible return values: 1. A successful response in the form of \
   GreetingWithErrorsOutput 2. An InvalidGreeting error. 3. A BadRequest error."]

module HostWithPathOperation : sig
  type errors = [ | Smaws_Lib.Protocols.AwsQuery.error ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( Smaws_Lib.Smithy_api.Types.unit_,
      Smaws_Lib.Smithy_api.Types.unit_,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    (Smaws_Lib.Smithy_api.Types.unit_, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc ""]

module IgnoresWrappingXmlName : sig
  type errors = [ | Smaws_Lib.Protocols.AwsQuery.error ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( Smaws_Lib.Smithy_api.Types.unit_,
      ignores_wrapping_xml_name_output,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    (ignores_wrapping_xml_name_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    ( ignores_wrapping_xml_name_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "The xmlName trait on the output structure is ignored in AWS Query. The wrapping element is \
   always operation name + \"Response\", and inside of that wrapper is another wrapper named \
   operation name + \"Result\"."]

module NestedStructures : sig
  type errors = [ | Smaws_Lib.Protocols.AwsQuery.error ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (nested_structures_input, Smaws_Lib.Smithy_api.Types.unit_, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    nested_structures_input ->
    (Smaws_Lib.Smithy_api.Types.unit_, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    nested_structures_input ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "This test serializes nested and recursive structure members."]

module NoInputAndNoOutput : sig
  type errors = [ | Smaws_Lib.Protocols.AwsQuery.error ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( Smaws_Lib.Smithy_api.Types.unit_,
      Smaws_Lib.Smithy_api.Types.unit_,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    (Smaws_Lib.Smithy_api.Types.unit_, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "The example tests how requests and responses are serialized when there's no request or response \
   payload because the operation has no input or output. While this should be rare, code \
   generators must support this."]

module NoInputAndOutput : sig
  type errors = [ | Smaws_Lib.Protocols.AwsQuery.error ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (no_input_and_output_input, no_input_and_output_output, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    no_input_and_output_input ->
    (no_input_and_output_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    no_input_and_output_input ->
    ( no_input_and_output_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "The example tests how requests and responses are serialized when there's no request payload or \
   response members. While this should be rare, code generators must support this."]

module PutWithContentEncoding : sig
  type errors = [ | Smaws_Lib.Protocols.AwsQuery.error ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( put_with_content_encoding_input,
      Smaws_Lib.Smithy_api.Types.unit_,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    put_with_content_encoding_input ->
    (Smaws_Lib.Smithy_api.Types.unit_, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    put_with_content_encoding_input ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc ""]

module QueryIdempotencyTokenAutoFill : sig
  type errors = [ | Smaws_Lib.Protocols.AwsQuery.error ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( query_idempotency_token_auto_fill_input,
      Smaws_Lib.Smithy_api.Types.unit_,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    query_idempotency_token_auto_fill_input ->
    (Smaws_Lib.Smithy_api.Types.unit_, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    query_idempotency_token_auto_fill_input ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Automatically adds idempotency tokens."]

module QueryLists : sig
  type errors = [ | Smaws_Lib.Protocols.AwsQuery.error ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (query_lists_input, Smaws_Lib.Smithy_api.Types.unit_, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    query_lists_input ->
    (Smaws_Lib.Smithy_api.Types.unit_, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    query_lists_input ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "This test serializes simple and complex lists."]

module QueryMaps : sig
  type errors = [ | Smaws_Lib.Protocols.AwsQuery.error ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (query_maps_input, Smaws_Lib.Smithy_api.Types.unit_, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    query_maps_input ->
    (Smaws_Lib.Smithy_api.Types.unit_, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    query_maps_input ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "This test serializes simple and complex maps."]

module QueryTimestamps : sig
  type errors = [ | Smaws_Lib.Protocols.AwsQuery.error ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (query_timestamps_input, Smaws_Lib.Smithy_api.Types.unit_, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    query_timestamps_input ->
    (Smaws_Lib.Smithy_api.Types.unit_, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    query_timestamps_input ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This test serializes timestamps. 1. Timestamps are serialized as RFC 3339 date-time values by \
   default. 2. A timestampFormat trait on a member changes the format. 3. A timestampFormat trait \
   on the shape targeted by the member changes the format."]

module RecursiveXmlShapes : sig
  type errors = [ | Smaws_Lib.Protocols.AwsQuery.error ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( Smaws_Lib.Smithy_api.Types.unit_,
      recursive_xml_shapes_output,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    (recursive_xml_shapes_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    ( recursive_xml_shapes_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Recursive shapes"]

module SimpleInputParams : sig
  type errors = [ | Smaws_Lib.Protocols.AwsQuery.error ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (simple_input_params_input, Smaws_Lib.Smithy_api.Types.unit_, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    simple_input_params_input ->
    (Smaws_Lib.Smithy_api.Types.unit_, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    simple_input_params_input ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "This test serializes strings, numbers, and boolean values."]

module SimpleScalarXmlProperties : sig
  type errors = [ | Smaws_Lib.Protocols.AwsQuery.error ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( Smaws_Lib.Smithy_api.Types.unit_,
      simple_scalar_xml_properties_output,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    (simple_scalar_xml_properties_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    ( simple_scalar_xml_properties_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc ""]

module XmlBlobs : sig
  type errors = [ | Smaws_Lib.Protocols.AwsQuery.error ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (Smaws_Lib.Smithy_api.Types.unit_, xml_blobs_output, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    (xml_blobs_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    (xml_blobs_output Smaws_Lib.Response.t, [> errors ] * Smaws_Lib.Response.metadata) result
end
[@@ocaml.doc "Blobs are base64 encoded"]

module XmlEmptyBlobs : sig
  type errors = [ | Smaws_Lib.Protocols.AwsQuery.error ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (Smaws_Lib.Smithy_api.Types.unit_, xml_blobs_output, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    (xml_blobs_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    (xml_blobs_output Smaws_Lib.Response.t, [> errors ] * Smaws_Lib.Response.metadata) result
end
[@@ocaml.doc ""]

module XmlEmptyLists : sig
  type errors = [ | Smaws_Lib.Protocols.AwsQuery.error ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (Smaws_Lib.Smithy_api.Types.unit_, xml_lists_output, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    (xml_lists_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    (xml_lists_output Smaws_Lib.Response.t, [> errors ] * Smaws_Lib.Response.metadata) result
end
[@@ocaml.doc ""]

module XmlEmptyMaps : sig
  type errors = [ | Smaws_Lib.Protocols.AwsQuery.error ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (Smaws_Lib.Smithy_api.Types.unit_, xml_maps_output, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    (xml_maps_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    (xml_maps_output Smaws_Lib.Response.t, [> errors ] * Smaws_Lib.Response.metadata) result
end
[@@ocaml.doc ""]

module XmlEnums : sig
  type errors = [ | Smaws_Lib.Protocols.AwsQuery.error ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (Smaws_Lib.Smithy_api.Types.unit_, xml_enums_output, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    (xml_enums_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    (xml_enums_output Smaws_Lib.Response.t, [> errors ] * Smaws_Lib.Response.metadata) result
end
[@@ocaml.doc "This example serializes enums as top level properties, in lists, sets, and maps."]

module XmlIntEnums : sig
  type errors = [ | Smaws_Lib.Protocols.AwsQuery.error ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (Smaws_Lib.Smithy_api.Types.unit_, xml_int_enums_output, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    (xml_int_enums_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    (xml_int_enums_output Smaws_Lib.Response.t, [> errors ] * Smaws_Lib.Response.metadata) result
end
[@@ocaml.doc "This example serializes enums as top level properties, in lists, sets, and maps."]

module XmlLists : sig
  type errors = [ | Smaws_Lib.Protocols.AwsQuery.error ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (Smaws_Lib.Smithy_api.Types.unit_, xml_lists_output, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    (xml_lists_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    (xml_lists_output Smaws_Lib.Response.t, [> errors ] * Smaws_Lib.Response.metadata) result
end
[@@ocaml.doc
  "This test case serializes XML lists for the following cases for both input and output: 1. \
   Normal XML lists. 2. Normal XML sets. 3. XML lists of lists. 4. XML lists with \\@xmlName on \
   its members 5. Flattened XML lists. 6. Flattened XML lists with \\@xmlName. 7. Lists of \
   structures."]

module XmlMaps : sig
  type errors = [ | Smaws_Lib.Protocols.AwsQuery.error ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (Smaws_Lib.Smithy_api.Types.unit_, xml_maps_output, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    (xml_maps_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    (xml_maps_output Smaws_Lib.Response.t, [> errors ] * Smaws_Lib.Response.metadata) result
end
[@@ocaml.doc "The example tests basic map serialization."]

module XmlMapsXmlName : sig
  type errors = [ | Smaws_Lib.Protocols.AwsQuery.error ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (Smaws_Lib.Smithy_api.Types.unit_, xml_maps_xml_name_output, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    (xml_maps_xml_name_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    ( xml_maps_xml_name_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc ""]

module XmlNamespaces : sig
  type errors = [ | Smaws_Lib.Protocols.AwsQuery.error ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (Smaws_Lib.Smithy_api.Types.unit_, xml_namespaces_output, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    (xml_namespaces_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    (xml_namespaces_output Smaws_Lib.Response.t, [> errors ] * Smaws_Lib.Response.metadata) result
end
[@@ocaml.doc ""]

module XmlTimestamps : sig
  type errors = [ | Smaws_Lib.Protocols.AwsQuery.error ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (Smaws_Lib.Smithy_api.Types.unit_, xml_timestamps_output, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    (xml_timestamps_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    (xml_timestamps_output Smaws_Lib.Response.t, [> errors ] * Smaws_Lib.Response.metadata) result
end
[@@ocaml.doc
  "This tests how timestamps are serialized, including using the default format of date-time and \
   various \\@timestampFormat trait values."]
