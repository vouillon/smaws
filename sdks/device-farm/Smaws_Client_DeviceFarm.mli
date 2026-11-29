[@@@ocaml.text
"Welcome to the AWS Device Farm API documentation, which contains APIs for:\n\n\
\ \n\
 {ul {- Testing on desktop browsers\n\n\
\  Device Farm makes it possible for you to test your web applications on desktop browsers using \
 Selenium. The APIs for desktop browser testing contain [TestGrid] in their names. For more \
 information, see {{: https://docs.aws.amazon.com/devicefarm/latest/testgrid/ }Testing Web \
 Applications on Selenium with Device Farm}.} {- Testing on real mobile devices\n\n\
\ Device Farm makes it possible for you to test apps on physical phones, tablets, and other \
 devices in the cloud. For more information, see the {{: \
 https://docs.aws.amazon.com/devicefarm/latest/developerguide/ }Device Farm Developer Guide}.}}\n\n\
 Device Farm client library built on EIO."]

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
