open Types
open Service_metadata

module CreateActivity = struct
  let error_to_string = function
    | `ActivityAlreadyExists _ -> "com.amazonaws.sfn#ActivityAlreadyExists"
    | `ActivityLimitExceeded _ -> "com.amazonaws.sfn#ActivityLimitExceeded"
    | `InvalidEncryptionConfiguration _ -> "com.amazonaws.sfn#InvalidEncryptionConfiguration"
    | `InvalidName _ -> "com.amazonaws.sfn#InvalidName"
    | `KmsAccessDeniedException _ -> "com.amazonaws.sfn#KmsAccessDeniedException"
    | `KmsThrottlingException _ -> "com.amazonaws.sfn#KmsThrottlingException"
    | `TooManyTags _ -> "com.amazonaws.sfn#TooManyTags"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ActivityAlreadyExists" ->
          `ActivityAlreadyExists (Json_deserializers.activity_already_exists_of_yojson tree path)
      | _, "ActivityLimitExceeded" ->
          `ActivityLimitExceeded (Json_deserializers.activity_limit_exceeded_of_yojson tree path)
      | _, "InvalidEncryptionConfiguration" ->
          `InvalidEncryptionConfiguration
            (Json_deserializers.invalid_encryption_configuration_of_yojson tree path)
      | _, "InvalidName" -> `InvalidName (Json_deserializers.invalid_name_of_yojson tree path)
      | _, "KmsAccessDeniedException" ->
          `KmsAccessDeniedException
            (Json_deserializers.kms_access_denied_exception_of_yojson tree path)
      | _, "KmsThrottlingException" ->
          `KmsThrottlingException (Json_deserializers.kms_throttling_exception_of_yojson tree path)
      | _, "TooManyTags" -> `TooManyTags (Json_deserializers.too_many_tags_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_activity_input) -> [])
      ~input_serializer:(fun (request : create_activity_input) ->
        Json_serializers.create_activity_input_to_yojson request)
      ~shape_name:"AWSStepFunctions.CreateActivity" ~service
      ~output_deserializer:Json_deserializers.create_activity_output_of_yojson ~error_deserializer

  let request context (request : create_activity_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_activity_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateStateMachine = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.sfn#ConflictException"
    | `InvalidArn _ -> "com.amazonaws.sfn#InvalidArn"
    | `InvalidDefinition _ -> "com.amazonaws.sfn#InvalidDefinition"
    | `InvalidEncryptionConfiguration _ -> "com.amazonaws.sfn#InvalidEncryptionConfiguration"
    | `InvalidLoggingConfiguration _ -> "com.amazonaws.sfn#InvalidLoggingConfiguration"
    | `InvalidName _ -> "com.amazonaws.sfn#InvalidName"
    | `InvalidTracingConfiguration _ -> "com.amazonaws.sfn#InvalidTracingConfiguration"
    | `KmsAccessDeniedException _ -> "com.amazonaws.sfn#KmsAccessDeniedException"
    | `KmsThrottlingException _ -> "com.amazonaws.sfn#KmsThrottlingException"
    | `StateMachineAlreadyExists _ -> "com.amazonaws.sfn#StateMachineAlreadyExists"
    | `StateMachineDeleting _ -> "com.amazonaws.sfn#StateMachineDeleting"
    | `StateMachineLimitExceeded _ -> "com.amazonaws.sfn#StateMachineLimitExceeded"
    | `StateMachineTypeNotSupported _ -> "com.amazonaws.sfn#StateMachineTypeNotSupported"
    | `TooManyTags _ -> "com.amazonaws.sfn#TooManyTags"
    | `ValidationException _ -> "com.amazonaws.sfn#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InvalidArn" -> `InvalidArn (Json_deserializers.invalid_arn_of_yojson tree path)
      | _, "InvalidDefinition" ->
          `InvalidDefinition (Json_deserializers.invalid_definition_of_yojson tree path)
      | _, "InvalidEncryptionConfiguration" ->
          `InvalidEncryptionConfiguration
            (Json_deserializers.invalid_encryption_configuration_of_yojson tree path)
      | _, "InvalidLoggingConfiguration" ->
          `InvalidLoggingConfiguration
            (Json_deserializers.invalid_logging_configuration_of_yojson tree path)
      | _, "InvalidName" -> `InvalidName (Json_deserializers.invalid_name_of_yojson tree path)
      | _, "InvalidTracingConfiguration" ->
          `InvalidTracingConfiguration
            (Json_deserializers.invalid_tracing_configuration_of_yojson tree path)
      | _, "KmsAccessDeniedException" ->
          `KmsAccessDeniedException
            (Json_deserializers.kms_access_denied_exception_of_yojson tree path)
      | _, "KmsThrottlingException" ->
          `KmsThrottlingException (Json_deserializers.kms_throttling_exception_of_yojson tree path)
      | _, "StateMachineAlreadyExists" ->
          `StateMachineAlreadyExists
            (Json_deserializers.state_machine_already_exists_of_yojson tree path)
      | _, "StateMachineDeleting" ->
          `StateMachineDeleting (Json_deserializers.state_machine_deleting_of_yojson tree path)
      | _, "StateMachineLimitExceeded" ->
          `StateMachineLimitExceeded
            (Json_deserializers.state_machine_limit_exceeded_of_yojson tree path)
      | _, "StateMachineTypeNotSupported" ->
          `StateMachineTypeNotSupported
            (Json_deserializers.state_machine_type_not_supported_of_yojson tree path)
      | _, "TooManyTags" -> `TooManyTags (Json_deserializers.too_many_tags_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_state_machine_input) -> [])
      ~input_serializer:(fun (request : create_state_machine_input) ->
        Json_serializers.create_state_machine_input_to_yojson request)
      ~shape_name:"AWSStepFunctions.CreateStateMachine" ~service
      ~output_deserializer:Json_deserializers.create_state_machine_output_of_yojson
      ~error_deserializer

  let request context (request : create_state_machine_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_state_machine_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateStateMachineAlias = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.sfn#ConflictException"
    | `InvalidArn _ -> "com.amazonaws.sfn#InvalidArn"
    | `InvalidName _ -> "com.amazonaws.sfn#InvalidName"
    | `ResourceNotFound _ -> "com.amazonaws.sfn#ResourceNotFound"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.sfn#ServiceQuotaExceededException"
    | `StateMachineDeleting _ -> "com.amazonaws.sfn#StateMachineDeleting"
    | `ValidationException _ -> "com.amazonaws.sfn#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InvalidArn" -> `InvalidArn (Json_deserializers.invalid_arn_of_yojson tree path)
      | _, "InvalidName" -> `InvalidName (Json_deserializers.invalid_name_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "StateMachineDeleting" ->
          `StateMachineDeleting (Json_deserializers.state_machine_deleting_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_state_machine_alias_input) -> [])
      ~input_serializer:(fun (request : create_state_machine_alias_input) ->
        Json_serializers.create_state_machine_alias_input_to_yojson request)
      ~shape_name:"AWSStepFunctions.CreateStateMachineAlias" ~service
      ~output_deserializer:Json_deserializers.create_state_machine_alias_output_of_yojson
      ~error_deserializer

  let request context (request : create_state_machine_alias_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_state_machine_alias_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteActivity = struct
  let error_to_string = function
    | `InvalidArn _ -> "com.amazonaws.sfn#InvalidArn"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidArn" -> `InvalidArn (Json_deserializers.invalid_arn_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_activity_input) -> [])
      ~input_serializer:(fun (request : delete_activity_input) ->
        Json_serializers.delete_activity_input_to_yojson request)
      ~shape_name:"AWSStepFunctions.DeleteActivity" ~service
      ~output_deserializer:Json_deserializers.delete_activity_output_of_yojson ~error_deserializer

  let request context (request : delete_activity_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_activity_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteStateMachine = struct
  let error_to_string = function
    | `InvalidArn _ -> "com.amazonaws.sfn#InvalidArn"
    | `ValidationException _ -> "com.amazonaws.sfn#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidArn" -> `InvalidArn (Json_deserializers.invalid_arn_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_state_machine_input) -> [])
      ~input_serializer:(fun (request : delete_state_machine_input) ->
        Json_serializers.delete_state_machine_input_to_yojson request)
      ~shape_name:"AWSStepFunctions.DeleteStateMachine" ~service
      ~output_deserializer:Json_deserializers.delete_state_machine_output_of_yojson
      ~error_deserializer

  let request context (request : delete_state_machine_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_state_machine_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteStateMachineAlias = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.sfn#ConflictException"
    | `InvalidArn _ -> "com.amazonaws.sfn#InvalidArn"
    | `ResourceNotFound _ -> "com.amazonaws.sfn#ResourceNotFound"
    | `ValidationException _ -> "com.amazonaws.sfn#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InvalidArn" -> `InvalidArn (Json_deserializers.invalid_arn_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_state_machine_alias_input) -> [])
      ~input_serializer:(fun (request : delete_state_machine_alias_input) ->
        Json_serializers.delete_state_machine_alias_input_to_yojson request)
      ~shape_name:"AWSStepFunctions.DeleteStateMachineAlias" ~service
      ~output_deserializer:Json_deserializers.delete_state_machine_alias_output_of_yojson
      ~error_deserializer

  let request context (request : delete_state_machine_alias_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_state_machine_alias_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteStateMachineVersion = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.sfn#ConflictException"
    | `InvalidArn _ -> "com.amazonaws.sfn#InvalidArn"
    | `ValidationException _ -> "com.amazonaws.sfn#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InvalidArn" -> `InvalidArn (Json_deserializers.invalid_arn_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_state_machine_version_input) -> [])
      ~input_serializer:(fun (request : delete_state_machine_version_input) ->
        Json_serializers.delete_state_machine_version_input_to_yojson request)
      ~shape_name:"AWSStepFunctions.DeleteStateMachineVersion" ~service
      ~output_deserializer:Json_deserializers.delete_state_machine_version_output_of_yojson
      ~error_deserializer

  let request context (request : delete_state_machine_version_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_state_machine_version_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeActivity = struct
  let error_to_string = function
    | `ActivityDoesNotExist _ -> "com.amazonaws.sfn#ActivityDoesNotExist"
    | `InvalidArn _ -> "com.amazonaws.sfn#InvalidArn"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ActivityDoesNotExist" ->
          `ActivityDoesNotExist (Json_deserializers.activity_does_not_exist_of_yojson tree path)
      | _, "InvalidArn" -> `InvalidArn (Json_deserializers.invalid_arn_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_activity_input) -> [])
      ~input_serializer:(fun (request : describe_activity_input) ->
        Json_serializers.describe_activity_input_to_yojson request)
      ~shape_name:"AWSStepFunctions.DescribeActivity" ~service
      ~output_deserializer:Json_deserializers.describe_activity_output_of_yojson ~error_deserializer

  let request context (request : describe_activity_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_activity_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeExecution = struct
  let error_to_string = function
    | `ExecutionDoesNotExist _ -> "com.amazonaws.sfn#ExecutionDoesNotExist"
    | `InvalidArn _ -> "com.amazonaws.sfn#InvalidArn"
    | `KmsAccessDeniedException _ -> "com.amazonaws.sfn#KmsAccessDeniedException"
    | `KmsInvalidStateException _ -> "com.amazonaws.sfn#KmsInvalidStateException"
    | `KmsThrottlingException _ -> "com.amazonaws.sfn#KmsThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ExecutionDoesNotExist" ->
          `ExecutionDoesNotExist (Json_deserializers.execution_does_not_exist_of_yojson tree path)
      | _, "InvalidArn" -> `InvalidArn (Json_deserializers.invalid_arn_of_yojson tree path)
      | _, "KmsAccessDeniedException" ->
          `KmsAccessDeniedException
            (Json_deserializers.kms_access_denied_exception_of_yojson tree path)
      | _, "KmsInvalidStateException" ->
          `KmsInvalidStateException
            (Json_deserializers.kms_invalid_state_exception_of_yojson tree path)
      | _, "KmsThrottlingException" ->
          `KmsThrottlingException (Json_deserializers.kms_throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_execution_input) -> [])
      ~input_serializer:(fun (request : describe_execution_input) ->
        Json_serializers.describe_execution_input_to_yojson request)
      ~shape_name:"AWSStepFunctions.DescribeExecution" ~service
      ~output_deserializer:Json_deserializers.describe_execution_output_of_yojson
      ~error_deserializer

  let request context (request : describe_execution_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_execution_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeMapRun = struct
  let error_to_string = function
    | `InvalidArn _ -> "com.amazonaws.sfn#InvalidArn"
    | `ResourceNotFound _ -> "com.amazonaws.sfn#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidArn" -> `InvalidArn (Json_deserializers.invalid_arn_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_map_run_input) -> [])
      ~input_serializer:(fun (request : describe_map_run_input) ->
        Json_serializers.describe_map_run_input_to_yojson request)
      ~shape_name:"AWSStepFunctions.DescribeMapRun" ~service
      ~output_deserializer:Json_deserializers.describe_map_run_output_of_yojson ~error_deserializer

  let request context (request : describe_map_run_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_map_run_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeStateMachine = struct
  let error_to_string = function
    | `InvalidArn _ -> "com.amazonaws.sfn#InvalidArn"
    | `KmsAccessDeniedException _ -> "com.amazonaws.sfn#KmsAccessDeniedException"
    | `KmsInvalidStateException _ -> "com.amazonaws.sfn#KmsInvalidStateException"
    | `KmsThrottlingException _ -> "com.amazonaws.sfn#KmsThrottlingException"
    | `StateMachineDoesNotExist _ -> "com.amazonaws.sfn#StateMachineDoesNotExist"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidArn" -> `InvalidArn (Json_deserializers.invalid_arn_of_yojson tree path)
      | _, "KmsAccessDeniedException" ->
          `KmsAccessDeniedException
            (Json_deserializers.kms_access_denied_exception_of_yojson tree path)
      | _, "KmsInvalidStateException" ->
          `KmsInvalidStateException
            (Json_deserializers.kms_invalid_state_exception_of_yojson tree path)
      | _, "KmsThrottlingException" ->
          `KmsThrottlingException (Json_deserializers.kms_throttling_exception_of_yojson tree path)
      | _, "StateMachineDoesNotExist" ->
          `StateMachineDoesNotExist
            (Json_deserializers.state_machine_does_not_exist_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_state_machine_input) -> [])
      ~input_serializer:(fun (request : describe_state_machine_input) ->
        Json_serializers.describe_state_machine_input_to_yojson request)
      ~shape_name:"AWSStepFunctions.DescribeStateMachine" ~service
      ~output_deserializer:Json_deserializers.describe_state_machine_output_of_yojson
      ~error_deserializer

  let request context (request : describe_state_machine_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_state_machine_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeStateMachineAlias = struct
  let error_to_string = function
    | `InvalidArn _ -> "com.amazonaws.sfn#InvalidArn"
    | `ResourceNotFound _ -> "com.amazonaws.sfn#ResourceNotFound"
    | `ValidationException _ -> "com.amazonaws.sfn#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidArn" -> `InvalidArn (Json_deserializers.invalid_arn_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_state_machine_alias_input) -> [])
      ~input_serializer:(fun (request : describe_state_machine_alias_input) ->
        Json_serializers.describe_state_machine_alias_input_to_yojson request)
      ~shape_name:"AWSStepFunctions.DescribeStateMachineAlias" ~service
      ~output_deserializer:Json_deserializers.describe_state_machine_alias_output_of_yojson
      ~error_deserializer

  let request context (request : describe_state_machine_alias_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_state_machine_alias_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeStateMachineForExecution = struct
  let error_to_string = function
    | `ExecutionDoesNotExist _ -> "com.amazonaws.sfn#ExecutionDoesNotExist"
    | `InvalidArn _ -> "com.amazonaws.sfn#InvalidArn"
    | `KmsAccessDeniedException _ -> "com.amazonaws.sfn#KmsAccessDeniedException"
    | `KmsInvalidStateException _ -> "com.amazonaws.sfn#KmsInvalidStateException"
    | `KmsThrottlingException _ -> "com.amazonaws.sfn#KmsThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ExecutionDoesNotExist" ->
          `ExecutionDoesNotExist (Json_deserializers.execution_does_not_exist_of_yojson tree path)
      | _, "InvalidArn" -> `InvalidArn (Json_deserializers.invalid_arn_of_yojson tree path)
      | _, "KmsAccessDeniedException" ->
          `KmsAccessDeniedException
            (Json_deserializers.kms_access_denied_exception_of_yojson tree path)
      | _, "KmsInvalidStateException" ->
          `KmsInvalidStateException
            (Json_deserializers.kms_invalid_state_exception_of_yojson tree path)
      | _, "KmsThrottlingException" ->
          `KmsThrottlingException (Json_deserializers.kms_throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_state_machine_for_execution_input) -> [])
      ~input_serializer:(fun (request : describe_state_machine_for_execution_input) ->
        Json_serializers.describe_state_machine_for_execution_input_to_yojson request)
      ~shape_name:"AWSStepFunctions.DescribeStateMachineForExecution" ~service
      ~output_deserializer:Json_deserializers.describe_state_machine_for_execution_output_of_yojson
      ~error_deserializer

  let request context (request : describe_state_machine_for_execution_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_state_machine_for_execution_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetActivityTask = struct
  let error_to_string = function
    | `ActivityDoesNotExist _ -> "com.amazonaws.sfn#ActivityDoesNotExist"
    | `ActivityWorkerLimitExceeded _ -> "com.amazonaws.sfn#ActivityWorkerLimitExceeded"
    | `InvalidArn _ -> "com.amazonaws.sfn#InvalidArn"
    | `KmsAccessDeniedException _ -> "com.amazonaws.sfn#KmsAccessDeniedException"
    | `KmsInvalidStateException _ -> "com.amazonaws.sfn#KmsInvalidStateException"
    | `KmsThrottlingException _ -> "com.amazonaws.sfn#KmsThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ActivityDoesNotExist" ->
          `ActivityDoesNotExist (Json_deserializers.activity_does_not_exist_of_yojson tree path)
      | _, "ActivityWorkerLimitExceeded" ->
          `ActivityWorkerLimitExceeded
            (Json_deserializers.activity_worker_limit_exceeded_of_yojson tree path)
      | _, "InvalidArn" -> `InvalidArn (Json_deserializers.invalid_arn_of_yojson tree path)
      | _, "KmsAccessDeniedException" ->
          `KmsAccessDeniedException
            (Json_deserializers.kms_access_denied_exception_of_yojson tree path)
      | _, "KmsInvalidStateException" ->
          `KmsInvalidStateException
            (Json_deserializers.kms_invalid_state_exception_of_yojson tree path)
      | _, "KmsThrottlingException" ->
          `KmsThrottlingException (Json_deserializers.kms_throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_activity_task_input) -> [])
      ~input_serializer:(fun (request : get_activity_task_input) ->
        Json_serializers.get_activity_task_input_to_yojson request)
      ~shape_name:"AWSStepFunctions.GetActivityTask" ~service
      ~output_deserializer:Json_deserializers.get_activity_task_output_of_yojson ~error_deserializer

  let request context (request : get_activity_task_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_activity_task_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetExecutionHistory = struct
  let error_to_string = function
    | `ExecutionDoesNotExist _ -> "com.amazonaws.sfn#ExecutionDoesNotExist"
    | `InvalidArn _ -> "com.amazonaws.sfn#InvalidArn"
    | `InvalidToken _ -> "com.amazonaws.sfn#InvalidToken"
    | `KmsAccessDeniedException _ -> "com.amazonaws.sfn#KmsAccessDeniedException"
    | `KmsInvalidStateException _ -> "com.amazonaws.sfn#KmsInvalidStateException"
    | `KmsThrottlingException _ -> "com.amazonaws.sfn#KmsThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ExecutionDoesNotExist" ->
          `ExecutionDoesNotExist (Json_deserializers.execution_does_not_exist_of_yojson tree path)
      | _, "InvalidArn" -> `InvalidArn (Json_deserializers.invalid_arn_of_yojson tree path)
      | _, "InvalidToken" -> `InvalidToken (Json_deserializers.invalid_token_of_yojson tree path)
      | _, "KmsAccessDeniedException" ->
          `KmsAccessDeniedException
            (Json_deserializers.kms_access_denied_exception_of_yojson tree path)
      | _, "KmsInvalidStateException" ->
          `KmsInvalidStateException
            (Json_deserializers.kms_invalid_state_exception_of_yojson tree path)
      | _, "KmsThrottlingException" ->
          `KmsThrottlingException (Json_deserializers.kms_throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_execution_history_input) -> [])
      ~input_serializer:(fun (request : get_execution_history_input) ->
        Json_serializers.get_execution_history_input_to_yojson request)
      ~shape_name:"AWSStepFunctions.GetExecutionHistory" ~service
      ~output_deserializer:Json_deserializers.get_execution_history_output_of_yojson
      ~error_deserializer

  let request context (request : get_execution_history_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_execution_history_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_execution_history_input) (output : get_execution_history_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_execution_history_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : get_execution_history_output) =
    match Some output.events with Some items -> items | None -> []
end

module ListActivities = struct
  let error_to_string = function
    | `InvalidToken _ -> "com.amazonaws.sfn#InvalidToken"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidToken" -> `InvalidToken (Json_deserializers.invalid_token_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_activities_input) -> [])
      ~input_serializer:(fun (request : list_activities_input) ->
        Json_serializers.list_activities_input_to_yojson request)
      ~shape_name:"AWSStepFunctions.ListActivities" ~service
      ~output_deserializer:Json_deserializers.list_activities_output_of_yojson ~error_deserializer

  let request context (request : list_activities_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_activities_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_activities_input) (output : list_activities_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_activities_input) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_activities_output) =
    match Some output.activities with Some items -> items | None -> []
