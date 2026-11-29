[@@@ocaml.text
"You can use the Pricing Calculator API to programmatically create estimates for your planned \
 cloud use. You can model usage and commitments such as Savings Plans and Reserved Instances, and \
 generate estimated costs using your discounts and benefit sharing preferences. \n\n\
\ The Pricing Calculator API provides the following endpoint:\n\n\
\ \n\
 {ul {- [https://bcm-pricing-calculator.us-east-1.api.aws]}}\n\n\
 BCM Pricing Calculator client library built on EIO."]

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
