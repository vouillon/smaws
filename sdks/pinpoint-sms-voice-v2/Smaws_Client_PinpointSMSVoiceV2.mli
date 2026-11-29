[@@@ocaml.text
"Welcome to the {i End User Messaging SMS, version 2 API Reference}. This guide provides \
 information about End User Messaging SMS, version 2 API resources, including supported HTTP \
 methods, parameters, and schemas.\n\n\
\ Amazon Pinpoint is an Amazon Web Services service that you can use to engage with your \
 recipients across multiple messaging channels. The End User Messaging SMS, version 2 API provides \
 programmatic access to options that are unique to the SMS and voice channels. End User Messaging \
 SMS, version 2 resources such as phone numbers, sender IDs, and opt-out lists can be used by the \
 Amazon Pinpoint API.\n\n\
\ If you're new to End User Messaging SMS, it's also helpful to review the {{: \
 https://docs.aws.amazon.com/sms-voice/latest/userguide/what-is-service.html } End User Messaging \
 SMS User Guide}, where you'll find tutorials, code samples, and procedures that demonstrate how \
 to use End User Messaging SMS features programmatically and how to integrate functionality into \
 mobile apps and other types of applications. The guide also provides key information, such as End \
 User Messaging SMS integration with other Amazon Web Services services, and the quotas that apply \
 to use of the service.\n\n\
\  {b Regional availability} \n\n\
\ The {i End User Messaging SMS version 2 API Reference} is available in several Amazon Web \
 Services Regions and it provides an endpoint for each of these Regions. For a list of all the \
 Regions and endpoints where the API is currently available, see {{: \
 https://docs.aws.amazon.com/hgeneral/latest/gr/rande.html#pinpoint_region }Amazon Web Services \
 Service Endpoints} and {{: https://docs.aws.amazon.com/general/latest/gr/pinpoint.html }Amazon \
 Pinpoint endpoints and quotas} in the Amazon Web Services General Reference. To learn more about \
 Amazon Web Services Regions, see {{: \
 https://docs.aws.amazon.com/general/latest/gr/rande-manage.html }Managing Amazon Web Services \
 Regions} in the Amazon Web Services General Reference.\n\n\
\ In each Region, Amazon Web Services maintains multiple Availability Zones. These Availability \
 Zones are physically isolated from each other, but are united by private, low-latency, \
 high-throughput, and highly redundant network connections. These Availability Zones enable us to \
 provide very high levels of availability and redundancy, while also minimizing latency. To learn \
 more about the number of Availability Zones that are available in each Region, see {{: \
 http://aws.amazon.com/about-aws/global-infrastructure/ }Amazon Web Services Global \
 Infrastructure.}\n\n\
 Pinpoint SMS Voice V2 client library built on EIO."]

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
