open Types
open Service_metadata

module Errors = struct
  type t =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidNonceException of invalid_nonce_exception
    | `JobNotFoundException of job_not_found_exception
    | `ValidationException of validation_exception
    | `InvalidClientTokenException of invalid_client_token_exception
    | `ConcurrentModificationException of concurrent_modification_exception
    | `InvalidTagsException of invalid_tags_exception
    | `LimitExceededException of limit_exceeded_exception
    | `TooManyTagsException of too_many_tags_exception
    | `InvalidActionDeclarationException of invalid_action_declaration_exception
    | `InvalidBlockerDeclarationException of invalid_blocker_declaration_exception
    | `InvalidStageDeclarationException of invalid_stage_declaration_exception
    | `InvalidStructureException of invalid_structure_exception
    | `PipelineNameInUseException of pipeline_name_in_use_exception
    | `WebhookNotFoundException of webhook_not_found_exception
    | `PipelineNotFoundException of pipeline_not_found_exception
    | `StageNotFoundException of stage_not_found_exception
    | `ActionTypeNotFoundException of action_type_not_found_exception
    | `PipelineVersionNotFoundException of pipeline_version_not_found_exception
    | `PipelineExecutionNotFoundException of pipeline_execution_not_found_exception
    | `InvalidJobException of invalid_job_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `ActionExecutionNotFoundException of action_execution_not_found_exception
    | `InvalidArnException of invalid_arn_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ConcurrentPipelineExecutionsLimitExceededException of
      concurrent_pipeline_executions_limit_exceeded_exception
    | `ConditionNotOverridableException of condition_not_overridable_exception
    | `ConflictException of conflict_exception
    | `NotLatestPipelineExecutionException of not_latest_pipeline_execution_exception
    | `ActionNotFoundException of action_not_found_exception
    | `ApprovalAlreadyCompletedException of approval_already_completed_exception
    | `InvalidApprovalTokenException of invalid_approval_token_exception
    | `InvalidJobStateException of invalid_job_state_exception
    | `OutputVariablesSizeExceededException of output_variables_size_exceeded_exception
    | `InvalidWebhookAuthenticationParametersException of
      invalid_webhook_authentication_parameters_exception
    | `InvalidWebhookFilterPatternException of invalid_webhook_filter_pattern_exception
    | `StageNotRetryableException of stage_not_retryable_exception
    | `PipelineExecutionOutdatedException of pipeline_execution_outdated_exception
    | `UnableToRollbackStageException of unable_to_rollback_stage_exception
    | `DuplicatedStopRequestException of duplicated_stop_request_exception
    | `PipelineExecutionNotStoppableException of pipeline_execution_not_stoppable_exception
    | `RequestFailedException of request_failed_exception ]

  let error_to_string = function
    | `InvalidNonceException _ -> "com.amazonaws.codepipeline#InvalidNonceException"
    | `JobNotFoundException _ -> "com.amazonaws.codepipeline#JobNotFoundException"
    | `ValidationException _ -> "com.amazonaws.codepipeline#ValidationException"
    | `InvalidClientTokenException _ -> "com.amazonaws.codepipeline#InvalidClientTokenException"
    | `ConcurrentModificationException _ ->
        "com.amazonaws.codepipeline#ConcurrentModificationException"
    | `InvalidTagsException _ -> "com.amazonaws.codepipeline#InvalidTagsException"
    | `LimitExceededException _ -> "com.amazonaws.codepipeline#LimitExceededException"
    | `TooManyTagsException _ -> "com.amazonaws.codepipeline#TooManyTagsException"
    | `InvalidActionDeclarationException _ ->
        "com.amazonaws.codepipeline#InvalidActionDeclarationException"
    | `InvalidBlockerDeclarationException _ ->
        "com.amazonaws.codepipeline#InvalidBlockerDeclarationException"
    | `InvalidStageDeclarationException _ ->
        "com.amazonaws.codepipeline#InvalidStageDeclarationException"
    | `InvalidStructureException _ -> "com.amazonaws.codepipeline#InvalidStructureException"
    | `PipelineNameInUseException _ -> "com.amazonaws.codepipeline#PipelineNameInUseException"
    | `WebhookNotFoundException _ -> "com.amazonaws.codepipeline#WebhookNotFoundException"
    | `PipelineNotFoundException _ -> "com.amazonaws.codepipeline#PipelineNotFoundException"
    | `StageNotFoundException _ -> "com.amazonaws.codepipeline#StageNotFoundException"
    | `ActionTypeNotFoundException _ -> "com.amazonaws.codepipeline#ActionTypeNotFoundException"
    | `PipelineVersionNotFoundException _ ->
        "com.amazonaws.codepipeline#PipelineVersionNotFoundException"
    | `PipelineExecutionNotFoundException _ ->
        "com.amazonaws.codepipeline#PipelineExecutionNotFoundException"
    | `InvalidJobException _ -> "com.amazonaws.codepipeline#InvalidJobException"
    | `InvalidNextTokenException _ -> "com.amazonaws.codepipeline#InvalidNextTokenException"
    | `ActionExecutionNotFoundException _ ->
        "com.amazonaws.codepipeline#ActionExecutionNotFoundException"
    | `InvalidArnException _ -> "com.amazonaws.codepipeline#InvalidArnException"
    | `ResourceNotFoundException _ -> "com.amazonaws.codepipeline#ResourceNotFoundException"
    | `ConcurrentPipelineExecutionsLimitExceededException _ ->
        "com.amazonaws.codepipeline#ConcurrentPipelineExecutionsLimitExceededException"
    | `ConditionNotOverridableException _ ->
        "com.amazonaws.codepipeline#ConditionNotOverridableException"
    | `ConflictException _ -> "com.amazonaws.codepipeline#ConflictException"
    | `NotLatestPipelineExecutionException _ ->
        "com.amazonaws.codepipeline#NotLatestPipelineExecutionException"
    | `ActionNotFoundException _ -> "com.amazonaws.codepipeline#ActionNotFoundException"
    | `ApprovalAlreadyCompletedException _ ->
        "com.amazonaws.codepipeline#ApprovalAlreadyCompletedException"
    | `InvalidApprovalTokenException _ -> "com.amazonaws.codepipeline#InvalidApprovalTokenException"
    | `InvalidJobStateException _ -> "com.amazonaws.codepipeline#InvalidJobStateException"
    | `OutputVariablesSizeExceededException _ ->
        "com.amazonaws.codepipeline#OutputVariablesSizeExceededException"
    | `InvalidWebhookAuthenticationParametersException _ ->
        "com.amazonaws.codepipeline#InvalidWebhookAuthenticationParametersException"
    | `InvalidWebhookFilterPatternException _ ->
        "com.amazonaws.codepipeline#InvalidWebhookFilterPatternException"
    | `StageNotRetryableException _ -> "com.amazonaws.codepipeline#StageNotRetryableException"
    | `PipelineExecutionOutdatedException _ ->
        "com.amazonaws.codepipeline#PipelineExecutionOutdatedException"
    | `UnableToRollbackStageException _ ->
        "com.amazonaws.codepipeline#UnableToRollbackStageException"
    | `DuplicatedStopRequestException _ ->
        "com.amazonaws.codepipeline#DuplicatedStopRequestException"
    | `PipelineExecutionNotStoppableException _ ->
        "com.amazonaws.codepipeline#PipelineExecutionNotStoppableException"
    | `RequestFailedException _ -> "com.amazonaws.codepipeline#RequestFailedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidNonceException" ->
          `InvalidNonceException (Json_deserializers.invalid_nonce_exception_of_yojson tree path)
      | _, "JobNotFoundException" ->
          `JobNotFoundException (Json_deserializers.job_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _, "InvalidClientTokenException" ->
          `InvalidClientTokenException
            (Json_deserializers.invalid_client_token_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InvalidTagsException" ->
          `InvalidTagsException (Json_deserializers.invalid_tags_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "TooManyTagsException" ->
          `TooManyTagsException (Json_deserializers.too_many_tags_exception_of_yojson tree path)
      | _, "InvalidActionDeclarationException" ->
          `InvalidActionDeclarationException
            (Json_deserializers.invalid_action_declaration_exception_of_yojson tree path)
      | _, "InvalidBlockerDeclarationException" ->
          `InvalidBlockerDeclarationException
            (Json_deserializers.invalid_blocker_declaration_exception_of_yojson tree path)
      | _, "InvalidStageDeclarationException" ->
          `InvalidStageDeclarationException
            (Json_deserializers.invalid_stage_declaration_exception_of_yojson tree path)
      | _, "InvalidStructureException" ->
          `InvalidStructureException
            (Json_deserializers.invalid_structure_exception_of_yojson tree path)
      | _, "PipelineNameInUseException" ->
          `PipelineNameInUseException
            (Json_deserializers.pipeline_name_in_use_exception_of_yojson tree path)
      | _, "WebhookNotFoundException" ->
          `WebhookNotFoundException
            (Json_deserializers.webhook_not_found_exception_of_yojson tree path)
      | _, "PipelineNotFoundException" ->
          `PipelineNotFoundException
            (Json_deserializers.pipeline_not_found_exception_of_yojson tree path)
      | _, "StageNotFoundException" ->
          `StageNotFoundException (Json_deserializers.stage_not_found_exception_of_yojson tree path)
      | _, "ActionTypeNotFoundException" ->
          `ActionTypeNotFoundException
            (Json_deserializers.action_type_not_found_exception_of_yojson tree path)
      | _, "PipelineVersionNotFoundException" ->
          `PipelineVersionNotFoundException
            (Json_deserializers.pipeline_version_not_found_exception_of_yojson tree path)
      | _, "PipelineExecutionNotFoundException" ->
          `PipelineExecutionNotFoundException
            (Json_deserializers.pipeline_execution_not_found_exception_of_yojson tree path)
      | _, "InvalidJobException" ->
          `InvalidJobException (Json_deserializers.invalid_job_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "ActionExecutionNotFoundException" ->
          `ActionExecutionNotFoundException
            (Json_deserializers.action_execution_not_found_exception_of_yojson tree path)
      | _, "InvalidArnException" ->
          `InvalidArnException (Json_deserializers.invalid_arn_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ConcurrentPipelineExecutionsLimitExceededException" ->
          `ConcurrentPipelineExecutionsLimitExceededException
            (Json_deserializers.concurrent_pipeline_executions_limit_exceeded_exception_of_yojson
               tree path)
      | _, "ConditionNotOverridableException" ->
          `ConditionNotOverridableException
            (Json_deserializers.condition_not_overridable_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "NotLatestPipelineExecutionException" ->
          `NotLatestPipelineExecutionException
            (Json_deserializers.not_latest_pipeline_execution_exception_of_yojson tree path)
      | _, "ActionNotFoundException" ->
          `ActionNotFoundException
            (Json_deserializers.action_not_found_exception_of_yojson tree path)
      | _, "ApprovalAlreadyCompletedException" ->
          `ApprovalAlreadyCompletedException
            (Json_deserializers.approval_already_completed_exception_of_yojson tree path)
      | _, "InvalidApprovalTokenException" ->
          `InvalidApprovalTokenException
            (Json_deserializers.invalid_approval_token_exception_of_yojson tree path)
      | _, "InvalidJobStateException" ->
          `InvalidJobStateException
            (Json_deserializers.invalid_job_state_exception_of_yojson tree path)
      | _, "OutputVariablesSizeExceededException" ->
          `OutputVariablesSizeExceededException
            (Json_deserializers.output_variables_size_exceeded_exception_of_yojson tree path)
      | _, "InvalidWebhookAuthenticationParametersException" ->
          `InvalidWebhookAuthenticationParametersException
            (Json_deserializers.invalid_webhook_authentication_parameters_exception_of_yojson tree
               path)
      | _, "InvalidWebhookFilterPatternException" ->
          `InvalidWebhookFilterPatternException
            (Json_deserializers.invalid_webhook_filter_pattern_exception_of_yojson tree path)
      | _, "StageNotRetryableException" ->
          `StageNotRetryableException
            (Json_deserializers.stage_not_retryable_exception_of_yojson tree path)
      | _, "PipelineExecutionOutdatedException" ->
          `PipelineExecutionOutdatedException
            (Json_deserializers.pipeline_execution_outdated_exception_of_yojson tree path)
      | _, "UnableToRollbackStageException" ->
          `UnableToRollbackStageException
            (Json_deserializers.unable_to_rollback_stage_exception_of_yojson tree path)
      | _, "DuplicatedStopRequestException" ->
          `DuplicatedStopRequestException
            (Json_deserializers.duplicated_stop_request_exception_of_yojson tree path)
      | _, "PipelineExecutionNotStoppableException" ->
          `PipelineExecutionNotStoppableException
            (Json_deserializers.pipeline_execution_not_stoppable_exception_of_yojson tree path)
      | _, "RequestFailedException" ->
          `RequestFailedException (Json_deserializers.request_failed_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)
end

module AcknowledgeJob = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidNonceException of invalid_nonce_exception
    | `JobNotFoundException of job_not_found_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : acknowledge_job_input) -> [])
      ~input_serializer:(fun (request : acknowledge_job_input) ->
        Json_serializers.acknowledge_job_input_to_yojson request)
      ~shape_name:"CodePipeline_20150709.AcknowledgeJob" ~service
      ~output_deserializer:Json_deserializers.acknowledge_job_output_of_yojson ~error_deserializer

  let request context (request : acknowledge_job_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : acknowledge_job_input) =
    Smaws_Lib.Direct.call context operation request
