[@@@ocaml.text
"The AWS Migration Hub home region APIs are available specifically for working with your Migration \
 Hub home region. You can use these APIs to determine a home region, as well as to create and work \
 with controls that describe the home region.\n\n\
\ \n\
 {ul {- You must make API calls for write actions (create, notify, associate, disassociate, \
 import, or put) while in your home region, or a [HomeRegionNotSetException] error is returned.} \
 {- API calls for read actions (list, describe, stop, and delete) are permitted outside of your \
 home region.} {- If you call a write API outside the home region, an \
 {!Types.type-invalid_input_exception} is returned.} {- You can call {!module-GetHomeRegion} \
 action to obtain the account's Migration Hub home region.}}\n\
\ For specific API usage, see the sections that follow in this AWS Migration Hub Home Region API \
 reference.\n\n\
 MigrationHub Config client library built on EIO."]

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
