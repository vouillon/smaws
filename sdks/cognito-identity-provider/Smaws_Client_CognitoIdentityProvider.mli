[@@@ocaml.text
"With the Amazon Cognito user pools API, you can configure user pools and authenticate users. To \
 authenticate users from third-party identity providers (IdPs) in this API, you can {{: \
 https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-identity-federation-consolidate-users.html \
 }link IdP users to native user profiles}. Learn more about the authentication and authorization \
 of federated users at {{: \
 https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-identity-federation.html \
 }Adding user pool sign-in through a third party} and in the {{: \
 https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-userpools-server-contract-reference.html \
 }User pool federation endpoints and managed login reference}.\n\n\
\ This API reference provides detailed information about API operations and object types in Amazon \
 Cognito.\n\n\
\ Along with resource management operations, the Amazon Cognito user pools API includes classes of \
 operations and authorization models for client-side and server-side authentication of users. You \
 can interact with operations in the Amazon Cognito user pools API as any of the following \
 subjects.\n\n\
\ \n\
 {ol {- An administrator who wants to configure user pools, app clients, users, groups, or other \
 user pool functions.} {- A server-side app, like a web application, that wants to use its Amazon \
 Web Services privileges to manage, authenticate, or authorize a user.} {- A client-side app, like \
 a mobile app, that wants to make unauthenticated requests to manage, authenticate, or authorize a \
 user.}}\n\
\ For more information, see {{: \
 https://docs.aws.amazon.com/cognito/latest/developerguide/authentication-flows-public-server-side.html#user-pools-API-operations \
 }Understanding API, OIDC, and managed login pages authentication} in the {i Amazon Cognito \
 Developer Guide}.\n\n\
\ With your Amazon Web Services SDK, you can build the logic to support operational flows in every \
 use case for this API. You can also make direct REST API requests to {{: \
 https://docs.aws.amazon.com/general/latest/gr/cognito_identity.html#cognito_identity_your_user_pools_region \
 }Amazon Cognito user pools service endpoints}. The following links can get you started with the \
 [CognitoIdentityProvider] client in supported Amazon Web Services SDKs.\n\n\
\ To get started with an Amazon Web Services SDK, see {{: http://aws.amazon.com/developer/tools/ \
 }Tools to Build on Amazon Web Services}. For example actions and scenarios, see {{: \
 https://docs.aws.amazon.com/cognito/latest/developerguide/service_code_examples_cognito-identity-provider.html \
 }Code examples for Amazon Cognito Identity Provider using Amazon Web Services SDKs}.\n\n\
 Cognito Identity Provider client library built on EIO."]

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
