[@@@ocaml.text
"Amazon WorkSpaces Instances provides an API framework for managing virtual workspace environments \
 across multiple AWS regions, enabling programmatic creation and configuration of desktop \
 infrastructure.\n\n\
 Workspaces Instances client library built on EIO."]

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
