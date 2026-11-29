[@@@ocaml.text
"IoT Secure Tunneling creates remote connections to devices deployed in the field.\n\n\
\ For more information about how IoT Secure Tunneling works, see {{: \
 https://docs.aws.amazon.com/iot/latest/developerguide/secure-tunneling.html }IoT Secure \
 Tunneling}.\n\n\
 IoTSecureTunneling client library built on EIO."]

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
