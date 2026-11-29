[@@@ocaml.text
"AWS Partner Central Account service provides APIs for managing partner accounts, connections, and \
 profiles within the AWS Partner Network. This service enables partners to create and manage their \
 partner profiles, establish connections with other partners, and maintain their account \
 information.\n\n\
 PartnerCentral Account client library built on EIO."]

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