end

module ListExecutions = struct
  let error_to_string = function
    | `InvalidArn _ -> "com.amazonaws.sfn#InvalidArn"
    | `InvalidToken _ -> "com.amazonaws.sfn#InvalidToken"
    | `ResourceNotFound _ -> "com.amazonaws.sfn#ResourceNotFound"
    | `StateMachineDoesNotExist _ -> "com.amazonaws.sfn#StateMachineDoesNotExist"
    | `StateMachineTypeNotSupported _ -> "com.amazonaws.sfn#StateMachineTypeNotSupported"
    | `ValidationException _ -> "com.amazonaws.sfn#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidArn" -> `InvalidArn (Json_deserializers.invalid_arn_of_yojson tree path)
      | _, "InvalidToken" -> `InvalidToken (Json_deserializers.invalid_token_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _, "StateMachineDoesNotExist" ->
          `StateMachineDoesNotExist
            (Json_deserializers.state_machine_does_not_exist_of_yojson tree path)
      | _, "StateMachineTypeNotSupported" ->
          `StateMachineTypeNotSupported
            (Json_deserializers.state_machine_type_not_supported_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_executions_input) -> [])
      ~input_serializer:(fun (request : list_executions_input) ->
        Json_serializers.list_executions_input_to_yojson request)
      ~shape_name:"AWSStepFunctions.ListExecutions" ~service
      ~output_deserializer:Json_deserializers.list_executions_output_of_yojson ~error_deserializer

  let request context (request : list_executions_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_executions_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_executions_input) (output : list_executions_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_executions_input) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_executions_output) =
    match Some output.executions with Some items -> items | None -> []
