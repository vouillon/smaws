[@@@ocaml.text
"With Cloud Map, you can configure public DNS, private DNS, or HTTP namespaces that your \
 microservice applications run in. When an instance becomes available, you can call the Cloud Map \
 API to register the instance with Cloud Map. For public or private DNS namespaces, Cloud Map \
 automatically creates DNS records and an optional health check. Clients that submit public or \
 private DNS queries, or HTTP requests, for the service receive an answer that contains up to \
 eight healthy records.\n\n\
 ServiceDiscovery client library built on EIO."]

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
