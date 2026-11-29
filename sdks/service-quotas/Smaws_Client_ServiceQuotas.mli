[@@@ocaml.text
"With Service Quotas, you can view and manage your quotas easily as your Amazon Web Services \
 workloads grow. Quotas, also referred to as limits, are the maximum number of resources that you \
 can create in your Amazon Web Services account. For more information, see the {{: \
 https://docs.aws.amazon.com/servicequotas/latest/userguide/ }Service Quotas User Guide}.\n\n\
\ You need Amazon Web Services CLI version 2.13.20 or higher to view and manage resource-level \
 quotas such as [Instances per domain] for Amazon OpenSearch Service.\n\n\
 Service Quotas client library built on EIO."]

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
