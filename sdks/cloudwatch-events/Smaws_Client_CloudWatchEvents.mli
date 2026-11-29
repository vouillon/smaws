[@@@ocaml.text
"Amazon EventBridge helps you to respond to state changes in your Amazon Web Services resources. \
 When your resources change state, they automatically send events to an event stream. You can \
 create rules that match selected events in the stream and route them to targets to take action. \
 You can also use rules to take action on a predetermined schedule. For example, you can configure \
 rules to:\n\n\
\ \n\
 {ul {- Automatically invoke an Lambda function to update DNS entries when an event notifies you \
 that Amazon EC2 instance enters the running state.} {- Direct specific API records from \
 CloudTrail to an Amazon Kinesis data stream for detailed analysis of potential security or \
 availability risks.} {- Periodically invoke a built-in target to create a snapshot of an Amazon \
 EBS volume.}}\n\
\ For more information about the features of Amazon EventBridge, see the {{: \
 https://docs.aws.amazon.com/eventbridge/latest/userguide }Amazon EventBridge User Guide}.\n\n\
 CloudWatch Events client library built on EIO."]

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
