[@@@ocaml.text
"This is the Proton Service API Reference. It provides descriptions, syntax and usage examples for \
 each of the {{: https://docs.aws.amazon.com/proton/latest/APIReference/API_Operations.html \
 }actions} and {{: https://docs.aws.amazon.com/proton/latest/APIReference/API_Types.html }data \
 types} for the Proton service.\n\n\
\ The documentation for each action shows the Query API request parameters and the XML response.\n\n\
\ Alternatively, you can use the Amazon Web Services CLI to access an API. For more information, \
 see the {{: https://docs.aws.amazon.com/cli/latest/userguide/cli-chap-welcome.html }Amazon Web \
 Services Command Line Interface User Guide}.\n\n\
\ The Proton service is a two-pronged automation framework. Administrators create service \
 templates to provide standardized infrastructure and deployment tooling for serverless and \
 container based applications. Developers, in turn, select from the available service templates to \
 automate their application or service deployments.\n\n\
\ Because administrators define the infrastructure and tooling that Proton deploys and manages, \
 they need permissions to use all of the listed API operations.\n\n\
\ When developers select a specific infrastructure and tooling set, Proton deploys their \
 applications. To monitor their applications that are running on Proton, developers need \
 permissions to the service {i create}, {i list}, {i update} and {i delete} API operations and the \
 service instance {i list} and {i update} API operations.\n\n\
\ To learn more about Proton, see the {{: \
 https://docs.aws.amazon.com/proton/latest/userguide/Welcome.html }Proton User Guide}.\n\n\
\  {b Ensuring Idempotency} \n\n\
\ When you make a mutating API request, the request typically returns a result before the \
 asynchronous workflows of the operation are complete. Operations might also time out or encounter \
 other server issues before they're complete, even if the request already returned a result. This \
 might make it difficult to determine whether the request succeeded. Moreover, you might need to \
 retry the request multiple times to ensure that the operation completes successfully. However, if \
 the original request and the subsequent retries are successful, the operation occurs multiple \
 times. This means that you might create more resources than you intended.\n\n\
\  {i Idempotency} ensures that an API request action completes no more than one time. With an \
 idempotent request, if the original request action completes successfully, any subsequent retries \
 complete successfully without performing any further actions. However, the result might contain \
 updated information, such as the current creation status.\n\n\
\ The following lists of APIs are grouped according to methods that ensure idempotency.\n\n\
\  {b Idempotent create APIs with a client token} \n\n\
\ The API actions in this list support idempotency with the use of a {i client token}. The \
 corresponding Amazon Web Services CLI commands also support idempotency using a client token. A \
 client token is a unique, case-sensitive string of up to 64 ASCII characters. To make an \
 idempotent API request using one of these actions, specify a client token in the request. We \
 recommend that you {i don't} reuse the same client token for other API requests. If you \
 don\226\128\153t provide a client token for these APIs, a default client token is automatically \
 provided by SDKs.\n\n\
\ Given a request action that has succeeded:\n\n\
\ If you retry the request using the same client token and the same parameters, the retry succeeds \
 without performing any further actions other than returning the original resource detail data in \
 the response.\n\n\
\ If you retry the request using the same client token, but one or more of the parameters are \
 different, the retry throws a {!Types.type-validation_exception} with an \
 [IdempotentParameterMismatch] error.\n\n\
\ Client tokens expire eight hours after a request is made. If you retry the request with the \
 expired token, a new resource is created.\n\n\
\ If the original resource is deleted and you retry the request, a new resource is created.\n\n\
\ Idempotent create APIs with a client token:\n\n\
\ \n\
 {ul {- CreateEnvironmentTemplateVersion} {- CreateServiceTemplateVersion} {- \
 CreateEnvironmentAccountConnection}}\n\
\  {b Idempotent create APIs} \n\n\
\ Given a request action that has succeeded:\n\n\
\ If you retry the request with an API from this group, and the original resource {i hasn't} been \
 modified, the retry succeeds without performing any further actions other than returning the \
 original resource detail data in the response.\n\n\
\ If the original resource has been modified, the retry throws a {!Types.type-conflict_exception}.\n\n\
\ If you retry with different input parameters, the retry throws a \
 {!Types.type-validation_exception} with an [IdempotentParameterMismatch] error.\n\n\
\ Idempotent create APIs:\n\n\
\ \n\
 {ul {- CreateEnvironmentTemplate} {- CreateServiceTemplate} {- CreateEnvironment} {- \
 CreateService}}\n\
\  {b Idempotent delete APIs} \n\n\
\ Given a request action that has succeeded:\n\n\
\ When you retry the request with an API from this group and the resource was deleted, its \
 metadata is returned in the response.\n\n\
\ If you retry and the resource doesn't exist, the response is empty.\n\n\
\ In both cases, the retry succeeds.\n\n\
\ Idempotent delete APIs:\n\n\
\ \n\
 {ul {- DeleteEnvironmentTemplate} {- DeleteEnvironmentTemplateVersion} {- DeleteServiceTemplate} \
 {- DeleteServiceTemplateVersion} {- DeleteEnvironmentAccountConnection}}\n\
\  {b Asynchronous idempotent delete APIs} \n\n\
\ Given a request action that has succeeded:\n\n\
\ If you retry the request with an API from this group, if the original request delete operation \
 status is [DELETE_IN_PROGRESS], the retry returns the resource detail data in the response \
 without performing any further actions.\n\n\
\ If the original request delete operation is complete, a retry returns an empty response.\n\n\
\ Asynchronous idempotent delete APIs:\n\n\
\ \n\
 {ul {- DeleteEnvironment} {- DeleteService}}\n\n\
 Proton client library built on EIO."]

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
