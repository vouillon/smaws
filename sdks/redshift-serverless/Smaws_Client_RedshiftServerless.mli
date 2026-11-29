[@@@ocaml.text
"This is an interface reference for Amazon Redshift Serverless. It contains documentation for one \
 of the programming or command line interfaces you can use to manage Amazon Redshift Serverless. \n\n\
\ Amazon Redshift Serverless automatically provisions data warehouse capacity and intelligently \
 scales the underlying resources based on workload demands. Amazon Redshift Serverless adjusts \
 capacity in seconds to deliver consistently high performance and simplified operations for even \
 the most demanding and volatile workloads. Amazon Redshift Serverless lets you focus on using \
 your data to acquire new insights for your business and customers. \n\n\
\  To learn more about Amazon Redshift Serverless, see {{: \
 https://docs.aws.amazon.com/redshift/latest/mgmt/serverless-whatis.html }What is Amazon Redshift \
 Serverless?}.\n\n\
 Redshift Serverless client library built on EIO."]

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
