[@@@ocaml.text
"DataSync is an online data movement service that simplifies data migration and helps you quickly, \
 easily, and securely transfer your file or object data to, from, and between Amazon Web Services \
 storage services.\n\n\
\ This API interface reference includes documentation for using DataSync programmatically. For \
 complete information, see the {i  {{: \
 https://docs.aws.amazon.com/datasync/latest/userguide/what-is-datasync.html }DataSync User Guide} \
 }.\n\n\
 DataSync client library built on EIO."]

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
