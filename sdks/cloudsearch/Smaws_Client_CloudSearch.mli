[@@@ocaml.text
"You use the Amazon CloudSearch configuration service to create, configure, and manage search \
 domains. Configuration service requests are submitted using the AWS Query protocol. AWS Query \
 requests are HTTP or HTTPS requests submitted via HTTP GET or POST with a query parameter named \
 Action.\n\n\
\ The endpoint for configuration service requests is region-specific: cloudsearch.{i \
 region}.amazonaws.com. For example, cloudsearch.us-east-1.amazonaws.com. For a current list of \
 supported regions and endpoints, see {{: \
 http://docs.aws.amazon.com/general/latest/gr/rande.html#cloudsearch_region }Regions and \
 Endpoints}.\n\n\
 CloudSearch client library built on EIO."]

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

module Query_serializers = Query_serializers
module Query_deserializers = Query_deserializers
