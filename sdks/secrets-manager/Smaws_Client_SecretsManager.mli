[@@@ocaml.text
"Amazon Web Services Secrets Manager provides a service to enable you to store, manage, and \
 retrieve, secrets.\n\n\
\ This guide provides descriptions of the Secrets Manager API. For more information about using \
 this service, see the {{: \
 https://docs.aws.amazon.com/secretsmanager/latest/userguide/introduction.html }Amazon Web \
 Services Secrets Manager User Guide}.\n\n\
\  {b API Version} \n\n\
\ This version of the Secrets Manager API Reference documents the Secrets Manager API version \
 2017-10-17.\n\n\
\ For a list of endpoints, see {{: \
 https://docs.aws.amazon.com/secretsmanager/latest/userguide/asm_access.html#endpoints }Amazon Web \
 Services Secrets Manager endpoints}.\n\n\
\  {b Support and Feedback for Amazon Web Services Secrets Manager} \n\n\
\ We welcome your feedback. Send your comments to {{: mailto:awssecretsmanager-feedback@amazon.com \
 }awssecretsmanager-feedback\\@amazon.com}, or post your feedback and questions in the {{: \
 http://forums.aws.amazon.com/forum.jspa?forumID=296 }Amazon Web Services Secrets Manager \
 Discussion Forum}. For more information about the Amazon Web Services Discussion Forums, see {{: \
 http://forums.aws.amazon.com/help.jspa }Forums Help}.\n\n\
\  {b Logging API Requests} \n\n\
\ Amazon Web Services Secrets Manager supports Amazon Web Services CloudTrail, a service that \
 records Amazon Web Services API calls for your Amazon Web Services account and delivers log files \
 to an Amazon S3 bucket. By using information that's collected by Amazon Web Services CloudTrail, \
 you can determine the requests successfully made to Secrets Manager, who made the request, when \
 it was made, and so on. For more about Amazon Web Services Secrets Manager and support for Amazon \
 Web Services CloudTrail, see {{: \
 https://docs.aws.amazon.com/secretsmanager/latest/userguide/monitoring.html#monitoring_cloudtrail \
 }Logging Amazon Web Services Secrets Manager Events with Amazon Web Services CloudTrail} in the \
 {i Amazon Web Services Secrets Manager User Guide}. To learn more about CloudTrail, including \
 enabling it and find your log files, see the {{: \
 https://docs.aws.amazon.com/awscloudtrail/latest/userguide/what_is_cloud_trail_top_level.html \
 }Amazon Web Services CloudTrail User Guide}.\n\n\
 Secrets Manager client library built on EIO."]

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
