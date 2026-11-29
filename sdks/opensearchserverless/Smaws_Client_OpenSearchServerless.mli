[@@@ocaml.text
"Use the Amazon OpenSearch Serverless API to create, configure, and manage OpenSearch Serverless \
 collections and security policies.\n\n\
\ OpenSearch Serverless is an on-demand, pre-provisioned serverless configuration for Amazon \
 OpenSearch Service. OpenSearch Serverless removes the operational complexities of provisioning, \
 configuring, and tuning your OpenSearch clusters. It enables you to easily search and analyze \
 petabytes of data without having to worry about the underlying infrastructure and data \
 management.\n\n\
\ To learn more about OpenSearch Serverless, see {{: \
 https://docs.aws.amazon.com/opensearch-service/latest/developerguide/serverless-overview.html \
 }What is Amazon OpenSearch Serverless?}\n\n\
 OpenSearchServerless client library built on EIO."]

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
