[@@@ocaml.text
"AWS IoT Things Graph provides an integrated set of tools that enable developers to connect \
 devices and services that use different standards, such as units of measure and communication \
 protocols. AWS IoT Things Graph makes it possible to build IoT applications with little to no \
 code by connecting devices and services and defining how they interact at an abstract level.\n\n\
\ For more information about how AWS IoT Things Graph works, see the {{: \
 https://docs.aws.amazon.com/thingsgraph/latest/ug/iot-tg-whatis.html }User Guide}.\n\n\
\ The AWS IoT Things Graph service is discontinued.\n\n\
 IoTThingsGraph client library built on EIO."]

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
