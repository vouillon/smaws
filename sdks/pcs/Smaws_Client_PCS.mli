[@@@ocaml.text
"Parallel Computing Service (PCS) is a managed service that makes it easier for you to run and \
 scale your high performance computing (HPC) workloads, and build scientific and engineering \
 models on Amazon Web Services using Slurm. For more information, see the {{: \
 https://docs.aws.amazon.com/pcs/latest/userguide }Parallel Computing Service User Guide}.\n\n\
\ This reference describes the actions and data types of the service management API. You can use \
 the Amazon Web Services SDKs to call the API actions in software, or use the Command Line \
 Interface (CLI) to call the API actions manually. These API actions manage the service through an \
 Amazon Web Services account.\n\n\
\ The API actions operate on PCS resources. A {i resource} is an entity in Amazon Web Services \
 that you can work with. Amazon Web Services services create resources when you use the features \
 of the service. Examples of PCS resources include clusters, compute node groups, and queues. For \
 more information about resources in Amazon Web Services, see {{: \
 https://docs.aws.amazon.com/resource-explorer/latest/userguide/getting-started-terms-and-concepts.html#term-resource \
 }Resource} in the {i Resource Explorer User Guide}. \n\n\
\ An PCS {i compute node} is an Amazon EC2 instance. You don't launch compute nodes directly. PCS \
 uses configuration information that you provide to launch compute nodes in your Amazon Web \
 Services account. You receive billing charges for your running compute nodes. PCS automatically \
 terminates your compute nodes when you delete the PCS resources related to those compute nodes.\n\n\
 PCS client library built on EIO."]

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
