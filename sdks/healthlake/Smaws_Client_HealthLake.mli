[@@@ocaml.text
"This is the {i AWS HealthLake API Reference}. For an introduction to the service, see {{: \
 https://docs.aws.amazon.com/healthlake/latest/devguide/what-is.html }What is AWS HealthLake?} in \
 the {i AWS HealthLake Developer Guide}.\n\n\
 HealthLake client library built on EIO."]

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
