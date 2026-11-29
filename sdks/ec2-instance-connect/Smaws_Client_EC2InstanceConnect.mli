[@@@ocaml.text
"This is the {i  Amazon EC2 Instance Connect API Reference}. It provides descriptions, syntax, and \
 usage examples for each of the actions for Amazon EC2 Instance Connect. Amazon EC2 Instance \
 Connect enables system administrators to publish one-time use SSH public keys to EC2, providing \
 users a simple and secure way to connect to their instances.\n\n\
\ To view the Amazon EC2 Instance Connect content in the {i  Amazon EC2 User Guide}, see {{: \
 https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/Connect-using-EC2-Instance-Connect.html \
 }Connect to your Linux instance using EC2 Instance Connect}.\n\n\
\ For Amazon EC2 APIs, see the {{: \
 https://docs.aws.amazon.com/AWSEC2/latest/APIReference/Welcome.html }Amazon EC2 API Reference}.\n\n\
 EC2 Instance Connect client library built on EIO."]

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