end

module AcknowledgeThirdPartyJob = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidClientTokenException of invalid_client_token_exception
    | `InvalidNonceException of invalid_nonce_exception
    | `JobNotFoundException of job_not_found_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : acknowledge_third_party_job_input) -> [])
      ~input_serializer:(fun (request : acknowledge_third_party_job_input) ->
        Json_serializers.acknowledge_third_party_job_input_to_yojson request)
      ~shape_name:"CodePipeline_20150709.AcknowledgeThirdPartyJob" ~service
      ~output_deserializer:Json_deserializers.acknowledge_third_party_job_output_of_yojson
      ~error_deserializer

  let request context (request : acknowledge_third_party_job_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : acknowledge_third_party_job_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateCustomActionType = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConcurrentModificationException of concurrent_modification_exception
    | `InvalidTagsException of invalid_tags_exception
    | `LimitExceededException of limit_exceeded_exception
    | `TooManyTagsException of too_many_tags_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_custom_action_type_input) -> [])
      ~input_serializer:(fun (request : create_custom_action_type_input) ->
        Json_serializers.create_custom_action_type_input_to_yojson request)
      ~shape_name:"CodePipeline_20150709.CreateCustomActionType" ~service
      ~output_deserializer:Json_deserializers.create_custom_action_type_output_of_yojson
      ~error_deserializer

  let request context (request : create_custom_action_type_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_custom_action_type_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreatePipeline = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConcurrentModificationException of concurrent_modification_exception
    | `InvalidActionDeclarationException of invalid_action_declaration_exception
    | `InvalidBlockerDeclarationException of invalid_blocker_declaration_exception
    | `InvalidStageDeclarationException of invalid_stage_declaration_exception
    | `InvalidStructureException of invalid_structure_exception
    | `InvalidTagsException of invalid_tags_exception
    | `LimitExceededException of limit_exceeded_exception
    | `PipelineNameInUseException of pipeline_name_in_use_exception
    | `TooManyTagsException of too_many_tags_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_pipeline_input) -> [])
      ~input_serializer:(fun (request : create_pipeline_input) ->
        Json_serializers.create_pipeline_input_to_yojson request)
      ~shape_name:"CodePipeline_20150709.CreatePipeline" ~service
      ~output_deserializer:Json_deserializers.create_pipeline_output_of_yojson ~error_deserializer

  let request context (request : create_pipeline_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_pipeline_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteCustomActionType = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConcurrentModificationException of concurrent_modification_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_custom_action_type_input) -> [])
      ~input_serializer:(fun (request : delete_custom_action_type_input) ->
        Json_serializers.delete_custom_action_type_input_to_yojson request)
      ~shape_name:"CodePipeline_20150709.DeleteCustomActionType" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_custom_action_type_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_custom_action_type_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeletePipeline = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConcurrentModificationException of concurrent_modification_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_pipeline_input) -> [])
      ~input_serializer:(fun (request : delete_pipeline_input) ->
        Json_serializers.delete_pipeline_input_to_yojson request)
      ~shape_name:"CodePipeline_20150709.DeletePipeline" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_pipeline_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_pipeline_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteWebhook = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConcurrentModificationException of concurrent_modification_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_webhook_input) -> [])
      ~input_serializer:(fun (request : delete_webhook_input) ->
        Json_serializers.delete_webhook_input_to_yojson request)
      ~shape_name:"CodePipeline_20150709.DeleteWebhook" ~service
      ~output_deserializer:Json_deserializers.delete_webhook_output_of_yojson ~error_deserializer

  let request context (request : delete_webhook_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_webhook_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeregisterWebhookWithThirdParty = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ValidationException of validation_exception
    | `WebhookNotFoundException of webhook_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : deregister_webhook_with_third_party_input) -> [])
      ~input_serializer:(fun (request : deregister_webhook_with_third_party_input) ->
        Json_serializers.deregister_webhook_with_third_party_input_to_yojson request)
      ~shape_name:"CodePipeline_20150709.DeregisterWebhookWithThirdParty" ~service
      ~output_deserializer:Json_deserializers.deregister_webhook_with_third_party_output_of_yojson
      ~error_deserializer

  let request context (request : deregister_webhook_with_third_party_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : deregister_webhook_with_third_party_input) =
    Smaws_Lib.Direct.call context operation request
