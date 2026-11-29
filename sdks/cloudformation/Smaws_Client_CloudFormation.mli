[@@@ocaml.text
"CloudFormation allows you to create and manage Amazon Web Services infrastructure deployments \
 predictably and repeatedly. You can use CloudFormation to leverage Amazon Web Services products, \
 such as Amazon Elastic Compute Cloud, Amazon Elastic Block Store, Amazon Simple Notification \
 Service, Elastic Load Balancing, and Amazon EC2 Auto Scaling to build highly reliable, highly \
 scalable, cost-effective applications without creating or configuring the underlying Amazon Web \
 Services infrastructure.\n\n\
\ With CloudFormation, you declare all your resources and dependencies in a template file. The \
 template defines a collection of resources as a single unit called a stack. CloudFormation \
 creates and deletes all member resources of the stack together and manages all dependencies \
 between the resources for you.\n\n\
\ For more information about CloudFormation, see the {{: http://aws.amazon.com/cloudformation/ \
 }CloudFormation product page}.\n\n\
\ CloudFormation makes use of other Amazon Web Services products. If you need additional technical \
 information about a specific Amazon Web Services product, you can find the product's technical \
 documentation at {{: https://docs.aws.amazon.com/ }docs.aws.amazon.com}.\n\n\
 CloudFormation client library built on EIO."]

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

module Query_serializers = Query_serializers
module Query_deserializers = Query_deserializers
