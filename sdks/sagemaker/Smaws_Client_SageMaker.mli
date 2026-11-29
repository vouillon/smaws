[@@@ocaml.text
"Provides APIs for creating and managing SageMaker resources. \n\n\
\ Other Resources:\n\n\
\ \n\
 {ul {- {{: https://docs.aws.amazon.com/sagemaker/latest/dg/whatis.html#first-time-user }SageMaker \
 Developer Guide}} {- {{: \
 https://docs.aws.amazon.com/augmented-ai/2019-11-07/APIReference/Welcome.html }Amazon Augmented \
 AI Runtime API Reference}}}\n\n\
 SageMaker client library built on EIO."]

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
