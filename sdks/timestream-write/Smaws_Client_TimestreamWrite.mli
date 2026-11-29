[@@@ocaml.text
"Amazon Timestream is a fast, scalable, fully managed time-series database service that makes it \
 easy to store and analyze trillions of time-series data points per day. With Timestream, you can \
 easily store and analyze IoT sensor data to derive insights from your IoT applications. You can \
 analyze industrial telemetry to streamline equipment management and maintenance. You can also \
 store and analyze log data and metrics to improve the performance and availability of your \
 applications. \n\n\
\ Timestream is built from the ground up to effectively ingest, process, and store time-series \
 data. It organizes data to optimize query processing. It automatically scales based on the volume \
 of data ingested and on the query volume to ensure you receive optimal performance while \
 inserting and querying data. As your data grows over time, Timestream\226\128\153s adaptive query \
 processing engine spans across storage tiers to provide fast analysis while reducing costs.\n\n\
 Timestream Write client library built on EIO."]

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
