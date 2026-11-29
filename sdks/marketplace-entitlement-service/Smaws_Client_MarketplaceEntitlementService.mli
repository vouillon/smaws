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

(** {1:types Types} *)

module Types = Types

(** {1:builders Builders} *)

include module type of struct
  include Builders
end

(** {1:operations Operations} *)

include module type of struct
  include Operations
end

(** {1:service Service metadata and endpoint resolution} *)

module Service_metadata = Service_metadata

(** {1:serialization Serialization and Deserialization} *)

module Json_serializers = Json_serializers
module Json_deserializers = Json_deserializers
