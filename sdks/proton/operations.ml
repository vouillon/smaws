open Types
open Service_metadata

module AcceptEnvironmentAccountConnection = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.proton#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.proton#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : accept_environment_account_connection_input) -> [])
         ~input_serializer:(fun (request : accept_environment_account_connection_input) ->
           Json_serializers.accept_environment_account_connection_input_to_yojson request)
         ~shape_name:"AwsProton20200720.AcceptEnvironmentAccountConnection" ~service
         ~output_deserializer:
           Json_deserializers.accept_environment_account_connection_output_of_yojson
         ~error_deserializer)

  let request context (request : accept_environment_account_connection_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : accept_environment_account_connection_input) =
    Smaws_Lib.Direct.call context operation request
end

module CancelComponentDeployment = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.proton#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.proton#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : cancel_component_deployment_input) -> [])
         ~input_serializer:(fun (request : cancel_component_deployment_input) ->
           Json_serializers.cancel_component_deployment_input_to_yojson request)
         ~shape_name:"AwsProton20200720.CancelComponentDeployment" ~service
         ~output_deserializer:Json_deserializers.cancel_component_deployment_output_of_yojson
         ~error_deserializer)

  let request context (request : cancel_component_deployment_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : cancel_component_deployment_input) =
    Smaws_Lib.Direct.call context operation request
end

module CancelEnvironmentDeployment = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.proton#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.proton#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : cancel_environment_deployment_input) -> [])
         ~input_serializer:(fun (request : cancel_environment_deployment_input) ->
           Json_serializers.cancel_environment_deployment_input_to_yojson request)
         ~shape_name:"AwsProton20200720.CancelEnvironmentDeployment" ~service
         ~output_deserializer:Json_deserializers.cancel_environment_deployment_output_of_yojson
         ~error_deserializer)

  let request context (request : cancel_environment_deployment_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : cancel_environment_deployment_input) =
    Smaws_Lib.Direct.call context operation request
end

module CancelServiceInstanceDeployment = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.proton#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.proton#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : cancel_service_instance_deployment_input) -> [])
         ~input_serializer:(fun (request : cancel_service_instance_deployment_input) ->
           Json_serializers.cancel_service_instance_deployment_input_to_yojson request)
         ~shape_name:"AwsProton20200720.CancelServiceInstanceDeployment" ~service
         ~output_deserializer:Json_deserializers.cancel_service_instance_deployment_output_of_yojson
         ~error_deserializer)

  let request context (request : cancel_service_instance_deployment_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : cancel_service_instance_deployment_input) =
    Smaws_Lib.Direct.call context operation request
end

