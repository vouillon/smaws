[@@@ocaml.text
"Systems Manager Incident Manager is an incident management console designed to help users \
 mitigate and recover from incidents affecting their Amazon Web Services-hosted applications. An \
 incident is any unplanned interruption or reduction in quality of services.\n\n\
\ Incident Manager increases incident resolution by notifying responders of impact, highlighting \
 relevant troubleshooting data, and providing collaboration tools to get services back up and \
 running. To achieve the primary goal of reducing the time-to-resolution of critical incidents, \
 Incident Manager automates response plans and enables responder team escalation.\n\n\
 SSM Contacts client library built on EIO."]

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
