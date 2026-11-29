[@@@ocaml.text
"Amazon Timestream for InfluxDB is a managed time-series database engine that makes it easy for \
 application developers and DevOps teams to run InfluxDB databases on Amazon Web Services for near \
 real-time time-series applications using open-source APIs. With Amazon Timestream for InfluxDB, \
 it is easy to set up, operate, and scale time-series workloads that can answer queries with \
 single-digit millisecond query response time.\n\n\
 Timestream InfluxDB client library built on EIO."]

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
