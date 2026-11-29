[@@@ocaml.text
"The Identity Store service used by IAM Identity Center provides a single place to retrieve all of \
 your identities (users and groups). For more information, see the {{: \
 https://docs.aws.amazon.com/singlesignon/latest/userguide/what-is.html } IAM Identity Center User \
 Guide}.\n\n\
\ This reference guide describes the identity store operations that you can call programmatically \
 and includes detailed information about data types and errors.\n\n\
\   IAM Identity Center uses the [sso], [sso-directory], and [identitystore] API namespaces. The \
 [sso-directory] and [identitystore] namespaces authorize access to data in the Identity Store. \
 Make sure your policies with IAM actions from these two namespaces are consistent to avoid \
 conflicting authorization to the same data.\n\n\
 identitystore client library built on EIO."]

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
