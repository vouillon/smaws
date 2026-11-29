[@@@ocaml.text
"Oracle Database\\@Amazon Web Services is an offering that enables you to access Oracle Exadata \
 infrastructure managed by Oracle Cloud Infrastructure (OCI) inside Amazon Web Services data \
 centers. You can migrate your Oracle Exadata workloads, establish low-latency connectivity with \
 applications running on Amazon Web Services, and integrate with Amazon Web Services services. For \
 example, you can run application servers in a Virtual Private Cloud (VPC) and access an Oracle \
 Exadata system running in Oracle Database\\@Amazon Web Services. You can get started with Oracle \
 Database\\@Amazon Web Services by using the familiar Amazon Web Services Management Console, \
 APIs, or CLI.\n\n\
\ This interface reference for Oracle Database\\@Amazon Web Services contains documentation for a \
 programming or command line interface that you can use to manage Oracle Database\\@Amazon Web \
 Services. Oracle Database\\@Amazon Web Services is asynchronous, which means that some interfaces \
 might require techniques such as polling or callback functions to determine when a command has \
 been applied. The reference structure is as follows.\n\n\
\  {b Oracle Database\\@Amazon Web Services API Reference} \n\n\
\ \n\
 {ul {- For the alphabetical list of API actions, see {{: \
 https://docs.aws.amazon.com/odb/latest/APIReference/API_Operations.html }API Actions}.} {- For \
 the alphabetical list of data types, see {{: \
 https://docs.aws.amazon.com/odb/latest/APIReference/API_Types.html }Data Types}.} {- For a list \
 of common query parameters, see {{: \
 https://docs.aws.amazon.com/odb/latest/APIReference/CommonParameters.html }Common Parameters}.} \
 {- For descriptions of the error codes, see {{: \
 https://docs.aws.amazon.com/odb/latest/APIReference/CommonErrors.html }Common Errors}.}}\n\n\
 odb client library built on EIO."]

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
