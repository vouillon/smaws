[@@@ocaml.text
"MemoryDB is a fully managed, Redis OSS-compatible, in-memory database that delivers ultra-fast \
 performance and Multi-AZ durability for modern applications built using microservices \
 architectures. MemoryDB stores the entire database in-memory, enabling low latency and high \
 throughput data access. It is compatible with Redis OSS, a popular open source data store, \
 enabling you to leverage Redis OSS\226\128\153 flexible and friendly data structures, APIs, and \
 commands.\n\n\
 MemoryDB client library built on EIO."]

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