end

module DisableStageTransition = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `PipelineNotFoundException of pipeline_not_found_exception
    | `StageNotFoundException of stage_not_found_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : disable_stage_transition_input) -> [])
      ~input_serializer:(fun (request : disable_stage_transition_input) ->
        Json_serializers.disable_stage_transition_input_to_yojson request)
      ~shape_name:"CodePipeline_20150709.DisableStageTransition" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : disable_stage_transition_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disable_stage_transition_input) =
    Smaws_Lib.Direct.call context operation request
end

module EnableStageTransition = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `PipelineNotFoundException of pipeline_not_found_exception
    | `StageNotFoundException of stage_not_found_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : enable_stage_transition_input) -> [])
      ~input_serializer:(fun (request : enable_stage_transition_input) ->
        Json_serializers.enable_stage_transition_input_to_yojson request)
      ~shape_name:"CodePipeline_20150709.EnableStageTransition" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : enable_stage_transition_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : enable_stage_transition_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetActionType = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ActionTypeNotFoundException of action_type_not_found_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_action_type_input) -> [])
      ~input_serializer:(fun (request : get_action_type_input) ->
        Json_serializers.get_action_type_input_to_yojson request)
      ~shape_name:"CodePipeline_20150709.GetActionType" ~service
      ~output_deserializer:Json_deserializers.get_action_type_output_of_yojson ~error_deserializer

  let request context (request : get_action_type_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_action_type_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetJobDetails = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `JobNotFoundException of job_not_found_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_job_details_input) -> [])
      ~input_serializer:(fun (request : get_job_details_input) ->
        Json_serializers.get_job_details_input_to_yojson request)
      ~shape_name:"CodePipeline_20150709.GetJobDetails" ~service
      ~output_deserializer:Json_deserializers.get_job_details_output_of_yojson ~error_deserializer

  let request context (request : get_job_details_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_job_details_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetPipeline = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `PipelineNotFoundException of pipeline_not_found_exception
    | `PipelineVersionNotFoundException of pipeline_version_not_found_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_pipeline_input) -> [])
      ~input_serializer:(fun (request : get_pipeline_input) ->
        Json_serializers.get_pipeline_input_to_yojson request)
      ~shape_name:"CodePipeline_20150709.GetPipeline" ~service
      ~output_deserializer:Json_deserializers.get_pipeline_output_of_yojson ~error_deserializer

  let request context (request : get_pipeline_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_pipeline_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetPipelineExecution = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `PipelineExecutionNotFoundException of pipeline_execution_not_found_exception
    | `PipelineNotFoundException of pipeline_not_found_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_pipeline_execution_input) -> [])
      ~input_serializer:(fun (request : get_pipeline_execution_input) ->
        Json_serializers.get_pipeline_execution_input_to_yojson request)
      ~shape_name:"CodePipeline_20150709.GetPipelineExecution" ~service
      ~output_deserializer:Json_deserializers.get_pipeline_execution_output_of_yojson
      ~error_deserializer

  let request context (request : get_pipeline_execution_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_pipeline_execution_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetPipelineState = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `PipelineNotFoundException of pipeline_not_found_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_pipeline_state_input) -> [])
      ~input_serializer:(fun (request : get_pipeline_state_input) ->
        Json_serializers.get_pipeline_state_input_to_yojson request)
      ~shape_name:"CodePipeline_20150709.GetPipelineState" ~service
      ~output_deserializer:Json_deserializers.get_pipeline_state_output_of_yojson
      ~error_deserializer

  let request context (request : get_pipeline_state_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_pipeline_state_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetThirdPartyJobDetails = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidClientTokenException of invalid_client_token_exception
    | `InvalidJobException of invalid_job_exception
    | `JobNotFoundException of job_not_found_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_third_party_job_details_input) -> [])
      ~input_serializer:(fun (request : get_third_party_job_details_input) ->
        Json_serializers.get_third_party_job_details_input_to_yojson request)
      ~shape_name:"CodePipeline_20150709.GetThirdPartyJobDetails" ~service
      ~output_deserializer:Json_deserializers.get_third_party_job_details_output_of_yojson
      ~error_deserializer

  let request context (request : get_third_party_job_details_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_third_party_job_details_input) =
    Smaws_Lib.Direct.call context operation request
