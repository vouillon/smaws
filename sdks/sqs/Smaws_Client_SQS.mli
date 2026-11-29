[@@@ocaml.text
"Welcome to the {i Amazon SQS API Reference}.\n\n\
\ Amazon SQS is a reliable, highly-scalable hosted queue for storing messages as they travel \
 between applications or microservices. Amazon SQS moves data between distributed application \
 components and helps you decouple these components.\n\n\
\ For information on the permissions you need to use this API, see {{: \
 https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/sqs-authentication-and-access-control.html \
 }Identity and access management} in the {i Amazon SQS Developer Guide.} \n\n\
\ You can use {{: http://aws.amazon.com/tools/#sdk }Amazon Web Services SDKs} to access Amazon SQS \
 using your favorite programming language. The SDKs perform tasks such as the following \
 automatically:\n\n\
\ \n\
 {ul {- Cryptographically sign your service requests} {- Retry requests} {- Handle error responses}}\n\
\  {b Additional information} \n\n\
\ \n\
 {ul {- {{: http://aws.amazon.com/sqs/ }Amazon SQS Product Page}} {- {i Amazon SQS Developer \
 Guide} \n\n\
\ \n\
 {ul {- {{: \
 https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/sqs-making-api-requests.html \
 }Making API Requests}} {- {{: \
 https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/sqs-message-metadata.html#sqs-message-attributes \
 }Amazon SQS Message Attributes}} {- {{: \
 https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/sqs-dead-letter-queues.html \
 }Amazon SQS Dead-Letter Queues}}}} {- {{: \
 https://awscli.amazonaws.com/v2/documentation/api/latest/reference/sqs/index.html }Amazon SQS in \
 the Command Line Interface}} {- {i Amazon Web Services General Reference} \n\n\
\ \n\
 {ul {- {{: https://docs.aws.amazon.com/general/latest/gr/rande.html#sqs_region }Regions and \
 Endpoints}}}}}\n\n\
 SQS client library built on EIO."]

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
