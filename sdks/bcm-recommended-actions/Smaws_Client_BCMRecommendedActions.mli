[@@@ocaml.text
"You can use the Billing and Cost Management Recommended Actions API to programmatically query \
 your best practices and recommendations to optimize your costs.\n\n\
\ The Billing and Cost Management Recommended Actions API provides the following endpoint:\n\n\
\ \n\
 {ul {- https://bcm-recommended-actions.us-east-1.api.aws}}\n\n\
 BCM Recommended Actions client library built on EIO."]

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