end

module ListActionExecutions = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidNextTokenException of invalid_next_token_exception
    | `PipelineExecutionNotFoundException of pipeline_execution_not_found_exception
    | `PipelineNotFoundException of pipeline_not_found_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_action_executions_input) -> [])
      ~input_serializer:(fun (request : list_action_executions_input) ->
        Json_serializers.list_action_executions_input_to_yojson request)
      ~shape_name:"CodePipeline_20150709.ListActionExecutions" ~service
      ~output_deserializer:Json_deserializers.list_action_executions_output_of_yojson
      ~error_deserializer

  let request context (request : list_action_executions_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_action_executions_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_action_executions_input) (output : list_action_executions_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_action_executions_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_action_executions_output) =
    match output.action_execution_details with Some items -> items | None -> []
end

module ListActionTypes = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidNextTokenException of invalid_next_token_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_action_types_input) -> [])
      ~input_serializer:(fun (request : list_action_types_input) ->
        Json_serializers.list_action_types_input_to_yojson request)
      ~shape_name:"CodePipeline_20150709.ListActionTypes" ~service
      ~output_deserializer:Json_deserializers.list_action_types_output_of_yojson ~error_deserializer

  let request context (request : list_action_types_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_action_types_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_action_types_input) (output : list_action_types_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_action_types_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_action_types_output) =
    match Some output.action_types with Some items -> items | None -> []
