[@@@ocaml.text
"You can use the Cost Optimization Hub API to programmatically identify, filter, aggregate, and \
 quantify savings for your cost optimization recommendations across multiple Amazon Web Services \
 Regions and Amazon Web Services accounts in your organization.\n\n\
\ The Cost Optimization Hub API provides the following endpoint:\n\n\
\ \n\
 {ul {- https://cost-optimization-hub.us-east-1.amazonaws.com}}\n\n\
 Cost Optimization Hub client library built on EIO."]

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