module CancelServicePipelineDeployment = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.proton#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.proton#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : cancel_service_pipeline_deployment_input) -> [])
         ~input_serializer:(fun (request : cancel_service_pipeline_deployment_input) ->
           Json_serializers.cancel_service_pipeline_deployment_input_to_yojson request)
         ~shape_name:"AwsProton20200720.CancelServicePipelineDeployment" ~service
         ~output_deserializer:Json_deserializers.cancel_service_pipeline_deployment_output_of_yojson
         ~error_deserializer)

  let request context (request : cancel_service_pipeline_deployment_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : cancel_service_pipeline_deployment_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateComponent = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.proton#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.proton#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.proton#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : create_component_input) -> [])
         ~input_serializer:(fun (request : create_component_input) ->
           Json_serializers.create_component_input_to_yojson request)
         ~shape_name:"AwsProton20200720.CreateComponent" ~service
         ~output_deserializer:Json_deserializers.create_component_output_of_yojson
         ~error_deserializer)

  let request context (request : create_component_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_component_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateEnvironment = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.proton#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.proton#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.proton#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : create_environment_input) -> [])
         ~input_serializer:(fun (request : create_environment_input) ->
           Json_serializers.create_environment_input_to_yojson request)
         ~shape_name:"AwsProton20200720.CreateEnvironment" ~service
         ~output_deserializer:Json_deserializers.create_environment_output_of_yojson
         ~error_deserializer)

  let request context (request : create_environment_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_environment_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateEnvironmentAccountConnection = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.proton#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.proton#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : create_environment_account_connection_input) -> [])
         ~input_serializer:(fun (request : create_environment_account_connection_input) ->
           Json_serializers.create_environment_account_connection_input_to_yojson request)
         ~shape_name:"AwsProton20200720.CreateEnvironmentAccountConnection" ~service
         ~output_deserializer:
           Json_deserializers.create_environment_account_connection_output_of_yojson
         ~error_deserializer)

  let request context (request : create_environment_account_connection_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_environment_account_connection_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateEnvironmentTemplate = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.proton#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.proton#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : create_environment_template_input) -> [])
         ~input_serializer:(fun (request : create_environment_template_input) ->
           Json_serializers.create_environment_template_input_to_yojson request)
         ~shape_name:"AwsProton20200720.CreateEnvironmentTemplate" ~service
         ~output_deserializer:Json_deserializers.create_environment_template_output_of_yojson
         ~error_deserializer)

  let request context (request : create_environment_template_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_environment_template_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateEnvironmentTemplateVersion = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.proton#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.proton#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.proton#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : create_environment_template_version_input) -> [])
         ~input_serializer:(fun (request : create_environment_template_version_input) ->
           Json_serializers.create_environment_template_version_input_to_yojson request)
         ~shape_name:"AwsProton20200720.CreateEnvironmentTemplateVersion" ~service
         ~output_deserializer:
           Json_deserializers.create_environment_template_version_output_of_yojson
         ~error_deserializer)

  let request context (request : create_environment_template_version_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_environment_template_version_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateRepository = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.proton#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.proton#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : create_repository_input) -> [])
         ~input_serializer:(fun (request : create_repository_input) ->
           Json_serializers.create_repository_input_to_yojson request)
         ~shape_name:"AwsProton20200720.CreateRepository" ~service
         ~output_deserializer:Json_deserializers.create_repository_output_of_yojson
         ~error_deserializer)

  let request context (request : create_repository_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_repository_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateService = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.proton#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.proton#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.proton#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : create_service_input) -> [])
         ~input_serializer:(fun (request : create_service_input) ->
           Json_serializers.create_service_input_to_yojson request)
         ~shape_name:"AwsProton20200720.CreateService" ~service
         ~output_deserializer:Json_deserializers.create_service_output_of_yojson ~error_deserializer)

  let request context (request : create_service_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_service_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateServiceInstance = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.proton#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.proton#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : create_service_instance_input) -> [])
         ~input_serializer:(fun (request : create_service_instance_input) ->
           Json_serializers.create_service_instance_input_to_yojson request)
         ~shape_name:"AwsProton20200720.CreateServiceInstance" ~service
         ~output_deserializer:Json_deserializers.create_service_instance_output_of_yojson
         ~error_deserializer)

  let request context (request : create_service_instance_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_service_instance_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateServiceSyncConfig = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.proton#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.proton#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : create_service_sync_config_input) -> [])
         ~input_serializer:(fun (request : create_service_sync_config_input) ->
           Json_serializers.create_service_sync_config_input_to_yojson request)
         ~shape_name:"AwsProton20200720.CreateServiceSyncConfig" ~service
         ~output_deserializer:Json_deserializers.create_service_sync_config_output_of_yojson
         ~error_deserializer)

  let request context (request : create_service_sync_config_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_service_sync_config_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateServiceTemplate = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.proton#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.proton#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : create_service_template_input) -> [])
         ~input_serializer:(fun (request : create_service_template_input) ->
           Json_serializers.create_service_template_input_to_yojson request)
         ~shape_name:"AwsProton20200720.CreateServiceTemplate" ~service
         ~output_deserializer:Json_deserializers.create_service_template_output_of_yojson
         ~error_deserializer)

  let request context (request : create_service_template_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_service_template_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateServiceTemplateVersion = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.proton#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.proton#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.proton#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : create_service_template_version_input) -> [])
         ~input_serializer:(fun (request : create_service_template_version_input) ->
           Json_serializers.create_service_template_version_input_to_yojson request)
         ~shape_name:"AwsProton20200720.CreateServiceTemplateVersion" ~service
         ~output_deserializer:Json_deserializers.create_service_template_version_output_of_yojson
         ~error_deserializer)

  let request context (request : create_service_template_version_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_service_template_version_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateTemplateSyncConfig = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.proton#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.proton#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : create_template_sync_config_input) -> [])
         ~input_serializer:(fun (request : create_template_sync_config_input) ->
           Json_serializers.create_template_sync_config_input_to_yojson request)
         ~shape_name:"AwsProton20200720.CreateTemplateSyncConfig" ~service
         ~output_deserializer:Json_deserializers.create_template_sync_config_output_of_yojson
         ~error_deserializer)

  let request context (request : create_template_sync_config_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_template_sync_config_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteComponent = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.proton#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.proton#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : delete_component_input) -> [])
         ~input_serializer:(fun (request : delete_component_input) ->
           Json_serializers.delete_component_input_to_yojson request)
         ~shape_name:"AwsProton20200720.DeleteComponent" ~service
         ~output_deserializer:Json_deserializers.delete_component_output_of_yojson
         ~error_deserializer)

  let request context (request : delete_component_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_component_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteDeployment = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.proton#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : delete_deployment_input) -> [])
         ~input_serializer:(fun (request : delete_deployment_input) ->
           Json_serializers.delete_deployment_input_to_yojson request)
         ~shape_name:"AwsProton20200720.DeleteDeployment" ~service
         ~output_deserializer:Json_deserializers.delete_deployment_output_of_yojson
         ~error_deserializer)

  let request context (request : delete_deployment_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_deployment_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteEnvironment = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.proton#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.proton#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : delete_environment_input) -> [])
         ~input_serializer:(fun (request : delete_environment_input) ->
           Json_serializers.delete_environment_input_to_yojson request)
         ~shape_name:"AwsProton20200720.DeleteEnvironment" ~service
         ~output_deserializer:Json_deserializers.delete_environment_output_of_yojson
         ~error_deserializer)

  let request context (request : delete_environment_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_environment_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteEnvironmentAccountConnection = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.proton#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.proton#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : delete_environment_account_connection_input) -> [])
         ~input_serializer:(fun (request : delete_environment_account_connection_input) ->
           Json_serializers.delete_environment_account_connection_input_to_yojson request)
         ~shape_name:"AwsProton20200720.DeleteEnvironmentAccountConnection" ~service
         ~output_deserializer:
           Json_deserializers.delete_environment_account_connection_output_of_yojson
         ~error_deserializer)

  let request context (request : delete_environment_account_connection_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_environment_account_connection_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteEnvironmentTemplate = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.proton#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.proton#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : delete_environment_template_input) -> [])
         ~input_serializer:(fun (request : delete_environment_template_input) ->
           Json_serializers.delete_environment_template_input_to_yojson request)
         ~shape_name:"AwsProton20200720.DeleteEnvironmentTemplate" ~service
         ~output_deserializer:Json_deserializers.delete_environment_template_output_of_yojson
         ~error_deserializer)

  let request context (request : delete_environment_template_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_environment_template_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteEnvironmentTemplateVersion = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.proton#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.proton#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : delete_environment_template_version_input) -> [])
         ~input_serializer:(fun (request : delete_environment_template_version_input) ->
           Json_serializers.delete_environment_template_version_input_to_yojson request)
         ~shape_name:"AwsProton20200720.DeleteEnvironmentTemplateVersion" ~service
         ~output_deserializer:
           Json_deserializers.delete_environment_template_version_output_of_yojson
         ~error_deserializer)

  let request context (request : delete_environment_template_version_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_environment_template_version_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteRepository = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.proton#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.proton#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : delete_repository_input) -> [])
         ~input_serializer:(fun (request : delete_repository_input) ->
           Json_serializers.delete_repository_input_to_yojson request)
         ~shape_name:"AwsProton20200720.DeleteRepository" ~service
         ~output_deserializer:Json_deserializers.delete_repository_output_of_yojson
         ~error_deserializer)

  let request context (request : delete_repository_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_repository_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteService = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.proton#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.proton#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : delete_service_input) -> [])
         ~input_serializer:(fun (request : delete_service_input) ->
           Json_serializers.delete_service_input_to_yojson request)
         ~shape_name:"AwsProton20200720.DeleteService" ~service
         ~output_deserializer:Json_deserializers.delete_service_output_of_yojson ~error_deserializer)

  let request context (request : delete_service_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_service_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteServiceSyncConfig = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.proton#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.proton#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : delete_service_sync_config_input) -> [])
         ~input_serializer:(fun (request : delete_service_sync_config_input) ->
           Json_serializers.delete_service_sync_config_input_to_yojson request)
         ~shape_name:"AwsProton20200720.DeleteServiceSyncConfig" ~service
         ~output_deserializer:Json_deserializers.delete_service_sync_config_output_of_yojson
         ~error_deserializer)

  let request context (request : delete_service_sync_config_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_service_sync_config_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteServiceTemplate = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.proton#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.proton#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : delete_service_template_input) -> [])
         ~input_serializer:(fun (request : delete_service_template_input) ->
           Json_serializers.delete_service_template_input_to_yojson request)
         ~shape_name:"AwsProton20200720.DeleteServiceTemplate" ~service
         ~output_deserializer:Json_deserializers.delete_service_template_output_of_yojson
         ~error_deserializer)

  let request context (request : delete_service_template_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_service_template_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteServiceTemplateVersion = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.proton#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.proton#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : delete_service_template_version_input) -> [])
         ~input_serializer:(fun (request : delete_service_template_version_input) ->
           Json_serializers.delete_service_template_version_input_to_yojson request)
         ~shape_name:"AwsProton20200720.DeleteServiceTemplateVersion" ~service
         ~output_deserializer:Json_deserializers.delete_service_template_version_output_of_yojson
         ~error_deserializer)

  let request context (request : delete_service_template_version_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_service_template_version_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteTemplateSyncConfig = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.proton#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.proton#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : delete_template_sync_config_input) -> [])
         ~input_serializer:(fun (request : delete_template_sync_config_input) ->
           Json_serializers.delete_template_sync_config_input_to_yojson request)
         ~shape_name:"AwsProton20200720.DeleteTemplateSyncConfig" ~service
         ~output_deserializer:Json_deserializers.delete_template_sync_config_output_of_yojson
         ~error_deserializer)

  let request context (request : delete_template_sync_config_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_template_sync_config_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetAccountSettings = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.proton#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : get_account_settings_input) -> [])
         ~input_serializer:(fun (request : get_account_settings_input) ->
           Json_serializers.get_account_settings_input_to_yojson request)
         ~shape_name:"AwsProton20200720.GetAccountSettings" ~service
         ~output_deserializer:Json_deserializers.get_account_settings_output_of_yojson
         ~error_deserializer)

  let request context (request : get_account_settings_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_account_settings_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetComponent = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.proton#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : get_component_input) -> [])
         ~input_serializer:(fun (request : get_component_input) ->
           Json_serializers.get_component_input_to_yojson request)
         ~shape_name:"AwsProton20200720.GetComponent" ~service
         ~output_deserializer:Json_deserializers.get_component_output_of_yojson ~error_deserializer)

  let request context (request : get_component_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_component_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetDeployment = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.proton#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : get_deployment_input) -> [])
         ~input_serializer:(fun (request : get_deployment_input) ->
           Json_serializers.get_deployment_input_to_yojson request)
         ~shape_name:"AwsProton20200720.GetDeployment" ~service
         ~output_deserializer:Json_deserializers.get_deployment_output_of_yojson ~error_deserializer)

  let request context (request : get_deployment_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_deployment_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetEnvironment = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.proton#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : get_environment_input) -> [])
         ~input_serializer:(fun (request : get_environment_input) ->
           Json_serializers.get_environment_input_to_yojson request)
         ~shape_name:"AwsProton20200720.GetEnvironment" ~service
         ~output_deserializer:Json_deserializers.get_environment_output_of_yojson
         ~error_deserializer)

  let request context (request : get_environment_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_environment_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetEnvironmentAccountConnection = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.proton#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : get_environment_account_connection_input) -> [])
         ~input_serializer:(fun (request : get_environment_account_connection_input) ->
           Json_serializers.get_environment_account_connection_input_to_yojson request)
         ~shape_name:"AwsProton20200720.GetEnvironmentAccountConnection" ~service
         ~output_deserializer:Json_deserializers.get_environment_account_connection_output_of_yojson
         ~error_deserializer)

  let request context (request : get_environment_account_connection_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_environment_account_connection_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetEnvironmentTemplate = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.proton#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : get_environment_template_input) -> [])
         ~input_serializer:(fun (request : get_environment_template_input) ->
           Json_serializers.get_environment_template_input_to_yojson request)
         ~shape_name:"AwsProton20200720.GetEnvironmentTemplate" ~service
         ~output_deserializer:Json_deserializers.get_environment_template_output_of_yojson
         ~error_deserializer)

  let request context (request : get_environment_template_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_environment_template_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetEnvironmentTemplateVersion = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.proton#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : get_environment_template_version_input) -> [])
         ~input_serializer:(fun (request : get_environment_template_version_input) ->
           Json_serializers.get_environment_template_version_input_to_yojson request)
         ~shape_name:"AwsProton20200720.GetEnvironmentTemplateVersion" ~service
         ~output_deserializer:Json_deserializers.get_environment_template_version_output_of_yojson
         ~error_deserializer)

  let request context (request : get_environment_template_version_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_environment_template_version_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetRepository = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.proton#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : get_repository_input) -> [])
         ~input_serializer:(fun (request : get_repository_input) ->
           Json_serializers.get_repository_input_to_yojson request)
         ~shape_name:"AwsProton20200720.GetRepository" ~service
         ~output_deserializer:Json_deserializers.get_repository_output_of_yojson ~error_deserializer)

  let request context (request : get_repository_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_repository_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetRepositorySyncStatus = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.proton#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : get_repository_sync_status_input) -> [])
         ~input_serializer:(fun (request : get_repository_sync_status_input) ->
           Json_serializers.get_repository_sync_status_input_to_yojson request)
         ~shape_name:"AwsProton20200720.GetRepositorySyncStatus" ~service
         ~output_deserializer:Json_deserializers.get_repository_sync_status_output_of_yojson
         ~error_deserializer)

  let request context (request : get_repository_sync_status_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_repository_sync_status_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetResourcesSummary = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : get_resources_summary_input) -> [])
         ~input_serializer:(fun (request : get_resources_summary_input) ->
           Json_serializers.get_resources_summary_input_to_yojson request)
         ~shape_name:"AwsProton20200720.GetResourcesSummary" ~service
         ~output_deserializer:Json_deserializers.get_resources_summary_output_of_yojson
         ~error_deserializer)

  let request context (request : get_resources_summary_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_resources_summary_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetService = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.proton#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : get_service_input) -> [])
         ~input_serializer:(fun (request : get_service_input) ->
           Json_serializers.get_service_input_to_yojson request)
         ~shape_name:"AwsProton20200720.GetService" ~service
         ~output_deserializer:Json_deserializers.get_service_output_of_yojson ~error_deserializer)

  let request context (request : get_service_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_service_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetServiceInstance = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.proton#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : get_service_instance_input) -> [])
         ~input_serializer:(fun (request : get_service_instance_input) ->
           Json_serializers.get_service_instance_input_to_yojson request)
         ~shape_name:"AwsProton20200720.GetServiceInstance" ~service
         ~output_deserializer:Json_deserializers.get_service_instance_output_of_yojson
         ~error_deserializer)

  let request context (request : get_service_instance_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_service_instance_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetServiceInstanceSyncStatus = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.proton#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : get_service_instance_sync_status_input) -> [])
         ~input_serializer:(fun (request : get_service_instance_sync_status_input) ->
           Json_serializers.get_service_instance_sync_status_input_to_yojson request)
         ~shape_name:"AwsProton20200720.GetServiceInstanceSyncStatus" ~service
         ~output_deserializer:Json_deserializers.get_service_instance_sync_status_output_of_yojson
         ~error_deserializer)

  let request context (request : get_service_instance_sync_status_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_service_instance_sync_status_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetServiceSyncBlockerSummary = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.proton#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : get_service_sync_blocker_summary_input) -> [])
         ~input_serializer:(fun (request : get_service_sync_blocker_summary_input) ->
           Json_serializers.get_service_sync_blocker_summary_input_to_yojson request)
         ~shape_name:"AwsProton20200720.GetServiceSyncBlockerSummary" ~service
         ~output_deserializer:Json_deserializers.get_service_sync_blocker_summary_output_of_yojson
         ~error_deserializer)

  let request context (request : get_service_sync_blocker_summary_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_service_sync_blocker_summary_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetServiceSyncConfig = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.proton#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : get_service_sync_config_input) -> [])
         ~input_serializer:(fun (request : get_service_sync_config_input) ->
           Json_serializers.get_service_sync_config_input_to_yojson request)
         ~shape_name:"AwsProton20200720.GetServiceSyncConfig" ~service
         ~output_deserializer:Json_deserializers.get_service_sync_config_output_of_yojson
         ~error_deserializer)

  let request context (request : get_service_sync_config_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_service_sync_config_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetServiceTemplate = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.proton#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : get_service_template_input) -> [])
         ~input_serializer:(fun (request : get_service_template_input) ->
           Json_serializers.get_service_template_input_to_yojson request)
         ~shape_name:"AwsProton20200720.GetServiceTemplate" ~service
         ~output_deserializer:Json_deserializers.get_service_template_output_of_yojson
         ~error_deserializer)

  let request context (request : get_service_template_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_service_template_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetServiceTemplateVersion = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.proton#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : get_service_template_version_input) -> [])
         ~input_serializer:(fun (request : get_service_template_version_input) ->
           Json_serializers.get_service_template_version_input_to_yojson request)
         ~shape_name:"AwsProton20200720.GetServiceTemplateVersion" ~service
         ~output_deserializer:Json_deserializers.get_service_template_version_output_of_yojson
         ~error_deserializer)

  let request context (request : get_service_template_version_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_service_template_version_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetTemplateSyncConfig = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.proton#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : get_template_sync_config_input) -> [])
         ~input_serializer:(fun (request : get_template_sync_config_input) ->
           Json_serializers.get_template_sync_config_input_to_yojson request)
         ~shape_name:"AwsProton20200720.GetTemplateSyncConfig" ~service
         ~output_deserializer:Json_deserializers.get_template_sync_config_output_of_yojson
         ~error_deserializer)

  let request context (request : get_template_sync_config_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_template_sync_config_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetTemplateSyncStatus = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.proton#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : get_template_sync_status_input) -> [])
         ~input_serializer:(fun (request : get_template_sync_status_input) ->
           Json_serializers.get_template_sync_status_input_to_yojson request)
         ~shape_name:"AwsProton20200720.GetTemplateSyncStatus" ~service
         ~output_deserializer:Json_deserializers.get_template_sync_status_output_of_yojson
         ~error_deserializer)

  let request context (request : get_template_sync_status_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_template_sync_status_input) =
    Smaws_Lib.Direct.call context operation request