end

module ListDeployActionExecutionTargets = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ActionExecutionNotFoundException of action_execution_not_found_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `PipelineNotFoundException of pipeline_not_found_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_deploy_action_execution_targets_input) -> [])
      ~input_serializer:(fun (request : list_deploy_action_execution_targets_input) ->
        Json_serializers.list_deploy_action_execution_targets_input_to_yojson request)
      ~shape_name:"CodePipeline_20150709.ListDeployActionExecutionTargets" ~service
      ~output_deserializer:Json_deserializers.list_deploy_action_execution_targets_output_of_yojson
      ~error_deserializer

  let request context (request : list_deploy_action_execution_targets_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_deploy_action_execution_targets_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_deploy_action_execution_targets_input)
          (output : list_deploy_action_execution_targets_output)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_deploy_action_execution_targets_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_deploy_action_execution_targets_output) =
    match output.targets with Some items -> items | None -> []
end

module ListPipelineExecutions = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidNextTokenException of invalid_next_token_exception
    | `PipelineNotFoundException of pipeline_not_found_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_pipeline_executions_input) -> [])
      ~input_serializer:(fun (request : list_pipeline_executions_input) ->
        Json_serializers.list_pipeline_executions_input_to_yojson request)
      ~shape_name:"CodePipeline_20150709.ListPipelineExecutions" ~service
      ~output_deserializer:Json_deserializers.list_pipeline_executions_output_of_yojson
      ~error_deserializer

  let request context (request : list_pipeline_executions_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_pipeline_executions_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_pipeline_executions_input) (output : list_pipeline_executions_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_pipeline_executions_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_pipeline_executions_output) =
    match output.pipeline_execution_summaries with Some items -> items | None -> []
end

module ListPipelines = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidNextTokenException of invalid_next_token_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_pipelines_input) -> [])
      ~input_serializer:(fun (request : list_pipelines_input) ->
        Json_serializers.list_pipelines_input_to_yojson request)
      ~shape_name:"CodePipeline_20150709.ListPipelines" ~service
      ~output_deserializer:Json_deserializers.list_pipelines_output_of_yojson ~error_deserializer

  let request context (request : list_pipelines_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_pipelines_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_pipelines_input) (output : list_pipelines_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_pipelines_input) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_pipelines_output) =
    match output.pipelines with Some items -> items | None -> []
end

