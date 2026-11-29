[@@@ocaml.text
"For more information about CloudHSM, see {{: http://aws.amazon.com/cloudhsm/ }CloudHSM} and the \
 {{: https://docs.aws.amazon.com/cloudhsm/latest/userguide/ } CloudHSM User Guide}.\n\n\
 CloudHSM V2 client library built on EIO."]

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
