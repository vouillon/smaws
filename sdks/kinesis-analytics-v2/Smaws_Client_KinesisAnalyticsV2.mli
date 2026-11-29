[@@@ocaml.text
"Amazon Managed Service for Apache Flink was previously known as Amazon Kinesis Data Analytics for \
 Apache Flink.\n\n\
\  Amazon Managed Service for Apache Flink is a fully managed service that you can use to process \
 and analyze streaming data using Java, Python, SQL, or Scala. The service enables you to quickly \
 author and run Java, SQL, or Scala code against streaming sources to perform time series \
 analytics, feed real-time dashboards, and create real-time metrics.\n\n\
 Kinesis Analytics V2 client library built on EIO."]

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
