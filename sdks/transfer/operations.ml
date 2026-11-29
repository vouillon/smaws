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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_agreements_request) (output : list_agreements_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_agreements_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_agreements_response) =
    match Some output.agreements with Some items -> items | None -> []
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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_certificates_request) (output : list_certificates_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_certificates_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_certificates_response) =
    match Some output.certificates with Some items -> items | None -> []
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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_connectors_request) (output : list_connectors_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_connectors_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_connectors_response) =
    match Some output.connectors with Some items -> items | None -> []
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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_profiles_request) (output : list_profiles_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_profiles_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_profiles_response) =
    match Some output.profiles with Some items -> items | None -> []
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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_servers_request) (output : list_servers_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_servers_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_servers_response) =
    match Some output.servers with Some items -> items | None -> []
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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_users_request) (output : list_users_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_users_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_users_response) =
    match Some output.users with Some items -> items | None -> []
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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_web_apps_request) (output : list_web_apps_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_web_apps_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_web_apps_response) =
    match Some output.web_apps with Some items -> items | None -> []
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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_workflows_request) (output : list_workflows_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_workflows_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_workflows_response) =
    match Some output.workflows with Some items -> items | None -> []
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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_accesses_request) (output : list_accesses_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_accesses_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_accesses_response) =
    match Some output.accesses with Some items -> items | None -> []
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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_executions_request) (output : list_executions_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_executions_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_executions_response) =
    match Some output.executions with Some items -> items | None -> []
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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_file_transfer_results_request)
          (output : list_file_transfer_results_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_file_transfer_results_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_file_transfer_results_response) =
    match Some output.file_transfer_results with Some items -> items | None -> []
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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_security_policies_request) (output : list_security_policies_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_security_policies_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_security_policies_response) =
    match Some output.security_policy_names with Some items -> items | None -> []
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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_tags_for_resource_request) (output : list_tags_for_resource_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_tags_for_resource_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_tags_for_resource_response) =
    match output.tags with Some items -> items | None -> []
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