end

module ListMapRuns = struct
  let error_to_string = function
    | `ExecutionDoesNotExist _ -> "com.amazonaws.sfn#ExecutionDoesNotExist"
    | `InvalidArn _ -> "com.amazonaws.sfn#InvalidArn"
    | `InvalidToken _ -> "com.amazonaws.sfn#InvalidToken"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ExecutionDoesNotExist" ->
          `ExecutionDoesNotExist (Json_deserializers.execution_does_not_exist_of_yojson tree path)
      | _, "InvalidArn" -> `InvalidArn (Json_deserializers.invalid_arn_of_yojson tree path)
      | _, "InvalidToken" -> `InvalidToken (Json_deserializers.invalid_token_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_map_runs_input) -> [])
      ~input_serializer:(fun (request : list_map_runs_input) ->
        Json_serializers.list_map_runs_input_to_yojson request)
      ~shape_name:"AWSStepFunctions.ListMapRuns" ~service
      ~output_deserializer:Json_deserializers.list_map_runs_output_of_yojson ~error_deserializer

  let request context (request : list_map_runs_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_map_runs_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_map_runs_input) (output : list_map_runs_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_map_runs_input) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_map_runs_output) =
    match Some output.map_runs with Some items -> items | None -> []
end

module ListStateMachineAliases = struct
  let error_to_string = function
    | `InvalidArn _ -> "com.amazonaws.sfn#InvalidArn"
    | `InvalidToken _ -> "com.amazonaws.sfn#InvalidToken"
    | `ResourceNotFound _ -> "com.amazonaws.sfn#ResourceNotFound"
    | `StateMachineDeleting _ -> "com.amazonaws.sfn#StateMachineDeleting"
    | `StateMachineDoesNotExist _ -> "com.amazonaws.sfn#StateMachineDoesNotExist"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidArn" -> `InvalidArn (Json_deserializers.invalid_arn_of_yojson tree path)
      | _, "InvalidToken" -> `InvalidToken (Json_deserializers.invalid_token_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _, "StateMachineDeleting" ->
          `StateMachineDeleting (Json_deserializers.state_machine_deleting_of_yojson tree path)
      | _, "StateMachineDoesNotExist" ->
          `StateMachineDoesNotExist
            (Json_deserializers.state_machine_does_not_exist_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_state_machine_aliases_input) -> [])
      ~input_serializer:(fun (request : list_state_machine_aliases_input) ->
        Json_serializers.list_state_machine_aliases_input_to_yojson request)
      ~shape_name:"AWSStepFunctions.ListStateMachineAliases" ~service
      ~output_deserializer:Json_deserializers.list_state_machine_aliases_output_of_yojson
      ~error_deserializer

  let request context (request : list_state_machine_aliases_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_state_machine_aliases_input) =
    Smaws_Lib.Direct.call context operation request
end

module ListStateMachineVersions = struct
  let error_to_string = function
    | `InvalidArn _ -> "com.amazonaws.sfn#InvalidArn"
    | `InvalidToken _ -> "com.amazonaws.sfn#InvalidToken"
    | `ValidationException _ -> "com.amazonaws.sfn#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidArn" -> `InvalidArn (Json_deserializers.invalid_arn_of_yojson tree path)
      | _, "InvalidToken" -> `InvalidToken (Json_deserializers.invalid_token_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_state_machine_versions_input) -> [])
      ~input_serializer:(fun (request : list_state_machine_versions_input) ->
        Json_serializers.list_state_machine_versions_input_to_yojson request)
      ~shape_name:"AWSStepFunctions.ListStateMachineVersions" ~service
      ~output_deserializer:Json_deserializers.list_state_machine_versions_output_of_yojson
      ~error_deserializer

  let request context (request : list_state_machine_versions_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_state_machine_versions_input) =
    Smaws_Lib.Direct.call context operation request