end

module ListComponentOutputs = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.proton#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : list_component_outputs_input) -> [])
         ~input_serializer:(fun (request : list_component_outputs_input) ->
           Json_serializers.list_component_outputs_input_to_yojson request)
         ~shape_name:"AwsProton20200720.ListComponentOutputs" ~service
         ~output_deserializer:Json_deserializers.list_component_outputs_output_of_yojson
         ~error_deserializer)

  let request context (request : list_component_outputs_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_component_outputs_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_component_outputs_input) (output : list_component_outputs_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_component_outputs_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_component_outputs_output) =
    match Some output.outputs with Some items -> items | None -> []
end

module ListComponentProvisionedResources = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.proton#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : list_component_provisioned_resources_input) -> [])
         ~input_serializer:(fun (request : list_component_provisioned_resources_input) ->
           Json_serializers.list_component_provisioned_resources_input_to_yojson request)
         ~shape_name:"AwsProton20200720.ListComponentProvisionedResources" ~service
         ~output_deserializer:
           Json_deserializers.list_component_provisioned_resources_output_of_yojson
         ~error_deserializer)

  let request context (request : list_component_provisioned_resources_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_component_provisioned_resources_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_component_provisioned_resources_input)
          (output : list_component_provisioned_resources_output)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_component_provisioned_resources_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_component_provisioned_resources_output) =
    match Some output.provisioned_resources with Some items -> items | None -> []