module Waiters = struct
  let rec jmespath_of_describe_server_response (x : describe_server_response) =
    Smaws_Lib.Jmespath.Object [ ("Server", jmespath_of_described_server x.server) ]

  and jmespath_of_described_server (x : described_server) =
    Smaws_Lib.Jmespath.Object
      [
        ( "IpAddressType",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_ip_address_type v)
            x.ip_address_type );
        ( "As2ServiceManagedEgressIpAddresses",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_service_managed_egress_ip_addresses v)
            x.as2_service_managed_egress_ip_addresses );
        ( "S3StorageOptions",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_s3_storage_options v)
            x.s3_storage_options );
        ( "StructuredLogDestinations",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_structured_log_destinations v)
            x.structured_log_destinations );
        ( "WorkflowDetails",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_workflow_details v)
            x.workflow_details );
        ( "UserCount",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.user_count );
        ("Tags", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_tags v) x.tags);
        ("State", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_state v) x.state);
        ( "ServerId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.server_id );
        ( "SecurityPolicyName",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.security_policy_name );
        ( "Protocols",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_protocols v) x.protocols );
        ( "PreAuthenticationLoginBanner",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.pre_authentication_login_banner );
        ( "PostAuthenticationLoginBanner",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.post_authentication_login_banner );
        ( "LoggingRole",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.logging_role
        );
        ( "IdentityProviderType",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_identity_provider_type v)
            x.identity_provider_type );
        ( "IdentityProviderDetails",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_identity_provider_details v)
            x.identity_provider_details );
        ( "HostKeyFingerprint",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.host_key_fingerprint );
        ( "EndpointType",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_endpoint_type v) x.endpoint_type
        );
        ( "EndpointDetails",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_endpoint_details v)
            x.endpoint_details );
        ("Domain", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_domain v) x.domain);
        ( "ProtocolDetails",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_protocol_details v)
            x.protocol_details );
        ( "Certificate",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.certificate );
        ("Arn", Smaws_Lib.Jmespath.String x.arn);
      ]

  and jmespath_of_ip_address_type (x : ip_address_type) =
    Smaws_Lib.Jmespath.String
      (match x with DUALSTACK -> "DUALSTACK" | IPV4 -> "IPV4" | Unknown_value v -> v)

  and jmespath_of_service_managed_egress_ip_addresses (x : service_managed_egress_ip_addresses) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_s3_storage_options (x : s3_storage_options) =
    Smaws_Lib.Jmespath.Object
      [
        ( "DirectoryListingOptimization",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_directory_listing_optimization v)
            x.directory_listing_optimization );
      ]

  and jmespath_of_directory_listing_optimization (x : directory_listing_optimization) =
    Smaws_Lib.Jmespath.String
      (match x with DISABLED -> "DISABLED" | ENABLED -> "ENABLED" | Unknown_value v -> v)

  and jmespath_of_structured_log_destinations (x : structured_log_destinations) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_workflow_details (x : workflow_details) =
    Smaws_Lib.Jmespath.Object
      [
        ( "OnPartialUpload",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_on_partial_upload_workflow_details v)
            x.on_partial_upload );
        ( "OnUpload",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_on_upload_workflow_details v)
            x.on_upload );
      ]

  and jmespath_of_on_partial_upload_workflow_details (x : on_partial_upload_workflow_details) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_workflow_detail v) x)

  and jmespath_of_workflow_detail (x : workflow_detail) =
    Smaws_Lib.Jmespath.Object
      [
        ("ExecutionRole", Smaws_Lib.Jmespath.String x.execution_role);
        ("WorkflowId", Smaws_Lib.Jmespath.String x.workflow_id);
      ]

  and jmespath_of_on_upload_workflow_details (x : on_upload_workflow_details) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_workflow_detail v) x)

  and jmespath_of_tags (x : tags) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_tag v) x)

  and jmespath_of_tag (x : tag) =
    Smaws_Lib.Jmespath.Object
      [ ("Value", Smaws_Lib.Jmespath.String x.value); ("Key", Smaws_Lib.Jmespath.String x.key) ]

  and jmespath_of_state (x : state) =
    Smaws_Lib.Jmespath.String
      (match x with
      | STOP_FAILED -> "STOP_FAILED"
      | START_FAILED -> "START_FAILED"
      | STOPPING -> "STOPPING"
      | STARTING -> "STARTING"
      | ONLINE -> "ONLINE"
      | OFFLINE -> "OFFLINE"
      | Unknown_value v -> v)

  and jmespath_of_protocols (x : protocols) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_protocol v) x)

  and jmespath_of_protocol (x : protocol) =
    Smaws_Lib.Jmespath.String
      (match x with
      | AS2 -> "AS2"
      | FTPS -> "FTPS"
      | FTP -> "FTP"
      | SFTP -> "SFTP"
      | Unknown_value v -> v)

  and jmespath_of_identity_provider_type (x : identity_provider_type) =
    Smaws_Lib.Jmespath.String
      (match x with
      | AWS_LAMBDA -> "AWS_LAMBDA"
      | AWS_DIRECTORY_SERVICE -> "AWS_DIRECTORY_SERVICE"
      | API_GATEWAY -> "API_GATEWAY"
      | SERVICE_MANAGED -> "SERVICE_MANAGED"
      | Unknown_value v -> v)

  and jmespath_of_identity_provider_details (x : identity_provider_details) =
    Smaws_Lib.Jmespath.Object
      [
        ( "SftpAuthenticationMethods",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_sftp_authentication_methods v)
            x.sftp_authentication_methods );
        ( "Function",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.\#function );
        ( "DirectoryId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.directory_id
        );
        ( "InvocationRole",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.invocation_role );
        ("Url", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.url);
      ]

  and jmespath_of_sftp_authentication_methods (x : sftp_authentication_methods) =
    Smaws_Lib.Jmespath.String
      (match x with
      | PUBLIC_KEY_AND_PASSWORD -> "PUBLIC_KEY_AND_PASSWORD"
      | PUBLIC_KEY_OR_PASSWORD -> "PUBLIC_KEY_OR_PASSWORD"
      | PUBLIC_KEY -> "PUBLIC_KEY"
      | PASSWORD -> "PASSWORD"
      | Unknown_value v -> v)

  and jmespath_of_endpoint_type (x : endpoint_type) =
    Smaws_Lib.Jmespath.String
      (match x with
      | VPC_ENDPOINT -> "VPC_ENDPOINT"
      | VPC -> "VPC"
      | PUBLIC -> "PUBLIC"
      | Unknown_value v -> v)

  and jmespath_of_endpoint_details (x : endpoint_details) =
    Smaws_Lib.Jmespath.Object
      [
        ( "SecurityGroupIds",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_security_group_ids v)
            x.security_group_ids );
        ("VpcId", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.vpc_id);
        ( "VpcEndpointId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.vpc_endpoint_id );
        ( "SubnetIds",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_subnet_ids v) x.subnet_ids );
        ( "AddressAllocationIds",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_address_allocation_ids v)
            x.address_allocation_ids );
      ]

  and jmespath_of_security_group_ids (x : security_group_ids) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_subnet_ids (x : subnet_ids) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_address_allocation_ids (x : address_allocation_ids) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_domain (x : domain) =
    Smaws_Lib.Jmespath.String (match x with EFS -> "EFS" | S3 -> "S3" | Unknown_value v -> v)

  and jmespath_of_protocol_details (x : protocol_details) =
    Smaws_Lib.Jmespath.Object
      [
        ( "As2Transports",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_as2_transports v)
            x.as2_transports );
        ( "SetStatOption",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_set_stat_option v)
            x.set_stat_option );
        ( "TlsSessionResumptionMode",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_tls_session_resumption_mode v)
            x.tls_session_resumption_mode );
        ( "PassiveIp",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.passive_ip );
      ]

  and jmespath_of_as2_transports (x : as2_transports) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_as2_transport v) x)

  and jmespath_of_as2_transport (x : as2_transport) =
    Smaws_Lib.Jmespath.String (match x with HTTP -> "HTTP" | Unknown_value v -> v)

  and jmespath_of_set_stat_option (x : set_stat_option) =
    Smaws_Lib.Jmespath.String
      (match x with ENABLE_NO_OP -> "ENABLE_NO_OP" | DEFAULT -> "DEFAULT" | Unknown_value v -> v)

  and jmespath_of_tls_session_resumption_mode (x : tls_session_resumption_mode) =
    Smaws_Lib.Jmespath.String
      (match x with
      | ENFORCED -> "ENFORCED"
      | ENABLED -> "ENABLED"
      | DISABLED -> "DISABLED"
      | Unknown_value v -> v)

  let server_offline =
    {
      Smaws_Lib.Waiter.name = "ServerOffline";
      operation = DescribeServer.operation;
      to_jmespath = jmespath_of_describe_server_response;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Server.State";
                  expected = "OFFLINE";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Server.State";
                  expected = "STOP_FAILED";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
        ];
      min_delay = 30.;
      max_delay = 3600.;
    }

  let wait_until_server_offline context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait server_offline input

  let server_online =
    {
      Smaws_Lib.Waiter.name = "ServerOnline";
      operation = DescribeServer.operation;
      to_jmespath = jmespath_of_describe_server_response;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Server.State";
                  expected = "ONLINE";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Server.State";
                  expected = "START_FAILED";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
        ];
      min_delay = 30.;
      max_delay = 3600.;
    }

  let wait_until_server_online context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait server_online input
end
