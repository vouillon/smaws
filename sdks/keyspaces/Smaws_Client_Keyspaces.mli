[@@@ocaml.text
"Amazon Keyspaces (for Apache Cassandra) is a scalable, highly available, and managed Apache \
 Cassandra-compatible database service. Amazon Keyspaces makes it easy to migrate, run, and scale \
 Cassandra workloads in the Amazon Web Services Cloud. With just a few clicks on the Amazon Web \
 Services Management Console or a few lines of code, you can create keyspaces and tables in Amazon \
 Keyspaces, without deploying any infrastructure or installing software. \n\n\
\ In addition to supporting Cassandra Query Language (CQL) requests via open-source Cassandra \
 drivers, Amazon Keyspaces supports data definition language (DDL) operations to manage keyspaces \
 and tables using the Amazon Web Services SDK and CLI, as well as infrastructure as code (IaC) \
 services and tools such as CloudFormation and Terraform. This API reference describes the \
 supported DDL operations in detail.\n\n\
\ For the list of all supported CQL APIs, see {{: \
 https://docs.aws.amazon.com/keyspaces/latest/devguide/cassandra-apis.html }Supported Cassandra \
 APIs, operations, and data types in Amazon Keyspaces} in the {i Amazon Keyspaces Developer \
 Guide}.\n\n\
\ To learn how Amazon Keyspaces API actions are recorded with CloudTrail, see {{: \
 https://docs.aws.amazon.com/keyspaces/latest/devguide/logging-using-cloudtrail.html#service-name-info-in-cloudtrail \
 }Amazon Keyspaces information in CloudTrail} in the {i Amazon Keyspaces Developer Guide}.\n\n\
\ For more information about Amazon Web Services APIs, for example how to implement retry logic or \
 how to sign Amazon Web Services API requests, see {{: \
 https://docs.aws.amazon.com/general/latest/gr/aws-apis.html }Amazon Web Services APIs} in the {i \
 General Reference}.\n\n\
 Keyspaces client library built on EIO."]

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
