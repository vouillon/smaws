[@@@ocaml.text
"The {i Amazon Web Services Support API Reference} is intended for programmers who need detailed \
 information about the Amazon Web Services Support operations and data types. You can use the API \
 to manage your support cases programmatically. The Amazon Web Services Support API uses HTTP \
 methods that return results in JSON format.\n\n\
\  \n\
 {ul {- You must have a Business, Enterprise On-Ramp, or Enterprise Support plan to use the Amazon \
 Web Services Support API.} {- If you call the Amazon Web Services Support API from an account \
 that doesn't have a Business, Enterprise On-Ramp, or Enterprise Support plan, the \
 [SubscriptionRequiredException] error message appears. For information about changing your \
 support plan, see {{: http://aws.amazon.com/premiumsupport/ }Amazon Web Services Support}.}}\n\
\  You can also use the Amazon Web Services Support API to access features for {{: \
 http://aws.amazon.com/premiumsupport/trustedadvisor/ }Trusted Advisor}. You can return a list of \
 checks and their descriptions, get check results, specify checks to refresh, and get the refresh \
 status of checks.\n\n\
\ You can manage your support cases with the following Amazon Web Services Support API operations:\n\n\
\ \n\
 {ul {- The {!module-CreateCase}, {!module-DescribeCases}, {!module-DescribeAttachment}, and \
 {!module-ResolveCase} operations create Amazon Web Services Support cases, retrieve information \
 about cases, and resolve cases.} {- The {!module-DescribeCommunications}, \
 {!module-AddCommunicationToCase}, and {!module-AddAttachmentsToSet} operations retrieve and add \
 communications and attachments to Amazon Web Services Support cases.} {- The \
 {!module-DescribeServices} and {!module-DescribeSeverityLevels} operations return Amazon Web \
 Services service names, service codes, service categories, and problem severity levels. You use \
 these values when you call the {!module-CreateCase} operation.}}\n\
\ You can also use the Amazon Web Services Support API to call the Trusted Advisor operations. For \
 more information, see {{: https://docs.aws.amazon.com/awssupport/latest/user/trusted-advisor.html \
 }Trusted Advisor} in the {i Amazon Web Services Support User Guide}.\n\n\
\ For authentication of requests, Amazon Web Services Support uses {{: \
 https://docs.aws.amazon.com/general/latest/gr/signature-version-4.html }Signature Version 4 \
 Signing Process}.\n\n\
\ For more information about this service and the endpoints to use, see {{: \
 https://docs.aws.amazon.com/awssupport/latest/user/about-support-api.html }About the Amazon Web \
 Services Support API} in the {i Amazon Web Services Support User Guide}.\n\n\
 Support client library built on EIO."]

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
