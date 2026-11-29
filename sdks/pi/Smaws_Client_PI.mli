[@@@ocaml.text
"Amazon RDS Performance Insights enables you to monitor and explore different dimensions of \
 database load based on data captured from a running DB instance. The guide provides detailed \
 information about Performance Insights data types, parameters and errors.\n\n\
\ When Performance Insights is enabled, the Amazon RDS Performance Insights API provides \
 visibility into the performance of your DB instance. Amazon CloudWatch provides the authoritative \
 source for Amazon Web Services service-vended monitoring metrics. Performance Insights offers a \
 domain-specific view of DB load.\n\n\
\ DB load is measured as average active sessions. Performance Insights provides the data to API \
 consumers as a two-dimensional time-series dataset. The time dimension provides DB load data for \
 each time point in the queried time range. Each time point decomposes overall load in relation to \
 the requested dimensions, measured at that time point. Examples include SQL, Wait event, User, \
 and Host.\n\n\
\ \n\
 {ul {- To learn more about Performance Insights and Amazon Aurora DB instances, go to the {i  {{: \
 https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/USER_PerfInsights.html } Amazon \
 Aurora User Guide} }.} {- To learn more about Performance Insights and Amazon RDS DB instances, \
 go to the {i  {{: https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_PerfInsights.html } \
 Amazon RDS User Guide} }.} {- To learn more about Performance Insights and Amazon DocumentDB \
 clusters, go to the {i  {{: \
 https://docs.aws.amazon.com/documentdb/latest/developerguide/performance-insights.html } Amazon \
 DocumentDB Developer Guide} }.}}\n\n\
 PI client library built on EIO."]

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
