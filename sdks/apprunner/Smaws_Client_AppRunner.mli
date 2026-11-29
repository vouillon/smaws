[@@@ocaml.text
"App Runner is an application service that provides a fast, simple, and cost-effective way to go \
 directly from an existing container image or source code to a running service in the Amazon Web \
 Services Cloud in seconds. You don't need to learn new technologies, decide which compute service \
 to use, or understand how to provision and configure Amazon Web Services resources.\n\n\
\ App Runner connects directly to your container registry or source code repository. It provides \
 an automatic delivery pipeline with fully managed operations, high performance, scalability, and \
 security.\n\n\
\ For more information about App Runner, see the {{: \
 https://docs.aws.amazon.com/apprunner/latest/dg/ }App Runner Developer Guide}. For release \
 information, see the {{: https://docs.aws.amazon.com/apprunner/latest/relnotes/ }App Runner \
 Release Notes}.\n\n\
\  To install the Software Development Kits (SDKs), Integrated Development Environment (IDE) \
 Toolkits, and command line tools that you can use to access the API, see {{: \
 http://aws.amazon.com/tools/ }Tools for Amazon Web Services}.\n\n\
\  {b Endpoints} \n\n\
\ For a list of Region-specific endpoints that App Runner supports, see {{: \
 https://docs.aws.amazon.com/general/latest/gr/apprunner.html }App Runner endpoints and quotas} in \
 the {i Amazon Web Services General Reference}.\n\n\
 AppRunner client library built on EIO."]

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
