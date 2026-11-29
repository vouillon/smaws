[@@@ocaml.text
"Amazon Athena is an interactive query service that lets you use standard SQL to analyze data \
 directly in Amazon S3. You can point Athena at your data in Amazon S3 and run ad-hoc queries and \
 get results in seconds. Athena is serverless, so there is no infrastructure to set up or manage. \
 You pay only for the queries you run. Athena scales automatically\226\128\148executing queries in \
 parallel\226\128\148so results are fast, even with large datasets and complex queries. For more \
 information, see {{: http://docs.aws.amazon.com/athena/latest/ug/what-is.html }What is Amazon \
 Athena} in the {i Amazon Athena User Guide}.\n\n\
\ If you connect to Athena using the JDBC driver, use version 1.1.0 of the driver or later with \
 the Amazon Athena API. Earlier version drivers do not support the API. For more information and \
 to download the driver, see {{: \
 https://docs.aws.amazon.com/athena/latest/ug/connect-with-jdbc.html }Accessing Amazon Athena with \
 JDBC}.\n\n\
 Athena client library built on EIO."]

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
