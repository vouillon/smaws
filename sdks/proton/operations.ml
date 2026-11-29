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
