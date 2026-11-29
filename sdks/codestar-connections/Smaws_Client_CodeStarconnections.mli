[@@@ocaml.text
"This Amazon Web Services CodeStar Connections API Reference provides descriptions and usage \
 examples of the operations and data types for the Amazon Web Services CodeStar Connections API. \
 You can use the connections API to work with connections and installations.\n\n\
\  {i Connections} are configurations that you use to connect Amazon Web Services resources to \
 external code repositories. Each connection is a resource that can be given to services such as \
 CodePipeline to connect to a third-party repository such as Bitbucket. For example, you can add \
 the connection in CodePipeline so that it triggers your pipeline when a code change is made to \
 your third-party code repository. Each connection is named and associated with a unique ARN that \
 is used to reference the connection.\n\n\
\ When you create a connection, the console initiates a third-party connection handshake. {i \
 Installations} are the apps that are used to conduct this handshake. For example, the \
 installation for the Bitbucket provider type is the Bitbucket app. When you create a connection, \
 you can choose an existing installation or create one.\n\n\
\ When you want to create a connection to an installed provider type such as GitHub Enterprise \
 Server, you create a {i host} for your connections.\n\n\
\ You can work with connections by calling:\n\n\
\ \n\
 {ul {- {!module-CreateConnection}, which creates a uniquely named connection that can be \
 referenced by services such as CodePipeline.} {- {!module-DeleteConnection}, which deletes the \
 specified connection.} {- {!module-GetConnection}, which returns information about the \
 connection, including the connection status.} {- {!module-ListConnections}, which lists the \
 connections associated with your account.}}\n\
\ You can work with hosts by calling:\n\n\
\ \n\
 {ul {- {!module-CreateHost}, which creates a host that represents the infrastructure where your \
 provider is installed.} {- {!module-DeleteHost}, which deletes the specified host.} {- \
 {!module-GetHost}, which returns information about the host, including the setup status.} {- \
 {!module-ListHosts}, which lists the hosts associated with your account.}}\n\
\ You can work with tags in Amazon Web Services CodeStar Connections by calling the following:\n\n\
\ \n\
 {ul {- {!module-ListTagsForResource}, which gets information about Amazon Web Services tags for a \
 specified Amazon Resource Name (ARN) in Amazon Web Services CodeStar Connections.} {- \
 {!module-TagResource}, which adds or updates tags for a resource in Amazon Web Services CodeStar \
 Connections.} {- {!module-UntagResource}, which removes tags for a resource in Amazon Web \
 Services CodeStar Connections.}}\n\
\ For information about how to use Amazon Web Services CodeStar Connections, see the {{: \
 https://docs.aws.amazon.com/dtconsole/latest/userguide/welcome-connections.html }Developer Tools \
 User Guide}.\n\n\
 CodeStar connections client library built on EIO."]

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
