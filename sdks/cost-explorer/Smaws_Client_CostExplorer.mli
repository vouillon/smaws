[@@@ocaml.text
"You can use the Cost Explorer API to programmatically query your cost and usage data. You can \
 query for aggregated data such as total monthly costs or total daily usage. You can also query \
 for granular data. This might include the number of daily write operations for Amazon DynamoDB \
 database tables in your production environment. \n\n\
\ Service Endpoint\n\n\
\ The Cost Explorer API provides the following endpoint:\n\n\
\ \n\
 {ul {- [https://ce.us-east-1.amazonaws.com]}}\n\
\ For information about the costs that are associated with the Cost Explorer API, see {{: \
 http://aws.amazon.com/aws-cost-management/pricing/ }Amazon Web Services Cost Management \
 Pricing}.\n\n\
 Cost Explorer client library built on EIO."]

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
