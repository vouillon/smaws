[@@@ocaml.text
"Amazon Web Services Payment Cryptography Control Plane APIs manage encryption keys for use during \
 payment-related cryptographic operations. You can create, import, export, share, manage, and \
 delete keys. You can also manage Identity and Access Management (IAM) policies for keys. For more \
 information, see {{: \
 https://docs.aws.amazon.com/payment-cryptography/latest/userguide/security-iam.html }Identity and \
 access management} in the {i Amazon Web Services Payment Cryptography User Guide.} \n\n\
\ To use encryption keys for payment-related transaction processing and associated cryptographic \
 operations, you use the {{: \
 https://docs.aws.amazon.com/payment-cryptography/latest/DataAPIReference/Welcome.html }Amazon Web \
 Services Payment Cryptography Data Plane}. You can perform actions like encrypt, decrypt, \
 generate, and verify payment-related data.\n\n\
\ All Amazon Web Services Payment Cryptography API calls must be signed and transmitted using \
 Transport Layer Security (TLS). We recommend you always use the latest supported TLS version for \
 logging API requests. \n\n\
\ Amazon Web Services Payment Cryptography supports CloudTrail for control plane operations, a \
 service that logs Amazon Web Services API calls and related events for your Amazon Web Services \
 account and delivers them to an Amazon S3 bucket you specify. By using the information collected \
 by CloudTrail, you can determine what requests were made to Amazon Web Services Payment \
 Cryptography, who made the request, when it was made, and so on. If you don't con\239\172\129gure \
 a trail, you can still view the most recent events in the CloudTrail console. For more \
 information, see the {{: https://docs.aws.amazon.com/awscloudtrail/latest/userguide/ }CloudTrail \
 User Guide}.\n\n\
 Payment Cryptography client library built on EIO."]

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