end

module ListStateMachines = struct
  let error_to_string = function
    | `InvalidToken _ -> "com.amazonaws.sfn#InvalidToken"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidToken" -> `InvalidToken (Json_deserializers.invalid_token_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_state_machines_input) -> [])
      ~input_serializer:(fun (request : list_state_machines_input) ->
        Json_serializers.list_state_machines_input_to_yojson request)
      ~shape_name:"AWSStepFunctions.ListStateMachines" ~service
      ~output_deserializer:Json_deserializers.list_state_machines_output_of_yojson
      ~error_deserializer

  let request context (request : list_state_machines_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_state_machines_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_state_machines_input) (output : list_state_machines_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_state_machines_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_state_machines_output) =
    match Some output.state_machines with Some items -> items | None -> []
end

module ListTagsForResource = struct
  let error_to_string = function
    | `InvalidArn _ -> "com.amazonaws.sfn#InvalidArn"
    | `ResourceNotFound _ -> "com.amazonaws.sfn#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidArn" -> `InvalidArn (Json_deserializers.invalid_arn_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_tags_for_resource_input) -> [])
      ~input_serializer:(fun (request : list_tags_for_resource_input) ->
        Json_serializers.list_tags_for_resource_input_to_yojson request)
      ~shape_name:"AWSStepFunctions.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_output_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_input) =
    Smaws_Lib.Direct.call context operation request
end

module PublishStateMachineVersion = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.sfn#ConflictException"
    | `InvalidArn _ -> "com.amazonaws.sfn#InvalidArn"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.sfn#ServiceQuotaExceededException"
    | `StateMachineDeleting _ -> "com.amazonaws.sfn#StateMachineDeleting"
    | `StateMachineDoesNotExist _ -> "com.amazonaws.sfn#StateMachineDoesNotExist"
    | `ValidationException _ -> "com.amazonaws.sfn#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InvalidArn" -> `InvalidArn (Json_deserializers.invalid_arn_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "StateMachineDeleting" ->
          `StateMachineDeleting (Json_deserializers.state_machine_deleting_of_yojson tree path)
      | _, "StateMachineDoesNotExist" ->
          `StateMachineDoesNotExist
            (Json_deserializers.state_machine_does_not_exist_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : publish_state_machine_version_input) -> [])
      ~input_serializer:(fun (request : publish_state_machine_version_input) ->
        Json_serializers.publish_state_machine_version_input_to_yojson request)
      ~shape_name:"AWSStepFunctions.PublishStateMachineVersion" ~service
      ~output_deserializer:Json_deserializers.publish_state_machine_version_output_of_yojson
      ~error_deserializer

  let request context (request : publish_state_machine_version_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : publish_state_machine_version_input) =
    Smaws_Lib.Direct.call context operation request
