[@@@ocaml.text
"The AWS Migration Hub API methods help to obtain server and application migration status and \
 integrate your resource-specific migration tool by providing a programmatic interface to \
 Migration Hub.\n\n\
\ Remember that you must set your AWS Migration Hub home region before you call any of these APIs, \
 or a {!Types.type-home_region_not_set_exception} error will be returned. Also, you must make the \
 API calls while in your home region.\n\n\
 Migration Hub client library built on EIO."]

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
