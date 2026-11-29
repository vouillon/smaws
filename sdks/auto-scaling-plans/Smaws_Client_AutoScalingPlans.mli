[@@@ocaml.text
"Use AWS Auto Scaling to create scaling plans for your applications to automatically scale your \
 scalable AWS resources. \n\n\
\  {b API Summary} \n\n\
\ You can use the AWS Auto Scaling service API to accomplish the following tasks:\n\n\
\ \n\
 {ul {- Create and manage scaling plans} {- Define target tracking scaling policies to dynamically \
 scale your resources based on utilization} {- Scale Amazon EC2 Auto Scaling groups using \
 predictive scaling and dynamic scaling to scale your Amazon EC2 capacity faster} {- Set minimum \
 and maximum capacity limits} {- Retrieve information on existing scaling plans} {- Access current \
 forecast data and historical forecast data for up to 56 days previous}}\n\
\ To learn more about AWS Auto Scaling, including information about granting IAM users required \
 permissions for AWS Auto Scaling actions, see the {{: \
 https://docs.aws.amazon.com/autoscaling/plans/userguide/what-is-aws-auto-scaling.html }AWS Auto \
 Scaling User Guide}.\n\n\
 Auto Scaling Plans client library built on EIO."]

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
