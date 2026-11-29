[@@@ocaml.text
"Amazon DocumentDB is a fast, reliable, and fully managed database service. Amazon DocumentDB \
 makes it easy to set up, operate, and scale MongoDB-compatible databases in the cloud. With \
 Amazon DocumentDB, you can run the same application code and use the same drivers and tools that \
 you use with MongoDB.\n\n\
 DocDB client library built on EIO."]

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

module Query_serializers = Query_serializers
module Query_deserializers = Query_deserializers