end

module RedriveExecution = struct
  let error_to_string = function
    | `ExecutionDoesNotExist _ -> "com.amazonaws.sfn#ExecutionDoesNotExist"
    | `ExecutionLimitExceeded _ -> "com.amazonaws.sfn#ExecutionLimitExceeded"
    | `ExecutionNotRedrivable _ -> "com.amazonaws.sfn#ExecutionNotRedrivable"
    | `InvalidArn _ -> "com.amazonaws.sfn#InvalidArn"
    | `ValidationException _ -> "com.amazonaws.sfn#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ExecutionDoesNotExist" ->
          `ExecutionDoesNotExist (Json_deserializers.execution_does_not_exist_of_yojson tree path)
      | _, "ExecutionLimitExceeded" ->
          `ExecutionLimitExceeded (Json_deserializers.execution_limit_exceeded_of_yojson tree path)
      | _, "ExecutionNotRedrivable" ->
          `ExecutionNotRedrivable (Json_deserializers.execution_not_redrivable_of_yojson tree path)
      | _, "InvalidArn" -> `InvalidArn (Json_deserializers.invalid_arn_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : redrive_execution_input) -> [])
      ~input_serializer:(fun (request : redrive_execution_input) ->
        Json_serializers.redrive_execution_input_to_yojson request)
      ~shape_name:"AWSStepFunctions.RedriveExecution" ~service
      ~output_deserializer:Json_deserializers.redrive_execution_output_of_yojson ~error_deserializer

  let request context (request : redrive_execution_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : redrive_execution_input) =
    Smaws_Lib.Direct.call context operation request
end

module SendTaskFailure = struct
  let error_to_string = function
    | `InvalidToken _ -> "com.amazonaws.sfn#InvalidToken"
    | `KmsAccessDeniedException _ -> "com.amazonaws.sfn#KmsAccessDeniedException"
    | `KmsInvalidStateException _ -> "com.amazonaws.sfn#KmsInvalidStateException"
    | `KmsThrottlingException _ -> "com.amazonaws.sfn#KmsThrottlingException"
    | `TaskDoesNotExist _ -> "com.amazonaws.sfn#TaskDoesNotExist"
    | `TaskTimedOut _ -> "com.amazonaws.sfn#TaskTimedOut"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidToken" -> `InvalidToken (Json_deserializers.invalid_token_of_yojson tree path)
      | _, "KmsAccessDeniedException" ->
          `KmsAccessDeniedException
            (Json_deserializers.kms_access_denied_exception_of_yojson tree path)
      | _, "KmsInvalidStateException" ->
          `KmsInvalidStateException
            (Json_deserializers.kms_invalid_state_exception_of_yojson tree path)
      | _, "KmsThrottlingException" ->
          `KmsThrottlingException (Json_deserializers.kms_throttling_exception_of_yojson tree path)
      | _, "TaskDoesNotExist" ->
          `TaskDoesNotExist (Json_deserializers.task_does_not_exist_of_yojson tree path)
      | _, "TaskTimedOut" -> `TaskTimedOut (Json_deserializers.task_timed_out_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : send_task_failure_input) -> [])
      ~input_serializer:(fun (request : send_task_failure_input) ->
        Json_serializers.send_task_failure_input_to_yojson request)
      ~shape_name:"AWSStepFunctions.SendTaskFailure" ~service
      ~output_deserializer:Json_deserializers.send_task_failure_output_of_yojson ~error_deserializer

  let request context (request : send_task_failure_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : send_task_failure_input) =
    Smaws_Lib.Direct.call context operation request
end

module SendTaskHeartbeat = struct
  let error_to_string = function
    | `InvalidToken _ -> "com.amazonaws.sfn#InvalidToken"
    | `TaskDoesNotExist _ -> "com.amazonaws.sfn#TaskDoesNotExist"
    | `TaskTimedOut _ -> "com.amazonaws.sfn#TaskTimedOut"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidToken" -> `InvalidToken (Json_deserializers.invalid_token_of_yojson tree path)
      | _, "TaskDoesNotExist" ->
          `TaskDoesNotExist (Json_deserializers.task_does_not_exist_of_yojson tree path)
      | _, "TaskTimedOut" -> `TaskTimedOut (Json_deserializers.task_timed_out_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : send_task_heartbeat_input) -> [])
      ~input_serializer:(fun (request : send_task_heartbeat_input) ->
        Json_serializers.send_task_heartbeat_input_to_yojson request)
      ~shape_name:"AWSStepFunctions.SendTaskHeartbeat" ~service
      ~output_deserializer:Json_deserializers.send_task_heartbeat_output_of_yojson
      ~error_deserializer

  let request context (request : send_task_heartbeat_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : send_task_heartbeat_input) =
    Smaws_Lib.Direct.call context operation request
