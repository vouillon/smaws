[@@@ocaml.text
"Amazon Web Services Systems Manager is the operations hub for your Amazon Web Services \
 applications and resources and a secure end-to-end management solution for hybrid cloud \
 environments that enables safe and secure operations at scale.\n\n\
\ This reference is intended to be used with the {{: \
 https://docs.aws.amazon.com/systems-manager/latest/userguide/ }Amazon Web Services Systems \
 Manager User Guide}. To get started, see {{: \
 https://docs.aws.amazon.com/systems-manager/latest/userguide/systems-manager-setting-up-console.html \
 }Setting up Amazon Web Services Systems Manager}.\n\n\
\  {b Related resources} \n\n\
\ \n\
 {ul {- For information about each of the tools that comprise Systems Manager, see {{: \
 https://docs.aws.amazon.com/systems-manager/latest/userguide/systems-manager-tools.html }Using \
 Systems Manager tools} in the {i Amazon Web Services Systems Manager User Guide}.} {- For details \
 about predefined runbooks for Automation, a tool in Amazon Web Services Systems Manager, see the \
 {i  {{: \
 https://docs.aws.amazon.com/systems-manager-automation-runbooks/latest/userguide/automation-runbook-reference.html \
 }Systems Manager Automation Runbook Reference} }.} {- For information about AppConfig, a tool in \
 Systems Manager, see the {i  {{: https://docs.aws.amazon.com/appconfig/latest/userguide/ \
 }AppConfig User Guide} } and the {i  {{: \
 https://docs.aws.amazon.com/appconfig/2019-10-09/APIReference/ }AppConfig API Reference} }.} {- \
 For information about Incident Manager, a tool in Systems Manager, see the {i  {{: \
 https://docs.aws.amazon.com/incident-manager/latest/userguide/ }Systems Manager Incident Manager \
 User Guide} } and the {i  {{: https://docs.aws.amazon.com/incident-manager/latest/APIReference/ \
 }Systems Manager Incident Manager API Reference} }.}}\n\n\
 SSM client library built on EIO."]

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
