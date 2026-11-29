[@@@ocaml.text
"Amazon FSx File Gateway is no longer available to new customers. Existing customers of FSx File \
 Gateway can continue to use the service normally. For capabilities similar to FSx File Gateway, \
 visit {{: \
 https://aws.amazon.com/blogs/storage/switch-your-file-share-access-from-amazon-fsx-file-gateway-to-amazon-fsx-for-windows-file-server/ \
 }this blog post}.\n\n\
\  Storage Gateway is the service that connects an on-premises software appliance with cloud-based \
 storage to provide seamless and secure integration between an organization's on-premises IT \
 environment and the Amazon Web Services storage infrastructure. The service enables you to \
 securely upload data to the Amazon Web Services Cloud for cost effective backup and rapid \
 disaster recovery.\n\n\
\ Use the following links to get started using the {i Storage Gateway Service API Reference}:\n\n\
\ \n\
 {ul {- {{: \
 https://docs.aws.amazon.com/storagegateway/latest/userguide/AWSStorageGatewayAPI.html#AWSStorageGatewayHTTPRequestsHeaders \
 }Storage Gateway required request headers}: Describes the required headers that you must send \
 with every POST request to Storage Gateway.} {- {{: \
 https://docs.aws.amazon.com/storagegateway/latest/userguide/AWSStorageGatewayAPI.html#AWSStorageGatewaySigningRequests \
 }Signing requests}: Storage Gateway requires that you authenticate every request you send; this \
 topic describes how sign such a request.} {- {{: \
 https://docs.aws.amazon.com/storagegateway/latest/userguide/AWSStorageGatewayAPI.html#APIErrorResponses \
 }Error responses}: Provides reference information about Storage Gateway errors.} {- {{: \
 https://docs.aws.amazon.com/storagegateway/latest/APIReference/API_Operations.html }Operations in \
 Storage Gateway}: Contains detailed descriptions of all Storage Gateway operations, their request \
 parameters, response elements, possible errors, and examples of requests and responses.} {- {{: \
 https://docs.aws.amazon.com/general/latest/gr/sg.html }Storage Gateway endpoints and quotas}: \
 Provides a list of each Amazon Web Services Region and the endpoints available for use with \
 Storage Gateway.}}\n\
\  Storage Gateway resource IDs are in uppercase. When you use these resource IDs with the Amazon \
 EC2 API, EC2 expects resource IDs in lowercase. You must change your resource ID to lowercase to \
 use it with the EC2 API. For example, in Storage Gateway the ID for a volume might be \
 [vol-AA22BB012345DAF670]. When you use this ID with the EC2 API, you must change it to \
 [vol-aa22bb012345daf670]. Otherwise, the EC2 API might not behave as expected.\n\n\
\   IDs for Storage Gateway volumes and Amazon EBS snapshots created from gateway volumes are \
 changing to a longer format. Starting in December 2016, all new volumes and snapshots will be \
 created with a 17-character string. Starting in April 2016, you will be able to use these longer \
 IDs so you can test your systems with the new format. For more information, see {{: \
 http://aws.amazon.com/ec2/faqs/#longer-ids }Longer EC2 and EBS resource IDs}.\n\n\
\ For example, a volume Amazon Resource Name (ARN) with the longer volume ID format looks like the \
 following:\n\n\
\  \
 [arn:aws:storagegateway:us-west-2:111122223333:gateway/sgw-12A3456B/volume/vol-1122AABBCCDDEEFFG].\n\n\
\ A snapshot ID with the longer ID format looks like the following: [snap-78e226633445566ee].\n\n\
\ For more information, see {{: http://forums.aws.amazon.com/ann.jspa?annID=3557 }Announcement: \
 Heads-up \226\128\147 Longer Storage Gateway volume and snapshot IDs coming in 2016}.\n\n\
 Storage Gateway client library built on EIO."]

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