end

module SendTaskSuccess = struct
  let error_to_string = function
    | `InvalidOutput _ -> "com.amazonaws.sfn#InvalidOutput"
    | `InvalidToken _ -> "com.amazonaws.sfn#InvalidToken"
    | `KmsAccessDeniedException _ -> "com.amazonaws.sfn#KmsAccessDeniedException"
    | `KmsInvalidStateException _ -> "com.amazonaws.sfn#KmsInvalidStateException"
    | `KmsThrottlingException _ -> "com.amazonaws.sfn#KmsThrottlingException"
    | `TaskDoesNotExist _ -> "com.amazonaws.sfn#TaskDoesNotExist"
    | `TaskTimedOut _ -> "com.amazonaws.sfn#TaskTimedOut"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidOutput" -> `InvalidOutput (Json_deserializers.invalid_output_of_yojson tree path)
      | _, "InvalidToken" -> `InvalidToken (Json_deserializers.invalid_token_of_yojson tree path)
      | _, "KmsAccessDeniedException" ->
          `KmsAccessDeniedException
            (Json_deserializers.kms_access_denied_exception_of_yojson tree path)
      | _, "KmsInvalidStateException" ->
          `KmsInvalidStateException
            (Json_deserializers.kms_invalid_state_exception_of_yojson tree path)
      | _, "KmsThrottlingException" ->
          `KmsThrottlingException (Json_deserializers.kms_throttling_exception_of_yojson tree path)
      | _, "TaskDoesNotExist" ->
          `TaskDoesNotExist (Json_deserializers.task_does_not_exist_of_yojson tree path)
      | _, "TaskTimedOut" -> `TaskTimedOut (Json_deserializers.task_timed_out_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : send_task_success_input) -> [])
      ~input_serializer:(fun (request : send_task_success_input) ->
        Json_serializers.send_task_success_input_to_yojson request)
      ~shape_name:"AWSStepFunctions.SendTaskSuccess" ~service
      ~output_deserializer:Json_deserializers.send_task_success_output_of_yojson ~error_deserializer

  let request context (request : send_task_success_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : send_task_success_input) =
    Smaws_Lib.Direct.call context operation request
end

