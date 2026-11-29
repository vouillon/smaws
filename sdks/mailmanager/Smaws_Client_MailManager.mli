[@@@ocaml.text
"The Amazon SES Mail Manager API contains operations and data types that comprise the Mail Manager \
 feature of {{: http://aws.amazon.com/ses }Amazon Simple Email Service (SES)}.\n\n\
\ Mail Manager is a set of Amazon SES email gateway features designed to help you strengthen your \
 organization's email infrastructure, simplify email workflow management, and streamline email \
 compliance control. To learn more, see the {{: https://docs.aws.amazon.com/ses/latest/dg/eb.html \
 }Mail Manager chapter} in the {i Amazon SES Developer Guide}.\n\n\
 MailManager client library built on EIO."]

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
