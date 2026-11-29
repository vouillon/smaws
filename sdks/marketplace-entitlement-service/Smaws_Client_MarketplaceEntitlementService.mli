[@@@ocaml.text
"This reference provides descriptions of the AWS Marketplace Entitlement Service API.\n\n\
\ AWS Marketplace Entitlement Service is used to determine the entitlement of a customer to a \
 given product. An entitlement represents capacity in a product owned by the customer. For \
 example, a customer might own some number of users or seats in an SaaS application or some amount \
 of data capacity in a multi-tenant database.\n\n\
\  {b Getting Entitlement Records} \n\n\
\ \n\
 {ul {- {i GetEntitlements}- Gets the entitlements for a Marketplace product.}}\n\n\
 Marketplace Entitlement Service client library built on EIO."]

open Types

(** {1:types Types} *)

module Types = Types

(** {1:builders Builders} *)

val make_entitlement_value :
  ?string_value:string_ ->
  ?boolean_value:boolean_ ->
  ?double_value:double ->
  ?integer_value:integer ->
  unit ->
  entitlement_value

val make_entitlement :
  ?license_arn:string_ ->
  ?expiration_date:timestamp ->
  ?value:entitlement_value ->
  ?customer_aws_account_id:non_empty_string ->
  ?customer_identifier:non_empty_string ->
  ?dimension:non_empty_string ->
  ?product_code:product_code ->
  unit ->
  entitlement

val make_get_entitlements_request :
  ?max_results:page_size_integer ->
  ?next_token:non_empty_string ->
  ?filter:get_entitlement_filters ->
  product_code:product_code ->
  unit ->
  get_entitlements_request
(** {1:operations Operations} *)

module Errors : sig
  type t =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `ThrottlingException of throttling_exception ]

  val error_to_string : t -> string
end
[@@ocaml.doc
  "The errors of the service's operations: the protocol's errors and every error that an operation \
   declares. Each operation narrows it to its own [errors]."]

(** {1:service Service metadata and endpoint resolution} *)
module GetEntitlements : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `ThrottlingException of throttling_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (get_entitlements_request, get_entitlements_result, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_entitlements_request ->
    (get_entitlements_result, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_entitlements_request ->
    (get_entitlements_result Smaws_Lib.Response.t, [> errors ] * Smaws_Lib.Response.metadata) result

  val paginator :
    (get_entitlements_request, get_entitlements_result, [> errors ]) Smaws_Lib.Paginator.t
  [@@ocaml.doc
    " The operation's pages, for any backend's [pages] function (see [Smaws_Lib.Paginator]) "]

  val pages :
    'http_type Smaws_Lib.Context.t ->
    get_entitlements_request ->
    (get_entitlements_result, [> errors ]) result Seq.t
  [@@ocaml.doc
    " The pages from [input] on, fetched as the sequence is read; a failed page is the last\n\
    \        element "]
end
[@@ocaml.doc
  "GetEntitlements retrieves entitlement values for a given product. The results can be filtered \
   based on customer identifier, AWS account ID, license ARN, or product dimensions."]

module Service_metadata = Service_metadata

(** {1:serialization Serialization and Deserialization} *)

module Json_serializers = Json_serializers
module Json_deserializers = Json_deserializers
