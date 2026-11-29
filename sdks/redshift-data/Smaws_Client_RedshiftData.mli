[@@@ocaml.text
"You can use the Amazon Redshift Data API to run queries on Amazon Redshift tables. You can run \
 SQL statements, which are committed if the statement succeeds. \n\n\
\ For more information about the Amazon Redshift Data API and CLI usage examples, see {{: \
 https://docs.aws.amazon.com/redshift/latest/mgmt/data-api.html }Using the Amazon Redshift Data \
 API} in the {i Amazon Redshift Management Guide}.\n\n\
 Redshift Data client library built on EIO."]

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
