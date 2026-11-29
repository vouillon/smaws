[@@@ocaml.text
"With Application Auto Scaling, you can configure automatic scaling for the following resources:\n\n\
\ \n\
 {ul {- Amazon AppStream 2.0 fleets} {- Amazon Aurora Replicas} {- Amazon Comprehend document \
 classification and entity recognizer endpoints} {- Amazon DynamoDB tables and global secondary \
 indexes throughput capacity} {- Amazon ECS services} {- Amazon ElastiCache replication groups \
 (Redis OSS and Valkey) and Memcached clusters} {- Amazon EMR clusters} {- Amazon Keyspaces (for \
 Apache Cassandra) tables} {- Lambda function provisioned concurrency} {- Amazon Managed Streaming \
 for Apache Kafka broker storage} {- Amazon Neptune clusters} {- Amazon SageMaker endpoint \
 variants} {- Amazon SageMaker inference components} {- Amazon SageMaker serverless endpoint \
 provisioned concurrency} {- Spot Fleets (Amazon EC2)} {- Pool of WorkSpaces} {- Custom resources \
 provided by your own applications or services}}\n\
\ To learn more about Application Auto Scaling, see the {{: \
 https://docs.aws.amazon.com/autoscaling/application/userguide/what-is-application-auto-scaling.html \
 }Application Auto Scaling User Guide}.\n\n\
\  {b API Summary} \n\n\
\ The Application Auto Scaling service API includes three key sets of actions: \n\n\
\ \n\
 {ul {- Register and manage scalable targets - Register Amazon Web Services or custom resources as \
 scalable targets (a resource that Application Auto Scaling can scale), set minimum and maximum \
 capacity limits, and retrieve information on existing scalable targets.} {- Configure and manage \
 automatic scaling - Define scaling policies to dynamically scale your resources in response to \
 CloudWatch alarms, schedule one-time or recurring scaling actions, and retrieve your recent \
 scaling activity history.} {- Suspend and resume scaling - Temporarily suspend and later resume \
 automatic scaling by calling the {{: \
 https://docs.aws.amazon.com/autoscaling/application/APIReference/API_RegisterScalableTarget.html \
 }RegisterScalableTarget} API action for any Application Auto Scaling scalable target. You can \
 suspend and resume (individually or in combination) scale-out activities that are triggered by a \
 scaling policy, scale-in activities that are triggered by a scaling policy, and scheduled \
 scaling.}}\n\n\
 Application Auto Scaling client library built on EIO."]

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
