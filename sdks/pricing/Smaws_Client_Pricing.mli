[@@@ocaml.text
"The Amazon Web Services Price List API is a centralized and convenient way to programmatically \
 query Amazon Web Services for services, products, and pricing information. The Amazon Web \
 Services Price List uses standardized product attributes such as [Location], [Storage Class], and \
 [Operating System], and provides prices at the SKU level. You can use the Amazon Web Services \
 Price List to do the following:\n\n\
\ \n\
 {ul {- Build cost control and scenario planning tools} {- Reconcile billing data} {- Forecast \
 future spend for budgeting purposes} {- Provide cost benefit analysis that compare your internal \
 workloads with Amazon Web Services}}\n\
\ Use [GetServices] without a service code to retrieve the service codes for all Amazon Web \
 Services services, then [GetServices] with a service code to retrieve the attribute names for \
 that service. After you have the service code and attribute names, you can use \
 {!module-GetAttributeValues} to see what values are available for an attribute. With the service \
 code and an attribute name and value, you can use {!module-GetProducts} to find specific products \
 that you're interested in, such as an [AmazonEC2] instance, with a [Provisioned IOPS] \
 [volumeType].\n\n\
\ For more information, see {{: \
 https://docs.aws.amazon.com/awsaccountbilling/latest/aboutv2/price-changes.html }Using the Amazon \
 Web Services Price List API} in the {i Billing User Guide}.\n\n\
 Pricing client library built on EIO."]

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
