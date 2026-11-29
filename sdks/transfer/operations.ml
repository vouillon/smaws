open Types
open Service_metadata

module CreateAgreement = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.transfer#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.transfer#InvalidRequestException"
    | `ResourceExistsException _ -> "com.amazonaws.transfer#ResourceExistsException"
    | `ResourceNotFoundException _ -> "com.amazonaws.transfer#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.transfer#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.transfer#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceExistsException" ->
          `ResourceExistsException
            (Json_deserializers.resource_exists_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_agreement_request) -> [])
      ~input_serializer:(fun (request : create_agreement_request) ->
        Json_serializers.create_agreement_request_to_yojson request)
      ~shape_name:"TransferService.CreateAgreement" ~service
      ~output_deserializer:Json_deserializers.create_agreement_response_of_yojson
      ~error_deserializer

  let request context (request : create_agreement_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_agreement_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateConnector = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.transfer#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.transfer#InvalidRequestException"
    | `ResourceExistsException _ -> "com.amazonaws.transfer#ResourceExistsException"
    | `ResourceNotFoundException _ -> "com.amazonaws.transfer#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.transfer#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.transfer#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceExistsException" ->
          `ResourceExistsException
            (Json_deserializers.resource_exists_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_connector_request) -> [])
      ~input_serializer:(fun (request : create_connector_request) ->
        Json_serializers.create_connector_request_to_yojson request)
      ~shape_name:"TransferService.CreateConnector" ~service
      ~output_deserializer:Json_deserializers.create_connector_response_of_yojson
      ~error_deserializer

  let request context (request : create_connector_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_connector_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateProfile = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.transfer#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.transfer#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.transfer#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.transfer#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.transfer#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_profile_request) -> [])
      ~input_serializer:(fun (request : create_profile_request) ->
        Json_serializers.create_profile_request_to_yojson request)
      ~shape_name:"TransferService.CreateProfile" ~service
      ~output_deserializer:Json_deserializers.create_profile_response_of_yojson ~error_deserializer

  let request context (request : create_profile_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_profile_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateServer = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.transfer#AccessDeniedException"
    | `InternalServiceError _ -> "com.amazonaws.transfer#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.transfer#InvalidRequestException"
    | `ResourceExistsException _ -> "com.amazonaws.transfer#ResourceExistsException"
    | `ResourceNotFoundException _ -> "com.amazonaws.transfer#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.transfer#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.transfer#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceExistsException" ->
          `ResourceExistsException
            (Json_deserializers.resource_exists_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_server_request) -> [])
      ~input_serializer:(fun (request : create_server_request) ->
        Json_serializers.create_server_request_to_yojson request)
      ~shape_name:"TransferService.CreateServer" ~service
      ~output_deserializer:Json_deserializers.create_server_response_of_yojson ~error_deserializer

  let request context (request : create_server_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_server_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateUser = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.transfer#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.transfer#InvalidRequestException"
    | `ResourceExistsException _ -> "com.amazonaws.transfer#ResourceExistsException"
    | `ResourceNotFoundException _ -> "com.amazonaws.transfer#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.transfer#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceExistsException" ->
          `ResourceExistsException
            (Json_deserializers.resource_exists_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_user_request) -> [])
      ~input_serializer:(fun (request : create_user_request) ->
        Json_serializers.create_user_request_to_yojson request)
      ~shape_name:"TransferService.CreateUser" ~service
      ~output_deserializer:Json_deserializers.create_user_response_of_yojson ~error_deserializer

  let request context (request : create_user_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_user_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateWebApp = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.transfer#AccessDeniedException"
    | `InternalServiceError _ -> "com.amazonaws.transfer#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.transfer#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.transfer#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.transfer#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_web_app_request) -> [])
      ~input_serializer:(fun (request : create_web_app_request) ->
        Json_serializers.create_web_app_request_to_yojson request)
      ~shape_name:"TransferService.CreateWebApp" ~service
      ~output_deserializer:Json_deserializers.create_web_app_response_of_yojson ~error_deserializer

  let request context (request : create_web_app_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_web_app_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateWorkflow = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.transfer#AccessDeniedException"
    | `InternalServiceError _ -> "com.amazonaws.transfer#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.transfer#InvalidRequestException"
    | `ResourceExistsException _ -> "com.amazonaws.transfer#ResourceExistsException"
    | `ServiceUnavailableException _ -> "com.amazonaws.transfer#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.transfer#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceExistsException" ->
          `ResourceExistsException
            (Json_deserializers.resource_exists_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_workflow_request) -> [])
      ~input_serializer:(fun (request : create_workflow_request) ->
        Json_serializers.create_workflow_request_to_yojson request)
      ~shape_name:"TransferService.CreateWorkflow" ~service
      ~output_deserializer:Json_deserializers.create_workflow_response_of_yojson ~error_deserializer

  let request context (request : create_workflow_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_workflow_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteAgreement = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.transfer#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.transfer#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.transfer#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.transfer#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_agreement_request) -> [])
      ~input_serializer:(fun (request : delete_agreement_request) ->
        Json_serializers.delete_agreement_request_to_yojson request)
      ~shape_name:"TransferService.DeleteAgreement" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_agreement_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_agreement_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteCertificate = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.transfer#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.transfer#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.transfer#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.transfer#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_certificate_request) -> [])
      ~input_serializer:(fun (request : delete_certificate_request) ->
        Json_serializers.delete_certificate_request_to_yojson request)
      ~shape_name:"TransferService.DeleteCertificate" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_certificate_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_certificate_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteConnector = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.transfer#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.transfer#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.transfer#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.transfer#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_connector_request) -> [])
      ~input_serializer:(fun (request : delete_connector_request) ->
        Json_serializers.delete_connector_request_to_yojson request)
      ~shape_name:"TransferService.DeleteConnector" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_connector_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_connector_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteProfile = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.transfer#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.transfer#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.transfer#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.transfer#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_profile_request) -> [])
      ~input_serializer:(fun (request : delete_profile_request) ->
        Json_serializers.delete_profile_request_to_yojson request)
      ~shape_name:"TransferService.DeleteProfile" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_profile_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_profile_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteServer = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.transfer#AccessDeniedException"
    | `InternalServiceError _ -> "com.amazonaws.transfer#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.transfer#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.transfer#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.transfer#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_server_request) -> [])
      ~input_serializer:(fun (request : delete_server_request) ->
        Json_serializers.delete_server_request_to_yojson request)
      ~shape_name:"TransferService.DeleteServer" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_server_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_server_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteUser = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.transfer#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.transfer#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.transfer#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.transfer#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_user_request) -> [])
      ~input_serializer:(fun (request : delete_user_request) ->
        Json_serializers.delete_user_request_to_yojson request)
      ~shape_name:"TransferService.DeleteUser" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_user_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_user_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteWebApp = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.transfer#AccessDeniedException"
    | `InternalServiceError _ -> "com.amazonaws.transfer#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.transfer#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.transfer#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.transfer#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_web_app_request) -> [])
      ~input_serializer:(fun (request : delete_web_app_request) ->
        Json_serializers.delete_web_app_request_to_yojson request)
      ~shape_name:"TransferService.DeleteWebApp" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_web_app_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_web_app_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteWebAppCustomization = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.transfer#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.transfer#ConflictException"
    | `InternalServiceError _ -> "com.amazonaws.transfer#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.transfer#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.transfer#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.transfer#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_web_app_customization_request) -> [])
      ~input_serializer:(fun (request : delete_web_app_customization_request) ->
        Json_serializers.delete_web_app_customization_request_to_yojson request)
      ~shape_name:"TransferService.DeleteWebAppCustomization" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_web_app_customization_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_web_app_customization_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteWorkflow = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.transfer#AccessDeniedException"
    | `InternalServiceError _ -> "com.amazonaws.transfer#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.transfer#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.transfer#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.transfer#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_workflow_request) -> [])
      ~input_serializer:(fun (request : delete_workflow_request) ->
        Json_serializers.delete_workflow_request_to_yojson request)
      ~shape_name:"TransferService.DeleteWorkflow" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_workflow_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_workflow_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeAgreement = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.transfer#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.transfer#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.transfer#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.transfer#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_agreement_request) -> [])
      ~input_serializer:(fun (request : describe_agreement_request) ->
        Json_serializers.describe_agreement_request_to_yojson request)
      ~shape_name:"TransferService.DescribeAgreement" ~service
      ~output_deserializer:Json_deserializers.describe_agreement_response_of_yojson
      ~error_deserializer

  let request context (request : describe_agreement_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_agreement_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeCertificate = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.transfer#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.transfer#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.transfer#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.transfer#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_certificate_request) -> [])
      ~input_serializer:(fun (request : describe_certificate_request) ->
        Json_serializers.describe_certificate_request_to_yojson request)
      ~shape_name:"TransferService.DescribeCertificate" ~service
      ~output_deserializer:Json_deserializers.describe_certificate_response_of_yojson
      ~error_deserializer

  let request context (request : describe_certificate_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_certificate_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeConnector = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.transfer#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.transfer#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.transfer#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.transfer#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_connector_request) -> [])
      ~input_serializer:(fun (request : describe_connector_request) ->
        Json_serializers.describe_connector_request_to_yojson request)
      ~shape_name:"TransferService.DescribeConnector" ~service
      ~output_deserializer:Json_deserializers.describe_connector_response_of_yojson
      ~error_deserializer

  let request context (request : describe_connector_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_connector_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeProfile = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.transfer#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.transfer#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.transfer#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.transfer#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_profile_request) -> [])
      ~input_serializer:(fun (request : describe_profile_request) ->
        Json_serializers.describe_profile_request_to_yojson request)
      ~shape_name:"TransferService.DescribeProfile" ~service
      ~output_deserializer:Json_deserializers.describe_profile_response_of_yojson
      ~error_deserializer

  let request context (request : describe_profile_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_profile_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeServer = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.transfer#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.transfer#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.transfer#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.transfer#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_server_request) -> [])
      ~input_serializer:(fun (request : describe_server_request) ->
        Json_serializers.describe_server_request_to_yojson request)
      ~shape_name:"TransferService.DescribeServer" ~service
      ~output_deserializer:Json_deserializers.describe_server_response_of_yojson ~error_deserializer

  let request context (request : describe_server_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_server_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeUser = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.transfer#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.transfer#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.transfer#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.transfer#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_user_request) -> [])
      ~input_serializer:(fun (request : describe_user_request) ->
        Json_serializers.describe_user_request_to_yojson request)
      ~shape_name:"TransferService.DescribeUser" ~service
      ~output_deserializer:Json_deserializers.describe_user_response_of_yojson ~error_deserializer

  let request context (request : describe_user_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_user_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeWebApp = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.transfer#AccessDeniedException"
    | `InternalServiceError _ -> "com.amazonaws.transfer#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.transfer#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.transfer#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.transfer#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_web_app_request) -> [])
      ~input_serializer:(fun (request : describe_web_app_request) ->
        Json_serializers.describe_web_app_request_to_yojson request)
      ~shape_name:"TransferService.DescribeWebApp" ~service
      ~output_deserializer:Json_deserializers.describe_web_app_response_of_yojson
      ~error_deserializer

  let request context (request : describe_web_app_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_web_app_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeWebAppCustomization = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.transfer#AccessDeniedException"
    | `InternalServiceError _ -> "com.amazonaws.transfer#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.transfer#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.transfer#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.transfer#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_web_app_customization_request) -> [])
      ~input_serializer:(fun (request : describe_web_app_customization_request) ->
        Json_serializers.describe_web_app_customization_request_to_yojson request)
      ~shape_name:"TransferService.DescribeWebAppCustomization" ~service
      ~output_deserializer:Json_deserializers.describe_web_app_customization_response_of_yojson
      ~error_deserializer

  let request context (request : describe_web_app_customization_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_web_app_customization_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeWorkflow = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.transfer#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.transfer#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.transfer#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.transfer#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_workflow_request) -> [])
      ~input_serializer:(fun (request : describe_workflow_request) ->
        Json_serializers.describe_workflow_request_to_yojson request)
      ~shape_name:"TransferService.DescribeWorkflow" ~service
      ~output_deserializer:Json_deserializers.describe_workflow_response_of_yojson
      ~error_deserializer

  let request context (request : describe_workflow_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_workflow_request) =
    Smaws_Lib.Direct.call context operation request
end

module ImportCertificate = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.transfer#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.transfer#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.transfer#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.transfer#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : import_certificate_request) -> [])
      ~input_serializer:(fun (request : import_certificate_request) ->
        Json_serializers.import_certificate_request_to_yojson request)
      ~shape_name:"TransferService.ImportCertificate" ~service
      ~output_deserializer:Json_deserializers.import_certificate_response_of_yojson
      ~error_deserializer

  let request context (request : import_certificate_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : import_certificate_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListAgreements = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.transfer#InternalServiceError"
    | `InvalidNextTokenException _ -> "com.amazonaws.transfer#InvalidNextTokenException"
    | `InvalidRequestException _ -> "com.amazonaws.transfer#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.transfer#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.transfer#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_agreements_request) -> [])
      ~input_serializer:(fun (request : list_agreements_request) ->
        Json_serializers.list_agreements_request_to_yojson request)
      ~shape_name:"TransferService.ListAgreements" ~service
      ~output_deserializer:Json_deserializers.list_agreements_response_of_yojson ~error_deserializer

  let request context (request : list_agreements_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_agreements_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListCertificates = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.transfer#InternalServiceError"
    | `InvalidNextTokenException _ -> "com.amazonaws.transfer#InvalidNextTokenException"
    | `InvalidRequestException _ -> "com.amazonaws.transfer#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.transfer#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.transfer#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_certificates_request) -> [])
      ~input_serializer:(fun (request : list_certificates_request) ->
        Json_serializers.list_certificates_request_to_yojson request)
      ~shape_name:"TransferService.ListCertificates" ~service
      ~output_deserializer:Json_deserializers.list_certificates_response_of_yojson
      ~error_deserializer

  let request context (request : list_certificates_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_certificates_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListConnectors = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.transfer#InternalServiceError"
    | `InvalidNextTokenException _ -> "com.amazonaws.transfer#InvalidNextTokenException"
    | `InvalidRequestException _ -> "com.amazonaws.transfer#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.transfer#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.transfer#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_connectors_request) -> [])
      ~input_serializer:(fun (request : list_connectors_request) ->
        Json_serializers.list_connectors_request_to_yojson request)
      ~shape_name:"TransferService.ListConnectors" ~service
      ~output_deserializer:Json_deserializers.list_connectors_response_of_yojson ~error_deserializer

  let request context (request : list_connectors_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_connectors_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListProfiles = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.transfer#InternalServiceError"
    | `InvalidNextTokenException _ -> "com.amazonaws.transfer#InvalidNextTokenException"
    | `InvalidRequestException _ -> "com.amazonaws.transfer#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.transfer#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.transfer#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_profiles_request) -> [])
      ~input_serializer:(fun (request : list_profiles_request) ->
        Json_serializers.list_profiles_request_to_yojson request)
      ~shape_name:"TransferService.ListProfiles" ~service
      ~output_deserializer:Json_deserializers.list_profiles_response_of_yojson ~error_deserializer

  let request context (request : list_profiles_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_profiles_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListServers = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.transfer#InternalServiceError"
    | `InvalidNextTokenException _ -> "com.amazonaws.transfer#InvalidNextTokenException"
    | `InvalidRequestException _ -> "com.amazonaws.transfer#InvalidRequestException"
    | `ServiceUnavailableException _ -> "com.amazonaws.transfer#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_servers_request) -> [])
      ~input_serializer:(fun (request : list_servers_request) ->
        Json_serializers.list_servers_request_to_yojson request)
      ~shape_name:"TransferService.ListServers" ~service
      ~output_deserializer:Json_deserializers.list_servers_response_of_yojson ~error_deserializer

  let request context (request : list_servers_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_servers_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListUsers = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.transfer#InternalServiceError"
    | `InvalidNextTokenException _ -> "com.amazonaws.transfer#InvalidNextTokenException"
    | `InvalidRequestException _ -> "com.amazonaws.transfer#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.transfer#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.transfer#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_users_request) -> [])
      ~input_serializer:(fun (request : list_users_request) ->
        Json_serializers.list_users_request_to_yojson request)
      ~shape_name:"TransferService.ListUsers" ~service
      ~output_deserializer:Json_deserializers.list_users_response_of_yojson ~error_deserializer

  let request context (request : list_users_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_users_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListWebApps = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.transfer#InternalServiceError"
    | `InvalidNextTokenException _ -> "com.amazonaws.transfer#InvalidNextTokenException"
    | `InvalidRequestException _ -> "com.amazonaws.transfer#InvalidRequestException"
    | `ThrottlingException _ -> "com.amazonaws.transfer#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_web_apps_request) -> [])
      ~input_serializer:(fun (request : list_web_apps_request) ->
        Json_serializers.list_web_apps_request_to_yojson request)
      ~shape_name:"TransferService.ListWebApps" ~service
      ~output_deserializer:Json_deserializers.list_web_apps_response_of_yojson ~error_deserializer

  let request context (request : list_web_apps_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_web_apps_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListWorkflows = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.transfer#InternalServiceError"
    | `InvalidNextTokenException _ -> "com.amazonaws.transfer#InvalidNextTokenException"
    | `InvalidRequestException _ -> "com.amazonaws.transfer#InvalidRequestException"
    | `ServiceUnavailableException _ -> "com.amazonaws.transfer#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_workflows_request) -> [])
      ~input_serializer:(fun (request : list_workflows_request) ->
        Json_serializers.list_workflows_request_to_yojson request)
      ~shape_name:"TransferService.ListWorkflows" ~service
      ~output_deserializer:Json_deserializers.list_workflows_response_of_yojson ~error_deserializer

  let request context (request : list_workflows_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_workflows_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateAccess = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.transfer#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.transfer#InvalidRequestException"
    | `ResourceExistsException _ -> "com.amazonaws.transfer#ResourceExistsException"
    | `ResourceNotFoundException _ -> "com.amazonaws.transfer#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.transfer#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceExistsException" ->
          `ResourceExistsException
            (Json_deserializers.resource_exists_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_access_request) -> [])
      ~input_serializer:(fun (request : create_access_request) ->
        Json_serializers.create_access_request_to_yojson request)
      ~shape_name:"TransferService.CreateAccess" ~service
      ~output_deserializer:Json_deserializers.create_access_response_of_yojson ~error_deserializer

  let request context (request : create_access_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_access_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteAccess = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.transfer#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.transfer#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.transfer#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.transfer#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_access_request) -> [])
      ~input_serializer:(fun (request : delete_access_request) ->
        Json_serializers.delete_access_request_to_yojson request)
      ~shape_name:"TransferService.DeleteAccess" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_access_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_access_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteHostKey = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.transfer#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.transfer#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.transfer#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.transfer#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.transfer#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_host_key_request) -> [])
      ~input_serializer:(fun (request : delete_host_key_request) ->
        Json_serializers.delete_host_key_request_to_yojson request)
      ~shape_name:"TransferService.DeleteHostKey" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_host_key_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_host_key_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteSshPublicKey = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.transfer#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.transfer#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.transfer#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.transfer#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.transfer#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_ssh_public_key_request) -> [])
      ~input_serializer:(fun (request : delete_ssh_public_key_request) ->
        Json_serializers.delete_ssh_public_key_request_to_yojson request)
      ~shape_name:"TransferService.DeleteSshPublicKey" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_ssh_public_key_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_ssh_public_key_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeAccess = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.transfer#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.transfer#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.transfer#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.transfer#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_access_request) -> [])
      ~input_serializer:(fun (request : describe_access_request) ->
        Json_serializers.describe_access_request_to_yojson request)
      ~shape_name:"TransferService.DescribeAccess" ~service
      ~output_deserializer:Json_deserializers.describe_access_response_of_yojson ~error_deserializer

  let request context (request : describe_access_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_access_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeExecution = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.transfer#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.transfer#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.transfer#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.transfer#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_execution_request) -> [])
      ~input_serializer:(fun (request : describe_execution_request) ->
        Json_serializers.describe_execution_request_to_yojson request)
      ~shape_name:"TransferService.DescribeExecution" ~service
      ~output_deserializer:Json_deserializers.describe_execution_response_of_yojson
      ~error_deserializer

  let request context (request : describe_execution_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_execution_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeHostKey = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.transfer#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.transfer#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.transfer#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.transfer#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_host_key_request) -> [])
      ~input_serializer:(fun (request : describe_host_key_request) ->
        Json_serializers.describe_host_key_request_to_yojson request)
      ~shape_name:"TransferService.DescribeHostKey" ~service
      ~output_deserializer:Json_deserializers.describe_host_key_response_of_yojson
      ~error_deserializer

  let request context (request : describe_host_key_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_host_key_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeSecurityPolicy = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.transfer#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.transfer#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.transfer#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.transfer#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_security_policy_request) -> [])
      ~input_serializer:(fun (request : describe_security_policy_request) ->
        Json_serializers.describe_security_policy_request_to_yojson request)
      ~shape_name:"TransferService.DescribeSecurityPolicy" ~service
      ~output_deserializer:Json_deserializers.describe_security_policy_response_of_yojson
      ~error_deserializer

  let request context (request : describe_security_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_security_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module ImportHostKey = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.transfer#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.transfer#InvalidRequestException"
    | `ResourceExistsException _ -> "com.amazonaws.transfer#ResourceExistsException"
    | `ResourceNotFoundException _ -> "com.amazonaws.transfer#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.transfer#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.transfer#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceExistsException" ->
          `ResourceExistsException
            (Json_deserializers.resource_exists_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : import_host_key_request) -> [])
      ~input_serializer:(fun (request : import_host_key_request) ->
        Json_serializers.import_host_key_request_to_yojson request)
      ~shape_name:"TransferService.ImportHostKey" ~service
      ~output_deserializer:Json_deserializers.import_host_key_response_of_yojson ~error_deserializer

  let request context (request : import_host_key_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : import_host_key_request) =
    Smaws_Lib.Direct.call context operation request
end

module ImportSshPublicKey = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.transfer#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.transfer#InvalidRequestException"
    | `ResourceExistsException _ -> "com.amazonaws.transfer#ResourceExistsException"
    | `ResourceNotFoundException _ -> "com.amazonaws.transfer#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.transfer#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.transfer#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceExistsException" ->
          `ResourceExistsException
            (Json_deserializers.resource_exists_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : import_ssh_public_key_request) -> [])
      ~input_serializer:(fun (request : import_ssh_public_key_request) ->
        Json_serializers.import_ssh_public_key_request_to_yojson request)
      ~shape_name:"TransferService.ImportSshPublicKey" ~service
      ~output_deserializer:Json_deserializers.import_ssh_public_key_response_of_yojson
      ~error_deserializer

  let request context (request : import_ssh_public_key_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : import_ssh_public_key_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListAccesses = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.transfer#InternalServiceError"
    | `InvalidNextTokenException _ -> "com.amazonaws.transfer#InvalidNextTokenException"
    | `InvalidRequestException _ -> "com.amazonaws.transfer#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.transfer#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.transfer#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_accesses_request) -> [])
      ~input_serializer:(fun (request : list_accesses_request) ->
        Json_serializers.list_accesses_request_to_yojson request)
      ~shape_name:"TransferService.ListAccesses" ~service
      ~output_deserializer:Json_deserializers.list_accesses_response_of_yojson ~error_deserializer

  let request context (request : list_accesses_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_accesses_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListExecutions = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.transfer#InternalServiceError"
    | `InvalidNextTokenException _ -> "com.amazonaws.transfer#InvalidNextTokenException"
    | `InvalidRequestException _ -> "com.amazonaws.transfer#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.transfer#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.transfer#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_executions_request) -> [])
      ~input_serializer:(fun (request : list_executions_request) ->
        Json_serializers.list_executions_request_to_yojson request)
      ~shape_name:"TransferService.ListExecutions" ~service
      ~output_deserializer:Json_deserializers.list_executions_response_of_yojson ~error_deserializer

  let request context (request : list_executions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_executions_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListFileTransferResults = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.transfer#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.transfer#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.transfer#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.transfer#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_file_transfer_results_request) -> [])
      ~input_serializer:(fun (request : list_file_transfer_results_request) ->
        Json_serializers.list_file_transfer_results_request_to_yojson request)
      ~shape_name:"TransferService.ListFileTransferResults" ~service
      ~output_deserializer:Json_deserializers.list_file_transfer_results_response_of_yojson
      ~error_deserializer

  let request context (request : list_file_transfer_results_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_file_transfer_results_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListHostKeys = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.transfer#InternalServiceError"
    | `InvalidNextTokenException _ -> "com.amazonaws.transfer#InvalidNextTokenException"
    | `InvalidRequestException _ -> "com.amazonaws.transfer#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.transfer#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.transfer#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_host_keys_request) -> [])
      ~input_serializer:(fun (request : list_host_keys_request) ->
        Json_serializers.list_host_keys_request_to_yojson request)
      ~shape_name:"TransferService.ListHostKeys" ~service
      ~output_deserializer:Json_deserializers.list_host_keys_response_of_yojson ~error_deserializer

  let request context (request : list_host_keys_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_host_keys_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListSecurityPolicies = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.transfer#InternalServiceError"
    | `InvalidNextTokenException _ -> "com.amazonaws.transfer#InvalidNextTokenException"
    | `InvalidRequestException _ -> "com.amazonaws.transfer#InvalidRequestException"
    | `ServiceUnavailableException _ -> "com.amazonaws.transfer#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_security_policies_request) -> [])
      ~input_serializer:(fun (request : list_security_policies_request) ->
        Json_serializers.list_security_policies_request_to_yojson request)
      ~shape_name:"TransferService.ListSecurityPolicies" ~service
      ~output_deserializer:Json_deserializers.list_security_policies_response_of_yojson
      ~error_deserializer

  let request context (request : list_security_policies_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_security_policies_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListTagsForResource = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.transfer#InternalServiceError"
    | `InvalidNextTokenException _ -> "com.amazonaws.transfer#InvalidNextTokenException"
    | `InvalidRequestException _ -> "com.amazonaws.transfer#InvalidRequestException"
    | `ServiceUnavailableException _ -> "com.amazonaws.transfer#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_tags_for_resource_request) -> [])
      ~input_serializer:(fun (request : list_tags_for_resource_request) ->
        Json_serializers.list_tags_for_resource_request_to_yojson request)
      ~shape_name:"TransferService.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_response_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module SendWorkflowStepState = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.transfer#AccessDeniedException"
    | `InternalServiceError _ -> "com.amazonaws.transfer#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.transfer#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.transfer#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.transfer#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.transfer#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : send_workflow_step_state_request) -> [])
      ~input_serializer:(fun (request : send_workflow_step_state_request) ->
        Json_serializers.send_workflow_step_state_request_to_yojson request)
      ~shape_name:"TransferService.SendWorkflowStepState" ~service
      ~output_deserializer:Json_deserializers.send_workflow_step_state_response_of_yojson
      ~error_deserializer

  let request context (request : send_workflow_step_state_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : send_workflow_step_state_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartDirectoryListing = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.transfer#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.transfer#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.transfer#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.transfer#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.transfer#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_directory_listing_request) -> [])
      ~input_serializer:(fun (request : start_directory_listing_request) ->
        Json_serializers.start_directory_listing_request_to_yojson request)
      ~shape_name:"TransferService.StartDirectoryListing" ~service
      ~output_deserializer:Json_deserializers.start_directory_listing_response_of_yojson
      ~error_deserializer

  let request context (request : start_directory_listing_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_directory_listing_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartFileTransfer = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.transfer#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.transfer#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.transfer#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.transfer#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.transfer#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_file_transfer_request) -> [])
      ~input_serializer:(fun (request : start_file_transfer_request) ->
        Json_serializers.start_file_transfer_request_to_yojson request)
      ~shape_name:"TransferService.StartFileTransfer" ~service
      ~output_deserializer:Json_deserializers.start_file_transfer_response_of_yojson
      ~error_deserializer

  let request context (request : start_file_transfer_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_file_transfer_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartRemoteDelete = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.transfer#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.transfer#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.transfer#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.transfer#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.transfer#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_remote_delete_request) -> [])
      ~input_serializer:(fun (request : start_remote_delete_request) ->
        Json_serializers.start_remote_delete_request_to_yojson request)
      ~shape_name:"TransferService.StartRemoteDelete" ~service
      ~output_deserializer:Json_deserializers.start_remote_delete_response_of_yojson
      ~error_deserializer

  let request context (request : start_remote_delete_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_remote_delete_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartRemoteMove = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.transfer#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.transfer#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.transfer#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.transfer#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.transfer#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_remote_move_request) -> [])
      ~input_serializer:(fun (request : start_remote_move_request) ->
        Json_serializers.start_remote_move_request_to_yojson request)
      ~shape_name:"TransferService.StartRemoteMove" ~service
      ~output_deserializer:Json_deserializers.start_remote_move_response_of_yojson
      ~error_deserializer

  let request context (request : start_remote_move_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_remote_move_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartServer = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.transfer#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.transfer#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.transfer#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.transfer#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.transfer#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_server_request) -> [])
      ~input_serializer:(fun (request : start_server_request) ->
        Json_serializers.start_server_request_to_yojson request)
      ~shape_name:"TransferService.StartServer" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : start_server_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_server_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopServer = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.transfer#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.transfer#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.transfer#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.transfer#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.transfer#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_server_request) -> [])
      ~input_serializer:(fun (request : stop_server_request) ->
        Json_serializers.stop_server_request_to_yojson request)
      ~shape_name:"TransferService.StopServer" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : stop_server_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_server_request) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.transfer#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.transfer#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.transfer#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.transfer#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : tag_resource_request) -> [])
      ~input_serializer:(fun (request : tag_resource_request) ->
        Json_serializers.tag_resource_request_to_yojson request)
      ~shape_name:"TransferService.TagResource" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module TestConnection = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.transfer#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.transfer#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.transfer#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.transfer#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : test_connection_request) -> [])
      ~input_serializer:(fun (request : test_connection_request) ->
        Json_serializers.test_connection_request_to_yojson request)
      ~shape_name:"TransferService.TestConnection" ~service
      ~output_deserializer:Json_deserializers.test_connection_response_of_yojson ~error_deserializer

  let request context (request : test_connection_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : test_connection_request) =
    Smaws_Lib.Direct.call context operation request
end

module TestIdentityProvider = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.transfer#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.transfer#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.transfer#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.transfer#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : test_identity_provider_request) -> [])
      ~input_serializer:(fun (request : test_identity_provider_request) ->
        Json_serializers.test_identity_provider_request_to_yojson request)
      ~shape_name:"TransferService.TestIdentityProvider" ~service
      ~output_deserializer:Json_deserializers.test_identity_provider_response_of_yojson
      ~error_deserializer

  let request context (request : test_identity_provider_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : test_identity_provider_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.transfer#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.transfer#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.transfer#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.transfer#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : untag_resource_request) -> [])
      ~input_serializer:(fun (request : untag_resource_request) ->
        Json_serializers.untag_resource_request_to_yojson request)
      ~shape_name:"TransferService.UntagResource" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateAccess = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.transfer#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.transfer#InvalidRequestException"
    | `ResourceExistsException _ -> "com.amazonaws.transfer#ResourceExistsException"
    | `ResourceNotFoundException _ -> "com.amazonaws.transfer#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.transfer#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.transfer#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceExistsException" ->
          `ResourceExistsException
            (Json_deserializers.resource_exists_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_access_request) -> [])
      ~input_serializer:(fun (request : update_access_request) ->
        Json_serializers.update_access_request_to_yojson request)
      ~shape_name:"TransferService.UpdateAccess" ~service
      ~output_deserializer:Json_deserializers.update_access_response_of_yojson ~error_deserializer

  let request context (request : update_access_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_access_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateAgreement = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.transfer#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.transfer#InvalidRequestException"
    | `ResourceExistsException _ -> "com.amazonaws.transfer#ResourceExistsException"
    | `ResourceNotFoundException _ -> "com.amazonaws.transfer#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.transfer#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.transfer#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceExistsException" ->
          `ResourceExistsException
            (Json_deserializers.resource_exists_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_agreement_request) -> [])
      ~input_serializer:(fun (request : update_agreement_request) ->
        Json_serializers.update_agreement_request_to_yojson request)
      ~shape_name:"TransferService.UpdateAgreement" ~service
      ~output_deserializer:Json_deserializers.update_agreement_response_of_yojson
      ~error_deserializer

  let request context (request : update_agreement_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_agreement_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateCertificate = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.transfer#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.transfer#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.transfer#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.transfer#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.transfer#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_certificate_request) -> [])
      ~input_serializer:(fun (request : update_certificate_request) ->
        Json_serializers.update_certificate_request_to_yojson request)
      ~shape_name:"TransferService.UpdateCertificate" ~service
      ~output_deserializer:Json_deserializers.update_certificate_response_of_yojson
      ~error_deserializer

  let request context (request : update_certificate_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_certificate_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateConnector = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.transfer#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.transfer#InvalidRequestException"
    | `ResourceExistsException _ -> "com.amazonaws.transfer#ResourceExistsException"
    | `ResourceNotFoundException _ -> "com.amazonaws.transfer#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.transfer#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.transfer#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceExistsException" ->
          `ResourceExistsException
            (Json_deserializers.resource_exists_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_connector_request) -> [])
      ~input_serializer:(fun (request : update_connector_request) ->
        Json_serializers.update_connector_request_to_yojson request)
      ~shape_name:"TransferService.UpdateConnector" ~service
      ~output_deserializer:Json_deserializers.update_connector_response_of_yojson
      ~error_deserializer

  let request context (request : update_connector_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_connector_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateHostKey = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.transfer#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.transfer#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.transfer#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.transfer#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.transfer#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_host_key_request) -> [])
      ~input_serializer:(fun (request : update_host_key_request) ->
        Json_serializers.update_host_key_request_to_yojson request)
      ~shape_name:"TransferService.UpdateHostKey" ~service
      ~output_deserializer:Json_deserializers.update_host_key_response_of_yojson ~error_deserializer

  let request context (request : update_host_key_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_host_key_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateProfile = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.transfer#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.transfer#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.transfer#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.transfer#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.transfer#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_profile_request) -> [])
      ~input_serializer:(fun (request : update_profile_request) ->
        Json_serializers.update_profile_request_to_yojson request)
      ~shape_name:"TransferService.UpdateProfile" ~service
      ~output_deserializer:Json_deserializers.update_profile_response_of_yojson ~error_deserializer

  let request context (request : update_profile_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_profile_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateServer = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.transfer#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.transfer#ConflictException"
    | `InternalServiceError _ -> "com.amazonaws.transfer#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.transfer#InvalidRequestException"
    | `ResourceExistsException _ -> "com.amazonaws.transfer#ResourceExistsException"
    | `ResourceNotFoundException _ -> "com.amazonaws.transfer#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.transfer#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.transfer#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceExistsException" ->
          `ResourceExistsException
            (Json_deserializers.resource_exists_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_server_request) -> [])
      ~input_serializer:(fun (request : update_server_request) ->
        Json_serializers.update_server_request_to_yojson request)
      ~shape_name:"TransferService.UpdateServer" ~service
      ~output_deserializer:Json_deserializers.update_server_response_of_yojson ~error_deserializer

  let request context (request : update_server_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_server_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateUser = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.transfer#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.transfer#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.transfer#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.transfer#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.transfer#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_user_request) -> [])
      ~input_serializer:(fun (request : update_user_request) ->
        Json_serializers.update_user_request_to_yojson request)
      ~shape_name:"TransferService.UpdateUser" ~service
      ~output_deserializer:Json_deserializers.update_user_response_of_yojson ~error_deserializer

  let request context (request : update_user_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_user_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateWebApp = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.transfer#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.transfer#ConflictException"
    | `InternalServiceError _ -> "com.amazonaws.transfer#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.transfer#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.transfer#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.transfer#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_web_app_request) -> [])
      ~input_serializer:(fun (request : update_web_app_request) ->
        Json_serializers.update_web_app_request_to_yojson request)
      ~shape_name:"TransferService.UpdateWebApp" ~service
      ~output_deserializer:Json_deserializers.update_web_app_response_of_yojson ~error_deserializer

  let request context (request : update_web_app_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_web_app_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateWebAppCustomization = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.transfer#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.transfer#ConflictException"
    | `InternalServiceError _ -> "com.amazonaws.transfer#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.transfer#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.transfer#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.transfer#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_web_app_customization_request) -> [])
      ~input_serializer:(fun (request : update_web_app_customization_request) ->
        Json_serializers.update_web_app_customization_request_to_yojson request)
      ~shape_name:"TransferService.UpdateWebAppCustomization" ~service
      ~output_deserializer:Json_deserializers.update_web_app_customization_response_of_yojson
      ~error_deserializer

  let request context (request : update_web_app_customization_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_web_app_customization_request) =
    Smaws_Lib.Direct.call context operation request
end
