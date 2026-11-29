[@@@ocaml.text
"You can use the Billing API to programatically list the billing views available to you for a \
 given time period. A billing view represents a set of billing data. \n\n\
\ The Billing API provides the following endpoint:\n\n\
\  [https://billing.us-east-1.api.aws]\n\n\
 Billing client library built on EIO."]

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
