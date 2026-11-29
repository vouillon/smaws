[@@@ocaml.text
"Amazon Elastic VMware Service (Amazon EVS) is a service that you can use to deploy a VMware Cloud \
 Foundation (VCF) software environment directly on EC2 bare metal instances within an Amazon \
 Virtual Private Cloud (VPC).\n\n\
\ Workloads running on Amazon EVS are fully compatible with workloads running on any standard \
 VMware vSphere environment. This means that you can migrate any VMware-based workload to Amazon \
 EVS without workload modification.\n\n\
 evs client library built on EIO."]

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