end

module ListComponents = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : list_components_input) -> [])
         ~input_serializer:(fun (request : list_components_input) ->
           Json_serializers.list_components_input_to_yojson request)
         ~shape_name:"AwsProton20200720.ListComponents" ~service
         ~output_deserializer:Json_deserializers.list_components_output_of_yojson
         ~error_deserializer)

  let request context (request : list_components_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_components_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_components_input) (output : list_components_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_components_input) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_components_output) =
    match Some output.components with Some items -> items | None -> []
end

module ListDeployments = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.proton#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : list_deployments_input) -> [])
         ~input_serializer:(fun (request : list_deployments_input) ->
           Json_serializers.list_deployments_input_to_yojson request)
         ~shape_name:"AwsProton20200720.ListDeployments" ~service
         ~output_deserializer:Json_deserializers.list_deployments_output_of_yojson
         ~error_deserializer)

  let request context (request : list_deployments_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_deployments_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_deployments_input) (output : list_deployments_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_deployments_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_deployments_output) =
    match Some output.deployments with Some items -> items | None -> []
end

module ListEnvironmentAccountConnections = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : list_environment_account_connections_input) -> [])
         ~input_serializer:(fun (request : list_environment_account_connections_input) ->
           Json_serializers.list_environment_account_connections_input_to_yojson request)
         ~shape_name:"AwsProton20200720.ListEnvironmentAccountConnections" ~service
         ~output_deserializer:
           Json_deserializers.list_environment_account_connections_output_of_yojson
         ~error_deserializer)

  let request context (request : list_environment_account_connections_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_environment_account_connections_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_environment_account_connections_input)
          (output : list_environment_account_connections_output)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_environment_account_connections_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_environment_account_connections_output) =
    match Some output.environment_account_connections with Some items -> items | None -> []
end

module ListEnvironmentOutputs = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.proton#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : list_environment_outputs_input) -> [])
         ~input_serializer:(fun (request : list_environment_outputs_input) ->
           Json_serializers.list_environment_outputs_input_to_yojson request)
         ~shape_name:"AwsProton20200720.ListEnvironmentOutputs" ~service
         ~output_deserializer:Json_deserializers.list_environment_outputs_output_of_yojson
         ~error_deserializer)

  let request context (request : list_environment_outputs_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_environment_outputs_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_environment_outputs_input) (output : list_environment_outputs_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_environment_outputs_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_environment_outputs_output) =
    match Some output.outputs with Some items -> items | None -> []
end

module ListEnvironmentProvisionedResources = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.proton#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : list_environment_provisioned_resources_input) -> [])
         ~input_serializer:(fun (request : list_environment_provisioned_resources_input) ->
           Json_serializers.list_environment_provisioned_resources_input_to_yojson request)
         ~shape_name:"AwsProton20200720.ListEnvironmentProvisionedResources" ~service
         ~output_deserializer:
           Json_deserializers.list_environment_provisioned_resources_output_of_yojson
         ~error_deserializer)

  let request context (request : list_environment_provisioned_resources_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_environment_provisioned_resources_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_environment_provisioned_resources_input)
          (output : list_environment_provisioned_resources_output)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_environment_provisioned_resources_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_environment_provisioned_resources_output) =
    match Some output.provisioned_resources with Some items -> items | None -> []
end

module ListEnvironmentTemplateVersions = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.proton#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : list_environment_template_versions_input) -> [])
         ~input_serializer:(fun (request : list_environment_template_versions_input) ->
           Json_serializers.list_environment_template_versions_input_to_yojson request)
         ~shape_name:"AwsProton20200720.ListEnvironmentTemplateVersions" ~service
         ~output_deserializer:Json_deserializers.list_environment_template_versions_output_of_yojson
         ~error_deserializer)

  let request context (request : list_environment_template_versions_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_environment_template_versions_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_environment_template_versions_input)
          (output : list_environment_template_versions_output)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_environment_template_versions_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_environment_template_versions_output) =
    match Some output.template_versions with Some items -> items | None -> []
end

module ListEnvironmentTemplates = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : list_environment_templates_input) -> [])
         ~input_serializer:(fun (request : list_environment_templates_input) ->
           Json_serializers.list_environment_templates_input_to_yojson request)
         ~shape_name:"AwsProton20200720.ListEnvironmentTemplates" ~service
         ~output_deserializer:Json_deserializers.list_environment_templates_output_of_yojson
         ~error_deserializer)

  let request context (request : list_environment_templates_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_environment_templates_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_environment_templates_input)
          (output : list_environment_templates_output)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_environment_templates_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_environment_templates_output) =
    match Some output.templates with Some items -> items | None -> []
end

module ListEnvironments = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.proton#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : list_environments_input) -> [])
         ~input_serializer:(fun (request : list_environments_input) ->
           Json_serializers.list_environments_input_to_yojson request)
         ~shape_name:"AwsProton20200720.ListEnvironments" ~service
         ~output_deserializer:Json_deserializers.list_environments_output_of_yojson
         ~error_deserializer)

  let request context (request : list_environments_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_environments_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_environments_input) (output : list_environments_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_environments_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_environments_output) =
    match Some output.environments with Some items -> items | None -> []
end

module ListRepositories = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.proton#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : list_repositories_input) -> [])
         ~input_serializer:(fun (request : list_repositories_input) ->
           Json_serializers.list_repositories_input_to_yojson request)
         ~shape_name:"AwsProton20200720.ListRepositories" ~service
         ~output_deserializer:Json_deserializers.list_repositories_output_of_yojson
         ~error_deserializer)

  let request context (request : list_repositories_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_repositories_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_repositories_input) (output : list_repositories_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_repositories_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_repositories_output) =
    match Some output.repositories with Some items -> items | None -> []
end

module ListRepositorySyncDefinitions = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : list_repository_sync_definitions_input) -> [])
         ~input_serializer:(fun (request : list_repository_sync_definitions_input) ->
           Json_serializers.list_repository_sync_definitions_input_to_yojson request)
         ~shape_name:"AwsProton20200720.ListRepositorySyncDefinitions" ~service
         ~output_deserializer:Json_deserializers.list_repository_sync_definitions_output_of_yojson
         ~error_deserializer)

  let request context (request : list_repository_sync_definitions_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_repository_sync_definitions_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_repository_sync_definitions_input)
          (output : list_repository_sync_definitions_output)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_repository_sync_definitions_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_repository_sync_definitions_output) =
    match Some output.sync_definitions with Some items -> items | None -> []
end

module ListServiceInstanceOutputs = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.proton#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : list_service_instance_outputs_input) -> [])
         ~input_serializer:(fun (request : list_service_instance_outputs_input) ->
           Json_serializers.list_service_instance_outputs_input_to_yojson request)
         ~shape_name:"AwsProton20200720.ListServiceInstanceOutputs" ~service
         ~output_deserializer:Json_deserializers.list_service_instance_outputs_output_of_yojson
         ~error_deserializer)

  let request context (request : list_service_instance_outputs_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_service_instance_outputs_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_service_instance_outputs_input)
          (output : list_service_instance_outputs_output)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_service_instance_outputs_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_service_instance_outputs_output) =
    match Some output.outputs with Some items -> items | None -> []
end

module ListServiceInstanceProvisionedResources = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.proton#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : list_service_instance_provisioned_resources_input) -> [])
         ~input_serializer:(fun (request : list_service_instance_provisioned_resources_input) ->
           Json_serializers.list_service_instance_provisioned_resources_input_to_yojson request)
         ~shape_name:"AwsProton20200720.ListServiceInstanceProvisionedResources" ~service
         ~output_deserializer:
           Json_deserializers.list_service_instance_provisioned_resources_output_of_yojson
         ~error_deserializer)

  let request context (request : list_service_instance_provisioned_resources_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_service_instance_provisioned_resources_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_service_instance_provisioned_resources_input)
          (output : list_service_instance_provisioned_resources_output)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_service_instance_provisioned_resources_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_service_instance_provisioned_resources_output) =
    match Some output.provisioned_resources with Some items -> items | None -> []
end

