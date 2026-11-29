[@@@ocaml.text
"Amazon Web Services Application Discovery Service (Application Discovery Service) helps you plan \
 application migration projects. It automatically identifies servers, virtual machines (VMs), and \
 network dependencies in your on-premises data centers. For more information, see the {{: \
 http://aws.amazon.com/application-discovery/faqs/ }Amazon Web Services Application Discovery \
 Service FAQ}. \n\n\
\ Application Discovery Service offers three ways of performing discovery and collecting data \
 about your on-premises servers:\n\n\
\ \n\
 {ul {- {b Agentless discovery} using Amazon Web Services Application Discovery Service Agentless \
 Collector (Agentless Collector), which doesn't require you to install an agent on each host.\n\n\
\ \n\
 {ul {- Agentless Collector gathers server information regardless of the operating systems, which \
 minimizes the time required for initial on-premises infrastructure assessment.} {- Agentless \
 Collector doesn't collect information about network dependencies, only agent-based discovery \
 collects that information.}}}}\n\
\ \n\
 {ul {- {b Agent-based discovery} using the Amazon Web Services Application Discovery Agent \
 (Application Discovery Agent) collects a richer set of data than agentless discovery, which you \
 install on one or more hosts in your data center.\n\n\
\ \n\
 {ul {- The agent captures infrastructure and application information, including an inventory of \
 running processes, system performance information, resource utilization, and network \
 dependencies.} {- The information collected by agents is secured at rest and in transit to the \
 Application Discovery Service database in the Amazon Web Services cloud. For more information, \
 see {{: https://docs.aws.amazon.com/application-discovery/latest/userguide/discovery-agent.html \
 }Amazon Web Services Application Discovery Agent}.}}}}\n\
\ \n\
 {ul {- {b Amazon Web Services Partner Network (APN) solutions} integrate with Application \
 Discovery Service, enabling you to import details of your on-premises environment directly into \
 Amazon Web Services Migration Hub (Migration Hub) without using Agentless Collector or \
 Application Discovery Agent.\n\n\
\ \n\
 {ul {- Third-party application discovery tools can query Amazon Web Services Application \
 Discovery Service, and they can write to the Application Discovery Service database using the \
 public API.} {- In this way, you can import data into Migration Hub and view it, so that you can \
 associate applications with servers and track migrations.}}}}\n\
\  {b Working With This Guide} \n\n\
\ This API reference provides descriptions, syntax, and usage examples for each of the actions and \
 data types for Application Discovery Service. The topic for each action shows the API request \
 parameters and the response. Alternatively, you can use one of the Amazon Web Services SDKs to \
 access an API that is tailored to the programming language or platform that you're using. For \
 more information, see {{: http://aws.amazon.com/tools/#SDKs }Amazon Web Services SDKs}.\n\n\
\  \n\
 {ul {- Remember that you must set your Migration Hub home Region before you call any of these \
 APIs.} {- You must make API calls for write actions (create, notify, associate, disassociate, \
 import, or put) while in your home Region, or a {!Types.type-home_region_not_set_exception} error \
 is returned.} {- API calls for read actions (list, describe, stop, and delete) are permitted \
 outside of your home Region.} {- Although it is unlikely, the Migration Hub home Region could \
 change. If you call APIs outside the home Region, an [InvalidInputException] is returned.} {- You \
 must call [GetHomeRegion] to obtain the latest Migration Hub home Region.}}\n\
\  This guide is intended for use with the {{: \
 https://docs.aws.amazon.com/application-discovery/latest/userguide/ }Amazon Web Services \
 Application Discovery Service User Guide}.\n\n\
\  All data is handled according to the {{: https://aws.amazon.com/privacy/ }Amazon Web Services \
 Privacy Policy}. You can operate Application Discovery Service offline to inspect collected data \
 before it is shared with the service.\n\n\
 Application Discovery Service client library built on EIO."]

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