module ListRuleExecutions = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidNextTokenException of invalid_next_token_exception
    | `PipelineExecutionNotFoundException of pipeline_execution_not_found_exception
    | `PipelineNotFoundException of pipeline_not_found_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_rule_executions_input) -> [])
      ~input_serializer:(fun (request : list_rule_executions_input) ->
        Json_serializers.list_rule_executions_input_to_yojson request)
      ~shape_name:"CodePipeline_20150709.ListRuleExecutions" ~service
      ~output_deserializer:Json_deserializers.list_rule_executions_output_of_yojson
      ~error_deserializer

  let request context (request : list_rule_executions_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_rule_executions_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_rule_executions_input) (output : list_rule_executions_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_rule_executions_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_rule_executions_output) =
    match output.rule_execution_details with Some items -> items | None -> []
end

module ListRuleTypes = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidNextTokenException of invalid_next_token_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_rule_types_input) -> [])
      ~input_serializer:(fun (request : list_rule_types_input) ->
        Json_serializers.list_rule_types_input_to_yojson request)
      ~shape_name:"CodePipeline_20150709.ListRuleTypes" ~service
      ~output_deserializer:Json_deserializers.list_rule_types_output_of_yojson ~error_deserializer

  let request context (request : list_rule_types_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_rule_types_input) =
    Smaws_Lib.Direct.call context operation request
end

module ListTagsForResource = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidArnException of invalid_arn_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_tags_for_resource_input) -> [])
      ~input_serializer:(fun (request : list_tags_for_resource_input) ->
        Json_serializers.list_tags_for_resource_input_to_yojson request)
      ~shape_name:"CodePipeline_20150709.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_output_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_tags_for_resource_input) (output : list_tags_for_resource_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_tags_for_resource_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_tags_for_resource_output) =
    match output.tags with Some items -> items | None -> []
end

module ListWebhooks = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidNextTokenException of invalid_next_token_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_webhooks_input) -> [])
      ~input_serializer:(fun (request : list_webhooks_input) ->
        Json_serializers.list_webhooks_input_to_yojson request)
      ~shape_name:"CodePipeline_20150709.ListWebhooks" ~service
      ~output_deserializer:Json_deserializers.list_webhooks_output_of_yojson ~error_deserializer

  let request context (request : list_webhooks_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_webhooks_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_webhooks_input) (output : list_webhooks_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_webhooks_input) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_webhooks_output) =
    match output.webhooks with Some items -> items | None -> []
end

module OverrideStageCondition = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConcurrentPipelineExecutionsLimitExceededException of
      concurrent_pipeline_executions_limit_exceeded_exception
    | `ConditionNotOverridableException of condition_not_overridable_exception
    | `ConflictException of conflict_exception
    | `NotLatestPipelineExecutionException of not_latest_pipeline_execution_exception
    | `PipelineNotFoundException of pipeline_not_found_exception
    | `StageNotFoundException of stage_not_found_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : override_stage_condition_input) -> [])
      ~input_serializer:(fun (request : override_stage_condition_input) ->
        Json_serializers.override_stage_condition_input_to_yojson request)
      ~shape_name:"CodePipeline_20150709.OverrideStageCondition" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : override_stage_condition_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : override_stage_condition_input) =
    Smaws_Lib.Direct.call context operation request
end

module PollForJobs = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ActionTypeNotFoundException of action_type_not_found_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : poll_for_jobs_input) -> [])
      ~input_serializer:(fun (request : poll_for_jobs_input) ->
        Json_serializers.poll_for_jobs_input_to_yojson request)
      ~shape_name:"CodePipeline_20150709.PollForJobs" ~service
      ~output_deserializer:Json_deserializers.poll_for_jobs_output_of_yojson ~error_deserializer

  let request context (request : poll_for_jobs_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : poll_for_jobs_input) =
    Smaws_Lib.Direct.call context operation request
end

module PollForThirdPartyJobs = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ActionTypeNotFoundException of action_type_not_found_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : poll_for_third_party_jobs_input) -> [])
      ~input_serializer:(fun (request : poll_for_third_party_jobs_input) ->
        Json_serializers.poll_for_third_party_jobs_input_to_yojson request)
      ~shape_name:"CodePipeline_20150709.PollForThirdPartyJobs" ~service
      ~output_deserializer:Json_deserializers.poll_for_third_party_jobs_output_of_yojson
      ~error_deserializer

  let request context (request : poll_for_third_party_jobs_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : poll_for_third_party_jobs_input) =
    Smaws_Lib.Direct.call context operation request
end

module PutActionRevision = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ActionNotFoundException of action_not_found_exception
    | `ConcurrentPipelineExecutionsLimitExceededException of
      concurrent_pipeline_executions_limit_exceeded_exception
    | `PipelineNotFoundException of pipeline_not_found_exception
    | `StageNotFoundException of stage_not_found_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_action_revision_input) -> [])
      ~input_serializer:(fun (request : put_action_revision_input) ->
        Json_serializers.put_action_revision_input_to_yojson request)
      ~shape_name:"CodePipeline_20150709.PutActionRevision" ~service
      ~output_deserializer:Json_deserializers.put_action_revision_output_of_yojson
      ~error_deserializer

  let request context (request : put_action_revision_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_action_revision_input) =
    Smaws_Lib.Direct.call context operation request
