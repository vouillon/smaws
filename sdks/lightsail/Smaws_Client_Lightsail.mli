[@@@ocaml.text
"Amazon Lightsail is the easiest way to get started with Amazon Web Services (Amazon Web Services) \
 for developers who need to build websites or web applications. It includes everything you need to \
 launch your project quickly - instances (virtual private servers), container services, storage \
 buckets, managed databases, SSD-based block storage, static IP addresses, load balancers, content \
 delivery network (CDN) distributions, DNS management of registered domains, and resource \
 snapshots (backups) - for a low, predictable monthly price.\n\n\
\ You can manage your Lightsail resources using the Lightsail console, Lightsail API, Command Line \
 Interface (CLI), or SDKs. For more information about Lightsail concepts and tasks, see the {{: \
 https://docs.aws.amazon.com/lightsail/latest/userguide/lightsail-how-to-set-up-and-configure-aws-cli \
 }Amazon Lightsail Developer Guide}.\n\n\
\ This API Reference provides detailed information about the actions, data types, parameters, and \
 errors of the Lightsail service. For more information about the supported Amazon Web Services \
 Regions, endpoints, and service quotas of the Lightsail service, see {{: \
 https://docs.aws.amazon.com/general/latest/gr/lightsail.html }Amazon Lightsail Endpoints and \
 Quotas} in the {i Amazon Web Services General Reference}.\n\n\
 Lightsail client library built on EIO."]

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
