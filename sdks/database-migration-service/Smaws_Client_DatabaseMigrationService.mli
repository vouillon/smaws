[@@@ocaml.text
"Database Migration Service (DMS) can migrate your data to and from the most widely used \
 commercial and open-source databases such as Oracle, PostgreSQL, Microsoft SQL Server, Amazon \
 Redshift, MariaDB, Amazon Aurora, MySQL, and SAP Adaptive Server Enterprise (ASE). The service \
 supports homogeneous migrations such as Oracle to Oracle, as well as heterogeneous migrations \
 between different database platforms, such as Oracle to MySQL or SQL Server to PostgreSQL.\n\n\
\ For more information about DMS, see {{: \
 https://docs.aws.amazon.com/dms/latest/userguide/Welcome.html }What Is Database Migration \
 Service?} in the {i Database Migration Service User Guide.}\n\n\
 Database Migration Service client library built on EIO."]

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
