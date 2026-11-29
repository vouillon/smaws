[@@@ocaml.text
"Cloud9 is a collection of tools that you can use to code, build, run, test, debug, and release \
 software in the cloud.\n\n\
\ For more information about Cloud9, see the {{: \
 https://docs.aws.amazon.com/cloud9/latest/user-guide }Cloud9 User Guide}.\n\n\
\  Cloud9 is no longer available to new customers. Existing customers of Cloud9 can continue to \
 use the service as normal. {{: \
 http://aws.amazon.com/blogs/devops/how-to-migrate-from-aws-cloud9-to-aws-ide-toolkits-or-aws-cloudshell/ \
 }Learn more\"} \n\n\
\  Cloud9 supports these operations:\n\n\
\ \n\
 {ul {- {!module-CreateEnvironmentEC2}: Creates an Cloud9 development environment, launches an \
 Amazon EC2 instance, and then connects from the instance to the environment.} {- \
 {!module-CreateEnvironmentMembership}: Adds an environment member to an environment.} {- \
 {!module-DeleteEnvironment}: Deletes an environment. If an Amazon EC2 instance is connected to \
 the environment, also terminates the instance.} {- {!module-DeleteEnvironmentMembership}: Deletes \
 an environment member from an environment.} {- {!module-DescribeEnvironmentMemberships}: Gets \
 information about environment members for an environment.} {- {!module-DescribeEnvironments}: \
 Gets information about environments.} {- {!module-DescribeEnvironmentStatus}: Gets status \
 information for an environment.} {- {!module-ListEnvironments}: Gets a list of environment \
 identifiers.} {- {!module-ListTagsForResource}: Gets the tags for an environment.} {- \
 {!module-TagResource}: Adds tags to an environment.} {- {!module-UntagResource}: Removes tags \
 from an environment.} {- {!module-UpdateEnvironment}: Changes the settings of an existing \
 environment.} {- {!module-UpdateEnvironmentMembership}: Changes the settings of an existing \
 environment member for an environment.}}\n\n\
 Cloud9 client library built on EIO."]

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
