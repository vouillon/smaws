[@@@ocaml.text
"CodeBuild is a fully managed build service in the cloud. CodeBuild compiles your source code, \
 runs unit tests, and produces artifacts that are ready to deploy. CodeBuild eliminates the need \
 to provision, manage, and scale your own build servers. It provides prepackaged build \
 environments for the most popular programming languages and build tools, such as Apache Maven, \
 Gradle, and more. You can also fully customize build environments in CodeBuild to use your own \
 build tools. CodeBuild scales automatically to meet peak build requests. You pay only for the \
 build time you consume. For more information about CodeBuild, see the {i  {{: \
 https://docs.aws.amazon.com/codebuild/latest/userguide/welcome.html }CodeBuild User Guide}.}\n\n\
 CodeBuild client library built on EIO."]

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