module StartExecution = struct
  let error_to_string = function
    | `ExecutionAlreadyExists _ -> "com.amazonaws.sfn#ExecutionAlreadyExists"
    | `ExecutionLimitExceeded _ -> "com.amazonaws.sfn#ExecutionLimitExceeded"
    | `InvalidArn _ -> "com.amazonaws.sfn#InvalidArn"
    | `InvalidExecutionInput _ -> "com.amazonaws.sfn#InvalidExecutionInput"
    | `InvalidName _ -> "com.amazonaws.sfn#InvalidName"
    | `KmsAccessDeniedException _ -> "com.amazonaws.sfn#KmsAccessDeniedException"
    | `KmsInvalidStateException _ -> "com.amazonaws.sfn#KmsInvalidStateException"
    | `KmsThrottlingException _ -> "com.amazonaws.sfn#KmsThrottlingException"
    | `StateMachineDeleting _ -> "com.amazonaws.sfn#StateMachineDeleting"
    | `StateMachineDoesNotExist _ -> "com.amazonaws.sfn#StateMachineDoesNotExist"
    | `ValidationException _ -> "com.amazonaws.sfn#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ExecutionAlreadyExists" ->
          `ExecutionAlreadyExists (Json_deserializers.execution_already_exists_of_yojson tree path)
      | _, "ExecutionLimitExceeded" ->
          `ExecutionLimitExceeded (Json_deserializers.execution_limit_exceeded_of_yojson tree path)
      | _, "InvalidArn" -> `InvalidArn (Json_deserializers.invalid_arn_of_yojson tree path)
      | _, "InvalidExecutionInput" ->
          `InvalidExecutionInput (Json_deserializers.invalid_execution_input_of_yojson tree path)
      | _, "InvalidName" -> `InvalidName (Json_deserializers.invalid_name_of_yojson tree path)
      | _, "KmsAccessDeniedException" ->
          `KmsAccessDeniedException
            (Json_deserializers.kms_access_denied_exception_of_yojson tree path)
      | _, "KmsInvalidStateException" ->
          `KmsInvalidStateException
            (Json_deserializers.kms_invalid_state_exception_of_yojson tree path)
      | _, "KmsThrottlingException" ->
          `KmsThrottlingException (Json_deserializers.kms_throttling_exception_of_yojson tree path)
      | _, "StateMachineDeleting" ->
          `StateMachineDeleting (Json_deserializers.state_machine_deleting_of_yojson tree path)
      | _, "StateMachineDoesNotExist" ->
          `StateMachineDoesNotExist
            (Json_deserializers.state_machine_does_not_exist_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_execution_input) -> [])
      ~input_serializer:(fun (request : start_execution_input) ->
        Json_serializers.start_execution_input_to_yojson request)
      ~shape_name:"AWSStepFunctions.StartExecution" ~service
      ~output_deserializer:Json_deserializers.start_execution_output_of_yojson ~error_deserializer

  let request context (request : start_execution_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_execution_input) =
    Smaws_Lib.Direct.call context operation request
end

module StartSyncExecution = struct
  let error_to_string = function
    | `InvalidArn _ -> "com.amazonaws.sfn#InvalidArn"
    | `InvalidExecutionInput _ -> "com.amazonaws.sfn#InvalidExecutionInput"
    | `InvalidName _ -> "com.amazonaws.sfn#InvalidName"
    | `KmsAccessDeniedException _ -> "com.amazonaws.sfn#KmsAccessDeniedException"
    | `KmsInvalidStateException _ -> "com.amazonaws.sfn#KmsInvalidStateException"
    | `KmsThrottlingException _ -> "com.amazonaws.sfn#KmsThrottlingException"
    | `StateMachineDeleting _ -> "com.amazonaws.sfn#StateMachineDeleting"
    | `StateMachineDoesNotExist _ -> "com.amazonaws.sfn#StateMachineDoesNotExist"
    | `StateMachineTypeNotSupported _ -> "com.amazonaws.sfn#StateMachineTypeNotSupported"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidArn" -> `InvalidArn (Json_deserializers.invalid_arn_of_yojson tree path)
      | _, "InvalidExecutionInput" ->
          `InvalidExecutionInput (Json_deserializers.invalid_execution_input_of_yojson tree path)
      | _, "InvalidName" -> `InvalidName (Json_deserializers.invalid_name_of_yojson tree path)
      | _, "KmsAccessDeniedException" ->
          `KmsAccessDeniedException
            (Json_deserializers.kms_access_denied_exception_of_yojson tree path)
      | _, "KmsInvalidStateException" ->
          `KmsInvalidStateException
            (Json_deserializers.kms_invalid_state_exception_of_yojson tree path)
      | _, "KmsThrottlingException" ->
          `KmsThrottlingException (Json_deserializers.kms_throttling_exception_of_yojson tree path)
      | _, "StateMachineDeleting" ->
          `StateMachineDeleting (Json_deserializers.state_machine_deleting_of_yojson tree path)
      | _, "StateMachineDoesNotExist" ->
          `StateMachineDoesNotExist
            (Json_deserializers.state_machine_does_not_exist_of_yojson tree path)
      | _, "StateMachineTypeNotSupported" ->
          `StateMachineTypeNotSupported
            (Json_deserializers.state_machine_type_not_supported_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_sync_execution_input) -> [])
      ~input_serializer:(fun (request : start_sync_execution_input) ->
        Json_serializers.start_sync_execution_input_to_yojson request)
      ~shape_name:"AWSStepFunctions.StartSyncExecution" ~service
      ~output_deserializer:Json_deserializers.start_sync_execution_output_of_yojson
      ~error_deserializer

  let request context (request : start_sync_execution_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_sync_execution_input) =
    Smaws_Lib.Direct.call context operation request
end

module StopExecution = struct
  let error_to_string = function
    | `ExecutionDoesNotExist _ -> "com.amazonaws.sfn#ExecutionDoesNotExist"
    | `InvalidArn _ -> "com.amazonaws.sfn#InvalidArn"
    | `KmsAccessDeniedException _ -> "com.amazonaws.sfn#KmsAccessDeniedException"
    | `KmsInvalidStateException _ -> "com.amazonaws.sfn#KmsInvalidStateException"
    | `KmsThrottlingException _ -> "com.amazonaws.sfn#KmsThrottlingException"
    | `ValidationException _ -> "com.amazonaws.sfn#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ExecutionDoesNotExist" ->
          `ExecutionDoesNotExist (Json_deserializers.execution_does_not_exist_of_yojson tree path)
      | _, "InvalidArn" -> `InvalidArn (Json_deserializers.invalid_arn_of_yojson tree path)
      | _, "KmsAccessDeniedException" ->
          `KmsAccessDeniedException
            (Json_deserializers.kms_access_denied_exception_of_yojson tree path)
      | _, "KmsInvalidStateException" ->
          `KmsInvalidStateException
            (Json_deserializers.kms_invalid_state_exception_of_yojson tree path)
      | _, "KmsThrottlingException" ->
          `KmsThrottlingException (Json_deserializers.kms_throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_execution_input) -> [])
      ~input_serializer:(fun (request : stop_execution_input) ->
        Json_serializers.stop_execution_input_to_yojson request)
      ~shape_name:"AWSStepFunctions.StopExecution" ~service
      ~output_deserializer:Json_deserializers.stop_execution_output_of_yojson ~error_deserializer

  let request context (request : stop_execution_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_execution_input) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  let error_to_string = function
    | `InvalidArn _ -> "com.amazonaws.sfn#InvalidArn"
    | `ResourceNotFound _ -> "com.amazonaws.sfn#ResourceNotFound"
    | `TooManyTags _ -> "com.amazonaws.sfn#TooManyTags"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidArn" -> `InvalidArn (Json_deserializers.invalid_arn_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _, "TooManyTags" -> `TooManyTags (Json_deserializers.too_many_tags_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : tag_resource_input) -> [])
      ~input_serializer:(fun (request : tag_resource_input) ->
        Json_serializers.tag_resource_input_to_yojson request)
      ~shape_name:"AWSStepFunctions.TagResource" ~service
      ~output_deserializer:Json_deserializers.tag_resource_output_of_yojson ~error_deserializer

  let request context (request : tag_resource_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_input) =
    Smaws_Lib.Direct.call context operation request
end

