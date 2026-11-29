[@@@ocaml.text
"The Amazon Simple Workflow Service (Amazon SWF) makes it easy to build applications that use \
 Amazon's cloud to coordinate work across distributed components. In Amazon SWF, a {i task} \
 represents a logical unit of work that is performed by a component of your workflow. Coordinating \
 tasks in a workflow involves managing intertask dependencies, scheduling, and concurrency in \
 accordance with the logical flow of the application.\n\n\
\ Amazon SWF gives you full control over implementing tasks and coordinating them without worrying \
 about underlying complexities such as tracking their progress and maintaining their state.\n\n\
\ This documentation serves as reference only. For a broader overview of the Amazon SWF \
 programming model, see the {i  {{: https://docs.aws.amazon.com/amazonswf/latest/developerguide/ \
 }Amazon SWF Developer Guide} }.\n\n\
 SWF client library built on EIO."]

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
