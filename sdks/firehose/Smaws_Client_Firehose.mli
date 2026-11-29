[@@@ocaml.text
"Amazon Data Firehose was previously known as Amazon Kinesis Data Firehose.\n\n\
\  Amazon Data Firehose is a fully managed service that delivers real-time streaming data to \
 destinations such as Amazon Simple Storage Service (Amazon S3), Amazon OpenSearch Service, Amazon \
 Redshift, Splunk, and various other supported destinations.\n\n\
 Firehose client library built on EIO."]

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
