open Types
open Service_metadata

module CancelResourceRequest = struct
  let error_to_string = function
    | `ConcurrentModificationException _ ->
        "com.amazonaws.cloudcontrol#ConcurrentModificationException"
    | `RequestTokenNotFoundException _ -> "com.amazonaws.cloudcontrol#RequestTokenNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "RequestTokenNotFoundException" ->
          `RequestTokenNotFoundException
            (Json_deserializers.request_token_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : cancel_resource_request_input) -> [])
      ~input_serializer:(fun (request : cancel_resource_request_input) ->
        Json_serializers.cancel_resource_request_input_to_yojson request)
      ~shape_name:"CloudApiService.CancelResourceRequest" ~service
      ~output_deserializer:Json_deserializers.cancel_resource_request_output_of_yojson
      ~error_deserializer

  let request context (request : cancel_resource_request_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : cancel_resource_request_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateResource = struct
  let error_to_string = function
    | `AlreadyExistsException _ -> "com.amazonaws.cloudcontrol#AlreadyExistsException"
    | `ClientTokenConflictException _ -> "com.amazonaws.cloudcontrol#ClientTokenConflictException"
    | `ConcurrentOperationException _ -> "com.amazonaws.cloudcontrol#ConcurrentOperationException"
    | `GeneralServiceException _ -> "com.amazonaws.cloudcontrol#GeneralServiceException"
    | `HandlerFailureException _ -> "com.amazonaws.cloudcontrol#HandlerFailureException"
    | `HandlerInternalFailureException _ ->
        "com.amazonaws.cloudcontrol#HandlerInternalFailureException"
    | `InvalidCredentialsException _ -> "com.amazonaws.cloudcontrol#InvalidCredentialsException"
    | `InvalidRequestException _ -> "com.amazonaws.cloudcontrol#InvalidRequestException"
    | `NetworkFailureException _ -> "com.amazonaws.cloudcontrol#NetworkFailureException"
    | `NotStabilizedException _ -> "com.amazonaws.cloudcontrol#NotStabilizedException"
    | `NotUpdatableException _ -> "com.amazonaws.cloudcontrol#NotUpdatableException"
    | `PrivateTypeException _ -> "com.amazonaws.cloudcontrol#PrivateTypeException"
    | `ResourceConflictException _ -> "com.amazonaws.cloudcontrol#ResourceConflictException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudcontrol#ResourceNotFoundException"
    | `ServiceInternalErrorException _ -> "com.amazonaws.cloudcontrol#ServiceInternalErrorException"
    | `ServiceLimitExceededException _ -> "com.amazonaws.cloudcontrol#ServiceLimitExceededException"
    | `ThrottlingException _ -> "com.amazonaws.cloudcontrol#ThrottlingException"
    | `TypeNotFoundException _ -> "com.amazonaws.cloudcontrol#TypeNotFoundException"
    | `UnsupportedActionException _ -> "com.amazonaws.cloudcontrol#UnsupportedActionException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AlreadyExistsException" ->
          `AlreadyExistsException (Json_deserializers.already_exists_exception_of_yojson tree path)
      | _, "ClientTokenConflictException" ->
          `ClientTokenConflictException
            (Json_deserializers.client_token_conflict_exception_of_yojson tree path)
      | _, "ConcurrentOperationException" ->
          `ConcurrentOperationException
            (Json_deserializers.concurrent_operation_exception_of_yojson tree path)
      | _, "GeneralServiceException" ->
          `GeneralServiceException
            (Json_deserializers.general_service_exception_of_yojson tree path)
      | _, "HandlerFailureException" ->
          `HandlerFailureException
            (Json_deserializers.handler_failure_exception_of_yojson tree path)
      | _, "HandlerInternalFailureException" ->
          `HandlerInternalFailureException
            (Json_deserializers.handler_internal_failure_exception_of_yojson tree path)
      | _, "InvalidCredentialsException" ->
          `InvalidCredentialsException
            (Json_deserializers.invalid_credentials_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "NetworkFailureException" ->
          `NetworkFailureException
            (Json_deserializers.network_failure_exception_of_yojson tree path)
      | _, "NotStabilizedException" ->
          `NotStabilizedException (Json_deserializers.not_stabilized_exception_of_yojson tree path)
      | _, "NotUpdatableException" ->
          `NotUpdatableException (Json_deserializers.not_updatable_exception_of_yojson tree path)
      | _, "PrivateTypeException" ->
          `PrivateTypeException (Json_deserializers.private_type_exception_of_yojson tree path)
      | _, "ResourceConflictException" ->
          `ResourceConflictException
            (Json_deserializers.resource_conflict_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceInternalErrorException" ->
          `ServiceInternalErrorException
            (Json_deserializers.service_internal_error_exception_of_yojson tree path)
      | _, "ServiceLimitExceededException" ->
          `ServiceLimitExceededException
            (Json_deserializers.service_limit_exceeded_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "TypeNotFoundException" ->
          `TypeNotFoundException (Json_deserializers.type_not_found_exception_of_yojson tree path)
      | _, "UnsupportedActionException" ->
          `UnsupportedActionException
            (Json_deserializers.unsupported_action_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_resource_input) -> [])
      ~input_serializer:(fun (request : create_resource_input) ->
        Json_serializers.create_resource_input_to_yojson request)
      ~shape_name:"CloudApiService.CreateResource" ~service
      ~output_deserializer:Json_deserializers.create_resource_output_of_yojson ~error_deserializer

  let request context (request : create_resource_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_resource_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteResource = struct
  let error_to_string = function
    | `AlreadyExistsException _ -> "com.amazonaws.cloudcontrol#AlreadyExistsException"
    | `ClientTokenConflictException _ -> "com.amazonaws.cloudcontrol#ClientTokenConflictException"
    | `ConcurrentOperationException _ -> "com.amazonaws.cloudcontrol#ConcurrentOperationException"
    | `GeneralServiceException _ -> "com.amazonaws.cloudcontrol#GeneralServiceException"
    | `HandlerFailureException _ -> "com.amazonaws.cloudcontrol#HandlerFailureException"
    | `HandlerInternalFailureException _ ->
        "com.amazonaws.cloudcontrol#HandlerInternalFailureException"
    | `InvalidCredentialsException _ -> "com.amazonaws.cloudcontrol#InvalidCredentialsException"
    | `InvalidRequestException _ -> "com.amazonaws.cloudcontrol#InvalidRequestException"
    | `NetworkFailureException _ -> "com.amazonaws.cloudcontrol#NetworkFailureException"
    | `NotStabilizedException _ -> "com.amazonaws.cloudcontrol#NotStabilizedException"
    | `NotUpdatableException _ -> "com.amazonaws.cloudcontrol#NotUpdatableException"
    | `PrivateTypeException _ -> "com.amazonaws.cloudcontrol#PrivateTypeException"
    | `ResourceConflictException _ -> "com.amazonaws.cloudcontrol#ResourceConflictException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudcontrol#ResourceNotFoundException"
    | `ServiceInternalErrorException _ -> "com.amazonaws.cloudcontrol#ServiceInternalErrorException"
    | `ServiceLimitExceededException _ -> "com.amazonaws.cloudcontrol#ServiceLimitExceededException"
    | `ThrottlingException _ -> "com.amazonaws.cloudcontrol#ThrottlingException"
    | `TypeNotFoundException _ -> "com.amazonaws.cloudcontrol#TypeNotFoundException"
    | `UnsupportedActionException _ -> "com.amazonaws.cloudcontrol#UnsupportedActionException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AlreadyExistsException" ->
          `AlreadyExistsException (Json_deserializers.already_exists_exception_of_yojson tree path)
      | _, "ClientTokenConflictException" ->
          `ClientTokenConflictException
            (Json_deserializers.client_token_conflict_exception_of_yojson tree path)
      | _, "ConcurrentOperationException" ->
          `ConcurrentOperationException
            (Json_deserializers.concurrent_operation_exception_of_yojson tree path)
      | _, "GeneralServiceException" ->
          `GeneralServiceException
            (Json_deserializers.general_service_exception_of_yojson tree path)
      | _, "HandlerFailureException" ->
          `HandlerFailureException
            (Json_deserializers.handler_failure_exception_of_yojson tree path)
      | _, "HandlerInternalFailureException" ->
          `HandlerInternalFailureException
            (Json_deserializers.handler_internal_failure_exception_of_yojson tree path)
      | _, "InvalidCredentialsException" ->
          `InvalidCredentialsException
            (Json_deserializers.invalid_credentials_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "NetworkFailureException" ->
          `NetworkFailureException
            (Json_deserializers.network_failure_exception_of_yojson tree path)
      | _, "NotStabilizedException" ->
          `NotStabilizedException (Json_deserializers.not_stabilized_exception_of_yojson tree path)
      | _, "NotUpdatableException" ->
          `NotUpdatableException (Json_deserializers.not_updatable_exception_of_yojson tree path)
      | _, "PrivateTypeException" ->
          `PrivateTypeException (Json_deserializers.private_type_exception_of_yojson tree path)
      | _, "ResourceConflictException" ->
          `ResourceConflictException
            (Json_deserializers.resource_conflict_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceInternalErrorException" ->
          `ServiceInternalErrorException
            (Json_deserializers.service_internal_error_exception_of_yojson tree path)
      | _, "ServiceLimitExceededException" ->
          `ServiceLimitExceededException
            (Json_deserializers.service_limit_exceeded_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "TypeNotFoundException" ->
          `TypeNotFoundException (Json_deserializers.type_not_found_exception_of_yojson tree path)
      | _, "UnsupportedActionException" ->
          `UnsupportedActionException
            (Json_deserializers.unsupported_action_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_resource_input) -> [])
      ~input_serializer:(fun (request : delete_resource_input) ->
        Json_serializers.delete_resource_input_to_yojson request)
      ~shape_name:"CloudApiService.DeleteResource" ~service
      ~output_deserializer:Json_deserializers.delete_resource_output_of_yojson ~error_deserializer

  let request context (request : delete_resource_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_resource_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetResource = struct
  let error_to_string = function
    | `AlreadyExistsException _ -> "com.amazonaws.cloudcontrol#AlreadyExistsException"
    | `GeneralServiceException _ -> "com.amazonaws.cloudcontrol#GeneralServiceException"
    | `HandlerFailureException _ -> "com.amazonaws.cloudcontrol#HandlerFailureException"
    | `HandlerInternalFailureException _ ->
        "com.amazonaws.cloudcontrol#HandlerInternalFailureException"
    | `InvalidCredentialsException _ -> "com.amazonaws.cloudcontrol#InvalidCredentialsException"
    | `InvalidRequestException _ -> "com.amazonaws.cloudcontrol#InvalidRequestException"
    | `NetworkFailureException _ -> "com.amazonaws.cloudcontrol#NetworkFailureException"
    | `NotStabilizedException _ -> "com.amazonaws.cloudcontrol#NotStabilizedException"
    | `NotUpdatableException _ -> "com.amazonaws.cloudcontrol#NotUpdatableException"
    | `PrivateTypeException _ -> "com.amazonaws.cloudcontrol#PrivateTypeException"
    | `ResourceConflictException _ -> "com.amazonaws.cloudcontrol#ResourceConflictException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudcontrol#ResourceNotFoundException"
    | `ServiceInternalErrorException _ -> "com.amazonaws.cloudcontrol#ServiceInternalErrorException"
    | `ServiceLimitExceededException _ -> "com.amazonaws.cloudcontrol#ServiceLimitExceededException"
    | `ThrottlingException _ -> "com.amazonaws.cloudcontrol#ThrottlingException"
    | `TypeNotFoundException _ -> "com.amazonaws.cloudcontrol#TypeNotFoundException"
    | `UnsupportedActionException _ -> "com.amazonaws.cloudcontrol#UnsupportedActionException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AlreadyExistsException" ->
          `AlreadyExistsException (Json_deserializers.already_exists_exception_of_yojson tree path)
      | _, "GeneralServiceException" ->
          `GeneralServiceException
            (Json_deserializers.general_service_exception_of_yojson tree path)
      | _, "HandlerFailureException" ->
          `HandlerFailureException
            (Json_deserializers.handler_failure_exception_of_yojson tree path)
      | _, "HandlerInternalFailureException" ->
          `HandlerInternalFailureException
            (Json_deserializers.handler_internal_failure_exception_of_yojson tree path)
      | _, "InvalidCredentialsException" ->
          `InvalidCredentialsException
            (Json_deserializers.invalid_credentials_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "NetworkFailureException" ->
          `NetworkFailureException
            (Json_deserializers.network_failure_exception_of_yojson tree path)
      | _, "NotStabilizedException" ->
          `NotStabilizedException (Json_deserializers.not_stabilized_exception_of_yojson tree path)
      | _, "NotUpdatableException" ->
          `NotUpdatableException (Json_deserializers.not_updatable_exception_of_yojson tree path)
      | _, "PrivateTypeException" ->
          `PrivateTypeException (Json_deserializers.private_type_exception_of_yojson tree path)
      | _, "ResourceConflictException" ->
          `ResourceConflictException
            (Json_deserializers.resource_conflict_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceInternalErrorException" ->
          `ServiceInternalErrorException
            (Json_deserializers.service_internal_error_exception_of_yojson tree path)
      | _, "ServiceLimitExceededException" ->
          `ServiceLimitExceededException
            (Json_deserializers.service_limit_exceeded_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "TypeNotFoundException" ->
          `TypeNotFoundException (Json_deserializers.type_not_found_exception_of_yojson tree path)
      | _, "UnsupportedActionException" ->
          `UnsupportedActionException
            (Json_deserializers.unsupported_action_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_resource_input) -> [])
      ~input_serializer:(fun (request : get_resource_input) ->
        Json_serializers.get_resource_input_to_yojson request)
      ~shape_name:"CloudApiService.GetResource" ~service
      ~output_deserializer:Json_deserializers.get_resource_output_of_yojson ~error_deserializer

  let request context (request : get_resource_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_resource_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetResourceRequestStatus = struct
  let error_to_string = function
    | `RequestTokenNotFoundException _ -> "com.amazonaws.cloudcontrol#RequestTokenNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "RequestTokenNotFoundException" ->
          `RequestTokenNotFoundException
            (Json_deserializers.request_token_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_resource_request_status_input) -> [])
      ~input_serializer:(fun (request : get_resource_request_status_input) ->
        Json_serializers.get_resource_request_status_input_to_yojson request)
      ~shape_name:"CloudApiService.GetResourceRequestStatus" ~service
      ~output_deserializer:Json_deserializers.get_resource_request_status_output_of_yojson
      ~error_deserializer

  let request context (request : get_resource_request_status_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_resource_request_status_input) =
    Smaws_Lib.Direct.call context operation request
end

module ListResourceRequests = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_resource_requests_input) -> [])
      ~input_serializer:(fun (request : list_resource_requests_input) ->
        Json_serializers.list_resource_requests_input_to_yojson request)
      ~shape_name:"CloudApiService.ListResourceRequests" ~service
      ~output_deserializer:Json_deserializers.list_resource_requests_output_of_yojson
      ~error_deserializer

  let request context (request : list_resource_requests_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_resource_requests_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_resource_requests_input) (output : list_resource_requests_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_resource_requests_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_resource_requests_output) =
    match output.resource_request_status_summaries with Some items -> items | None -> []
end

module ListResources = struct
  let error_to_string = function
    | `AlreadyExistsException _ -> "com.amazonaws.cloudcontrol#AlreadyExistsException"
    | `GeneralServiceException _ -> "com.amazonaws.cloudcontrol#GeneralServiceException"
    | `HandlerFailureException _ -> "com.amazonaws.cloudcontrol#HandlerFailureException"
    | `HandlerInternalFailureException _ ->
        "com.amazonaws.cloudcontrol#HandlerInternalFailureException"
    | `InvalidCredentialsException _ -> "com.amazonaws.cloudcontrol#InvalidCredentialsException"
    | `InvalidRequestException _ -> "com.amazonaws.cloudcontrol#InvalidRequestException"
    | `NetworkFailureException _ -> "com.amazonaws.cloudcontrol#NetworkFailureException"
    | `NotStabilizedException _ -> "com.amazonaws.cloudcontrol#NotStabilizedException"
    | `NotUpdatableException _ -> "com.amazonaws.cloudcontrol#NotUpdatableException"
    | `PrivateTypeException _ -> "com.amazonaws.cloudcontrol#PrivateTypeException"
    | `ResourceConflictException _ -> "com.amazonaws.cloudcontrol#ResourceConflictException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudcontrol#ResourceNotFoundException"
    | `ServiceInternalErrorException _ -> "com.amazonaws.cloudcontrol#ServiceInternalErrorException"
    | `ServiceLimitExceededException _ -> "com.amazonaws.cloudcontrol#ServiceLimitExceededException"
    | `ThrottlingException _ -> "com.amazonaws.cloudcontrol#ThrottlingException"
    | `TypeNotFoundException _ -> "com.amazonaws.cloudcontrol#TypeNotFoundException"
    | `UnsupportedActionException _ -> "com.amazonaws.cloudcontrol#UnsupportedActionException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AlreadyExistsException" ->
          `AlreadyExistsException (Json_deserializers.already_exists_exception_of_yojson tree path)
      | _, "GeneralServiceException" ->
          `GeneralServiceException
            (Json_deserializers.general_service_exception_of_yojson tree path)
      | _, "HandlerFailureException" ->
          `HandlerFailureException
            (Json_deserializers.handler_failure_exception_of_yojson tree path)
      | _, "HandlerInternalFailureException" ->
          `HandlerInternalFailureException
            (Json_deserializers.handler_internal_failure_exception_of_yojson tree path)
      | _, "InvalidCredentialsException" ->
          `InvalidCredentialsException
            (Json_deserializers.invalid_credentials_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "NetworkFailureException" ->
          `NetworkFailureException
            (Json_deserializers.network_failure_exception_of_yojson tree path)
      | _, "NotStabilizedException" ->
          `NotStabilizedException (Json_deserializers.not_stabilized_exception_of_yojson tree path)
      | _, "NotUpdatableException" ->
          `NotUpdatableException (Json_deserializers.not_updatable_exception_of_yojson tree path)
      | _, "PrivateTypeException" ->
          `PrivateTypeException (Json_deserializers.private_type_exception_of_yojson tree path)
      | _, "ResourceConflictException" ->
          `ResourceConflictException
            (Json_deserializers.resource_conflict_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceInternalErrorException" ->
          `ServiceInternalErrorException
            (Json_deserializers.service_internal_error_exception_of_yojson tree path)
      | _, "ServiceLimitExceededException" ->
          `ServiceLimitExceededException
            (Json_deserializers.service_limit_exceeded_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "TypeNotFoundException" ->
          `TypeNotFoundException (Json_deserializers.type_not_found_exception_of_yojson tree path)
      | _, "UnsupportedActionException" ->
          `UnsupportedActionException
            (Json_deserializers.unsupported_action_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_resources_input) -> [])
      ~input_serializer:(fun (request : list_resources_input) ->
        Json_serializers.list_resources_input_to_yojson request)
      ~shape_name:"CloudApiService.ListResources" ~service
      ~output_deserializer:Json_deserializers.list_resources_output_of_yojson ~error_deserializer

  let request context (request : list_resources_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_resources_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_resources_input) (output : list_resources_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_resources_input) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_resources_output) =
    match output.resource_descriptions with Some items -> items | None -> []
end

module UpdateResource = struct
  let error_to_string = function
    | `AlreadyExistsException _ -> "com.amazonaws.cloudcontrol#AlreadyExistsException"
    | `ClientTokenConflictException _ -> "com.amazonaws.cloudcontrol#ClientTokenConflictException"
    | `ConcurrentOperationException _ -> "com.amazonaws.cloudcontrol#ConcurrentOperationException"
    | `GeneralServiceException _ -> "com.amazonaws.cloudcontrol#GeneralServiceException"
    | `HandlerFailureException _ -> "com.amazonaws.cloudcontrol#HandlerFailureException"
    | `HandlerInternalFailureException _ ->
        "com.amazonaws.cloudcontrol#HandlerInternalFailureException"
    | `InvalidCredentialsException _ -> "com.amazonaws.cloudcontrol#InvalidCredentialsException"
    | `InvalidRequestException _ -> "com.amazonaws.cloudcontrol#InvalidRequestException"
    | `NetworkFailureException _ -> "com.amazonaws.cloudcontrol#NetworkFailureException"
    | `NotStabilizedException _ -> "com.amazonaws.cloudcontrol#NotStabilizedException"
    | `NotUpdatableException _ -> "com.amazonaws.cloudcontrol#NotUpdatableException"
    | `PrivateTypeException _ -> "com.amazonaws.cloudcontrol#PrivateTypeException"
    | `ResourceConflictException _ -> "com.amazonaws.cloudcontrol#ResourceConflictException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudcontrol#ResourceNotFoundException"
    | `ServiceInternalErrorException _ -> "com.amazonaws.cloudcontrol#ServiceInternalErrorException"
    | `ServiceLimitExceededException _ -> "com.amazonaws.cloudcontrol#ServiceLimitExceededException"
    | `ThrottlingException _ -> "com.amazonaws.cloudcontrol#ThrottlingException"
    | `TypeNotFoundException _ -> "com.amazonaws.cloudcontrol#TypeNotFoundException"
    | `UnsupportedActionException _ -> "com.amazonaws.cloudcontrol#UnsupportedActionException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AlreadyExistsException" ->
          `AlreadyExistsException (Json_deserializers.already_exists_exception_of_yojson tree path)
      | _, "ClientTokenConflictException" ->
          `ClientTokenConflictException
            (Json_deserializers.client_token_conflict_exception_of_yojson tree path)
      | _, "ConcurrentOperationException" ->
          `ConcurrentOperationException
            (Json_deserializers.concurrent_operation_exception_of_yojson tree path)
      | _, "GeneralServiceException" ->
          `GeneralServiceException
            (Json_deserializers.general_service_exception_of_yojson tree path)
      | _, "HandlerFailureException" ->
          `HandlerFailureException
            (Json_deserializers.handler_failure_exception_of_yojson tree path)
      | _, "HandlerInternalFailureException" ->
          `HandlerInternalFailureException
            (Json_deserializers.handler_internal_failure_exception_of_yojson tree path)
      | _, "InvalidCredentialsException" ->
          `InvalidCredentialsException
            (Json_deserializers.invalid_credentials_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "NetworkFailureException" ->
          `NetworkFailureException
            (Json_deserializers.network_failure_exception_of_yojson tree path)
      | _, "NotStabilizedException" ->
          `NotStabilizedException (Json_deserializers.not_stabilized_exception_of_yojson tree path)
      | _, "NotUpdatableException" ->
          `NotUpdatableException (Json_deserializers.not_updatable_exception_of_yojson tree path)
      | _, "PrivateTypeException" ->
          `PrivateTypeException (Json_deserializers.private_type_exception_of_yojson tree path)
      | _, "ResourceConflictException" ->
          `ResourceConflictException
            (Json_deserializers.resource_conflict_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceInternalErrorException" ->
          `ServiceInternalErrorException
            (Json_deserializers.service_internal_error_exception_of_yojson tree path)
      | _, "ServiceLimitExceededException" ->
          `ServiceLimitExceededException
            (Json_deserializers.service_limit_exceeded_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "TypeNotFoundException" ->
          `TypeNotFoundException (Json_deserializers.type_not_found_exception_of_yojson tree path)
      | _, "UnsupportedActionException" ->
          `UnsupportedActionException
            (Json_deserializers.unsupported_action_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_resource_input) -> [])
      ~input_serializer:(fun (request : update_resource_input) ->
        Json_serializers.update_resource_input_to_yojson request)
      ~shape_name:"CloudApiService.UpdateResource" ~service
      ~output_deserializer:Json_deserializers.update_resource_output_of_yojson ~error_deserializer

  let request context (request : update_resource_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_resource_input) =
    Smaws_Lib.Direct.call context operation request
end

module Waiters = struct
  let rec jmespath_of_get_resource_request_status_output (x : get_resource_request_status_output) =
    Smaws_Lib.Jmespath.Object
      [
        ( "HooksProgressEvent",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_hooks_progress_event v)
            x.hooks_progress_event );
        ( "ProgressEvent",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_progress_event v)
            x.progress_event );
      ]

  and jmespath_of_hooks_progress_event (x : hooks_progress_event) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_hook_progress_event v) x)

  and jmespath_of_hook_progress_event (x : hook_progress_event) =
    Smaws_Lib.Jmespath.Object
      [
        ( "FailureMode",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.failure_mode
        );
        ( "HookStatusMessage",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.hook_status_message );
        ( "HookEventTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.hook_event_time );
        ( "HookStatus",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.hook_status );
        ( "InvocationPoint",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.invocation_point );
        ( "HookTypeArn",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.hook_type_arn
        );
        ( "HookTypeVersionId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.hook_type_version_id );
        ( "HookTypeName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.hook_type_name
        );
      ]

  and jmespath_of_progress_event (x : progress_event) =
    Smaws_Lib.Jmespath.Object
      [
        ( "RetryAfter",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.retry_after );
        ( "ErrorCode",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_handler_error_code v)
            x.error_code );
        ( "StatusMessage",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.status_message
        );
        ( "ResourceModel",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.resource_model
        );
        ( "EventTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.event_time );
        ( "OperationStatus",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_operation_status v)
            x.operation_status );
        ( "Operation",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_operation v) x.operation );
        ( "HooksRequestToken",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.hooks_request_token );
        ( "RequestToken",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.request_token
        );
        ( "Identifier",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.identifier );
        ( "TypeName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.type_name );
      ]

  and jmespath_of_handler_error_code (x : handler_error_code) =
    Smaws_Lib.Jmespath.String
      (match x with
      | NOT_UPDATABLE -> "NotUpdatable"
      | INVALID_REQUEST -> "InvalidRequest"
      | ACCESS_DENIED -> "AccessDenied"
      | UNAUTHORIZED_TAGGING_OPERATION -> "UnauthorizedTaggingOperation"
      | INVALID_CREDENTIALS -> "InvalidCredentials"
      | ALREADY_EXISTS -> "AlreadyExists"
      | NOT_FOUND -> "NotFound"
      | RESOURCE_CONFLICT -> "ResourceConflict"
      | THROTTLING -> "Throttling"
      | SERVICE_LIMIT_EXCEEDED -> "ServiceLimitExceeded"
      | NOT_STABILIZED -> "NotStabilized"
      | GENERAL_SERVICE_EXCEPTION -> "GeneralServiceException"
      | SERVICE_INTERNAL_ERROR -> "ServiceInternalError"
      | SERVICE_TIMEOUT -> "ServiceTimeout"
      | NETWORK_FAILURE -> "NetworkFailure"
      | INTERNAL_FAILURE -> "InternalFailure"
      | Unknown_value v -> v)

  and jmespath_of_operation_status (x : operation_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | PENDING -> "PENDING"
      | IN_PROGRESS -> "IN_PROGRESS"
      | SUCCESS -> "SUCCESS"
      | FAILED -> "FAILED"
      | CANCEL_IN_PROGRESS -> "CANCEL_IN_PROGRESS"
      | CANCEL_COMPLETE -> "CANCEL_COMPLETE"
      | Unknown_value v -> v)

  and jmespath_of_operation (x : operation) =
    Smaws_Lib.Jmespath.String
      (match x with
      | CREATE -> "CREATE"
      | DELETE -> "DELETE"
      | UPDATE -> "UPDATE"
      | Unknown_value v -> v)

  let resource_request_success =
    {
      Smaws_Lib.Waiter.name = "ResourceRequestSuccess";
      operation = GetResourceRequestStatus.operation;
      to_jmespath = jmespath_of_get_resource_request_status_output;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ProgressEvent.OperationStatus";
                  expected = "SUCCESS";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ProgressEvent.OperationStatus";
                  expected = "FAILED";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ProgressEvent.OperationStatus";
                  expected = "CANCEL_COMPLETE";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
        ];
      min_delay = 5.;
      max_delay = 120.;
    }

  let wait_until_resource_request_success context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait resource_request_success input
end
