[@@@ocaml.text
"This is documentation for {b AWS CloudHSM Classic}. For more information, see {{: \
 http://aws.amazon.com/cloudhsm/faqs-classic/ }AWS CloudHSM Classic FAQs}, the {{: \
 https://docs.aws.amazon.com/cloudhsm/classic/userguide/ }AWS CloudHSM Classic User Guide}, and \
 the {{: https://docs.aws.amazon.com/cloudhsm/classic/APIReference/ }AWS CloudHSM Classic API \
 Reference}.\n\n\
\  {b For information about the current version of AWS CloudHSM}, see {{: \
 http://aws.amazon.com/cloudhsm/ }AWS CloudHSM}, the {{: \
 https://docs.aws.amazon.com/cloudhsm/latest/userguide/ }AWS CloudHSM User Guide}, and the {{: \
 https://docs.aws.amazon.com/cloudhsm/latest/APIReference/ }AWS CloudHSM API Reference}.\n\n\
 CloudHSM client library built on EIO."]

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
