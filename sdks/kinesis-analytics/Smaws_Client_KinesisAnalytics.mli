[@@@ocaml.text
"{b Overview} \n\n\
\  This documentation is for version 1 of the Amazon Kinesis Data Analytics API, which only \
 supports SQL applications. Version 2 of the API supports SQL and Java applications. For more \
 information about version 2, see {{: /kinesisanalytics/latest/apiv2/Welcome.html }Amazon Kinesis \
 Data Analytics API V2 Documentation}.\n\n\
\  This is the {i Amazon Kinesis Analytics v1 API Reference}. The Amazon Kinesis Analytics \
 Developer Guide provides additional information.\n\n\
 Kinesis Analytics client library built on EIO."]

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
