[@@@ocaml.text
"Amazon DynamoDB Streams provides API actions for accessing streams and processing stream records. \
 To learn more about application development with Streams, see {{: \
 https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/Streams.html }Capturing Table \
 Activity with DynamoDB Streams} in the Amazon DynamoDB Developer Guide.\n\n\
 DynamoDB Streams client library built on EIO."]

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
