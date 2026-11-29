[@@@ocaml.text
"Amazon WorkSpaces enables you to provision virtual, cloud-based Microsoft Windows or Amazon Linux \
 desktops for your users, known as {i WorkSpaces}. WorkSpaces eliminates the need to procure and \
 deploy hardware or install complex software. You can quickly add or remove users as your needs \
 change. Users can access their virtual desktops from multiple devices or web browsers.\n\n\
\ This API Reference provides detailed information about the actions, data types, parameters, and \
 errors of the WorkSpaces service. For more information about the supported Amazon Web Services \
 Regions, endpoints, and service quotas of the Amazon WorkSpaces service, see {{: \
 https://docs.aws.amazon.com/general/latest/gr/wsp.html }WorkSpaces endpoints and quotas} in the \
 {i Amazon Web Services General Reference}.\n\n\
\ You can also manage your WorkSpaces resources using the WorkSpaces console, Command Line \
 Interface (CLI), and SDKs. For more information about administering WorkSpaces, see the {{: \
 https://docs.aws.amazon.com/workspaces/latest/adminguide/ }Amazon WorkSpaces Administration \
 Guide}. For more information about using the Amazon WorkSpaces client application or web browser \
 to access provisioned WorkSpaces, see the {{: \
 https://docs.aws.amazon.com/workspaces/latest/userguide/ }Amazon WorkSpaces User Guide}. For more \
 information about using the CLI to manage your WorkSpaces resources, see the {{: \
 https://docs.aws.amazon.com/cli/latest/reference/workspaces/index.html }WorkSpaces section of the \
 CLI Reference}.\n\n\
 WorkSpaces client library built on EIO."]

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
