[@@@ocaml.text
"You can use the Data Exports API to create customized exports from multiple Amazon Web Services \
 cost management and billing datasets, such as cost and usage data and cost optimization \
 recommendations.\n\n\
\ The Data Exports API provides the following endpoint:\n\n\
\ \n\
 {ul {- https://bcm-data-exports.us-east-1.api.aws}}\n\n\
 BCM Data Exports client library built on EIO."]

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
