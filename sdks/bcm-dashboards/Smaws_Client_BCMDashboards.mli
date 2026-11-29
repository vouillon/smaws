[@@@ocaml.text
"Amazon Web Services Billing and Cost Management Dashboards is a service that enables you to \
 create, manage, and share dashboards that combine multiple visualizations of your Amazon Web \
 Services cost and usage data. You can combine multiple data sources including Cost Explorer, \
 Savings Plans, and Reserved Instance metrics into unified dashboards, helping you analyze \
 spending patterns and share cost insights across your organization.\n\n\
\ You can use the Amazon Web Services Billing and Cost Management Dashboards API to \
 programmatically create, manage, and share dashboards. This includes creating custom dashboards, \
 configuring widgets, managing dashboard permissions, and sharing dashboards across accounts in \
 your organization.\n\n\
 BCM Dashboards client library built on EIO."]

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
