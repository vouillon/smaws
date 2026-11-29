[@@@ocaml.text
"Backup gateway connects Backup to your hypervisor, so you can create, store, and restore backups \
 of your virtual machines (VMs) anywhere, whether on-premises or in the VMware Cloud (VMC) on \
 Amazon Web Services.\n\n\
\ Add on-premises resources by connecting to a hypervisor through a gateway. Backup will \
 automatically discover the resources in your hypervisor.\n\n\
\ Use Backup to assign virtual or on-premises resources to a backup plan, or run on-demand \
 backups. Once you have backed up your resources, you can view them and restore them like any \
 resource supported by Backup.\n\n\
\ To download the Amazon Web Services software to get started, navigate to the Backup console, \
 choose {b Gateways}, then choose {b Create gateway}.\n\n\
 Backup Gateway client library built on EIO."]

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
