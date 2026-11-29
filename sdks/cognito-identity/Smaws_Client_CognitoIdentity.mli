[@@@ocaml.text
"Amazon Cognito Federated Identities is a web service that delivers scoped temporary credentials \
 to mobile devices and other untrusted environments. It uniquely identifies a device and supplies \
 the user with a consistent identity over the lifetime of an application.\n\n\
\ Using Amazon Cognito Federated Identities, you can enable authentication with one or more \
 third-party identity providers (Facebook, Google, or Login with Amazon) or an Amazon Cognito user \
 pool, and you can also choose to support unauthenticated access from your app. Cognito delivers a \
 unique identifier for each user and acts as an OpenID token provider trusted by Security Token \
 Service (STS) to access temporary, limited-privilege Amazon Web Services credentials.\n\n\
\ For a description of the authentication flow from the Amazon Cognito Developer Guide see {{: \
 https://docs.aws.amazon.com/cognito/latest/developerguide/authentication-flow.html \
 }Authentication Flow}.\n\n\
\ For more information see {{: \
 https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-identity.html }Amazon Cognito \
 Federated Identities}.\n\n\
 Cognito Identity client library built on EIO."]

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
