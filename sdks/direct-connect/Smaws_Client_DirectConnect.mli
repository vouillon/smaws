[@@@ocaml.text
"Direct Connect links your internal network to an Direct Connect location over a standard Ethernet \
 fiber-optic cable. One end of the cable is connected to your router, the other to an Direct \
 Connect router. With this connection in place, you can create virtual interfaces directly to the \
 Amazon Web Services Cloud (for example, to Amazon EC2 and Amazon S3) and to Amazon VPC, bypassing \
 Internet service providers in your network path. A connection provides access to all Amazon Web \
 Services Regions except the China (Beijing) and (China) Ningxia Regions. Amazon Web Services \
 resources in the China Regions can only be accessed through locations associated with those \
 Regions.\n\n\
 Direct Connect client library built on EIO."]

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
