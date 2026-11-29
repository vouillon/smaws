[@@@ocaml.text
"Directory Service is a web service that makes it easy for you to setup and run directories in the \
 Amazon Web Services cloud, or connect your Amazon Web Services resources with an existing \
 self-managed Microsoft Active Directory. This guide provides detailed information about Directory \
 Service operations, data types, parameters, and errors. For information about Directory Services \
 features, see {{: https://aws.amazon.com/directoryservice/ }Directory Service} and the {{: \
 http://docs.aws.amazon.com/directoryservice/latest/admin-guide/what_is.html }Directory Service \
 Administration Guide}.\n\n\
\  Amazon Web Services provides SDKs that consist of libraries and sample code for various \
 programming languages and platforms (Java, Ruby, .Net, iOS, Android, etc.). The SDKs provide a \
 convenient way to create programmatic access to Directory Service and other Amazon Web Services \
 services. For more information about the Amazon Web Services SDKs, including how to download and \
 install them, see {{: http://aws.amazon.com/tools/ }Tools for Amazon Web Services}.\n\n\
 Directory Service client library built on EIO."]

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
