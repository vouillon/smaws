[@@@ocaml.text
"Automation is a feature within Amazon Web Services Compute Optimizer that enables you to apply \
 optimization recommendations to your Amazon Web Services resources, reducing costs and improving \
 performance. You can apply recommended actions directly or create automation rules that implement \
 recommendations on a recurring schedule when they match your specified criteria. With automation \
 rules, set criteria such as Amazon Web Services Region and Resource Tags to target specific \
 geographies and workloads. Configure rules to run daily, weekly, or monthly, and Compute \
 Optimizer continuously evaluates new recommendations against your criteria. Track automation \
 events over time, examine detailed step history, estimate savings achieved, and reverse actions \
 directly from Compute Optimizer when needed.\n\n\
 Compute Optimizer Automation client library built on EIO."]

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
