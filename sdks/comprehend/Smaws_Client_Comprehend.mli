[@@@ocaml.text
"Amazon Comprehend is an Amazon Web Services service for gaining insight into the content of \
 documents. Use these actions to determine the topics contained in your documents, the topics they \
 discuss, the predominant sentiment expressed in them, the predominant language used, and more.\n\n\
 Comprehend client library built on EIO."]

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