module ListServiceInstances = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.proton#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : list_service_instances_input) -> [])
         ~input_serializer:(fun (request : list_service_instances_input) ->
           Json_serializers.list_service_instances_input_to_yojson request)
         ~shape_name:"AwsProton20200720.ListServiceInstances" ~service
         ~output_deserializer:Json_deserializers.list_service_instances_output_of_yojson
         ~error_deserializer)

  let request context (request : list_service_instances_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_service_instances_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_service_instances_input) (output : list_service_instances_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_service_instances_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_service_instances_output) =
    match Some output.service_instances with Some items -> items | None -> []
end

module ListServicePipelineOutputs = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.proton#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : list_service_pipeline_outputs_input) -> [])
         ~input_serializer:(fun (request : list_service_pipeline_outputs_input) ->
           Json_serializers.list_service_pipeline_outputs_input_to_yojson request)
         ~shape_name:"AwsProton20200720.ListServicePipelineOutputs" ~service
         ~output_deserializer:Json_deserializers.list_service_pipeline_outputs_output_of_yojson
         ~error_deserializer)

  let request context (request : list_service_pipeline_outputs_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_service_pipeline_outputs_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_service_pipeline_outputs_input)
          (output : list_service_pipeline_outputs_output)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_service_pipeline_outputs_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_service_pipeline_outputs_output) =
    match Some output.outputs with Some items -> items | None -> []
end

module ListServicePipelineProvisionedResources = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.proton#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : list_service_pipeline_provisioned_resources_input) -> [])
         ~input_serializer:(fun (request : list_service_pipeline_provisioned_resources_input) ->
           Json_serializers.list_service_pipeline_provisioned_resources_input_to_yojson request)
         ~shape_name:"AwsProton20200720.ListServicePipelineProvisionedResources" ~service
         ~output_deserializer:
           Json_deserializers.list_service_pipeline_provisioned_resources_output_of_yojson
         ~error_deserializer)

  let request context (request : list_service_pipeline_provisioned_resources_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_service_pipeline_provisioned_resources_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_service_pipeline_provisioned_resources_input)
          (output : list_service_pipeline_provisioned_resources_output)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_service_pipeline_provisioned_resources_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_service_pipeline_provisioned_resources_output) =
    match Some output.provisioned_resources with Some items -> items | None -> []
end

module ListServiceTemplateVersions = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.proton#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : list_service_template_versions_input) -> [])
         ~input_serializer:(fun (request : list_service_template_versions_input) ->
           Json_serializers.list_service_template_versions_input_to_yojson request)
         ~shape_name:"AwsProton20200720.ListServiceTemplateVersions" ~service
         ~output_deserializer:Json_deserializers.list_service_template_versions_output_of_yojson
         ~error_deserializer)

  let request context (request : list_service_template_versions_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_service_template_versions_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_service_template_versions_input)
          (output : list_service_template_versions_output)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_service_template_versions_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_service_template_versions_output) =
    match Some output.template_versions with Some items -> items | None -> []
end

module ListServiceTemplates = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : list_service_templates_input) -> [])
         ~input_serializer:(fun (request : list_service_templates_input) ->
           Json_serializers.list_service_templates_input_to_yojson request)
         ~shape_name:"AwsProton20200720.ListServiceTemplates" ~service
         ~output_deserializer:Json_deserializers.list_service_templates_output_of_yojson
         ~error_deserializer)

  let request context (request : list_service_templates_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_service_templates_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_service_templates_input) (output : list_service_templates_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_service_templates_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_service_templates_output) =
    match Some output.templates with Some items -> items | None -> []
end

module ListServices = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : list_services_input) -> [])
         ~input_serializer:(fun (request : list_services_input) ->
           Json_serializers.list_services_input_to_yojson request)
         ~shape_name:"AwsProton20200720.ListServices" ~service
         ~output_deserializer:Json_deserializers.list_services_output_of_yojson ~error_deserializer)

  let request context (request : list_services_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_services_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_services_input) (output : list_services_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_services_input) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_services_output) =
    match Some output.services with Some items -> items | None -> []
end

module ListTagsForResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.proton#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : list_tags_for_resource_input) -> [])
         ~input_serializer:(fun (request : list_tags_for_resource_input) ->
           Json_serializers.list_tags_for_resource_input_to_yojson request)
         ~shape_name:"AwsProton20200720.ListTagsForResource" ~service
         ~output_deserializer:Json_deserializers.list_tags_for_resource_output_of_yojson
         ~error_deserializer)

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
    match Some output.tags with Some items -> items | None -> []
end

module NotifyResourceDeploymentStatusChange = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.proton#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.proton#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.proton#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : notify_resource_deployment_status_change_input) -> [])
         ~input_serializer:(fun (request : notify_resource_deployment_status_change_input) ->
           Json_serializers.notify_resource_deployment_status_change_input_to_yojson request)
         ~shape_name:"AwsProton20200720.NotifyResourceDeploymentStatusChange" ~service
         ~output_deserializer:
           Json_deserializers.notify_resource_deployment_status_change_output_of_yojson
         ~error_deserializer)

  let request context (request : notify_resource_deployment_status_change_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : notify_resource_deployment_status_change_input) =
    Smaws_Lib.Direct.call context operation request
end

