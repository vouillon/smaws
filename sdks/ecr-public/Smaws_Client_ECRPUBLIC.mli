[@@@ocaml.text
"Amazon Elastic Container Registry Public (Amazon ECR Public) is a managed container image \
 registry service. Amazon ECR provides both public and private registries to host your container \
 images. You can use the Docker CLI or your preferred client to push, pull, and manage images. \
 Amazon ECR provides a secure, scalable, and reliable registry for your Docker or Open Container \
 Initiative (OCI) images. Amazon ECR supports public repositories with this API. For information \
 about the Amazon ECR API for private repositories, see {{: \
 https://docs.aws.amazon.com/AmazonECR/latest/APIReference/Welcome.html }Amazon Elastic Container \
 Registry API Reference}.\n\n\
 ECR PUBLIC client library built on EIO."]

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