module TestState = struct
  let error_to_string = function
    | `InvalidArn _ -> "com.amazonaws.sfn#InvalidArn"
    | `InvalidDefinition _ -> "com.amazonaws.sfn#InvalidDefinition"
    | `InvalidExecutionInput _ -> "com.amazonaws.sfn#InvalidExecutionInput"
    | `ValidationException _ -> "com.amazonaws.sfn#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidArn" -> `InvalidArn (Json_deserializers.invalid_arn_of_yojson tree path)
      | _, "InvalidDefinition" ->
          `InvalidDefinition (Json_deserializers.invalid_definition_of_yojson tree path)
      | _, "InvalidExecutionInput" ->
          `InvalidExecutionInput (Json_deserializers.invalid_execution_input_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : test_state_input) -> [])
      ~input_serializer:(fun (request : test_state_input) ->
        Json_serializers.test_state_input_to_yojson request)
      ~shape_name:"AWSStepFunctions.TestState" ~service
      ~output_deserializer:Json_deserializers.test_state_output_of_yojson ~error_deserializer

  let request context (request : test_state_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : test_state_input) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  let error_to_string = function
    | `InvalidArn _ -> "com.amazonaws.sfn#InvalidArn"
    | `ResourceNotFound _ -> "com.amazonaws.sfn#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidArn" -> `InvalidArn (Json_deserializers.invalid_arn_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : untag_resource_input) -> [])
      ~input_serializer:(fun (request : untag_resource_input) ->
        Json_serializers.untag_resource_input_to_yojson request)
      ~shape_name:"AWSStepFunctions.UntagResource" ~service
      ~output_deserializer:Json_deserializers.untag_resource_output_of_yojson ~error_deserializer

  let request context (request : untag_resource_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateMapRun = struct
  let error_to_string = function
    | `InvalidArn _ -> "com.amazonaws.sfn#InvalidArn"
    | `ResourceNotFound _ -> "com.amazonaws.sfn#ResourceNotFound"
    | `ValidationException _ -> "com.amazonaws.sfn#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidArn" -> `InvalidArn (Json_deserializers.invalid_arn_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_map_run_input) -> [])
      ~input_serializer:(fun (request : update_map_run_input) ->
        Json_serializers.update_map_run_input_to_yojson request)
      ~shape_name:"AWSStepFunctions.UpdateMapRun" ~service
      ~output_deserializer:Json_deserializers.update_map_run_output_of_yojson ~error_deserializer

  let request context (request : update_map_run_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_map_run_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateStateMachine = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.sfn#ConflictException"
    | `InvalidArn _ -> "com.amazonaws.sfn#InvalidArn"
    | `InvalidDefinition _ -> "com.amazonaws.sfn#InvalidDefinition"
    | `InvalidEncryptionConfiguration _ -> "com.amazonaws.sfn#InvalidEncryptionConfiguration"
    | `InvalidLoggingConfiguration _ -> "com.amazonaws.sfn#InvalidLoggingConfiguration"
    | `InvalidTracingConfiguration _ -> "com.amazonaws.sfn#InvalidTracingConfiguration"
    | `KmsAccessDeniedException _ -> "com.amazonaws.sfn#KmsAccessDeniedException"
    | `KmsThrottlingException _ -> "com.amazonaws.sfn#KmsThrottlingException"
    | `MissingRequiredParameter _ -> "com.amazonaws.sfn#MissingRequiredParameter"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.sfn#ServiceQuotaExceededException"
    | `StateMachineDeleting _ -> "com.amazonaws.sfn#StateMachineDeleting"
    | `StateMachineDoesNotExist _ -> "com.amazonaws.sfn#StateMachineDoesNotExist"
    | `ValidationException _ -> "com.amazonaws.sfn#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InvalidArn" -> `InvalidArn (Json_deserializers.invalid_arn_of_yojson tree path)
      | _, "InvalidDefinition" ->
          `InvalidDefinition (Json_deserializers.invalid_definition_of_yojson tree path)
      | _, "InvalidEncryptionConfiguration" ->
          `InvalidEncryptionConfiguration
            (Json_deserializers.invalid_encryption_configuration_of_yojson tree path)
      | _, "InvalidLoggingConfiguration" ->
          `InvalidLoggingConfiguration
            (Json_deserializers.invalid_logging_configuration_of_yojson tree path)
      | _, "InvalidTracingConfiguration" ->
          `InvalidTracingConfiguration
            (Json_deserializers.invalid_tracing_configuration_of_yojson tree path)
      | _, "KmsAccessDeniedException" ->
          `KmsAccessDeniedException
            (Json_deserializers.kms_access_denied_exception_of_yojson tree path)
      | _, "KmsThrottlingException" ->
          `KmsThrottlingException (Json_deserializers.kms_throttling_exception_of_yojson tree path)
      | _, "MissingRequiredParameter" ->
          `MissingRequiredParameter
            (Json_deserializers.missing_required_parameter_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "StateMachineDeleting" ->
          `StateMachineDeleting (Json_deserializers.state_machine_deleting_of_yojson tree path)
      | _, "StateMachineDoesNotExist" ->
          `StateMachineDoesNotExist
            (Json_deserializers.state_machine_does_not_exist_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_state_machine_input) -> [])
      ~input_serializer:(fun (request : update_state_machine_input) ->
        Json_serializers.update_state_machine_input_to_yojson request)
      ~shape_name:"AWSStepFunctions.UpdateStateMachine" ~service
      ~output_deserializer:Json_deserializers.update_state_machine_output_of_yojson
      ~error_deserializer

  let request context (request : update_state_machine_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_state_machine_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateStateMachineAlias = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.sfn#ConflictException"
    | `InvalidArn _ -> "com.amazonaws.sfn#InvalidArn"
    | `ResourceNotFound _ -> "com.amazonaws.sfn#ResourceNotFound"
    | `StateMachineDeleting _ -> "com.amazonaws.sfn#StateMachineDeleting"
    | `ValidationException _ -> "com.amazonaws.sfn#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InvalidArn" -> `InvalidArn (Json_deserializers.invalid_arn_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _, "StateMachineDeleting" ->
          `StateMachineDeleting (Json_deserializers.state_machine_deleting_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_state_machine_alias_input) -> [])
      ~input_serializer:(fun (request : update_state_machine_alias_input) ->
        Json_serializers.update_state_machine_alias_input_to_yojson request)
      ~shape_name:"AWSStepFunctions.UpdateStateMachineAlias" ~service
      ~output_deserializer:Json_deserializers.update_state_machine_alias_output_of_yojson
      ~error_deserializer

  let request context (request : update_state_machine_alias_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_state_machine_alias_input) =
    Smaws_Lib.Direct.call context operation request
end

module ValidateStateMachineDefinition = struct
  let error_to_string = function
    | `ValidationException _ -> "com.amazonaws.sfn#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : validate_state_machine_definition_input) -> [])
      ~input_serializer:(fun (request : validate_state_machine_definition_input) ->
        Json_serializers.validate_state_machine_definition_input_to_yojson request)
      ~shape_name:"AWSStepFunctions.ValidateStateMachineDefinition" ~service
      ~output_deserializer:Json_deserializers.validate_state_machine_definition_output_of_yojson
      ~error_deserializer

  let request context (request : validate_state_machine_definition_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : validate_state_machine_definition_input) =
    Smaws_Lib.Direct.call context operation request
end
