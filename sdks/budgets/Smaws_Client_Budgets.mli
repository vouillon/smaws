[@@@ocaml.text
"Use the Amazon Web Services Budgets API to plan your service usage, service costs, and instance \
 reservations. This API reference provides descriptions, syntax, and usage examples for each of \
 the actions and data types for the Amazon Web Services Budgets feature. \n\n\
\ Budgets provide you with a way to see the following information:\n\n\
\ \n\
 {ul {- How close your plan is to your budgeted amount or to the free tier limits} {- Your \
 usage-to-date, including how much you've used of your Reserved Instances (RIs)} {- Your current \
 estimated charges from Amazon Web Services, and how much your predicted usage will accrue in \
 charges by the end of the month} {- How much of your budget has been used}}\n\
\ Amazon Web Services updates your budget status several times a day. Budgets track your unblended \
 costs, subscriptions, refunds, and RIs. You can create the following types of budgets:\n\n\
\ \n\
 {ul {- {b Cost budgets} - Plan how much you want to spend on a service.} {- {b Usage budgets} - \
 Plan how much you want to use one or more services.} {- {b RI utilization budgets} - Define a \
 utilization threshold, and receive alerts when your RI usage falls below that threshold. This \
 lets you see if your RIs are unused or under-utilized.} {- {b RI coverage budgets} - Define a \
 coverage threshold, and receive alerts when the number of your instance hours that are covered by \
 RIs fall below that threshold. This lets you see how much of your instance usage is covered by a \
 reservation.}}\n\
\ Service Endpoint\n\n\
\ The Amazon Web Services Budgets API provides the following endpoint:\n\n\
\ \n\
 {ul {- https://budgets.amazonaws.com}}\n\
\ For information about costs that are associated with the Amazon Web Services Budgets API, see \
 {{: https://aws.amazon.com/aws-cost-management/pricing/ }Amazon Web Services Cost Management \
 Pricing}.\n\n\
 Budgets client library built on EIO."]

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
