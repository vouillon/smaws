[@@@ocaml.text
"Amazon ElastiCache is a web service that makes it easier to set up, operate, and scale a \
 distributed cache in the cloud.\n\n\
\ With ElastiCache, customers get all of the benefits of a high-performance, in-memory cache with \
 less of the administrative burden involved in launching and managing a distributed cache. The \
 service makes setup, scaling, and cluster failure handling much simpler than in a self-managed \
 cache deployment.\n\n\
\ In addition, through integration with Amazon CloudWatch, customers get enhanced visibility into \
 the key performance statistics associated with their cache and can receive alarms if a part of \
 their cache runs hot.\n\n\
 ElastiCache client library built on EIO."]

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
