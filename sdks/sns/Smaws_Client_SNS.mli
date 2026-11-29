[@@@ocaml.text
"Amazon Simple Notification Service (Amazon SNS) is a web service that enables you to build \
 distributed web-enabled applications. Applications can use Amazon SNS to easily push real-time \
 notification messages to interested subscribers over multiple delivery protocols. For more \
 information about this product see the {{: http://aws.amazon.com/sns/ }Amazon SNS product page}. \
 For detailed information about Amazon SNS features and their associated API calls, see the {{: \
 https://docs.aws.amazon.com/sns/latest/dg/ }Amazon SNS Developer Guide}. \n\n\
\ For information on the permissions you need to use this API, see {{: \
 https://docs.aws.amazon.com/sns/latest/dg/sns-authentication-and-access-control.html }Identity \
 and access management in Amazon SNS} in the {i Amazon SNS Developer Guide.} \n\n\
\ We also provide SDKs that enable you to access Amazon SNS from your preferred programming \
 language. The SDKs contain functionality that automatically takes care of tasks such as: \
 cryptographically signing your service requests, retrying requests, and handling error responses. \
 For a list of available SDKs, go to {{: http://aws.amazon.com/tools/ }Tools for Amazon Web \
 Services}.\n\n\
 SNS client library built on EIO."]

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
