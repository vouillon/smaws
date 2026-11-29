[@@@ocaml.text
"Amazon Elastic Container Registry (Amazon ECR) is a managed container image registry service. \
 Customers can use the familiar Docker CLI, or their preferred client, to push, pull, and manage \
 images. Amazon ECR provides a secure, scalable, and reliable registry for your Docker or Open \
 Container Initiative (OCI) images. Amazon ECR supports private repositories with resource-based \
 permissions using IAM so that specific users or Amazon EC2 instances can access repositories and \
 images.\n\n\
\ Amazon ECR has service endpoints in each supported Region. For more information, see {{: \
 https://docs.aws.amazon.com/general/latest/gr/ecr.html }Amazon ECR endpoints} in the {i Amazon \
 Web Services General Reference}.\n\n\
 ECR client library built on EIO."]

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
