[@@@ocaml.text
"Amazon CloudWatch Application Insights is a service that helps you detect common problems with \
 your applications. It enables you to pinpoint the source of issues in your applications (built \
 with technologies such as Microsoft IIS, .NET, and Microsoft SQL Server), by providing key \
 insights into detected problems.\n\n\
\ After you onboard your application, CloudWatch Application Insights identifies, recommends, and \
 sets up metrics and logs. It continuously analyzes and correlates your metrics and logs for \
 unusual behavior to surface actionable problems with your application. For example, if your \
 application is slow and unresponsive and leading to HTTP 500 errors in your Application Load \
 Balancer (ALB), Application Insights informs you that a memory pressure problem with your SQL \
 Server database is occurring. It bases this analysis on impactful metrics and log errors.\n\n\
 Application Insights client library built on EIO."]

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
