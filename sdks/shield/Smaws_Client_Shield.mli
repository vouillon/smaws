[@@@ocaml.text
"This is the {i Shield Advanced API Reference}. This guide is for developers who need detailed \
 information about the Shield Advanced API actions, data types, and errors. For detailed \
 information about WAF and Shield Advanced features and an overview of how to use the WAF and \
 Shield Advanced APIs, see the {{: https://docs.aws.amazon.com/waf/latest/developerguide/ }WAF and \
 Shield Developer Guide}.\n\n\
 Shield client library built on EIO."]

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
