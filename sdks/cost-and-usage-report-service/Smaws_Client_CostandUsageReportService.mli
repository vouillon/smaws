[@@@ocaml.text
"You can use the Amazon Web Services Cost and Usage Report API to programmatically create, query, \
 and delete Amazon Web Services Cost and Usage Report definitions.\n\n\
\ Amazon Web Services Cost and Usage Report track the monthly Amazon Web Services costs and usage \
 associated with your Amazon Web Services account. The report contains line items for each unique \
 combination of Amazon Web Services product, usage type, and operation that your Amazon Web \
 Services account uses. You can configure the Amazon Web Services Cost and Usage Report to show \
 only the data that you want, using the Amazon Web Services Cost and Usage Report API.\n\n\
\ Service Endpoint\n\n\
\ The Amazon Web Services Cost and Usage Report API provides the following endpoint:\n\n\
\ \n\
 {ul {- cur.us-east-1.amazonaws.com}}\n\n\
 Cost and Usage Report Service client library built on EIO."]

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
