[@@@ocaml.text
"Security Token Service (STS) enables you to request temporary, limited-privilege credentials for \
 users. This guide provides descriptions of the STS API. For more information about using this \
 service, see {{: https://docs.aws.amazon.com/IAM/latest/UserGuide/id_credentials_temp.html \
 }Temporary Security Credentials}.\n\n\
 STS client library built on EIO."]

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

module Query_serializers = Query_serializers
module Query_deserializers = Query_deserializers
