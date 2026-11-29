[@@@ocaml.text
"{{: http://aws.amazon.com/servicecatalog }Service Catalog} enables organizations to create and \
 manage catalogs of IT services that are approved for Amazon Web Services. To get the most out of \
 this documentation, you should be familiar with the terminology discussed in {{: \
 http://docs.aws.amazon.com/servicecatalog/latest/adminguide/what-is_concepts.html }Service \
 Catalog Concepts}.\n\n\
 Service Catalog client library built on EIO."]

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
