[@@@ocaml.text
"This is the {i Amazon WorkSpaces Applications API Reference}. This documentation provides \
 descriptions and syntax for each of the actions and data types in WorkSpaces Applications. \
 WorkSpaces Applications is a fully managed, secure application streaming service that lets you \
 stream desktop applications to users without rewriting applications. WorkSpaces Applications \
 manages the AWS resources that are required to host and run your applications, scales \
 automatically, and provides access to your users on demand. \n\n\
\  You can call the WorkSpaces Applications API operations by using an interface VPC endpoint \
 (interface endpoint). For more information, see {{: \
 https://docs.aws.amazon.com/appstream2/latest/developerguide/access-api-cli-through-interface-vpc-endpoint.html \
 }Access WorkSpaces Applications API Operations and CLI Commands Through an Interface VPC \
 Endpoint} in the {i Amazon WorkSpaces Applications Administration Guide}.\n\n\
\  To learn more about WorkSpaces Applications, see the following resources:\n\n\
\ \n\
 {ul {- {{: http://aws.amazon.com/appstream2 }Amazon WorkSpaces Applications product page}} {- {{: \
 http://aws.amazon.com/documentation/appstream2 }Amazon WorkSpaces Applications documentation}}}\n\n\
 AppStream client library built on EIO."]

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
