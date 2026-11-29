[@@@ocaml.text
"DAX is a managed caching service engineered for Amazon DynamoDB. DAX dramatically speeds up \
 database reads by caching frequently-accessed data from DynamoDB, so applications can access that \
 data with sub-millisecond latency. You can create a DAX cluster easily, using the Amazon Web \
 Services Management Console. With a few simple modifications to your code, your application can \
 begin taking advantage of the DAX cluster and realize significant improvements in read \
 performance.\n\n\
 DAX client library built on EIO."]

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
