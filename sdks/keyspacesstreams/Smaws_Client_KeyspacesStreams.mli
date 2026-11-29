[@@@ocaml.text
"Amazon Keyspaces (for Apache Cassandra) change data capture (CDC) records change events for \
 Amazon Keyspaces tables. The change events captured in a stream are time-ordered and \
 de-duplicated write operations. Using stream data you can build event driven applications that \
 incorporate near-real time change events from Amazon Keyspaces tables. \n\n\
\ Amazon Keyspaces CDC is serverless and scales the infrastructure for change events automatically \
 based on the volume of changes on your table. \n\n\
\  This API reference describes the Amazon Keyspaces CDC stream API in detail. \n\n\
\ For more information about Amazon Keyspaces CDC, see {{: \
 https://docs.aws.amazon.com/keyspaces/latest/devguide/cdc.html }Working with change data capture \
 (CDC) streams in Amazon Keyspaces} in the {i Amazon Keyspaces Developer Guide}.\n\n\
\ To learn how Amazon Keyspaces CDC API actions are recorded with CloudTrail, see {{: \
 https://docs.aws.amazon.com/keyspaces/latest/devguide/logging-using-cloudtrail.html#service-name-info-in-cloudtrail \
 }Amazon Keyspaces information in CloudTrail} in the {i Amazon Keyspaces Developer Guide}.\n\n\
\ To see the metrics Amazon Keyspaces CDC sends to Amazon CloudWatch, see {{: \
 https://docs.aws.amazon.com/keyspaces/latest/devguide/metrics-dimensions.html#keyspaces-cdc-metrics \
 }Amazon Keyspaces change data capture (CDC) CloudWatch metrics} in the {i Amazon Keyspaces \
 Developer Guide}.\n\n\
 KeyspacesStreams client library built on EIO."]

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
