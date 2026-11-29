[@@@ocaml.text
"Amazon Application Recovery Controller (ARC) Region switch helps you to quickly and reliably \
 shift traffic away from an impaired Amazon Web Services Region to a healthy Region. With Region \
 switch, you can create plans that define the steps to shift traffic for your application from one \
 Amazon Web Services Region to another.\n\n\
\ Region switch provides a structured approach to multi-Region failover, helping you to meet your \
 recovery time objectives (RTOs) and maintain business continuity during regional disruptions.\n\n\
\ For more information, see {{: \
 https://docs.aws.amazon.com/r53recovery/latest/dg/region-switch.html }Region switch in ARC} in \
 the {i Amazon Application Recovery Controller User Guide}.\n\n\
 ARC Region switch client library built on EIO."]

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
