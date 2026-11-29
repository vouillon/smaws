[@@@ocaml.text
"Amazon Inspector enables you to analyze the behavior of your AWS resources and to identify \
 potential security issues. For more information, see {{: \
 https://docs.aws.amazon.com/inspector/latest/userguide/inspector_introduction.html } Amazon \
 Inspector User Guide}.\n\n\
 Inspector client library built on EIO."]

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
