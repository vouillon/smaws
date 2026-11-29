[@@@ocaml.text
"Amazon EMR is a web service that makes it easier to process large amounts of data efficiently. \
 Amazon EMR uses Hadoop processing combined with several Amazon Web Services services to do tasks \
 such as web indexing, data mining, log file analysis, machine learning, scientific simulation, \
 and data warehouse management.\n\n\
 EMR client library built on EIO."]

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