end

module PutApprovalResult = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ActionNotFoundException of action_not_found_exception
    | `ApprovalAlreadyCompletedException of approval_already_completed_exception
    | `InvalidApprovalTokenException of invalid_approval_token_exception
    | `PipelineNotFoundException of pipeline_not_found_exception
    | `StageNotFoundException of stage_not_found_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_approval_result_input) -> [])
      ~input_serializer:(fun (request : put_approval_result_input) ->
        Json_serializers.put_approval_result_input_to_yojson request)
      ~shape_name:"CodePipeline_20150709.PutApprovalResult" ~service
      ~output_deserializer:Json_deserializers.put_approval_result_output_of_yojson
      ~error_deserializer

  let request context (request : put_approval_result_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_approval_result_input) =
    Smaws_Lib.Direct.call context operation request
end

module PutJobFailureResult = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidJobStateException of invalid_job_state_exception
    | `JobNotFoundException of job_not_found_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_job_failure_result_input) -> [])
      ~input_serializer:(fun (request : put_job_failure_result_input) ->
        Json_serializers.put_job_failure_result_input_to_yojson request)
      ~shape_name:"CodePipeline_20150709.PutJobFailureResult" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : put_job_failure_result_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_job_failure_result_input) =
    Smaws_Lib.Direct.call context operation request
end

module PutJobSuccessResult = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidJobStateException of invalid_job_state_exception
    | `JobNotFoundException of job_not_found_exception
    | `OutputVariablesSizeExceededException of output_variables_size_exceeded_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_job_success_result_input) -> [])
      ~input_serializer:(fun (request : put_job_success_result_input) ->
        Json_serializers.put_job_success_result_input_to_yojson request)
      ~shape_name:"CodePipeline_20150709.PutJobSuccessResult" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : put_job_success_result_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_job_success_result_input) =
    Smaws_Lib.Direct.call context operation request
end

module PutThirdPartyJobFailureResult = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidClientTokenException of invalid_client_token_exception
    | `InvalidJobStateException of invalid_job_state_exception
    | `JobNotFoundException of job_not_found_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_third_party_job_failure_result_input) -> [])
      ~input_serializer:(fun (request : put_third_party_job_failure_result_input) ->
        Json_serializers.put_third_party_job_failure_result_input_to_yojson request)
      ~shape_name:"CodePipeline_20150709.PutThirdPartyJobFailureResult" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : put_third_party_job_failure_result_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_third_party_job_failure_result_input) =
    Smaws_Lib.Direct.call context operation request
end

module PutThirdPartyJobSuccessResult = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidClientTokenException of invalid_client_token_exception
    | `InvalidJobStateException of invalid_job_state_exception
    | `JobNotFoundException of job_not_found_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_third_party_job_success_result_input) -> [])
      ~input_serializer:(fun (request : put_third_party_job_success_result_input) ->
        Json_serializers.put_third_party_job_success_result_input_to_yojson request)
      ~shape_name:"CodePipeline_20150709.PutThirdPartyJobSuccessResult" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : put_third_party_job_success_result_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_third_party_job_success_result_input) =
    Smaws_Lib.Direct.call context operation request
end

module PutWebhook = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConcurrentModificationException of concurrent_modification_exception
    | `InvalidTagsException of invalid_tags_exception
    | `InvalidWebhookAuthenticationParametersException of
      invalid_webhook_authentication_parameters_exception
    | `InvalidWebhookFilterPatternException of invalid_webhook_filter_pattern_exception
    | `LimitExceededException of limit_exceeded_exception
    | `PipelineNotFoundException of pipeline_not_found_exception
    | `TooManyTagsException of too_many_tags_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_webhook_input) -> [])
      ~input_serializer:(fun (request : put_webhook_input) ->
        Json_serializers.put_webhook_input_to_yojson request)
      ~shape_name:"CodePipeline_20150709.PutWebhook" ~service
      ~output_deserializer:Json_deserializers.put_webhook_output_of_yojson ~error_deserializer

  let request context (request : put_webhook_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_webhook_input) =
    Smaws_Lib.Direct.call context operation request
end

module RegisterWebhookWithThirdParty = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ValidationException of validation_exception
    | `WebhookNotFoundException of webhook_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : register_webhook_with_third_party_input) -> [])
      ~input_serializer:(fun (request : register_webhook_with_third_party_input) ->
        Json_serializers.register_webhook_with_third_party_input_to_yojson request)
      ~shape_name:"CodePipeline_20150709.RegisterWebhookWithThirdParty" ~service
      ~output_deserializer:Json_deserializers.register_webhook_with_third_party_output_of_yojson
      ~error_deserializer

  let request context (request : register_webhook_with_third_party_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : register_webhook_with_third_party_input) =
    Smaws_Lib.Direct.call context operation request
end

