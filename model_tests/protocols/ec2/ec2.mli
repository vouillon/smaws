[@@@ocaml.text
"An EC2 query service that sends query requests and XML responses.\n\n\
 EC2 Protocol client library built on EIO."]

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

module Ec2_query_serializers = Ec2_query_serializers
module Query_deserializers = Query_deserializers
