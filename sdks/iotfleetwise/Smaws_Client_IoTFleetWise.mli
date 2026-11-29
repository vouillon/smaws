[@@@ocaml.text
"Amazon Web Services IoT FleetWise is a fully managed service that you can use to collect, model, \
 and transfer vehicle data to the Amazon Web Services cloud at scale. With Amazon Web Services IoT \
 FleetWise, you can standardize all of your vehicle data models, independent of the in-vehicle \
 communication architecture, and define data collection rules to transfer only high-value data to \
 the cloud. \n\n\
\ For more information, see {{: https://docs.aws.amazon.com/iot-fleetwise/latest/developerguide/ \
 }What is Amazon Web Services IoT FleetWise?} in the {i Amazon Web Services IoT FleetWise \
 Developer Guide}.\n\n\
\  Access to certain Amazon Web Services IoT FleetWise features is currently gated. For more \
 information, see {{: \
 https://docs.aws.amazon.com/iot-fleetwise/latest/developerguide/fleetwise-regions.html }Amazon \
 Web Services Region and feature availability} in the {i Amazon Web Services IoT FleetWise \
 Developer Guide}.\n\n\
 IoTFleetWise client library built on EIO."]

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
