[@@@ocaml.text
"The {{: \
 https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_DescribeAutoScalingGroups.html \
 }DescribeAutoScalingGroups} API operation might be throttled when retrieving details for an Auto \
 Scaling group that contains many instances. By default, this operation returns details for all \
 instances in the group. To help prevent throttling, you can set the \
 {!Types.type-include_instances} parameter to [false] to exclude instance details from the \
 response.\n\n\
\ Amazon EC2 Auto Scaling is designed to automatically launch and terminate EC2 instances based on \
 user-defined scaling policies, scheduled actions, and health checks.\n\n\
\ For more information, see the {{: \
 https://docs.aws.amazon.com/autoscaling/ec2/userguide/what-is-amazon-ec2-auto-scaling.html \
 }Amazon EC2 Auto Scaling User Guide} and the {{: \
 https://docs.aws.amazon.com/autoscaling/ec2/APIReference/Welcome.html }Amazon EC2 Auto Scaling \
 API Reference}.\n\n\
 Auto Scaling client library built on EIO."]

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

module Query_serializers = Query_serializers
module Query_deserializers = Query_deserializers
