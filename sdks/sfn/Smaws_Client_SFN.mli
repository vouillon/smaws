[@@@ocaml.text
"With Step Functions, you can create workflows, also called {i state machines}, to build \
 distributed applications, automate processes, orchestrate microservices, and create data and \
 machine learning pipelines.\n\n\
\ Through the Step Functions API, you can create, list, update, and delete state machines, \
 activities, and other data types. You can start, stop, and redrive your state machines. Your \
 activity workers can send task success, heartbeat, and failure responses.\n\n\
\ With API calls, you can also manage other aspects of your workflow, such as tags, versions, and \
 aliases.\n\n\
\ For more information about developing solutions with Step Functions, see the {i  {{: \
 https://docs.aws.amazon.com/step-functions/latest/dg/welcome.html }Step Functions Developer \
 Guide} }.\n\n\
\  If you use the Step Functions API actions using Amazon Web Services SDK integrations, make sure \
 the API actions are in camel case and parameter names are in Pascal case. For example, you might \
 use Step Functions API action [startSyncExecution] and specify its parameter as \
 [StateMachineArn].\n\n\
 SFN client library built on EIO."]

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
