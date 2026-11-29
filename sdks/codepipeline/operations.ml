open Types
open Service_metadata

module AcknowledgeJob = struct
  let error_to_string = function
    | `InvalidNonceException _ -> "com.amazonaws.codepipeline#InvalidNonceException"
    | `JobNotFoundException _ -> "com.amazonaws.codepipeline#JobNotFoundException"
    | `ValidationException _ -> "com.amazonaws.codepipeline#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidNonceException" ->
          `InvalidNonceException (Json_deserializers.invalid_nonce_exception_of_yojson tree path)
      | _, "JobNotFoundException" ->
          `JobNotFoundException (Json_deserializers.job_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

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
  let error_to_string = function
    | `InvalidClientTokenException _ -> "com.amazonaws.codepipeline#InvalidClientTokenException"
    | `InvalidNonceException _ -> "com.amazonaws.codepipeline#InvalidNonceException"
    | `JobNotFoundException _ -> "com.amazonaws.codepipeline#JobNotFoundException"
    | `ValidationException _ -> "com.amazonaws.codepipeline#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidClientTokenException" ->
          `InvalidClientTokenException
            (Json_deserializers.invalid_client_token_exception_of_yojson tree path)
      | _, "InvalidNonceException" ->
          `InvalidNonceException (Json_deserializers.invalid_nonce_exception_of_yojson tree path)
      | _, "JobNotFoundException" ->
          `JobNotFoundException (Json_deserializers.job_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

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
  let error_to_string = function
    | `ConcurrentModificationException _ ->
        "com.amazonaws.codepipeline#ConcurrentModificationException"
    | `InvalidTagsException _ -> "com.amazonaws.codepipeline#InvalidTagsException"
    | `LimitExceededException _ -> "com.amazonaws.codepipeline#LimitExceededException"
    | `TooManyTagsException _ -> "com.amazonaws.codepipeline#TooManyTagsException"
    | `ValidationException _ -> "com.amazonaws.codepipeline#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InvalidTagsException" ->
          `InvalidTagsException (Json_deserializers.invalid_tags_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "TooManyTagsException" ->
          `TooManyTagsException (Json_deserializers.too_many_tags_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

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
  let error_to_string = function
    | `ConcurrentModificationException _ ->
        "com.amazonaws.codepipeline#ConcurrentModificationException"
    | `InvalidActionDeclarationException _ ->
        "com.amazonaws.codepipeline#InvalidActionDeclarationException"
    | `InvalidBlockerDeclarationException _ ->
        "com.amazonaws.codepipeline#InvalidBlockerDeclarationException"
    | `InvalidStageDeclarationException _ ->
        "com.amazonaws.codepipeline#InvalidStageDeclarationException"
    | `InvalidStructureException _ -> "com.amazonaws.codepipeline#InvalidStructureException"
    | `InvalidTagsException _ -> "com.amazonaws.codepipeline#InvalidTagsException"
    | `LimitExceededException _ -> "com.amazonaws.codepipeline#LimitExceededException"
    | `PipelineNameInUseException _ -> "com.amazonaws.codepipeline#PipelineNameInUseException"
    | `TooManyTagsException _ -> "com.amazonaws.codepipeline#TooManyTagsException"
    | `ValidationException _ -> "com.amazonaws.codepipeline#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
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
      | _, "InvalidTagsException" ->
          `InvalidTagsException (Json_deserializers.invalid_tags_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "PipelineNameInUseException" ->
          `PipelineNameInUseException
            (Json_deserializers.pipeline_name_in_use_exception_of_yojson tree path)
      | _, "TooManyTagsException" ->
          `TooManyTagsException (Json_deserializers.too_many_tags_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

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
  let error_to_string = function
    | `ConcurrentModificationException _ ->
        "com.amazonaws.codepipeline#ConcurrentModificationException"
    | `ValidationException _ -> "com.amazonaws.codepipeline#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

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
  let error_to_string = function
    | `ConcurrentModificationException _ ->
        "com.amazonaws.codepipeline#ConcurrentModificationException"
    | `ValidationException _ -> "com.amazonaws.codepipeline#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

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
  let error_to_string = function
    | `ConcurrentModificationException _ ->
        "com.amazonaws.codepipeline#ConcurrentModificationException"
    | `ValidationException _ -> "com.amazonaws.codepipeline#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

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
  let error_to_string = function
    | `ValidationException _ -> "com.amazonaws.codepipeline#ValidationException"
    | `WebhookNotFoundException _ -> "com.amazonaws.codepipeline#WebhookNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _, "WebhookNotFoundException" ->
          `WebhookNotFoundException
            (Json_deserializers.webhook_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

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
  let error_to_string = function
    | `PipelineNotFoundException _ -> "com.amazonaws.codepipeline#PipelineNotFoundException"
    | `StageNotFoundException _ -> "com.amazonaws.codepipeline#StageNotFoundException"
    | `ValidationException _ -> "com.amazonaws.codepipeline#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "PipelineNotFoundException" ->
          `PipelineNotFoundException
            (Json_deserializers.pipeline_not_found_exception_of_yojson tree path)
      | _, "StageNotFoundException" ->
          `StageNotFoundException (Json_deserializers.stage_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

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
  let error_to_string = function
    | `PipelineNotFoundException _ -> "com.amazonaws.codepipeline#PipelineNotFoundException"
    | `StageNotFoundException _ -> "com.amazonaws.codepipeline#StageNotFoundException"
    | `ValidationException _ -> "com.amazonaws.codepipeline#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "PipelineNotFoundException" ->
          `PipelineNotFoundException
            (Json_deserializers.pipeline_not_found_exception_of_yojson tree path)
      | _, "StageNotFoundException" ->
          `StageNotFoundException (Json_deserializers.stage_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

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
  let error_to_string = function
    | `ActionTypeNotFoundException _ -> "com.amazonaws.codepipeline#ActionTypeNotFoundException"
    | `ValidationException _ -> "com.amazonaws.codepipeline#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ActionTypeNotFoundException" ->
          `ActionTypeNotFoundException
            (Json_deserializers.action_type_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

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
  let error_to_string = function
    | `JobNotFoundException _ -> "com.amazonaws.codepipeline#JobNotFoundException"
    | `ValidationException _ -> "com.amazonaws.codepipeline#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "JobNotFoundException" ->
          `JobNotFoundException (Json_deserializers.job_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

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
  let error_to_string = function
    | `PipelineNotFoundException _ -> "com.amazonaws.codepipeline#PipelineNotFoundException"
    | `PipelineVersionNotFoundException _ ->
        "com.amazonaws.codepipeline#PipelineVersionNotFoundException"
    | `ValidationException _ -> "com.amazonaws.codepipeline#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "PipelineNotFoundException" ->
          `PipelineNotFoundException
            (Json_deserializers.pipeline_not_found_exception_of_yojson tree path)
      | _, "PipelineVersionNotFoundException" ->
          `PipelineVersionNotFoundException
            (Json_deserializers.pipeline_version_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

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
  let error_to_string = function
    | `PipelineExecutionNotFoundException _ ->
        "com.amazonaws.codepipeline#PipelineExecutionNotFoundException"
    | `PipelineNotFoundException _ -> "com.amazonaws.codepipeline#PipelineNotFoundException"
    | `ValidationException _ -> "com.amazonaws.codepipeline#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "PipelineExecutionNotFoundException" ->
          `PipelineExecutionNotFoundException
            (Json_deserializers.pipeline_execution_not_found_exception_of_yojson tree path)
      | _, "PipelineNotFoundException" ->
          `PipelineNotFoundException
            (Json_deserializers.pipeline_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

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
  let error_to_string = function
    | `PipelineNotFoundException _ -> "com.amazonaws.codepipeline#PipelineNotFoundException"
    | `ValidationException _ -> "com.amazonaws.codepipeline#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "PipelineNotFoundException" ->
          `PipelineNotFoundException
            (Json_deserializers.pipeline_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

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
  let error_to_string = function
    | `InvalidClientTokenException _ -> "com.amazonaws.codepipeline#InvalidClientTokenException"
    | `InvalidJobException _ -> "com.amazonaws.codepipeline#InvalidJobException"
    | `JobNotFoundException _ -> "com.amazonaws.codepipeline#JobNotFoundException"
    | `ValidationException _ -> "com.amazonaws.codepipeline#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidClientTokenException" ->
          `InvalidClientTokenException
            (Json_deserializers.invalid_client_token_exception_of_yojson tree path)
      | _, "InvalidJobException" ->
          `InvalidJobException (Json_deserializers.invalid_job_exception_of_yojson tree path)
      | _, "JobNotFoundException" ->
          `JobNotFoundException (Json_deserializers.job_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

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
  let error_to_string = function
    | `InvalidNextTokenException _ -> "com.amazonaws.codepipeline#InvalidNextTokenException"
    | `PipelineExecutionNotFoundException _ ->
        "com.amazonaws.codepipeline#PipelineExecutionNotFoundException"
    | `PipelineNotFoundException _ -> "com.amazonaws.codepipeline#PipelineNotFoundException"
    | `ValidationException _ -> "com.amazonaws.codepipeline#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "PipelineExecutionNotFoundException" ->
          `PipelineExecutionNotFoundException
            (Json_deserializers.pipeline_execution_not_found_exception_of_yojson tree path)
      | _, "PipelineNotFoundException" ->
          `PipelineNotFoundException
            (Json_deserializers.pipeline_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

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
  let error_to_string = function
    | `InvalidNextTokenException _ -> "com.amazonaws.codepipeline#InvalidNextTokenException"
    | `ValidationException _ -> "com.amazonaws.codepipeline#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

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
  let error_to_string = function
    | `ActionExecutionNotFoundException _ ->
        "com.amazonaws.codepipeline#ActionExecutionNotFoundException"
    | `InvalidNextTokenException _ -> "com.amazonaws.codepipeline#InvalidNextTokenException"
    | `PipelineNotFoundException _ -> "com.amazonaws.codepipeline#PipelineNotFoundException"
    | `ValidationException _ -> "com.amazonaws.codepipeline#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ActionExecutionNotFoundException" ->
          `ActionExecutionNotFoundException
            (Json_deserializers.action_execution_not_found_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "PipelineNotFoundException" ->
          `PipelineNotFoundException
            (Json_deserializers.pipeline_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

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
  let error_to_string = function
    | `InvalidNextTokenException _ -> "com.amazonaws.codepipeline#InvalidNextTokenException"
    | `PipelineNotFoundException _ -> "com.amazonaws.codepipeline#PipelineNotFoundException"
    | `ValidationException _ -> "com.amazonaws.codepipeline#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "PipelineNotFoundException" ->
          `PipelineNotFoundException
            (Json_deserializers.pipeline_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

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
  let error_to_string = function
    | `InvalidNextTokenException _ -> "com.amazonaws.codepipeline#InvalidNextTokenException"
    | `ValidationException _ -> "com.amazonaws.codepipeline#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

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
  let error_to_string = function
    | `InvalidNextTokenException _ -> "com.amazonaws.codepipeline#InvalidNextTokenException"
    | `PipelineExecutionNotFoundException _ ->
        "com.amazonaws.codepipeline#PipelineExecutionNotFoundException"
    | `PipelineNotFoundException _ -> "com.amazonaws.codepipeline#PipelineNotFoundException"
    | `ValidationException _ -> "com.amazonaws.codepipeline#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "PipelineExecutionNotFoundException" ->
          `PipelineExecutionNotFoundException
            (Json_deserializers.pipeline_execution_not_found_exception_of_yojson tree path)
      | _, "PipelineNotFoundException" ->
          `PipelineNotFoundException
            (Json_deserializers.pipeline_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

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
  let error_to_string = function
    | `InvalidNextTokenException _ -> "com.amazonaws.codepipeline#InvalidNextTokenException"
    | `ValidationException _ -> "com.amazonaws.codepipeline#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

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
  let error_to_string = function
    | `InvalidArnException _ -> "com.amazonaws.codepipeline#InvalidArnException"
    | `InvalidNextTokenException _ -> "com.amazonaws.codepipeline#InvalidNextTokenException"
    | `ResourceNotFoundException _ -> "com.amazonaws.codepipeline#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.codepipeline#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidArnException" ->
          `InvalidArnException (Json_deserializers.invalid_arn_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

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
  let error_to_string = function
    | `InvalidNextTokenException _ -> "com.amazonaws.codepipeline#InvalidNextTokenException"
    | `ValidationException _ -> "com.amazonaws.codepipeline#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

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
  let error_to_string = function
    | `ConcurrentPipelineExecutionsLimitExceededException _ ->
        "com.amazonaws.codepipeline#ConcurrentPipelineExecutionsLimitExceededException"
    | `ConditionNotOverridableException _ ->
        "com.amazonaws.codepipeline#ConditionNotOverridableException"
    | `ConflictException _ -> "com.amazonaws.codepipeline#ConflictException"
    | `NotLatestPipelineExecutionException _ ->
        "com.amazonaws.codepipeline#NotLatestPipelineExecutionException"
    | `PipelineNotFoundException _ -> "com.amazonaws.codepipeline#PipelineNotFoundException"
    | `StageNotFoundException _ -> "com.amazonaws.codepipeline#StageNotFoundException"
    | `ValidationException _ -> "com.amazonaws.codepipeline#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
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
      | _, "PipelineNotFoundException" ->
          `PipelineNotFoundException
            (Json_deserializers.pipeline_not_found_exception_of_yojson tree path)
      | _, "StageNotFoundException" ->
          `StageNotFoundException (Json_deserializers.stage_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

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
  let error_to_string = function
    | `ActionTypeNotFoundException _ -> "com.amazonaws.codepipeline#ActionTypeNotFoundException"
    | `ValidationException _ -> "com.amazonaws.codepipeline#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ActionTypeNotFoundException" ->
          `ActionTypeNotFoundException
            (Json_deserializers.action_type_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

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
  let error_to_string = function
    | `ActionTypeNotFoundException _ -> "com.amazonaws.codepipeline#ActionTypeNotFoundException"
    | `ValidationException _ -> "com.amazonaws.codepipeline#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ActionTypeNotFoundException" ->
          `ActionTypeNotFoundException
            (Json_deserializers.action_type_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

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
  let error_to_string = function
    | `ActionNotFoundException _ -> "com.amazonaws.codepipeline#ActionNotFoundException"
    | `ConcurrentPipelineExecutionsLimitExceededException _ ->
        "com.amazonaws.codepipeline#ConcurrentPipelineExecutionsLimitExceededException"
    | `PipelineNotFoundException _ -> "com.amazonaws.codepipeline#PipelineNotFoundException"
    | `StageNotFoundException _ -> "com.amazonaws.codepipeline#StageNotFoundException"
    | `ValidationException _ -> "com.amazonaws.codepipeline#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ActionNotFoundException" ->
          `ActionNotFoundException
            (Json_deserializers.action_not_found_exception_of_yojson tree path)
      | _, "ConcurrentPipelineExecutionsLimitExceededException" ->
          `ConcurrentPipelineExecutionsLimitExceededException
            (Json_deserializers.concurrent_pipeline_executions_limit_exceeded_exception_of_yojson
               tree path)
      | _, "PipelineNotFoundException" ->
          `PipelineNotFoundException
            (Json_deserializers.pipeline_not_found_exception_of_yojson tree path)
      | _, "StageNotFoundException" ->
          `StageNotFoundException (Json_deserializers.stage_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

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
  let error_to_string = function
    | `ActionNotFoundException _ -> "com.amazonaws.codepipeline#ActionNotFoundException"
    | `ApprovalAlreadyCompletedException _ ->
        "com.amazonaws.codepipeline#ApprovalAlreadyCompletedException"
    | `InvalidApprovalTokenException _ -> "com.amazonaws.codepipeline#InvalidApprovalTokenException"
    | `PipelineNotFoundException _ -> "com.amazonaws.codepipeline#PipelineNotFoundException"
    | `StageNotFoundException _ -> "com.amazonaws.codepipeline#StageNotFoundException"
    | `ValidationException _ -> "com.amazonaws.codepipeline#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ActionNotFoundException" ->
          `ActionNotFoundException
            (Json_deserializers.action_not_found_exception_of_yojson tree path)
      | _, "ApprovalAlreadyCompletedException" ->
          `ApprovalAlreadyCompletedException
            (Json_deserializers.approval_already_completed_exception_of_yojson tree path)
      | _, "InvalidApprovalTokenException" ->
          `InvalidApprovalTokenException
            (Json_deserializers.invalid_approval_token_exception_of_yojson tree path)
      | _, "PipelineNotFoundException" ->
          `PipelineNotFoundException
            (Json_deserializers.pipeline_not_found_exception_of_yojson tree path)
      | _, "StageNotFoundException" ->
          `StageNotFoundException (Json_deserializers.stage_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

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
  let error_to_string = function
    | `InvalidJobStateException _ -> "com.amazonaws.codepipeline#InvalidJobStateException"
    | `JobNotFoundException _ -> "com.amazonaws.codepipeline#JobNotFoundException"
    | `ValidationException _ -> "com.amazonaws.codepipeline#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidJobStateException" ->
          `InvalidJobStateException
            (Json_deserializers.invalid_job_state_exception_of_yojson tree path)
      | _, "JobNotFoundException" ->
          `JobNotFoundException (Json_deserializers.job_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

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
  let error_to_string = function
    | `InvalidJobStateException _ -> "com.amazonaws.codepipeline#InvalidJobStateException"
    | `JobNotFoundException _ -> "com.amazonaws.codepipeline#JobNotFoundException"
    | `OutputVariablesSizeExceededException _ ->
        "com.amazonaws.codepipeline#OutputVariablesSizeExceededException"
    | `ValidationException _ -> "com.amazonaws.codepipeline#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidJobStateException" ->
          `InvalidJobStateException
            (Json_deserializers.invalid_job_state_exception_of_yojson tree path)
      | _, "JobNotFoundException" ->
          `JobNotFoundException (Json_deserializers.job_not_found_exception_of_yojson tree path)
      | _, "OutputVariablesSizeExceededException" ->
          `OutputVariablesSizeExceededException
            (Json_deserializers.output_variables_size_exceeded_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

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
  let error_to_string = function
    | `InvalidClientTokenException _ -> "com.amazonaws.codepipeline#InvalidClientTokenException"
    | `InvalidJobStateException _ -> "com.amazonaws.codepipeline#InvalidJobStateException"
    | `JobNotFoundException _ -> "com.amazonaws.codepipeline#JobNotFoundException"
    | `ValidationException _ -> "com.amazonaws.codepipeline#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidClientTokenException" ->
          `InvalidClientTokenException
            (Json_deserializers.invalid_client_token_exception_of_yojson tree path)
      | _, "InvalidJobStateException" ->
          `InvalidJobStateException
            (Json_deserializers.invalid_job_state_exception_of_yojson tree path)
      | _, "JobNotFoundException" ->
          `JobNotFoundException (Json_deserializers.job_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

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
  let error_to_string = function
    | `InvalidClientTokenException _ -> "com.amazonaws.codepipeline#InvalidClientTokenException"
    | `InvalidJobStateException _ -> "com.amazonaws.codepipeline#InvalidJobStateException"
    | `JobNotFoundException _ -> "com.amazonaws.codepipeline#JobNotFoundException"
    | `ValidationException _ -> "com.amazonaws.codepipeline#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidClientTokenException" ->
          `InvalidClientTokenException
            (Json_deserializers.invalid_client_token_exception_of_yojson tree path)
      | _, "InvalidJobStateException" ->
          `InvalidJobStateException
            (Json_deserializers.invalid_job_state_exception_of_yojson tree path)
      | _, "JobNotFoundException" ->
          `JobNotFoundException (Json_deserializers.job_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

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
  let error_to_string = function
    | `ConcurrentModificationException _ ->
        "com.amazonaws.codepipeline#ConcurrentModificationException"
    | `InvalidTagsException _ -> "com.amazonaws.codepipeline#InvalidTagsException"
    | `InvalidWebhookAuthenticationParametersException _ ->
        "com.amazonaws.codepipeline#InvalidWebhookAuthenticationParametersException"
    | `InvalidWebhookFilterPatternException _ ->
        "com.amazonaws.codepipeline#InvalidWebhookFilterPatternException"
    | `LimitExceededException _ -> "com.amazonaws.codepipeline#LimitExceededException"
    | `PipelineNotFoundException _ -> "com.amazonaws.codepipeline#PipelineNotFoundException"
    | `TooManyTagsException _ -> "com.amazonaws.codepipeline#TooManyTagsException"
    | `ValidationException _ -> "com.amazonaws.codepipeline#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InvalidTagsException" ->
          `InvalidTagsException (Json_deserializers.invalid_tags_exception_of_yojson tree path)
      | _, "InvalidWebhookAuthenticationParametersException" ->
          `InvalidWebhookAuthenticationParametersException
            (Json_deserializers.invalid_webhook_authentication_parameters_exception_of_yojson tree
               path)
      | _, "InvalidWebhookFilterPatternException" ->
          `InvalidWebhookFilterPatternException
            (Json_deserializers.invalid_webhook_filter_pattern_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "PipelineNotFoundException" ->
          `PipelineNotFoundException
            (Json_deserializers.pipeline_not_found_exception_of_yojson tree path)
      | _, "TooManyTagsException" ->
          `TooManyTagsException (Json_deserializers.too_many_tags_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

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
  let error_to_string = function
    | `ValidationException _ -> "com.amazonaws.codepipeline#ValidationException"
    | `WebhookNotFoundException _ -> "com.amazonaws.codepipeline#WebhookNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _, "WebhookNotFoundException" ->
          `WebhookNotFoundException
            (Json_deserializers.webhook_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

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
  let error_to_string = function
    | `ConcurrentPipelineExecutionsLimitExceededException _ ->
        "com.amazonaws.codepipeline#ConcurrentPipelineExecutionsLimitExceededException"
    | `ConflictException _ -> "com.amazonaws.codepipeline#ConflictException"
    | `NotLatestPipelineExecutionException _ ->
        "com.amazonaws.codepipeline#NotLatestPipelineExecutionException"
    | `PipelineNotFoundException _ -> "com.amazonaws.codepipeline#PipelineNotFoundException"
    | `StageNotFoundException _ -> "com.amazonaws.codepipeline#StageNotFoundException"
    | `StageNotRetryableException _ -> "com.amazonaws.codepipeline#StageNotRetryableException"
    | `ValidationException _ -> "com.amazonaws.codepipeline#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentPipelineExecutionsLimitExceededException" ->
          `ConcurrentPipelineExecutionsLimitExceededException
            (Json_deserializers.concurrent_pipeline_executions_limit_exceeded_exception_of_yojson
               tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "NotLatestPipelineExecutionException" ->
          `NotLatestPipelineExecutionException
            (Json_deserializers.not_latest_pipeline_execution_exception_of_yojson tree path)
      | _, "PipelineNotFoundException" ->
          `PipelineNotFoundException
            (Json_deserializers.pipeline_not_found_exception_of_yojson tree path)
      | _, "StageNotFoundException" ->
          `StageNotFoundException (Json_deserializers.stage_not_found_exception_of_yojson tree path)
      | _, "StageNotRetryableException" ->
          `StageNotRetryableException
            (Json_deserializers.stage_not_retryable_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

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
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.codepipeline#ConflictException"
    | `PipelineExecutionNotFoundException _ ->
        "com.amazonaws.codepipeline#PipelineExecutionNotFoundException"
    | `PipelineExecutionOutdatedException _ ->
        "com.amazonaws.codepipeline#PipelineExecutionOutdatedException"
    | `PipelineNotFoundException _ -> "com.amazonaws.codepipeline#PipelineNotFoundException"
    | `StageNotFoundException _ -> "com.amazonaws.codepipeline#StageNotFoundException"
    | `UnableToRollbackStageException _ ->
        "com.amazonaws.codepipeline#UnableToRollbackStageException"
    | `ValidationException _ -> "com.amazonaws.codepipeline#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "PipelineExecutionNotFoundException" ->
          `PipelineExecutionNotFoundException
            (Json_deserializers.pipeline_execution_not_found_exception_of_yojson tree path)
      | _, "PipelineExecutionOutdatedException" ->
          `PipelineExecutionOutdatedException
            (Json_deserializers.pipeline_execution_outdated_exception_of_yojson tree path)
      | _, "PipelineNotFoundException" ->
          `PipelineNotFoundException
            (Json_deserializers.pipeline_not_found_exception_of_yojson tree path)
      | _, "StageNotFoundException" ->
          `StageNotFoundException (Json_deserializers.stage_not_found_exception_of_yojson tree path)
      | _, "UnableToRollbackStageException" ->
          `UnableToRollbackStageException
            (Json_deserializers.unable_to_rollback_stage_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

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
  let error_to_string = function
    | `ConcurrentPipelineExecutionsLimitExceededException _ ->
        "com.amazonaws.codepipeline#ConcurrentPipelineExecutionsLimitExceededException"
    | `ConflictException _ -> "com.amazonaws.codepipeline#ConflictException"
    | `PipelineNotFoundException _ -> "com.amazonaws.codepipeline#PipelineNotFoundException"
    | `ValidationException _ -> "com.amazonaws.codepipeline#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentPipelineExecutionsLimitExceededException" ->
          `ConcurrentPipelineExecutionsLimitExceededException
            (Json_deserializers.concurrent_pipeline_executions_limit_exceeded_exception_of_yojson
               tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "PipelineNotFoundException" ->
          `PipelineNotFoundException
            (Json_deserializers.pipeline_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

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
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.codepipeline#ConflictException"
    | `DuplicatedStopRequestException _ ->
        "com.amazonaws.codepipeline#DuplicatedStopRequestException"
    | `PipelineExecutionNotStoppableException _ ->
        "com.amazonaws.codepipeline#PipelineExecutionNotStoppableException"
    | `PipelineNotFoundException _ -> "com.amazonaws.codepipeline#PipelineNotFoundException"
    | `ValidationException _ -> "com.amazonaws.codepipeline#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "DuplicatedStopRequestException" ->
          `DuplicatedStopRequestException
            (Json_deserializers.duplicated_stop_request_exception_of_yojson tree path)
      | _, "PipelineExecutionNotStoppableException" ->
          `PipelineExecutionNotStoppableException
            (Json_deserializers.pipeline_execution_not_stoppable_exception_of_yojson tree path)
      | _, "PipelineNotFoundException" ->
          `PipelineNotFoundException
            (Json_deserializers.pipeline_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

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
  let error_to_string = function
    | `ConcurrentModificationException _ ->
        "com.amazonaws.codepipeline#ConcurrentModificationException"
    | `InvalidArnException _ -> "com.amazonaws.codepipeline#InvalidArnException"
    | `InvalidTagsException _ -> "com.amazonaws.codepipeline#InvalidTagsException"
    | `ResourceNotFoundException _ -> "com.amazonaws.codepipeline#ResourceNotFoundException"
    | `TooManyTagsException _ -> "com.amazonaws.codepipeline#TooManyTagsException"
    | `ValidationException _ -> "com.amazonaws.codepipeline#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InvalidArnException" ->
          `InvalidArnException (Json_deserializers.invalid_arn_exception_of_yojson tree path)
      | _, "InvalidTagsException" ->
          `InvalidTagsException (Json_deserializers.invalid_tags_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "TooManyTagsException" ->
          `TooManyTagsException (Json_deserializers.too_many_tags_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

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
  let error_to_string = function
    | `ConcurrentModificationException _ ->
        "com.amazonaws.codepipeline#ConcurrentModificationException"
    | `InvalidArnException _ -> "com.amazonaws.codepipeline#InvalidArnException"
    | `InvalidTagsException _ -> "com.amazonaws.codepipeline#InvalidTagsException"
    | `ResourceNotFoundException _ -> "com.amazonaws.codepipeline#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.codepipeline#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InvalidArnException" ->
          `InvalidArnException (Json_deserializers.invalid_arn_exception_of_yojson tree path)
      | _, "InvalidTagsException" ->
          `InvalidTagsException (Json_deserializers.invalid_tags_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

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
  let error_to_string = function
    | `ActionTypeNotFoundException _ -> "com.amazonaws.codepipeline#ActionTypeNotFoundException"
    | `RequestFailedException _ -> "com.amazonaws.codepipeline#RequestFailedException"
    | `ValidationException _ -> "com.amazonaws.codepipeline#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ActionTypeNotFoundException" ->
          `ActionTypeNotFoundException
            (Json_deserializers.action_type_not_found_exception_of_yojson tree path)
      | _, "RequestFailedException" ->
          `RequestFailedException (Json_deserializers.request_failed_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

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
  let error_to_string = function
    | `InvalidActionDeclarationException _ ->
        "com.amazonaws.codepipeline#InvalidActionDeclarationException"
    | `InvalidBlockerDeclarationException _ ->
        "com.amazonaws.codepipeline#InvalidBlockerDeclarationException"
    | `InvalidStageDeclarationException _ ->
        "com.amazonaws.codepipeline#InvalidStageDeclarationException"
    | `InvalidStructureException _ -> "com.amazonaws.codepipeline#InvalidStructureException"
    | `LimitExceededException _ -> "com.amazonaws.codepipeline#LimitExceededException"
    | `ValidationException _ -> "com.amazonaws.codepipeline#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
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
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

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
