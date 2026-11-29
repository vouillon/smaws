[@@@ocaml.text
"You can use the Amazon Web Services Free Tier API to query programmatically your Free Tier usage \
 data.\n\n\
\ Free Tier tracks your monthly usage data for all free tier offers that are associated with your \
 Amazon Web Services account. You can use the Free Tier API to filter and show only the data that \
 you want.\n\n\
\ Service endpoint\n\n\
\ The Free Tier API provides the following endpoint:\n\n\
\ \n\
 {ul {- For more information, see {{: \
 https://docs.aws.amazon.com/awsaccountbilling/latest/aboutv2/billing-free-tier.html }Using the \
 Amazon Web Services Free Tier} in the {i Billing User Guide}.}}\n\n\
 FreeTier client library built on EIO."]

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
