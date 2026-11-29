[@@@ocaml.text
"This is the {i Amazon Web Services Private Certificate Authority API Reference}. It provides \
 descriptions, syntax, and usage examples for each of the actions and data types involved in \
 creating and managing a private certificate authority (CA) for your organization.\n\n\
\ The documentation for each action shows the API request parameters and the JSON response. \
 Alternatively, you can use one of the Amazon Web Services SDKs to access an API that is tailored \
 to the programming language or platform that you prefer. For more information, see {{: \
 https://aws.amazon.com/tools/#SDKs }Amazon Web Services SDKs}.\n\n\
\ Each Amazon Web Services Private CA API operation has a quota that determines the number of \
 times the operation can be called per second. Amazon Web Services Private CA throttles API \
 requests at different rates depending on the operation. Throttling means that Amazon Web Services \
 Private CA rejects an otherwise valid request because the request exceeds the operation's quota \
 for the number of requests per second. When a request is throttled, Amazon Web Services Private \
 CA returns a {{: https://docs.aws.amazon.com/privateca/latest/APIReference/CommonErrors.html \
 }ThrottlingException} error. Amazon Web Services Private CA does not guarantee a minimum request \
 rate for APIs. \n\n\
\ To see an up-to-date list of your Amazon Web Services Private CA quotas, or to request a quota \
 increase, log into your Amazon Web Services account and visit the {{: \
 https://console.aws.amazon.com/servicequotas/ }Service Quotas} console.\n\n\
 ACM PCA client library built on EIO."]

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
