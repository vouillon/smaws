[@@@ocaml.text
"This is the {i Amazon EC2 API Reference}. It provides descriptions, API request parameters, and \
 the XML response for each of the Amazon EC2 Query API actions. Note that the Amazon EC2 API \
 includes actions for Amazon EC2 plus additional services, such as Amazon EBS and Amazon VPC.\n\n\
\  {b Learn more} \n\n\
\ \n\
 {ul {- To learn about using the Query API, see {{: \
 https://docs.aws.amazon.com/ec2/latest/devguide/ec2-low-level-api.html }Using the API for Amazon \
 EC2}.} {- To learn about the permissions required to call an Amazon EC2 API action, see {{: \
 https://docs.aws.amazon.com/service-authorization/latest/reference/list_amazonec2.html }Actions, \
 resources, and condition keys for Amazon EC2}.} {- To get the list of API actions by service and \
 resource, see {{: https://docs.aws.amazon.com/ec2/latest/devguide/OperationList-query.html \
 }Actions by service}.} {- To get the alphabetical list of API actions, see .} {- To get \
 descriptions of the API error codes, see {{: \
 https://docs.aws.amazon.com/ec2/latest/devguide/errors-overview.html }Error codes for the Amazon \
 EC2 API}.}}\n\
\ Alternatively, use one of the following methods to access the Amazon EC2 API, instead of using \
 the Query API directly:\n\n\
\ \n\
 {ul {- {{: https://docs.aws.amazon.com/cli/latest/reference/ec2/ }Amazon Web Services CLI Command \
 Reference - ec2 commands}} {- {{: \
 https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/AWS_EC2.html \
 }CloudFormation - Amazon EC2 resource type reference}} {- {{: \
 https://docs.aws.amazon.com/powershell/v5/reference/items/EC2_cmdlets.html }Amazon Web Services \
 Tools for PowerShell Cmdlet Reference - Amazon EC2 cmdlets}} {- {{: \
 https://builder.aws.com/build/tools }Amazon Web Services SDKs}}}\n\n\
 EC2 client library built on EIO."]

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

module Ec2_query_serializers = Ec2_query_serializers
module Query_deserializers = Query_deserializers
