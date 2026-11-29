[@@@ocaml.text
"AWS Marketplace is a curated digital catalog that customers can use to find, buy, deploy, and \
 manage third-party software, data, and services to build solutions and run their businesses. The \
 AWS Marketplace Agreement Service provides an API interface that helps AWS Marketplace sellers \
 and buyers manage their product-related agreements, including listing, searching, creating, and \
 filtering agreements.\n\n\
 Marketplace Agreement client library built on EIO."]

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
