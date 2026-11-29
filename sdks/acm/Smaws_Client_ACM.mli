[@@@ocaml.text
"You can use Certificate Manager (ACM) to manage SSL/TLS certificates for your Amazon Web \
 Services-based websites and applications. For more information about using ACM, see the {{: \
 https://docs.aws.amazon.com/acm/latest/userguide/ }Certificate Manager User Guide}.\n\n\
 ACM client library built on EIO."]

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
