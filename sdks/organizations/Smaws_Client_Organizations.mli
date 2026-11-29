[@@@ocaml.text
"Organizations is a web service that enables you to consolidate your multiple Amazon Web Services \
 accounts into an {i organization} and centrally manage your accounts and their resources.\n\n\
\ This guide provides descriptions of the Organizations operations. For more information about \
 using this service, see the {{: \
 https://docs.aws.amazon.com/organizations/latest/userguide/orgs_introduction.html }Organizations \
 User Guide}.\n\n\
\  {b Support and feedback for Organizations} \n\n\
\ We welcome your feedback. You can post your feedback and questions in the {{: \
 https://forums.aws.amazon.com/forum.jspa?forumID=219 }Organizations support forum}. For more \
 information about the Amazon Web Services Support forums, see {{: \
 https://forums.aws.amazon.com/help.jspa }Forums Help}.\n\n\
\  {b Endpoint to call When using the CLI or the Amazon Web Services SDK} \n\n\
\ For the current release of Organizations, specify the [us-east-1] region for all Amazon Web \
 Services API and CLI calls made from the commercial Amazon Web Services Regions outside of China. \
 If calling from one of the Amazon Web Services Regions in China, then specify [cn-northwest-1]. \
 You can do this in the CLI by using these parameters and commands:\n\n\
\ \n\
 {ul {- Use the following parameter with each command to specify both the endpoint and its region:\n\n\
\  [--endpoint-url https://organizations.us-east-1.amazonaws.com] {i (from commercial Amazon Web \
 Services Regions outside of China)} \n\n\
\ or\n\n\
\  [--endpoint-url https://organizations.cn-northwest-1.amazonaws.com.cn] {i (from Amazon Web \
 Services Regions in China)}} {- Use the default endpoint, but configure your default region with \
 this command:\n\n\
\  [aws configure set default.region us-east-1] {i (from commercial Amazon Web Services Regions \
 outside of China)} \n\n\
\ or\n\n\
\  [aws configure set default.region cn-northwest-1] {i (from Amazon Web Services Regions in \
 China)}} {- Use the following parameter with each command to specify the endpoint:\n\n\
\  [--region us-east-1] {i (from commercial Amazon Web Services Regions outside of China)} \n\n\
\ or\n\n\
\  [--region cn-northwest-1] {i (from Amazon Web Services Regions in China)}}}\n\
\  {b Recording API Requests} \n\n\
\ Organizations supports CloudTrail, a service that records Amazon Web Services API calls for your \
 Amazon Web Services account and delivers log files to an Amazon S3 bucket. By using information \
 collected by CloudTrail, you can determine which requests the Organizations service received, who \
 made the request and when, and so on. For more about Organizations and its support for \
 CloudTrail, see {{: \
 https://docs.aws.amazon.com/organizations/latest/userguide/orgs_incident-response.html#orgs_cloudtrail-integration \
 }Logging Organizations API calls with CloudTrail} in the {i Organizations User Guide}. To learn \
 more about CloudTrail, including how to turn it on and find your log files, see the {{: \
 https://docs.aws.amazon.com/awscloudtrail/latest/userguide/what_is_cloud_trail_top_level.html \
 }CloudTrail User Guide}.\n\n\
 Organizations client library built on EIO."]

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
