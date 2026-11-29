[@@@ocaml.text
"This is the {i Firewall Manager API Reference}. This guide is for developers who need detailed \
 information about the Firewall Manager API actions, data types, and errors. For detailed \
 information about Firewall Manager features, see the {{: \
 https://docs.aws.amazon.com/waf/latest/developerguide/fms-chapter.html }Firewall Manager \
 Developer Guide}.\n\n\
\ Some API actions require explicit resource permissions. For information, see the developer guide \
 topic {{: \
 https://docs.aws.amazon.com/waf/latest/developerguide/fms-security_iam_service-with-iam.html#fms-security_iam_service-with-iam-roles-service \
 }Service roles for Firewall Manager}.\n\n\
 FMS client library built on EIO."]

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
