[@@@ocaml.text
"This reference provides descriptions of the low-level Marketplace Metering Service API.\n\n\
\ Amazon Web Services Marketplace sellers can use this API to submit usage data for custom usage \
 dimensions.\n\n\
\ For information about the permissions that you need to use this API, see {{: \
 https://docs.aws.amazon.com/marketplace/latest/userguide/iam-user-policy-for-aws-marketplace-actions.html \
 }Amazon Web Services Marketplace metering and entitlement API permissions} in the {i Amazon Web \
 Services Marketplace Seller Guide.} \n\n\
\  {b Submitting metering records} \n\n\
\  {i MeterUsage} \n\n\
\ \n\
 {ul {- Submits the metering record for an Amazon Web Services Marketplace product.} {- Called \
 from: Amazon Elastic Compute Cloud (Amazon EC2) instance or a container running on either Amazon \
 Elastic Kubernetes Service (Amazon EKS) or Amazon Elastic Container Service (Amazon ECS)} {- \
 Supported product types: Amazon Machine Images (AMIs) and containers} {- Vendor-metered tagging: \
 Supported allocation tagging}}\n\
\  {i BatchMeterUsage} \n\n\
\ \n\
 {ul {- Submits the metering record for a set of customers. {!module-BatchMeterUsage} API calls \
 are captured by CloudTrail. You can use CloudTrail to verify that the software as a subscription \
 (SaaS) metering records that you sent are accurate by searching for records with the [eventName] \
 of {!module-BatchMeterUsage}. You can also use CloudTrail to audit records over time. For more \
 information, see the {{: \
 https://docs.aws.amazon.com/awscloudtrail/latest/userguide/cloudtrail-concepts.html }CloudTrail \
 User Guide}.} {- Called from: SaaS applications} {- Supported product type: SaaS} {- \
 Vendor-metered tagging: Supports allocation tagging}}\n\
\  {b Accepting new customers} \n\n\
\  {i ResolveCustomer} \n\n\
\ \n\
 {ul {- Resolves the registration token that the buyer submits through the browser during the \
 registration process. Obtains a {!Types.type-customer_identifier} along with the \
 {!Types.type-customer_aws_account_id}, {!Types.type-product_code}, and \
 {!Types.type-license_arn}.} {- Called from: SaaS application during the registration process} {- \
 Supported product type: SaaS} {- Vendor-metered tagging: Not applicable}}\n\
\  {b Entitlement and metering for paid container products} \n\n\
\  {i RegisteredUsage} \n\n\
\ \n\
 {ul {- Provides software entitlement and metering. Paid container software products sold through \
 Amazon Web Services Marketplace must integrate with the Marketplace Metering Service and call the \
 {!module-RegisterUsage} operation. Free and Bring Your Own License model (BYOL) products for \
 Amazon ECS or Amazon EKS aren't required to call {!module-RegisterUsage}. However, you can do so \
 if you want to receive usage data in your seller reports. For more information about using the \
 {!module-RegisterUsage} operation, see {{: \
 https://docs.aws.amazon.com/marketplace/latest/userguide/container-based-products.html \
 }Container-based products}.} {- Called from: Paid container software products} {- Supported \
 product type: Containers} {- Vendor-metered tagging: Not applicable}}\n\
\  {b Entitlement custom metering for container products} \n\n\
\ \n\
 {ul {- MeterUsage API is available in GovCloud Regions but only supports AMI FCP products in \
 GovCloud Regions. Flexible Consumption Pricing (FCP) Container products aren\226\128\153t \
 supported in GovCloud Regions: us-gov-west-1 and us-gov-east-1. For more information, see {{: \
 https://docs.aws.amazon.com/marketplace/latest/userguide/container-based-products.html \
 }Container-based products}.} {- Custom metering for container products are called using the \
 MeterUsage API. The API is used for FCP AMI and FCP Container product metering.}}\n\
\  {b Custom metering for Amazon EKS is available in 17 Amazon Web Services Regions} \n\n\
\ \n\
 {ul {- The metering service supports Amazon ECS and EKS for Flexible Consumption Pricing (FCP) \
 products using MeterUsage API. Amazon ECS is supported in all Amazon Web Services Regions that \
 MeterUsage API is available except for GovCloud.} {- Amazon EKS is supported in the following: \
 us-east-1, us-east-2, us-west-1, us-west-2, eu-west-1, eu-central-1, eu-west-2, eu-west-3, \
 eu-north-1, ap-east-1, ap-southeast-1, ap-northeast-1, ap-southeast-2, ap-northeast-2, \
 ap-south-1, ca-central-1, sa-east-1.\n\n\
\  For questions about adding Amazon Web Services Regions for metering, contact {{: \
 mailto://aws.amazon.com/marketplace/management/contact-us/ }Amazon Web Services Marketplace \
 Seller Operations}.}}\n\n\
 Marketplace Metering client library built on EIO."]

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
