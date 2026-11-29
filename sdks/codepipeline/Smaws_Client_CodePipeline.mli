[@@@ocaml.text
"{b Overview} \n\n\
\ This is the CodePipeline API Reference. This guide provides descriptions of the actions and data \
 types for CodePipeline. Some functionality for your pipeline can only be configured through the \
 API. For more information, see the {{: \
 https://docs.aws.amazon.com/codepipeline/latest/userguide/welcome.html }CodePipeline User \
 Guide}.\n\n\
\ You can use the CodePipeline API to work with pipelines, stages, actions, and transitions.\n\n\
\  {i Pipelines} are models of automated release processes. Each pipeline is uniquely named, and \
 consists of stages, actions, and transitions. \n\n\
\ You can work with pipelines by calling:\n\n\
\ \n\
 {ul {- {!module-CreatePipeline}, which creates a uniquely named pipeline.} {- \
 {!module-DeletePipeline}, which deletes the specified pipeline.} {- {!module-GetPipeline}, which \
 returns information about the pipeline structure and pipeline metadata, including the pipeline \
 Amazon Resource Name (ARN).} {- {!module-GetPipelineExecution}, which returns information about a \
 specific execution of a pipeline.} {- {!module-GetPipelineState}, which returns information about \
 the current state of the stages and actions of a pipeline.} {- {!module-ListActionExecutions}, \
 which returns action-level details for past executions. The details include full stage and \
 action-level details, including individual action duration, status, any errors that occurred \
 during the execution, and input and output artifact location details.} {- \
 {!module-ListPipelines}, which gets a summary of all of the pipelines associated with your \
 account.} {- {!module-ListPipelineExecutions}, which gets a summary of the most recent executions \
 for a pipeline.} {- {!module-StartPipelineExecution}, which runs the most recent revision of an \
 artifact through the pipeline.} {- {!module-StopPipelineExecution}, which stops the specified \
 pipeline execution from continuing through the pipeline.} {- {!module-UpdatePipeline}, which \
 updates a pipeline with edits or changes to the structure of the pipeline.}}\n\
\ Pipelines include {i stages}. Each stage contains one or more actions that must complete before \
 the next stage begins. A stage results in success or failure. If a stage fails, the pipeline \
 stops at that stage and remains stopped until either a new version of an artifact appears in the \
 source location, or a user takes action to rerun the most recent artifact through the pipeline. \
 You can call {!module-GetPipelineState}, which displays the status of a pipeline, including the \
 status of stages in the pipeline, or {!module-GetPipeline}, which returns the entire structure of \
 the pipeline, including the stages of that pipeline. For more information about the structure of \
 stages and actions, see {{: \
 https://docs.aws.amazon.com/codepipeline/latest/userguide/pipeline-structure.html }CodePipeline \
 Pipeline Structure Reference}.\n\n\
\ Pipeline stages include {i actions} that are categorized into categories such as source or build \
 actions performed in a stage of a pipeline. For example, you can use a source action to import \
 artifacts into a pipeline from a source such as Amazon S3. Like stages, you do not work with \
 actions directly in most cases, but you do define and interact with actions when working with \
 pipeline operations such as {!module-CreatePipeline} and {!module-GetPipelineState}. Valid action \
 categories are:\n\n\
\ \n\
 {ul {- Source} {- Build} {- Test} {- Deploy} {- Approval} {- Invoke} {- Compute}}\n\
\ Pipelines also include {i transitions}, which allow the transition of artifacts from one stage \
 to the next in a pipeline after the actions in one stage complete.\n\n\
\ You can work with transitions by calling:\n\n\
\ \n\
 {ul {- {!module-DisableStageTransition}, which prevents artifacts from transitioning to the next \
 stage in a pipeline.} {- {!module-EnableStageTransition}, which enables transition of artifacts \
 between stages in a pipeline.}}\n\
\  {b Using the API to integrate with CodePipeline} \n\n\
\ For third-party integrators or developers who want to create their own integrations with \
 CodePipeline, the expected sequence varies from the standard API user. To integrate with \
 CodePipeline, developers need to work with the following items:\n\n\
\  {b Jobs}, which are instances of an action. For example, a job for a source action might import \
 a revision of an artifact from a source. \n\n\
\ You can work with jobs by calling:\n\n\
\ \n\
 {ul {- {!module-AcknowledgeJob}, which confirms whether a job worker has received the specified \
 job.} {- {!module-GetJobDetails}, which returns the details of a job.} {- {!module-PollForJobs}, \
 which determines whether there are any jobs to act on.} {- {!module-PutJobFailureResult}, which \
 provides details of a job failure.} {- {!module-PutJobSuccessResult}, which provides details of a \
 job success.}}\n\
\  {b Third party jobs}, which are instances of an action created by a partner action and \
 integrated into CodePipeline. Partner actions are created by members of the Amazon Web Services \
 Partner Network.\n\n\
\ You can work with third party jobs by calling:\n\n\
\ \n\
 {ul {- {!module-AcknowledgeThirdPartyJob}, which confirms whether a job worker has received the \
 specified job.} {- {!module-GetThirdPartyJobDetails}, which requests the details of a job for a \
 partner action.} {- {!module-PollForThirdPartyJobs}, which determines whether there are any jobs \
 to act on.} {- {!module-PutThirdPartyJobFailureResult}, which provides details of a job failure.} \
 {- {!module-PutThirdPartyJobSuccessResult}, which provides details of a job success.}}\n\n\
 CodePipeline client library built on EIO."]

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
