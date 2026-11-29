[@@@ocaml.text
"Amazon Managed Workflows for Apache Airflow Serverless provides a managed workflow orchestration \
 platform for running Apache Airflow workflows in a serverless environment. You can use Amazon \
 Managed Workflows for Apache Airflow Serverless to create, manage, and run data processing \
 workflows without managing the underlying infrastructure, Airflow clusters, metadata databases, \
 or scheduling overhead. The service provides secure multi-tenant run environments with automatic \
 scaling, comprehensive logging, and integration with multiple Amazon Web Services services for \
 orchestrating complex analytics workloads.\n\n\
 MWAA Serverless client library built on EIO."]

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