module RejectEnvironmentAccountConnection = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.proton#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.proton#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : reject_environment_account_connection_input) -> [])
         ~input_serializer:(fun (request : reject_environment_account_connection_input) ->
           Json_serializers.reject_environment_account_connection_input_to_yojson request)
         ~shape_name:"AwsProton20200720.RejectEnvironmentAccountConnection" ~service
         ~output_deserializer:
           Json_deserializers.reject_environment_account_connection_output_of_yojson
         ~error_deserializer)

  let request context (request : reject_environment_account_connection_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : reject_environment_account_connection_input) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.proton#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.proton#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : tag_resource_input) -> [])
         ~input_serializer:(fun (request : tag_resource_input) ->
           Json_serializers.tag_resource_input_to_yojson request)
         ~shape_name:"AwsProton20200720.TagResource" ~service
         ~output_deserializer:Json_deserializers.tag_resource_output_of_yojson ~error_deserializer)

  let request context (request : tag_resource_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_input) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.proton#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.proton#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : untag_resource_input) -> [])
         ~input_serializer:(fun (request : untag_resource_input) ->
           Json_serializers.untag_resource_input_to_yojson request)
         ~shape_name:"AwsProton20200720.UntagResource" ~service
         ~output_deserializer:Json_deserializers.untag_resource_output_of_yojson ~error_deserializer)

  let request context (request : untag_resource_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateAccountSettings = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.proton#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : update_account_settings_input) -> [])
         ~input_serializer:(fun (request : update_account_settings_input) ->
           Json_serializers.update_account_settings_input_to_yojson request)
         ~shape_name:"AwsProton20200720.UpdateAccountSettings" ~service
         ~output_deserializer:Json_deserializers.update_account_settings_output_of_yojson
         ~error_deserializer)

  let request context (request : update_account_settings_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_account_settings_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateComponent = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.proton#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.proton#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.proton#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : update_component_input) -> [])
         ~input_serializer:(fun (request : update_component_input) ->
           Json_serializers.update_component_input_to_yojson request)
         ~shape_name:"AwsProton20200720.UpdateComponent" ~service
         ~output_deserializer:Json_deserializers.update_component_output_of_yojson
         ~error_deserializer)

  let request context (request : update_component_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_component_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateEnvironment = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.proton#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.proton#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : update_environment_input) -> [])
         ~input_serializer:(fun (request : update_environment_input) ->
           Json_serializers.update_environment_input_to_yojson request)
         ~shape_name:"AwsProton20200720.UpdateEnvironment" ~service
         ~output_deserializer:Json_deserializers.update_environment_output_of_yojson
         ~error_deserializer)

  let request context (request : update_environment_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_environment_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateEnvironmentAccountConnection = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.proton#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.proton#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : update_environment_account_connection_input) -> [])
         ~input_serializer:(fun (request : update_environment_account_connection_input) ->
           Json_serializers.update_environment_account_connection_input_to_yojson request)
         ~shape_name:"AwsProton20200720.UpdateEnvironmentAccountConnection" ~service
         ~output_deserializer:
           Json_deserializers.update_environment_account_connection_output_of_yojson
         ~error_deserializer)

  let request context (request : update_environment_account_connection_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_environment_account_connection_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateEnvironmentTemplate = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.proton#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.proton#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : update_environment_template_input) -> [])
         ~input_serializer:(fun (request : update_environment_template_input) ->
           Json_serializers.update_environment_template_input_to_yojson request)
         ~shape_name:"AwsProton20200720.UpdateEnvironmentTemplate" ~service
         ~output_deserializer:Json_deserializers.update_environment_template_output_of_yojson
         ~error_deserializer)

  let request context (request : update_environment_template_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_environment_template_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateEnvironmentTemplateVersion = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.proton#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.proton#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : update_environment_template_version_input) -> [])
         ~input_serializer:(fun (request : update_environment_template_version_input) ->
           Json_serializers.update_environment_template_version_input_to_yojson request)
         ~shape_name:"AwsProton20200720.UpdateEnvironmentTemplateVersion" ~service
         ~output_deserializer:
           Json_deserializers.update_environment_template_version_output_of_yojson
         ~error_deserializer)

  let request context (request : update_environment_template_version_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_environment_template_version_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateService = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.proton#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.proton#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.proton#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : update_service_input) -> [])
         ~input_serializer:(fun (request : update_service_input) ->
           Json_serializers.update_service_input_to_yojson request)
         ~shape_name:"AwsProton20200720.UpdateService" ~service
         ~output_deserializer:Json_deserializers.update_service_output_of_yojson ~error_deserializer)

  let request context (request : update_service_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_service_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateServiceInstance = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.proton#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.proton#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : update_service_instance_input) -> [])
         ~input_serializer:(fun (request : update_service_instance_input) ->
           Json_serializers.update_service_instance_input_to_yojson request)
         ~shape_name:"AwsProton20200720.UpdateServiceInstance" ~service
         ~output_deserializer:Json_deserializers.update_service_instance_output_of_yojson
         ~error_deserializer)

  let request context (request : update_service_instance_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_service_instance_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateServicePipeline = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.proton#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.proton#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : update_service_pipeline_input) -> [])
         ~input_serializer:(fun (request : update_service_pipeline_input) ->
           Json_serializers.update_service_pipeline_input_to_yojson request)
         ~shape_name:"AwsProton20200720.UpdateServicePipeline" ~service
         ~output_deserializer:Json_deserializers.update_service_pipeline_output_of_yojson
         ~error_deserializer)

  let request context (request : update_service_pipeline_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_service_pipeline_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateServiceSyncBlocker = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.proton#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.proton#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : update_service_sync_blocker_input) -> [])
         ~input_serializer:(fun (request : update_service_sync_blocker_input) ->
           Json_serializers.update_service_sync_blocker_input_to_yojson request)
         ~shape_name:"AwsProton20200720.UpdateServiceSyncBlocker" ~service
         ~output_deserializer:Json_deserializers.update_service_sync_blocker_output_of_yojson
         ~error_deserializer)

  let request context (request : update_service_sync_blocker_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_service_sync_blocker_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateServiceSyncConfig = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.proton#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.proton#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : update_service_sync_config_input) -> [])
         ~input_serializer:(fun (request : update_service_sync_config_input) ->
           Json_serializers.update_service_sync_config_input_to_yojson request)
         ~shape_name:"AwsProton20200720.UpdateServiceSyncConfig" ~service
         ~output_deserializer:Json_deserializers.update_service_sync_config_output_of_yojson
         ~error_deserializer)

  let request context (request : update_service_sync_config_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_service_sync_config_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateServiceTemplate = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.proton#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.proton#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : update_service_template_input) -> [])
         ~input_serializer:(fun (request : update_service_template_input) ->
           Json_serializers.update_service_template_input_to_yojson request)
         ~shape_name:"AwsProton20200720.UpdateServiceTemplate" ~service
         ~output_deserializer:Json_deserializers.update_service_template_output_of_yojson
         ~error_deserializer)

  let request context (request : update_service_template_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_service_template_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateServiceTemplateVersion = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.proton#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.proton#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : update_service_template_version_input) -> [])
         ~input_serializer:(fun (request : update_service_template_version_input) ->
           Json_serializers.update_service_template_version_input_to_yojson request)
         ~shape_name:"AwsProton20200720.UpdateServiceTemplateVersion" ~service
         ~output_deserializer:Json_deserializers.update_service_template_version_output_of_yojson
         ~error_deserializer)

  let request context (request : update_service_template_version_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_service_template_version_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateTemplateSyncConfig = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.proton#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.proton#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.proton#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.proton#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.proton#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.proton#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : update_template_sync_config_input) -> [])
         ~input_serializer:(fun (request : update_template_sync_config_input) ->
           Json_serializers.update_template_sync_config_input_to_yojson request)
         ~shape_name:"AwsProton20200720.UpdateTemplateSyncConfig" ~service
         ~output_deserializer:Json_deserializers.update_template_sync_config_output_of_yojson
         ~error_deserializer)

  let request context (request : update_template_sync_config_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_template_sync_config_input) =
    Smaws_Lib.Direct.call context operation request
end