module RetryStageExecution = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConcurrentPipelineExecutionsLimitExceededException of
      concurrent_pipeline_executions_limit_exceeded_exception
    | `ConflictException of conflict_exception
    | `NotLatestPipelineExecutionException of not_latest_pipeline_execution_exception
    | `PipelineNotFoundException of pipeline_not_found_exception
    | `StageNotFoundException of stage_not_found_exception
    | `StageNotRetryableException of stage_not_retryable_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : retry_stage_execution_input) -> [])
      ~input_serializer:(fun (request : retry_stage_execution_input) ->
        Json_serializers.retry_stage_execution_input_to_yojson request)
      ~shape_name:"CodePipeline_20150709.RetryStageExecution" ~service
      ~output_deserializer:Json_deserializers.retry_stage_execution_output_of_yojson
      ~error_deserializer

  let request context (request : retry_stage_execution_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : retry_stage_execution_input) =
    Smaws_Lib.Direct.call context operation request
end

module RollbackStage = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `PipelineExecutionNotFoundException of pipeline_execution_not_found_exception
    | `PipelineExecutionOutdatedException of pipeline_execution_outdated_exception
    | `PipelineNotFoundException of pipeline_not_found_exception
    | `StageNotFoundException of stage_not_found_exception
    | `UnableToRollbackStageException of unable_to_rollback_stage_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : rollback_stage_input) -> [])
      ~input_serializer:(fun (request : rollback_stage_input) ->
        Json_serializers.rollback_stage_input_to_yojson request)
      ~shape_name:"CodePipeline_20150709.RollbackStage" ~service
      ~output_deserializer:Json_deserializers.rollback_stage_output_of_yojson ~error_deserializer

  let request context (request : rollback_stage_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : rollback_stage_input) =
    Smaws_Lib.Direct.call context operation request
end

module StartPipelineExecution = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConcurrentPipelineExecutionsLimitExceededException of
      concurrent_pipeline_executions_limit_exceeded_exception
    | `ConflictException of conflict_exception
    | `PipelineNotFoundException of pipeline_not_found_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_pipeline_execution_input) -> [])
      ~input_serializer:(fun (request : start_pipeline_execution_input) ->
        Json_serializers.start_pipeline_execution_input_to_yojson request)
      ~shape_name:"CodePipeline_20150709.StartPipelineExecution" ~service
      ~output_deserializer:Json_deserializers.start_pipeline_execution_output_of_yojson
      ~error_deserializer

  let request context (request : start_pipeline_execution_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_pipeline_execution_input) =
    Smaws_Lib.Direct.call context operation request
end

module StopPipelineExecution = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `DuplicatedStopRequestException of duplicated_stop_request_exception
    | `PipelineExecutionNotStoppableException of pipeline_execution_not_stoppable_exception
    | `PipelineNotFoundException of pipeline_not_found_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_pipeline_execution_input) -> [])
      ~input_serializer:(fun (request : stop_pipeline_execution_input) ->
        Json_serializers.stop_pipeline_execution_input_to_yojson request)
      ~shape_name:"CodePipeline_20150709.StopPipelineExecution" ~service
      ~output_deserializer:Json_deserializers.stop_pipeline_execution_output_of_yojson
      ~error_deserializer

  let request context (request : stop_pipeline_execution_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_pipeline_execution_input) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConcurrentModificationException of concurrent_modification_exception
    | `InvalidArnException of invalid_arn_exception
    | `InvalidTagsException of invalid_tags_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyTagsException of too_many_tags_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : tag_resource_input) -> [])
      ~input_serializer:(fun (request : tag_resource_input) ->
        Json_serializers.tag_resource_input_to_yojson request)
      ~shape_name:"CodePipeline_20150709.TagResource" ~service
      ~output_deserializer:Json_deserializers.tag_resource_output_of_yojson ~error_deserializer

  let request context (request : tag_resource_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_input) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConcurrentModificationException of concurrent_modification_exception
    | `InvalidArnException of invalid_arn_exception
    | `InvalidTagsException of invalid_tags_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : untag_resource_input) -> [])
      ~input_serializer:(fun (request : untag_resource_input) ->
        Json_serializers.untag_resource_input_to_yojson request)
      ~shape_name:"CodePipeline_20150709.UntagResource" ~service
      ~output_deserializer:Json_deserializers.untag_resource_output_of_yojson ~error_deserializer

  let request context (request : untag_resource_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateActionType = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ActionTypeNotFoundException of action_type_not_found_exception
    | `RequestFailedException of request_failed_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_action_type_input) -> [])
      ~input_serializer:(fun (request : update_action_type_input) ->
        Json_serializers.update_action_type_input_to_yojson request)
      ~shape_name:"CodePipeline_20150709.UpdateActionType" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : update_action_type_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_action_type_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdatePipeline = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidActionDeclarationException of invalid_action_declaration_exception
    | `InvalidBlockerDeclarationException of invalid_blocker_declaration_exception
    | `InvalidStageDeclarationException of invalid_stage_declaration_exception
    | `InvalidStructureException of invalid_structure_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_pipeline_input) -> [])
      ~input_serializer:(fun (request : update_pipeline_input) ->
        Json_serializers.update_pipeline_input_to_yojson request)
      ~shape_name:"CodePipeline_20150709.UpdatePipeline" ~service
      ~output_deserializer:Json_deserializers.update_pipeline_output_of_yojson ~error_deserializer

  let request context (request : update_pipeline_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_pipeline_input) =
    Smaws_Lib.Direct.call context operation request
end