module Waiters = struct
  let rec jmespath_of_get_component_output (x : get_component_output) =
    Smaws_Lib.Jmespath.Object
      [
        ( "component",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_component v) x.component );
      ]

  and jmespath_of_component (x : component) =
    Smaws_Lib.Jmespath.Object
      [
        ( "lastSucceededDeploymentId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.last_succeeded_deployment_id );
        ( "lastAttemptedDeploymentId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.last_attempted_deployment_id );
        ( "lastClientRequestToken",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.last_client_request_token );
        ( "serviceSpec",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.service_spec
        );
        ( "deploymentStatusMessage",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.deployment_status_message );
        ("deploymentStatus", jmespath_of_deployment_status x.deployment_status);
        ( "lastDeploymentSucceededAt",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.last_deployment_succeeded_at );
        ( "lastDeploymentAttemptedAt",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.last_deployment_attempted_at );
        ("lastModifiedAt", Smaws_Lib.Waiter.Convert.of_timestamp x.last_modified_at);
        ("createdAt", Smaws_Lib.Waiter.Convert.of_timestamp x.created_at);
        ( "serviceInstanceName",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.service_instance_name );
        ( "serviceName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.service_name
        );
        ("environmentName", Smaws_Lib.Jmespath.String x.environment_name);
        ("arn", Smaws_Lib.Jmespath.String x.arn);
        ( "description",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.description );
        ("name", Smaws_Lib.Jmespath.String x.name);
      ]

  and jmespath_of_deployment_status (x : deployment_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | IN_PROGRESS -> "IN_PROGRESS"
      | FAILED -> "FAILED"
      | SUCCEEDED -> "SUCCEEDED"
      | DELETE_IN_PROGRESS -> "DELETE_IN_PROGRESS"
      | DELETE_FAILED -> "DELETE_FAILED"
      | DELETE_COMPLETE -> "DELETE_COMPLETE"
      | CANCELLING -> "CANCELLING"
      | CANCELLED -> "CANCELLED"
      | Unknown_value v -> v)

  and jmespath_of_get_environment_output (x : get_environment_output) =
    Smaws_Lib.Jmespath.Object [ ("environment", jmespath_of_environment x.environment) ]

  and jmespath_of_environment (x : environment) =
    Smaws_Lib.Jmespath.Object
      [
        ( "lastSucceededDeploymentId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.last_succeeded_deployment_id );
        ( "lastAttemptedDeploymentId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.last_attempted_deployment_id );
        ( "codebuildRoleArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.codebuild_role_arn );
        ( "componentRoleArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.component_role_arn );
        ( "provisioningRepository",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_repository_branch v)
            x.provisioning_repository );
        ( "provisioning",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_provisioning v) x.provisioning );
        ("spec", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.spec);
        ( "environmentAccountId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.environment_account_id );
        ( "environmentAccountConnectionId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.environment_account_connection_id );
        ( "protonServiceRoleArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.proton_service_role_arn );
        ( "deploymentStatusMessage",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.deployment_status_message );
        ("deploymentStatus", jmespath_of_deployment_status x.deployment_status);
        ("templateMinorVersion", Smaws_Lib.Jmespath.String x.template_minor_version);
        ("templateMajorVersion", Smaws_Lib.Jmespath.String x.template_major_version);
        ("templateName", Smaws_Lib.Jmespath.String x.template_name);
        ("arn", Smaws_Lib.Jmespath.String x.arn);
        ( "lastDeploymentSucceededAt",
          Smaws_Lib.Waiter.Convert.of_timestamp x.last_deployment_succeeded_at );
        ( "lastDeploymentAttemptedAt",
          Smaws_Lib.Waiter.Convert.of_timestamp x.last_deployment_attempted_at );
        ("createdAt", Smaws_Lib.Waiter.Convert.of_timestamp x.created_at);
        ( "description",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.description );
        ("name", Smaws_Lib.Jmespath.String x.name);
      ]

  and jmespath_of_repository_branch (x : repository_branch) =
    Smaws_Lib.Jmespath.Object
      [
        ("branch", Smaws_Lib.Jmespath.String x.branch);
        ("name", Smaws_Lib.Jmespath.String x.name);
        ("provider", jmespath_of_repository_provider x.provider);
        ("arn", Smaws_Lib.Jmespath.String x.arn);
      ]

  and jmespath_of_repository_provider (x : repository_provider) =
    Smaws_Lib.Jmespath.String
      (match x with
      | GITHUB -> "GITHUB"
      | GITHUB_ENTERPRISE -> "GITHUB_ENTERPRISE"
      | BITBUCKET -> "BITBUCKET"
      | Unknown_value v -> v)

  and jmespath_of_provisioning (x : provisioning) =
    Smaws_Lib.Jmespath.String
      (match x with CUSTOMER_MANAGED -> "CUSTOMER_MANAGED" | Unknown_value v -> v)

  and jmespath_of_get_environment_template_version_output
      (x : get_environment_template_version_output) =
    Smaws_Lib.Jmespath.Object
      [
        ( "environmentTemplateVersion",
          jmespath_of_environment_template_version x.environment_template_version );
      ]

  and jmespath_of_environment_template_version (x : environment_template_version) =
    Smaws_Lib.Jmespath.Object
      [
        ( "schema",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.schema );
        ("lastModifiedAt", Smaws_Lib.Waiter.Convert.of_timestamp x.last_modified_at);
        ("createdAt", Smaws_Lib.Waiter.Convert.of_timestamp x.created_at);
        ("arn", Smaws_Lib.Jmespath.String x.arn);
        ( "description",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.description );
        ( "statusMessage",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.status_message
        );
        ("status", jmespath_of_template_version_status x.status);
        ( "recommendedMinorVersion",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.recommended_minor_version );
        ("minorVersion", Smaws_Lib.Jmespath.String x.minor_version);
        ("majorVersion", Smaws_Lib.Jmespath.String x.major_version);
        ("templateName", Smaws_Lib.Jmespath.String x.template_name);
      ]

  and jmespath_of_template_version_status (x : template_version_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | REGISTRATION_IN_PROGRESS -> "REGISTRATION_IN_PROGRESS"
      | REGISTRATION_FAILED -> "REGISTRATION_FAILED"
      | DRAFT -> "DRAFT"
      | PUBLISHED -> "PUBLISHED"
      | Unknown_value v -> v)

  and jmespath_of_get_service_output (x : get_service_output) =
    Smaws_Lib.Jmespath.Object
      [ ("service", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_service v) x.service) ]

  and jmespath_of_service (x : service) =
    Smaws_Lib.Jmespath.Object
      [
        ( "branchName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.branch_name );
        ( "repositoryId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.repository_id
        );
        ( "repositoryConnectionArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.repository_connection_arn );
        ( "pipeline",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_service_pipeline v) x.pipeline );
        ("spec", Smaws_Lib.Jmespath.String x.spec);
        ( "statusMessage",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.status_message
        );
        ("status", jmespath_of_service_status x.status);
        ("lastModifiedAt", Smaws_Lib.Waiter.Convert.of_timestamp x.last_modified_at);
        ("createdAt", Smaws_Lib.Waiter.Convert.of_timestamp x.created_at);
        ("templateName", Smaws_Lib.Jmespath.String x.template_name);
        ("arn", Smaws_Lib.Jmespath.String x.arn);
        ( "description",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.description );
        ("name", Smaws_Lib.Jmespath.String x.name);
      ]

  and jmespath_of_service_pipeline (x : service_pipeline) =
    Smaws_Lib.Jmespath.Object
      [
        ( "lastSucceededDeploymentId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.last_succeeded_deployment_id );
        ( "lastAttemptedDeploymentId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.last_attempted_deployment_id );
        ("spec", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.spec);
        ( "deploymentStatusMessage",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.deployment_status_message );
        ("deploymentStatus", jmespath_of_deployment_status x.deployment_status);
        ("templateMinorVersion", Smaws_Lib.Jmespath.String x.template_minor_version);
        ("templateMajorVersion", Smaws_Lib.Jmespath.String x.template_major_version);
        ("templateName", Smaws_Lib.Jmespath.String x.template_name);
        ( "lastDeploymentSucceededAt",
          Smaws_Lib.Waiter.Convert.of_timestamp x.last_deployment_succeeded_at );
        ( "lastDeploymentAttemptedAt",
          Smaws_Lib.Waiter.Convert.of_timestamp x.last_deployment_attempted_at );
        ("createdAt", Smaws_Lib.Waiter.Convert.of_timestamp x.created_at);
        ("arn", Smaws_Lib.Jmespath.String x.arn);
      ]

  and jmespath_of_service_status (x : service_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | CREATE_IN_PROGRESS -> "CREATE_IN_PROGRESS"
      | CREATE_FAILED_CLEANUP_IN_PROGRESS -> "CREATE_FAILED_CLEANUP_IN_PROGRESS"
      | CREATE_FAILED_CLEANUP_COMPLETE -> "CREATE_FAILED_CLEANUP_COMPLETE"
      | CREATE_FAILED_CLEANUP_FAILED -> "CREATE_FAILED_CLEANUP_FAILED"
      | CREATE_FAILED -> "CREATE_FAILED"
      | ACTIVE -> "ACTIVE"
      | DELETE_IN_PROGRESS -> "DELETE_IN_PROGRESS"
      | DELETE_FAILED -> "DELETE_FAILED"
      | UPDATE_IN_PROGRESS -> "UPDATE_IN_PROGRESS"
      | UPDATE_FAILED_CLEANUP_IN_PROGRESS -> "UPDATE_FAILED_CLEANUP_IN_PROGRESS"
      | UPDATE_FAILED_CLEANUP_COMPLETE -> "UPDATE_FAILED_CLEANUP_COMPLETE"
      | UPDATE_FAILED_CLEANUP_FAILED -> "UPDATE_FAILED_CLEANUP_FAILED"
      | UPDATE_FAILED -> "UPDATE_FAILED"
      | UPDATE_COMPLETE_CLEANUP_FAILED -> "UPDATE_COMPLETE_CLEANUP_FAILED"
      | Unknown_value v -> v)

  and jmespath_of_get_service_instance_output (x : get_service_instance_output) =
    Smaws_Lib.Jmespath.Object
      [ ("serviceInstance", jmespath_of_service_instance x.service_instance) ]

  and jmespath_of_service_instance (x : service_instance) =
    Smaws_Lib.Jmespath.Object
      [
        ( "lastSucceededDeploymentId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.last_succeeded_deployment_id );
        ( "lastAttemptedDeploymentId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.last_attempted_deployment_id );
        ( "lastClientRequestToken",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.last_client_request_token );
        ("spec", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.spec);
        ( "deploymentStatusMessage",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.deployment_status_message );
        ("deploymentStatus", jmespath_of_deployment_status x.deployment_status);
        ("templateMinorVersion", Smaws_Lib.Jmespath.String x.template_minor_version);
        ("templateMajorVersion", Smaws_Lib.Jmespath.String x.template_major_version);
        ("templateName", Smaws_Lib.Jmespath.String x.template_name);
        ("environmentName", Smaws_Lib.Jmespath.String x.environment_name);
        ("serviceName", Smaws_Lib.Jmespath.String x.service_name);
        ( "lastDeploymentSucceededAt",
          Smaws_Lib.Waiter.Convert.of_timestamp x.last_deployment_succeeded_at );
        ( "lastDeploymentAttemptedAt",
          Smaws_Lib.Waiter.Convert.of_timestamp x.last_deployment_attempted_at );
        ("createdAt", Smaws_Lib.Waiter.Convert.of_timestamp x.created_at);
        ("arn", Smaws_Lib.Jmespath.String x.arn);
        ("name", Smaws_Lib.Jmespath.String x.name);
      ]

  and jmespath_of_get_service_template_version_output (x : get_service_template_version_output) =
    Smaws_Lib.Jmespath.Object
      [
        ("serviceTemplateVersion", jmespath_of_service_template_version x.service_template_version);
      ]

  and jmespath_of_service_template_version (x : service_template_version) =
    Smaws_Lib.Jmespath.Object
      [
        ( "supportedComponentSources",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_service_template_supported_component_source_input_list v)
            x.supported_component_sources );
        ( "schema",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.schema );
        ( "compatibleEnvironmentTemplates",
          jmespath_of_compatible_environment_template_list x.compatible_environment_templates );
        ("lastModifiedAt", Smaws_Lib.Waiter.Convert.of_timestamp x.last_modified_at);
        ("createdAt", Smaws_Lib.Waiter.Convert.of_timestamp x.created_at);
        ("arn", Smaws_Lib.Jmespath.String x.arn);
        ( "description",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.description );
        ( "statusMessage",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.status_message
        );
        ("status", jmespath_of_template_version_status x.status);
        ( "recommendedMinorVersion",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.recommended_minor_version );
        ("minorVersion", Smaws_Lib.Jmespath.String x.minor_version);
        ("majorVersion", Smaws_Lib.Jmespath.String x.major_version);
        ("templateName", Smaws_Lib.Jmespath.String x.template_name);
      ]

  and jmespath_of_service_template_supported_component_source_input_list
      (x : service_template_supported_component_source_input_list) =
    Smaws_Lib.Jmespath.List
      (List.map (fun v -> jmespath_of_service_template_supported_component_source_type v) x)

  and jmespath_of_service_template_supported_component_source_type
      (x : service_template_supported_component_source_type) =
    Smaws_Lib.Jmespath.String
      (match x with DIRECTLY_DEFINED -> "DIRECTLY_DEFINED" | Unknown_value v -> v)

  and jmespath_of_compatible_environment_template_list (x : compatible_environment_template_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_compatible_environment_template v) x)

  and jmespath_of_compatible_environment_template (x : compatible_environment_template) =
    Smaws_Lib.Jmespath.Object
      [
        ("majorVersion", Smaws_Lib.Jmespath.String x.major_version);
        ("templateName", Smaws_Lib.Jmespath.String x.template_name);
      ]

  let component_deployed =
    {
      Smaws_Lib.Waiter.name = "ComponentDeployed";
      operation = GetComponent.operation;
      to_jmespath = jmespath_of_get_component_output;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "component.deploymentStatus";
                  expected = "SUCCEEDED";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "component.deploymentStatus";
                  expected = "FAILED";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
        ];
      min_delay = 5.;
      max_delay = 4999.;
    }

  let wait_until_component_deployed context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait component_deployed input

  let component_deleted =
    {
      Smaws_Lib.Waiter.name = "ComponentDeleted";
      operation = GetComponent.operation;
      to_jmespath = jmespath_of_get_component_output;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher = Smaws_Lib.Waiter.Error_type "ResourceNotFoundException";
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "component.deploymentStatus";
                  expected = "DELETE_FAILED";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
        ];
      min_delay = 5.;
      max_delay = 4999.;
    }

  let wait_until_component_deleted context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait component_deleted input

  let environment_deployed =
    {
      Smaws_Lib.Waiter.name = "EnvironmentDeployed";
      operation = GetEnvironment.operation;
      to_jmespath = jmespath_of_get_environment_output;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "environment.deploymentStatus";
                  expected = "SUCCEEDED";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "environment.deploymentStatus";
                  expected = "FAILED";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
        ];
      min_delay = 5.;
      max_delay = 4999.;
    }

  let wait_until_environment_deployed context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait environment_deployed input

  let environment_template_version_registered =
    {
      Smaws_Lib.Waiter.name = "EnvironmentTemplateVersionRegistered";
      operation = GetEnvironmentTemplateVersion.operation;
      to_jmespath = jmespath_of_get_environment_template_version_output;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "environmentTemplateVersion.status";
                  expected = "DRAFT";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "environmentTemplateVersion.status";
                  expected = "PUBLISHED";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "environmentTemplateVersion.status";
                  expected = "REGISTRATION_FAILED";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
        ];
      min_delay = 2.;
      max_delay = 300.;
    }

  let wait_until_environment_template_version_registered context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait environment_template_version_registered input

  let service_created =
    {
      Smaws_Lib.Waiter.name = "ServiceCreated";
      operation = GetService.operation;
      to_jmespath = jmespath_of_get_service_output;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "service.status";
                  expected = "ACTIVE";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "service.status";
                  expected = "CREATE_FAILED_CLEANUP_COMPLETE";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "service.status";
                  expected = "CREATE_FAILED_CLEANUP_FAILED";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "service.status";
                  expected = "CREATE_FAILED";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
        ];
      min_delay = 5.;
      max_delay = 4999.;
    }

  let wait_until_service_created context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait service_created input

  let service_updated =
    {
      Smaws_Lib.Waiter.name = "ServiceUpdated";
      operation = GetService.operation;
      to_jmespath = jmespath_of_get_service_output;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "service.status";
                  expected = "ACTIVE";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "service.status";
                  expected = "UPDATE_FAILED_CLEANUP_COMPLETE";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "service.status";
                  expected = "UPDATE_FAILED_CLEANUP_FAILED";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "service.status";
                  expected = "UPDATE_FAILED";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "service.status";
                  expected = "UPDATE_COMPLETE_CLEANUP_FAILED";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
        ];
      min_delay = 5.;
      max_delay = 4999.;
    }

  let wait_until_service_updated context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait service_updated input

  let service_deleted =
    {
      Smaws_Lib.Waiter.name = "ServiceDeleted";
      operation = GetService.operation;
      to_jmespath = jmespath_of_get_service_output;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher = Smaws_Lib.Waiter.Error_type "ResourceNotFoundException";
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "service.status";
                  expected = "DELETE_FAILED";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
        ];
      min_delay = 5.;
      max_delay = 4999.;
    }

  let wait_until_service_deleted context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait service_deleted input

  let service_pipeline_deployed =
    {
      Smaws_Lib.Waiter.name = "ServicePipelineDeployed";
      operation = GetService.operation;
      to_jmespath = jmespath_of_get_service_output;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "service.pipeline.deploymentStatus";
                  expected = "SUCCEEDED";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "service.pipeline.deploymentStatus";
                  expected = "FAILED";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
        ];
      min_delay = 10.;
      max_delay = 3600.;
    }

  let wait_until_service_pipeline_deployed context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait service_pipeline_deployed input

  let service_instance_deployed =
    {
      Smaws_Lib.Waiter.name = "ServiceInstanceDeployed";
      operation = GetServiceInstance.operation;
      to_jmespath = jmespath_of_get_service_instance_output;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "serviceInstance.deploymentStatus";
                  expected = "SUCCEEDED";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "serviceInstance.deploymentStatus";
                  expected = "FAILED";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
        ];
      min_delay = 5.;
      max_delay = 4999.;
    }

  let wait_until_service_instance_deployed context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait service_instance_deployed input

  let service_template_version_registered =
    {
      Smaws_Lib.Waiter.name = "ServiceTemplateVersionRegistered";
      operation = GetServiceTemplateVersion.operation;
      to_jmespath = jmespath_of_get_service_template_version_output;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "serviceTemplateVersion.status";
                  expected = "DRAFT";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "serviceTemplateVersion.status";
                  expected = "PUBLISHED";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "serviceTemplateVersion.status";
                  expected = "REGISTRATION_FAILED";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
        ];
      min_delay = 2.;
      max_delay = 300.;
    }

  let wait_until_service_template_version_registered context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait service_template_version_registered input
end
