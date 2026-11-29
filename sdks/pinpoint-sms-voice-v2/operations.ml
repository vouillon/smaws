open Types
open Service_metadata

module AssociateOriginationIdentity = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.pinpointsmsvoicev2#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.pinpointsmsvoicev2#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : associate_origination_identity_request) -> [])
         ~input_serializer:(fun (request : associate_origination_identity_request) ->
           Json_serializers.associate_origination_identity_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.AssociateOriginationIdentity" ~service
         ~output_deserializer:Json_deserializers.associate_origination_identity_result_of_yojson
         ~error_deserializer)

  let request context (request : associate_origination_identity_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : associate_origination_identity_request) =
    Smaws_Lib.Direct.call context operation request
end

module AssociateProtectConfiguration = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.pinpointsmsvoicev2#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : associate_protect_configuration_request) -> [])
         ~input_serializer:(fun (request : associate_protect_configuration_request) ->
           Json_serializers.associate_protect_configuration_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.AssociateProtectConfiguration" ~service
         ~output_deserializer:Json_deserializers.associate_protect_configuration_result_of_yojson
         ~error_deserializer)

  let request context (request : associate_protect_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : associate_protect_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module CarrierLookup = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.pinpointsmsvoicev2#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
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
         ~endpoint_params:(fun (_ : carrier_lookup_request) -> [])
         ~input_serializer:(fun (request : carrier_lookup_request) ->
           Json_serializers.carrier_lookup_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.CarrierLookup" ~service
         ~output_deserializer:Json_deserializers.carrier_lookup_result_of_yojson ~error_deserializer)

  let request context (request : carrier_lookup_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : carrier_lookup_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateConfigurationSet = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.pinpointsmsvoicev2#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.pinpointsmsvoicev2#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : create_configuration_set_request) -> [])
         ~input_serializer:(fun (request : create_configuration_set_request) ->
           Json_serializers.create_configuration_set_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.CreateConfigurationSet" ~service
         ~output_deserializer:Json_deserializers.create_configuration_set_result_of_yojson
         ~error_deserializer)

  let request context (request : create_configuration_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_configuration_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateEventDestination = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.pinpointsmsvoicev2#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.pinpointsmsvoicev2#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : create_event_destination_request) -> [])
         ~input_serializer:(fun (request : create_event_destination_request) ->
           Json_serializers.create_event_destination_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.CreateEventDestination" ~service
         ~output_deserializer:Json_deserializers.create_event_destination_result_of_yojson
         ~error_deserializer)

  let request context (request : create_event_destination_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_event_destination_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateNotifyConfiguration = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.pinpointsmsvoicev2#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.pinpointsmsvoicev2#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : create_notify_configuration_request) -> [])
         ~input_serializer:(fun (request : create_notify_configuration_request) ->
           Json_serializers.create_notify_configuration_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.CreateNotifyConfiguration" ~service
         ~output_deserializer:Json_deserializers.create_notify_configuration_result_of_yojson
         ~error_deserializer)

  let request context (request : create_notify_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_notify_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateOptOutList = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.pinpointsmsvoicev2#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.pinpointsmsvoicev2#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : create_opt_out_list_request) -> [])
         ~input_serializer:(fun (request : create_opt_out_list_request) ->
           Json_serializers.create_opt_out_list_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.CreateOptOutList" ~service
         ~output_deserializer:Json_deserializers.create_opt_out_list_result_of_yojson
         ~error_deserializer)

  let request context (request : create_opt_out_list_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_opt_out_list_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreatePool = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.pinpointsmsvoicev2#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.pinpointsmsvoicev2#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : create_pool_request) -> [])
         ~input_serializer:(fun (request : create_pool_request) ->
           Json_serializers.create_pool_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.CreatePool" ~service
         ~output_deserializer:Json_deserializers.create_pool_result_of_yojson ~error_deserializer)

  let request context (request : create_pool_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_pool_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateProtectConfiguration = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.pinpointsmsvoicev2#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.pinpointsmsvoicev2#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : create_protect_configuration_request) -> [])
         ~input_serializer:(fun (request : create_protect_configuration_request) ->
           Json_serializers.create_protect_configuration_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.CreateProtectConfiguration" ~service
         ~output_deserializer:Json_deserializers.create_protect_configuration_result_of_yojson
         ~error_deserializer)

  let request context (request : create_protect_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_protect_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateRcsAgent = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.pinpointsmsvoicev2#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.pinpointsmsvoicev2#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : create_rcs_agent_request) -> [])
         ~input_serializer:(fun (request : create_rcs_agent_request) ->
           Json_serializers.create_rcs_agent_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.CreateRcsAgent" ~service
         ~output_deserializer:Json_deserializers.create_rcs_agent_result_of_yojson
         ~error_deserializer)

  let request context (request : create_rcs_agent_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_rcs_agent_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateRegistration = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.pinpointsmsvoicev2#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.pinpointsmsvoicev2#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : create_registration_request) -> [])
         ~input_serializer:(fun (request : create_registration_request) ->
           Json_serializers.create_registration_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.CreateRegistration" ~service
         ~output_deserializer:Json_deserializers.create_registration_result_of_yojson
         ~error_deserializer)

  let request context (request : create_registration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_registration_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateRegistrationAssociation = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.pinpointsmsvoicev2#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.pinpointsmsvoicev2#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : create_registration_association_request) -> [])
         ~input_serializer:(fun (request : create_registration_association_request) ->
           Json_serializers.create_registration_association_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.CreateRegistrationAssociation" ~service
         ~output_deserializer:Json_deserializers.create_registration_association_result_of_yojson
         ~error_deserializer)

  let request context (request : create_registration_association_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_registration_association_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateRegistrationAttachment = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.pinpointsmsvoicev2#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.pinpointsmsvoicev2#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : create_registration_attachment_request) -> [])
         ~input_serializer:(fun (request : create_registration_attachment_request) ->
           Json_serializers.create_registration_attachment_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.CreateRegistrationAttachment" ~service
         ~output_deserializer:Json_deserializers.create_registration_attachment_result_of_yojson
         ~error_deserializer)

  let request context (request : create_registration_attachment_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_registration_attachment_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateRegistrationVersion = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.pinpointsmsvoicev2#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.pinpointsmsvoicev2#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : create_registration_version_request) -> [])
         ~input_serializer:(fun (request : create_registration_version_request) ->
           Json_serializers.create_registration_version_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.CreateRegistrationVersion" ~service
         ~output_deserializer:Json_deserializers.create_registration_version_result_of_yojson
         ~error_deserializer)

  let request context (request : create_registration_version_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_registration_version_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateVerifiedDestinationNumber = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.pinpointsmsvoicev2#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.pinpointsmsvoicev2#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : create_verified_destination_number_request) -> [])
         ~input_serializer:(fun (request : create_verified_destination_number_request) ->
           Json_serializers.create_verified_destination_number_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.CreateVerifiedDestinationNumber" ~service
         ~output_deserializer:Json_deserializers.create_verified_destination_number_result_of_yojson
         ~error_deserializer)

  let request context (request : create_verified_destination_number_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_verified_destination_number_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteAccountDefaultProtectConfiguration = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : delete_account_default_protect_configuration_request) -> [])
         ~input_serializer:(fun (request : delete_account_default_protect_configuration_request) ->
           Json_serializers.delete_account_default_protect_configuration_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.DeleteAccountDefaultProtectConfiguration" ~service
         ~output_deserializer:
           Json_deserializers.delete_account_default_protect_configuration_result_of_yojson
         ~error_deserializer)

  let request context (request : delete_account_default_protect_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_account_default_protect_configuration_request)
      =
    Smaws_Lib.Direct.call context operation request
end

module DeleteConfigurationSet = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : delete_configuration_set_request) -> [])
         ~input_serializer:(fun (request : delete_configuration_set_request) ->
           Json_serializers.delete_configuration_set_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.DeleteConfigurationSet" ~service
         ~output_deserializer:Json_deserializers.delete_configuration_set_result_of_yojson
         ~error_deserializer)

  let request context (request : delete_configuration_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_configuration_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteDefaultMessageType = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : delete_default_message_type_request) -> [])
         ~input_serializer:(fun (request : delete_default_message_type_request) ->
           Json_serializers.delete_default_message_type_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.DeleteDefaultMessageType" ~service
         ~output_deserializer:Json_deserializers.delete_default_message_type_result_of_yojson
         ~error_deserializer)

  let request context (request : delete_default_message_type_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_default_message_type_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteDefaultSenderId = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : delete_default_sender_id_request) -> [])
         ~input_serializer:(fun (request : delete_default_sender_id_request) ->
           Json_serializers.delete_default_sender_id_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.DeleteDefaultSenderId" ~service
         ~output_deserializer:Json_deserializers.delete_default_sender_id_result_of_yojson
         ~error_deserializer)

  let request context (request : delete_default_sender_id_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_default_sender_id_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteEventDestination = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : delete_event_destination_request) -> [])
         ~input_serializer:(fun (request : delete_event_destination_request) ->
           Json_serializers.delete_event_destination_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.DeleteEventDestination" ~service
         ~output_deserializer:Json_deserializers.delete_event_destination_result_of_yojson
         ~error_deserializer)

  let request context (request : delete_event_destination_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_event_destination_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteKeyword = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.pinpointsmsvoicev2#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : delete_keyword_request) -> [])
         ~input_serializer:(fun (request : delete_keyword_request) ->
           Json_serializers.delete_keyword_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.DeleteKeyword" ~service
         ~output_deserializer:Json_deserializers.delete_keyword_result_of_yojson ~error_deserializer)

  let request context (request : delete_keyword_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_keyword_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteMediaMessageSpendLimitOverride = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : delete_media_message_spend_limit_override_request) -> [])
         ~input_serializer:(fun (request : delete_media_message_spend_limit_override_request) ->
           Json_serializers.delete_media_message_spend_limit_override_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.DeleteMediaMessageSpendLimitOverride" ~service
         ~output_deserializer:
           Json_deserializers.delete_media_message_spend_limit_override_result_of_yojson
         ~error_deserializer)

  let request context (request : delete_media_message_spend_limit_override_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_media_message_spend_limit_override_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteNotifyConfiguration = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.pinpointsmsvoicev2#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : delete_notify_configuration_request) -> [])
         ~input_serializer:(fun (request : delete_notify_configuration_request) ->
           Json_serializers.delete_notify_configuration_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.DeleteNotifyConfiguration" ~service
         ~output_deserializer:Json_deserializers.delete_notify_configuration_result_of_yojson
         ~error_deserializer)

  let request context (request : delete_notify_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_notify_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteNotifyMessageSpendLimitOverride = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : delete_notify_message_spend_limit_override_request) -> [])
         ~input_serializer:(fun (request : delete_notify_message_spend_limit_override_request) ->
           Json_serializers.delete_notify_message_spend_limit_override_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.DeleteNotifyMessageSpendLimitOverride" ~service
         ~output_deserializer:
           Json_deserializers.delete_notify_message_spend_limit_override_result_of_yojson
         ~error_deserializer)

  let request context (request : delete_notify_message_spend_limit_override_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_notify_message_spend_limit_override_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteOptedOutNumber = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.pinpointsmsvoicev2#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : delete_opted_out_number_request) -> [])
         ~input_serializer:(fun (request : delete_opted_out_number_request) ->
           Json_serializers.delete_opted_out_number_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.DeleteOptedOutNumber" ~service
         ~output_deserializer:Json_deserializers.delete_opted_out_number_result_of_yojson
         ~error_deserializer)

  let request context (request : delete_opted_out_number_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_opted_out_number_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteOptOutList = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.pinpointsmsvoicev2#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : delete_opt_out_list_request) -> [])
         ~input_serializer:(fun (request : delete_opt_out_list_request) ->
           Json_serializers.delete_opt_out_list_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.DeleteOptOutList" ~service
         ~output_deserializer:Json_deserializers.delete_opt_out_list_result_of_yojson
         ~error_deserializer)

  let request context (request : delete_opt_out_list_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_opt_out_list_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeletePool = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.pinpointsmsvoicev2#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : delete_pool_request) -> [])
         ~input_serializer:(fun (request : delete_pool_request) ->
           Json_serializers.delete_pool_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.DeletePool" ~service
         ~output_deserializer:Json_deserializers.delete_pool_result_of_yojson ~error_deserializer)

  let request context (request : delete_pool_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_pool_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteProtectConfiguration = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.pinpointsmsvoicev2#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : delete_protect_configuration_request) -> [])
         ~input_serializer:(fun (request : delete_protect_configuration_request) ->
           Json_serializers.delete_protect_configuration_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.DeleteProtectConfiguration" ~service
         ~output_deserializer:Json_deserializers.delete_protect_configuration_result_of_yojson
         ~error_deserializer)

  let request context (request : delete_protect_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_protect_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteProtectConfigurationRuleSetNumberOverride = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun
             (_ : delete_protect_configuration_rule_set_number_override_request) -> [])
         ~input_serializer:(fun
             (request : delete_protect_configuration_rule_set_number_override_request) ->
           Json_serializers.delete_protect_configuration_rule_set_number_override_request_to_yojson
             request)
         ~shape_name:"PinpointSMSVoiceV2.DeleteProtectConfigurationRuleSetNumberOverride" ~service
         ~output_deserializer:
           Json_deserializers.delete_protect_configuration_rule_set_number_override_result_of_yojson
         ~error_deserializer)

  let request context (request : delete_protect_configuration_rule_set_number_override_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : delete_protect_configuration_rule_set_number_override_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteRcsAgent = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.pinpointsmsvoicev2#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : delete_rcs_agent_request) -> [])
         ~input_serializer:(fun (request : delete_rcs_agent_request) ->
           Json_serializers.delete_rcs_agent_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.DeleteRcsAgent" ~service
         ~output_deserializer:Json_deserializers.delete_rcs_agent_result_of_yojson
         ~error_deserializer)

  let request context (request : delete_rcs_agent_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_rcs_agent_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteRcsMessageSpendLimitOverride = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : delete_rcs_message_spend_limit_override_request) -> [])
         ~input_serializer:(fun (request : delete_rcs_message_spend_limit_override_request) ->
           Json_serializers.delete_rcs_message_spend_limit_override_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.DeleteRcsMessageSpendLimitOverride" ~service
         ~output_deserializer:
           Json_deserializers.delete_rcs_message_spend_limit_override_result_of_yojson
         ~error_deserializer)

  let request context (request : delete_rcs_message_spend_limit_override_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_rcs_message_spend_limit_override_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteRegistration = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.pinpointsmsvoicev2#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : delete_registration_request) -> [])
         ~input_serializer:(fun (request : delete_registration_request) ->
           Json_serializers.delete_registration_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.DeleteRegistration" ~service
         ~output_deserializer:Json_deserializers.delete_registration_result_of_yojson
         ~error_deserializer)

  let request context (request : delete_registration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_registration_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteRegistrationAttachment = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.pinpointsmsvoicev2#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : delete_registration_attachment_request) -> [])
         ~input_serializer:(fun (request : delete_registration_attachment_request) ->
           Json_serializers.delete_registration_attachment_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.DeleteRegistrationAttachment" ~service
         ~output_deserializer:Json_deserializers.delete_registration_attachment_result_of_yojson
         ~error_deserializer)

  let request context (request : delete_registration_attachment_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_registration_attachment_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteRegistrationFieldValue = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.pinpointsmsvoicev2#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : delete_registration_field_value_request) -> [])
         ~input_serializer:(fun (request : delete_registration_field_value_request) ->
           Json_serializers.delete_registration_field_value_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.DeleteRegistrationFieldValue" ~service
         ~output_deserializer:Json_deserializers.delete_registration_field_value_result_of_yojson
         ~error_deserializer)

  let request context (request : delete_registration_field_value_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_registration_field_value_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteResourcePolicy = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : delete_resource_policy_request) -> [])
         ~input_serializer:(fun (request : delete_resource_policy_request) ->
           Json_serializers.delete_resource_policy_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.DeleteResourcePolicy" ~service
         ~output_deserializer:Json_deserializers.delete_resource_policy_result_of_yojson
         ~error_deserializer)

  let request context (request : delete_resource_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_resource_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteTextMessageSpendLimitOverride = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : delete_text_message_spend_limit_override_request) -> [])
         ~input_serializer:(fun (request : delete_text_message_spend_limit_override_request) ->
           Json_serializers.delete_text_message_spend_limit_override_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.DeleteTextMessageSpendLimitOverride" ~service
         ~output_deserializer:
           Json_deserializers.delete_text_message_spend_limit_override_result_of_yojson
         ~error_deserializer)

  let request context (request : delete_text_message_spend_limit_override_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_text_message_spend_limit_override_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteVerifiedDestinationNumber = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.pinpointsmsvoicev2#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : delete_verified_destination_number_request) -> [])
         ~input_serializer:(fun (request : delete_verified_destination_number_request) ->
           Json_serializers.delete_verified_destination_number_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.DeleteVerifiedDestinationNumber" ~service
         ~output_deserializer:Json_deserializers.delete_verified_destination_number_result_of_yojson
         ~error_deserializer)

  let request context (request : delete_verified_destination_number_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_verified_destination_number_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteVoiceMessageSpendLimitOverride = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : delete_voice_message_spend_limit_override_request) -> [])
         ~input_serializer:(fun (request : delete_voice_message_spend_limit_override_request) ->
           Json_serializers.delete_voice_message_spend_limit_override_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.DeleteVoiceMessageSpendLimitOverride" ~service
         ~output_deserializer:
           Json_deserializers.delete_voice_message_spend_limit_override_result_of_yojson
         ~error_deserializer)

  let request context (request : delete_voice_message_spend_limit_override_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_voice_message_spend_limit_override_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeAccountAttributes = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : describe_account_attributes_request) -> [])
         ~input_serializer:(fun (request : describe_account_attributes_request) ->
           Json_serializers.describe_account_attributes_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.DescribeAccountAttributes" ~service
         ~output_deserializer:Json_deserializers.describe_account_attributes_result_of_yojson
         ~error_deserializer)

  let request context (request : describe_account_attributes_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_account_attributes_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_account_attributes_request)
          (output : describe_account_attributes_result)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_account_attributes_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_account_attributes_result) =
    match output.account_attributes with Some items -> items | None -> []
end

module DescribeAccountLimits = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : describe_account_limits_request) -> [])
         ~input_serializer:(fun (request : describe_account_limits_request) ->
           Json_serializers.describe_account_limits_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.DescribeAccountLimits" ~service
         ~output_deserializer:Json_deserializers.describe_account_limits_result_of_yojson
         ~error_deserializer)

  let request context (request : describe_account_limits_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_account_limits_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_account_limits_request) (output : describe_account_limits_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_account_limits_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_account_limits_result) =
    match output.account_limits with Some items -> items | None -> []
end

module DescribeConfigurationSets = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : describe_configuration_sets_request) -> [])
         ~input_serializer:(fun (request : describe_configuration_sets_request) ->
           Json_serializers.describe_configuration_sets_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.DescribeConfigurationSets" ~service
         ~output_deserializer:Json_deserializers.describe_configuration_sets_result_of_yojson
         ~error_deserializer)

  let request context (request : describe_configuration_sets_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_configuration_sets_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_configuration_sets_request)
          (output : describe_configuration_sets_result)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_configuration_sets_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_configuration_sets_result) =
    match output.configuration_sets with Some items -> items | None -> []
end

module DescribeKeywords = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : describe_keywords_request) -> [])
         ~input_serializer:(fun (request : describe_keywords_request) ->
           Json_serializers.describe_keywords_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.DescribeKeywords" ~service
         ~output_deserializer:Json_deserializers.describe_keywords_result_of_yojson
         ~error_deserializer)

  let request context (request : describe_keywords_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_keywords_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_keywords_request) (output : describe_keywords_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_keywords_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_keywords_result) =
    match output.keywords with Some items -> items | None -> []
end

module DescribeNotifyConfigurations = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : describe_notify_configurations_request) -> [])
         ~input_serializer:(fun (request : describe_notify_configurations_request) ->
           Json_serializers.describe_notify_configurations_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.DescribeNotifyConfigurations" ~service
         ~output_deserializer:Json_deserializers.describe_notify_configurations_result_of_yojson
         ~error_deserializer)

  let request context (request : describe_notify_configurations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_notify_configurations_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_notify_configurations_request)
          (output : describe_notify_configurations_result)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_notify_configurations_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_notify_configurations_result) =
    match output.notify_configurations with Some items -> items | None -> []
end

module DescribeNotifyTemplates = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : describe_notify_templates_request) -> [])
         ~input_serializer:(fun (request : describe_notify_templates_request) ->
           Json_serializers.describe_notify_templates_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.DescribeNotifyTemplates" ~service
         ~output_deserializer:Json_deserializers.describe_notify_templates_result_of_yojson
         ~error_deserializer)

  let request context (request : describe_notify_templates_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_notify_templates_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_notify_templates_request)
          (output : describe_notify_templates_result)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_notify_templates_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_notify_templates_result) =
    match output.notify_templates with Some items -> items | None -> []
end

module DescribeOptedOutNumbers = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : describe_opted_out_numbers_request) -> [])
         ~input_serializer:(fun (request : describe_opted_out_numbers_request) ->
           Json_serializers.describe_opted_out_numbers_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.DescribeOptedOutNumbers" ~service
         ~output_deserializer:Json_deserializers.describe_opted_out_numbers_result_of_yojson
         ~error_deserializer)

  let request context (request : describe_opted_out_numbers_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_opted_out_numbers_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_opted_out_numbers_request)
          (output : describe_opted_out_numbers_result)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_opted_out_numbers_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_opted_out_numbers_result) =
    match output.opted_out_numbers with Some items -> items | None -> []
end

module DescribeOptOutLists = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : describe_opt_out_lists_request) -> [])
         ~input_serializer:(fun (request : describe_opt_out_lists_request) ->
           Json_serializers.describe_opt_out_lists_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.DescribeOptOutLists" ~service
         ~output_deserializer:Json_deserializers.describe_opt_out_lists_result_of_yojson
         ~error_deserializer)

  let request context (request : describe_opt_out_lists_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_opt_out_lists_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_opt_out_lists_request) (output : describe_opt_out_lists_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_opt_out_lists_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_opt_out_lists_result) =
    match output.opt_out_lists with Some items -> items | None -> []
end

module DescribePhoneNumbers = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : describe_phone_numbers_request) -> [])
         ~input_serializer:(fun (request : describe_phone_numbers_request) ->
           Json_serializers.describe_phone_numbers_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.DescribePhoneNumbers" ~service
         ~output_deserializer:Json_deserializers.describe_phone_numbers_result_of_yojson
         ~error_deserializer)

  let request context (request : describe_phone_numbers_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_phone_numbers_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_phone_numbers_request) (output : describe_phone_numbers_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_phone_numbers_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_phone_numbers_result) =
    match output.phone_numbers with Some items -> items | None -> []
end

module DescribePools = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : describe_pools_request) -> [])
         ~input_serializer:(fun (request : describe_pools_request) ->
           Json_serializers.describe_pools_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.DescribePools" ~service
         ~output_deserializer:Json_deserializers.describe_pools_result_of_yojson ~error_deserializer)

  let request context (request : describe_pools_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_pools_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_pools_request) (output : describe_pools_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_pools_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_pools_result) =
    match output.pools with Some items -> items | None -> []
end

module DescribeProtectConfigurations = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : describe_protect_configurations_request) -> [])
         ~input_serializer:(fun (request : describe_protect_configurations_request) ->
           Json_serializers.describe_protect_configurations_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.DescribeProtectConfigurations" ~service
         ~output_deserializer:Json_deserializers.describe_protect_configurations_result_of_yojson
         ~error_deserializer)

  let request context (request : describe_protect_configurations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_protect_configurations_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_protect_configurations_request)
          (output : describe_protect_configurations_result)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_protect_configurations_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_protect_configurations_result) =
    match output.protect_configurations with Some items -> items | None -> []
end

module DescribeRcsAgentCountryLaunchStatus = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : describe_rcs_agent_country_launch_status_request) -> [])
         ~input_serializer:(fun (request : describe_rcs_agent_country_launch_status_request) ->
           Json_serializers.describe_rcs_agent_country_launch_status_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.DescribeRcsAgentCountryLaunchStatus" ~service
         ~output_deserializer:
           Json_deserializers.describe_rcs_agent_country_launch_status_result_of_yojson
         ~error_deserializer)

  let request context (request : describe_rcs_agent_country_launch_status_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_rcs_agent_country_launch_status_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_rcs_agent_country_launch_status_request)
          (output : describe_rcs_agent_country_launch_status_result)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_rcs_agent_country_launch_status_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_rcs_agent_country_launch_status_result) =
    match output.country_launch_status with Some items -> items | None -> []
end

module DescribeRcsAgents = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : describe_rcs_agents_request) -> [])
         ~input_serializer:(fun (request : describe_rcs_agents_request) ->
           Json_serializers.describe_rcs_agents_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.DescribeRcsAgents" ~service
         ~output_deserializer:Json_deserializers.describe_rcs_agents_result_of_yojson
         ~error_deserializer)

  let request context (request : describe_rcs_agents_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_rcs_agents_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_rcs_agents_request) (output : describe_rcs_agents_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_rcs_agents_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_rcs_agents_result) =
    match output.rcs_agents with Some items -> items | None -> []
end

module DescribeRegistrationAttachments = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : describe_registration_attachments_request) -> [])
         ~input_serializer:(fun (request : describe_registration_attachments_request) ->
           Json_serializers.describe_registration_attachments_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.DescribeRegistrationAttachments" ~service
         ~output_deserializer:Json_deserializers.describe_registration_attachments_result_of_yojson
         ~error_deserializer)

  let request context (request : describe_registration_attachments_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_registration_attachments_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_registration_attachments_request)
          (output : describe_registration_attachments_result)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_registration_attachments_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_registration_attachments_result) =
    match Some output.registration_attachments with Some items -> items | None -> []
end

module DescribeRegistrationFieldDefinitions = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : describe_registration_field_definitions_request) -> [])
         ~input_serializer:(fun (request : describe_registration_field_definitions_request) ->
           Json_serializers.describe_registration_field_definitions_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.DescribeRegistrationFieldDefinitions" ~service
         ~output_deserializer:
           Json_deserializers.describe_registration_field_definitions_result_of_yojson
         ~error_deserializer)

  let request context (request : describe_registration_field_definitions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_registration_field_definitions_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_registration_field_definitions_request)
          (output : describe_registration_field_definitions_result)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_registration_field_definitions_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_registration_field_definitions_result) =
    match Some output.registration_field_definitions with Some items -> items | None -> []
end

module DescribeRegistrationFieldValues = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : describe_registration_field_values_request) -> [])
         ~input_serializer:(fun (request : describe_registration_field_values_request) ->
           Json_serializers.describe_registration_field_values_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.DescribeRegistrationFieldValues" ~service
         ~output_deserializer:Json_deserializers.describe_registration_field_values_result_of_yojson
         ~error_deserializer)

  let request context (request : describe_registration_field_values_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_registration_field_values_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_registration_field_values_request)
          (output : describe_registration_field_values_result)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_registration_field_values_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_registration_field_values_result) =
    match Some output.registration_field_values with Some items -> items | None -> []
end

module DescribeRegistrations = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : describe_registrations_request) -> [])
         ~input_serializer:(fun (request : describe_registrations_request) ->
           Json_serializers.describe_registrations_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.DescribeRegistrations" ~service
         ~output_deserializer:Json_deserializers.describe_registrations_result_of_yojson
         ~error_deserializer)

  let request context (request : describe_registrations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_registrations_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_registrations_request) (output : describe_registrations_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_registrations_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_registrations_result) =
    match Some output.registrations with Some items -> items | None -> []
end

module DescribeRegistrationSectionDefinitions = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : describe_registration_section_definitions_request) -> [])
         ~input_serializer:(fun (request : describe_registration_section_definitions_request) ->
           Json_serializers.describe_registration_section_definitions_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.DescribeRegistrationSectionDefinitions" ~service
         ~output_deserializer:
           Json_deserializers.describe_registration_section_definitions_result_of_yojson
         ~error_deserializer)

  let request context (request : describe_registration_section_definitions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_registration_section_definitions_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_registration_section_definitions_request)
          (output : describe_registration_section_definitions_result)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_registration_section_definitions_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_registration_section_definitions_result) =
    match Some output.registration_section_definitions with Some items -> items | None -> []
end

module DescribeRegistrationTypeDefinitions = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : describe_registration_type_definitions_request) -> [])
         ~input_serializer:(fun (request : describe_registration_type_definitions_request) ->
           Json_serializers.describe_registration_type_definitions_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.DescribeRegistrationTypeDefinitions" ~service
         ~output_deserializer:
           Json_deserializers.describe_registration_type_definitions_result_of_yojson
         ~error_deserializer)

  let request context (request : describe_registration_type_definitions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_registration_type_definitions_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_registration_type_definitions_request)
          (output : describe_registration_type_definitions_result)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_registration_type_definitions_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_registration_type_definitions_result) =
    match Some output.registration_type_definitions with Some items -> items | None -> []
end

module DescribeRegistrationVersions = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : describe_registration_versions_request) -> [])
         ~input_serializer:(fun (request : describe_registration_versions_request) ->
           Json_serializers.describe_registration_versions_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.DescribeRegistrationVersions" ~service
         ~output_deserializer:Json_deserializers.describe_registration_versions_result_of_yojson
         ~error_deserializer)

  let request context (request : describe_registration_versions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_registration_versions_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_registration_versions_request)
          (output : describe_registration_versions_result)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_registration_versions_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_registration_versions_result) =
    match Some output.registration_versions with Some items -> items | None -> []
end

module DescribeSenderIds = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : describe_sender_ids_request) -> [])
         ~input_serializer:(fun (request : describe_sender_ids_request) ->
           Json_serializers.describe_sender_ids_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.DescribeSenderIds" ~service
         ~output_deserializer:Json_deserializers.describe_sender_ids_result_of_yojson
         ~error_deserializer)

  let request context (request : describe_sender_ids_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_sender_ids_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_sender_ids_request) (output : describe_sender_ids_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_sender_ids_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_sender_ids_result) =
    match output.sender_ids with Some items -> items | None -> []
end

module DescribeSpendLimits = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : describe_spend_limits_request) -> [])
         ~input_serializer:(fun (request : describe_spend_limits_request) ->
           Json_serializers.describe_spend_limits_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.DescribeSpendLimits" ~service
         ~output_deserializer:Json_deserializers.describe_spend_limits_result_of_yojson
         ~error_deserializer)

  let request context (request : describe_spend_limits_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_spend_limits_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_spend_limits_request) (output : describe_spend_limits_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_spend_limits_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_spend_limits_result) =
    match output.spend_limits with Some items -> items | None -> []
end

module DescribeVerifiedDestinationNumbers = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : describe_verified_destination_numbers_request) -> [])
         ~input_serializer:(fun (request : describe_verified_destination_numbers_request) ->
           Json_serializers.describe_verified_destination_numbers_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.DescribeVerifiedDestinationNumbers" ~service
         ~output_deserializer:
           Json_deserializers.describe_verified_destination_numbers_result_of_yojson
         ~error_deserializer)

  let request context (request : describe_verified_destination_numbers_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_verified_destination_numbers_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_verified_destination_numbers_request)
          (output : describe_verified_destination_numbers_result)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_verified_destination_numbers_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_verified_destination_numbers_result) =
    match Some output.verified_destination_numbers with Some items -> items | None -> []
end

module DisassociateOriginationIdentity = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.pinpointsmsvoicev2#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : disassociate_origination_identity_request) -> [])
         ~input_serializer:(fun (request : disassociate_origination_identity_request) ->
           Json_serializers.disassociate_origination_identity_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.DisassociateOriginationIdentity" ~service
         ~output_deserializer:Json_deserializers.disassociate_origination_identity_result_of_yojson
         ~error_deserializer)

  let request context (request : disassociate_origination_identity_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disassociate_origination_identity_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisassociateProtectConfiguration = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.pinpointsmsvoicev2#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : disassociate_protect_configuration_request) -> [])
         ~input_serializer:(fun (request : disassociate_protect_configuration_request) ->
           Json_serializers.disassociate_protect_configuration_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.DisassociateProtectConfiguration" ~service
         ~output_deserializer:Json_deserializers.disassociate_protect_configuration_result_of_yojson
         ~error_deserializer)

  let request context (request : disassociate_protect_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disassociate_protect_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module DiscardRegistrationVersion = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.pinpointsmsvoicev2#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : discard_registration_version_request) -> [])
         ~input_serializer:(fun (request : discard_registration_version_request) ->
           Json_serializers.discard_registration_version_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.DiscardRegistrationVersion" ~service
         ~output_deserializer:Json_deserializers.discard_registration_version_result_of_yojson
         ~error_deserializer)

  let request context (request : discard_registration_version_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : discard_registration_version_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetProtectConfigurationCountryRuleSet = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : get_protect_configuration_country_rule_set_request) -> [])
         ~input_serializer:(fun (request : get_protect_configuration_country_rule_set_request) ->
           Json_serializers.get_protect_configuration_country_rule_set_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.GetProtectConfigurationCountryRuleSet" ~service
         ~output_deserializer:
           Json_deserializers.get_protect_configuration_country_rule_set_result_of_yojson
         ~error_deserializer)

  let request context (request : get_protect_configuration_country_rule_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_protect_configuration_country_rule_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetResourcePolicy = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : get_resource_policy_request) -> [])
         ~input_serializer:(fun (request : get_resource_policy_request) ->
           Json_serializers.get_resource_policy_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.GetResourcePolicy" ~service
         ~output_deserializer:Json_deserializers.get_resource_policy_result_of_yojson
         ~error_deserializer)

  let request context (request : get_resource_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_resource_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListNotifyCountries = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : list_notify_countries_request) -> [])
         ~input_serializer:(fun (request : list_notify_countries_request) ->
           Json_serializers.list_notify_countries_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.ListNotifyCountries" ~service
         ~output_deserializer:Json_deserializers.list_notify_countries_result_of_yojson
         ~error_deserializer)

  let request context (request : list_notify_countries_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_notify_countries_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_notify_countries_request) (output : list_notify_countries_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_notify_countries_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_notify_countries_result) =
    match output.notify_countries with Some items -> items | None -> []
end

module ListPoolOriginationIdentities = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : list_pool_origination_identities_request) -> [])
         ~input_serializer:(fun (request : list_pool_origination_identities_request) ->
           Json_serializers.list_pool_origination_identities_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.ListPoolOriginationIdentities" ~service
         ~output_deserializer:Json_deserializers.list_pool_origination_identities_result_of_yojson
         ~error_deserializer)

  let request context (request : list_pool_origination_identities_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_pool_origination_identities_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_pool_origination_identities_request)
          (output : list_pool_origination_identities_result)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_pool_origination_identities_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_pool_origination_identities_result) =
    match output.origination_identities with Some items -> items | None -> []
end

module ListProtectConfigurationRuleSetNumberOverrides = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : list_protect_configuration_rule_set_number_overrides_request) ->
           [])
         ~input_serializer:(fun
             (request : list_protect_configuration_rule_set_number_overrides_request) ->
           Json_serializers.list_protect_configuration_rule_set_number_overrides_request_to_yojson
             request)
         ~shape_name:"PinpointSMSVoiceV2.ListProtectConfigurationRuleSetNumberOverrides" ~service
         ~output_deserializer:
           Json_deserializers.list_protect_configuration_rule_set_number_overrides_result_of_yojson
         ~error_deserializer)

  let request context (request : list_protect_configuration_rule_set_number_overrides_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : list_protect_configuration_rule_set_number_overrides_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_protect_configuration_rule_set_number_overrides_request)
          (output : list_protect_configuration_rule_set_number_overrides_result)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_protect_configuration_rule_set_number_overrides_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_protect_configuration_rule_set_number_overrides_result) =
    match output.rule_set_number_overrides with Some items -> items | None -> []
end

module ListRegistrationAssociations = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : list_registration_associations_request) -> [])
         ~input_serializer:(fun (request : list_registration_associations_request) ->
           Json_serializers.list_registration_associations_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.ListRegistrationAssociations" ~service
         ~output_deserializer:Json_deserializers.list_registration_associations_result_of_yojson
         ~error_deserializer)

  let request context (request : list_registration_associations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_registration_associations_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_registration_associations_request)
          (output : list_registration_associations_result)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_registration_associations_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_registration_associations_result) =
    match Some output.registration_associations with Some items -> items | None -> []
end

module ListTagsForResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : list_tags_for_resource_request) -> [])
         ~input_serializer:(fun (request : list_tags_for_resource_request) ->
           Json_serializers.list_tags_for_resource_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.ListTagsForResource" ~service
         ~output_deserializer:Json_deserializers.list_tags_for_resource_result_of_yojson
         ~error_deserializer)

  let request context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutKeyword = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.pinpointsmsvoicev2#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.pinpointsmsvoicev2#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : put_keyword_request) -> [])
         ~input_serializer:(fun (request : put_keyword_request) ->
           Json_serializers.put_keyword_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.PutKeyword" ~service
         ~output_deserializer:Json_deserializers.put_keyword_result_of_yojson ~error_deserializer)

  let request context (request : put_keyword_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_keyword_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutMessageFeedback = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : put_message_feedback_request) -> [])
         ~input_serializer:(fun (request : put_message_feedback_request) ->
           Json_serializers.put_message_feedback_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.PutMessageFeedback" ~service
         ~output_deserializer:Json_deserializers.put_message_feedback_result_of_yojson
         ~error_deserializer)

  let request context (request : put_message_feedback_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_message_feedback_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutOptedOutNumber = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : put_opted_out_number_request) -> [])
         ~input_serializer:(fun (request : put_opted_out_number_request) ->
           Json_serializers.put_opted_out_number_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.PutOptedOutNumber" ~service
         ~output_deserializer:Json_deserializers.put_opted_out_number_result_of_yojson
         ~error_deserializer)

  let request context (request : put_opted_out_number_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_opted_out_number_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutProtectConfigurationRuleSetNumberOverride = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.pinpointsmsvoicev2#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.pinpointsmsvoicev2#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : put_protect_configuration_rule_set_number_override_request) ->
           [])
         ~input_serializer:(fun
             (request : put_protect_configuration_rule_set_number_override_request) ->
           Json_serializers.put_protect_configuration_rule_set_number_override_request_to_yojson
             request)
         ~shape_name:"PinpointSMSVoiceV2.PutProtectConfigurationRuleSetNumberOverride" ~service
         ~output_deserializer:
           Json_deserializers.put_protect_configuration_rule_set_number_override_result_of_yojson
         ~error_deserializer)

  let request context (request : put_protect_configuration_rule_set_number_override_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : put_protect_configuration_rule_set_number_override_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutRegistrationFieldValue = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.pinpointsmsvoicev2#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : put_registration_field_value_request) -> [])
         ~input_serializer:(fun (request : put_registration_field_value_request) ->
           Json_serializers.put_registration_field_value_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.PutRegistrationFieldValue" ~service
         ~output_deserializer:Json_deserializers.put_registration_field_value_result_of_yojson
         ~error_deserializer)

  let request context (request : put_registration_field_value_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_registration_field_value_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutResourcePolicy = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : put_resource_policy_request) -> [])
         ~input_serializer:(fun (request : put_resource_policy_request) ->
           Json_serializers.put_resource_policy_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.PutResourcePolicy" ~service
         ~output_deserializer:Json_deserializers.put_resource_policy_result_of_yojson
         ~error_deserializer)

  let request context (request : put_resource_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_resource_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module ReleasePhoneNumber = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.pinpointsmsvoicev2#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : release_phone_number_request) -> [])
         ~input_serializer:(fun (request : release_phone_number_request) ->
           Json_serializers.release_phone_number_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.ReleasePhoneNumber" ~service
         ~output_deserializer:Json_deserializers.release_phone_number_result_of_yojson
         ~error_deserializer)

  let request context (request : release_phone_number_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : release_phone_number_request) =
    Smaws_Lib.Direct.call context operation request
end

module ReleaseSenderId = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.pinpointsmsvoicev2#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : release_sender_id_request) -> [])
         ~input_serializer:(fun (request : release_sender_id_request) ->
           Json_serializers.release_sender_id_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.ReleaseSenderId" ~service
         ~output_deserializer:Json_deserializers.release_sender_id_result_of_yojson
         ~error_deserializer)

  let request context (request : release_sender_id_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : release_sender_id_request) =
    Smaws_Lib.Direct.call context operation request
end

module RequestPhoneNumber = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.pinpointsmsvoicev2#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.pinpointsmsvoicev2#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : request_phone_number_request) -> [])
         ~input_serializer:(fun (request : request_phone_number_request) ->
           Json_serializers.request_phone_number_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.RequestPhoneNumber" ~service
         ~output_deserializer:Json_deserializers.request_phone_number_result_of_yojson
         ~error_deserializer)

  let request context (request : request_phone_number_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : request_phone_number_request) =
    Smaws_Lib.Direct.call context operation request
end

module RequestSenderId = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.pinpointsmsvoicev2#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.pinpointsmsvoicev2#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : request_sender_id_request) -> [])
         ~input_serializer:(fun (request : request_sender_id_request) ->
           Json_serializers.request_sender_id_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.RequestSenderId" ~service
         ~output_deserializer:Json_deserializers.request_sender_id_result_of_yojson
         ~error_deserializer)

  let request context (request : request_sender_id_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : request_sender_id_request) =
    Smaws_Lib.Direct.call context operation request
end

module SendDestinationNumberVerificationCode = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.pinpointsmsvoicev2#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.pinpointsmsvoicev2#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : send_destination_number_verification_code_request) -> [])
         ~input_serializer:(fun (request : send_destination_number_verification_code_request) ->
           Json_serializers.send_destination_number_verification_code_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.SendDestinationNumberVerificationCode" ~service
         ~output_deserializer:
           Json_deserializers.send_destination_number_verification_code_result_of_yojson
         ~error_deserializer)

  let request context (request : send_destination_number_verification_code_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : send_destination_number_verification_code_request) =
    Smaws_Lib.Direct.call context operation request
end

module SendMediaMessage = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.pinpointsmsvoicev2#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.pinpointsmsvoicev2#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : send_media_message_request) -> [])
         ~input_serializer:(fun (request : send_media_message_request) ->
           Json_serializers.send_media_message_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.SendMediaMessage" ~service
         ~output_deserializer:Json_deserializers.send_media_message_result_of_yojson
         ~error_deserializer)

  let request context (request : send_media_message_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : send_media_message_request) =
    Smaws_Lib.Direct.call context operation request
end

module SendNotifyTextMessage = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.pinpointsmsvoicev2#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.pinpointsmsvoicev2#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : send_notify_text_message_request) -> [])
         ~input_serializer:(fun (request : send_notify_text_message_request) ->
           Json_serializers.send_notify_text_message_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.SendNotifyTextMessage" ~service
         ~output_deserializer:Json_deserializers.send_notify_text_message_result_of_yojson
         ~error_deserializer)

  let request context (request : send_notify_text_message_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : send_notify_text_message_request) =
    Smaws_Lib.Direct.call context operation request
end

module SendNotifyVoiceMessage = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.pinpointsmsvoicev2#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.pinpointsmsvoicev2#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : send_notify_voice_message_request) -> [])
         ~input_serializer:(fun (request : send_notify_voice_message_request) ->
           Json_serializers.send_notify_voice_message_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.SendNotifyVoiceMessage" ~service
         ~output_deserializer:Json_deserializers.send_notify_voice_message_result_of_yojson
         ~error_deserializer)

  let request context (request : send_notify_voice_message_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : send_notify_voice_message_request) =
    Smaws_Lib.Direct.call context operation request
end

module SendRcsMessage = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.pinpointsmsvoicev2#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.pinpointsmsvoicev2#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : send_rcs_message_request) -> [])
         ~input_serializer:(fun (request : send_rcs_message_request) ->
           Json_serializers.send_rcs_message_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.SendRcsMessage" ~service
         ~output_deserializer:Json_deserializers.send_rcs_message_result_of_yojson
         ~error_deserializer)

  let request context (request : send_rcs_message_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : send_rcs_message_request) =
    Smaws_Lib.Direct.call context operation request
end

module SendTextMessage = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.pinpointsmsvoicev2#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.pinpointsmsvoicev2#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : send_text_message_request) -> [])
         ~input_serializer:(fun (request : send_text_message_request) ->
           Json_serializers.send_text_message_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.SendTextMessage" ~service
         ~output_deserializer:Json_deserializers.send_text_message_result_of_yojson
         ~error_deserializer)

  let request context (request : send_text_message_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : send_text_message_request) =
    Smaws_Lib.Direct.call context operation request
end

module SendVoiceMessage = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.pinpointsmsvoicev2#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.pinpointsmsvoicev2#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : send_voice_message_request) -> [])
         ~input_serializer:(fun (request : send_voice_message_request) ->
           Json_serializers.send_voice_message_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.SendVoiceMessage" ~service
         ~output_deserializer:Json_deserializers.send_voice_message_result_of_yojson
         ~error_deserializer)

  let request context (request : send_voice_message_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : send_voice_message_request) =
    Smaws_Lib.Direct.call context operation request
end

module SetAccountDefaultProtectConfiguration = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : set_account_default_protect_configuration_request) -> [])
         ~input_serializer:(fun (request : set_account_default_protect_configuration_request) ->
           Json_serializers.set_account_default_protect_configuration_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.SetAccountDefaultProtectConfiguration" ~service
         ~output_deserializer:
           Json_deserializers.set_account_default_protect_configuration_result_of_yojson
         ~error_deserializer)

  let request context (request : set_account_default_protect_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : set_account_default_protect_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module SetDefaultMessageFeedbackEnabled = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : set_default_message_feedback_enabled_request) -> [])
         ~input_serializer:(fun (request : set_default_message_feedback_enabled_request) ->
           Json_serializers.set_default_message_feedback_enabled_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.SetDefaultMessageFeedbackEnabled" ~service
         ~output_deserializer:
           Json_deserializers.set_default_message_feedback_enabled_result_of_yojson
         ~error_deserializer)

  let request context (request : set_default_message_feedback_enabled_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : set_default_message_feedback_enabled_request) =
    Smaws_Lib.Direct.call context operation request
end

module SetDefaultMessageType = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : set_default_message_type_request) -> [])
         ~input_serializer:(fun (request : set_default_message_type_request) ->
           Json_serializers.set_default_message_type_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.SetDefaultMessageType" ~service
         ~output_deserializer:Json_deserializers.set_default_message_type_result_of_yojson
         ~error_deserializer)

  let request context (request : set_default_message_type_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : set_default_message_type_request) =
    Smaws_Lib.Direct.call context operation request
end

module SetDefaultSenderId = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : set_default_sender_id_request) -> [])
         ~input_serializer:(fun (request : set_default_sender_id_request) ->
           Json_serializers.set_default_sender_id_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.SetDefaultSenderId" ~service
         ~output_deserializer:Json_deserializers.set_default_sender_id_result_of_yojson
         ~error_deserializer)

  let request context (request : set_default_sender_id_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : set_default_sender_id_request) =
    Smaws_Lib.Direct.call context operation request
end

module SetMediaMessageSpendLimitOverride = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : set_media_message_spend_limit_override_request) -> [])
         ~input_serializer:(fun (request : set_media_message_spend_limit_override_request) ->
           Json_serializers.set_media_message_spend_limit_override_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.SetMediaMessageSpendLimitOverride" ~service
         ~output_deserializer:
           Json_deserializers.set_media_message_spend_limit_override_result_of_yojson
         ~error_deserializer)

  let request context (request : set_media_message_spend_limit_override_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : set_media_message_spend_limit_override_request) =
    Smaws_Lib.Direct.call context operation request
end

module SetNotifyMessageSpendLimitOverride = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : set_notify_message_spend_limit_override_request) -> [])
         ~input_serializer:(fun (request : set_notify_message_spend_limit_override_request) ->
           Json_serializers.set_notify_message_spend_limit_override_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.SetNotifyMessageSpendLimitOverride" ~service
         ~output_deserializer:
           Json_deserializers.set_notify_message_spend_limit_override_result_of_yojson
         ~error_deserializer)

  let request context (request : set_notify_message_spend_limit_override_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : set_notify_message_spend_limit_override_request) =
    Smaws_Lib.Direct.call context operation request
end

module SetRcsMessageSpendLimitOverride = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : set_rcs_message_spend_limit_override_request) -> [])
         ~input_serializer:(fun (request : set_rcs_message_spend_limit_override_request) ->
           Json_serializers.set_rcs_message_spend_limit_override_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.SetRcsMessageSpendLimitOverride" ~service
         ~output_deserializer:
           Json_deserializers.set_rcs_message_spend_limit_override_result_of_yojson
         ~error_deserializer)

  let request context (request : set_rcs_message_spend_limit_override_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : set_rcs_message_spend_limit_override_request) =
    Smaws_Lib.Direct.call context operation request
end

module SetTextMessageSpendLimitOverride = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : set_text_message_spend_limit_override_request) -> [])
         ~input_serializer:(fun (request : set_text_message_spend_limit_override_request) ->
           Json_serializers.set_text_message_spend_limit_override_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.SetTextMessageSpendLimitOverride" ~service
         ~output_deserializer:
           Json_deserializers.set_text_message_spend_limit_override_result_of_yojson
         ~error_deserializer)

  let request context (request : set_text_message_spend_limit_override_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : set_text_message_spend_limit_override_request) =
    Smaws_Lib.Direct.call context operation request
end

module SetVoiceMessageSpendLimitOverride = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : set_voice_message_spend_limit_override_request) -> [])
         ~input_serializer:(fun (request : set_voice_message_spend_limit_override_request) ->
           Json_serializers.set_voice_message_spend_limit_override_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.SetVoiceMessageSpendLimitOverride" ~service
         ~output_deserializer:
           Json_deserializers.set_voice_message_spend_limit_override_result_of_yojson
         ~error_deserializer)

  let request context (request : set_voice_message_spend_limit_override_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : set_voice_message_spend_limit_override_request) =
    Smaws_Lib.Direct.call context operation request
end

module SubmitRegistrationVersion = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.pinpointsmsvoicev2#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : submit_registration_version_request) -> [])
         ~input_serializer:(fun (request : submit_registration_version_request) ->
           Json_serializers.submit_registration_version_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.SubmitRegistrationVersion" ~service
         ~output_deserializer:Json_deserializers.submit_registration_version_result_of_yojson
         ~error_deserializer)

  let request context (request : submit_registration_version_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : submit_registration_version_request) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.pinpointsmsvoicev2#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : tag_resource_request) -> [])
         ~input_serializer:(fun (request : tag_resource_request) ->
           Json_serializers.tag_resource_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.TagResource" ~service
         ~output_deserializer:Json_deserializers.tag_resource_result_of_yojson ~error_deserializer)

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : untag_resource_request) -> [])
         ~input_serializer:(fun (request : untag_resource_request) ->
           Json_serializers.untag_resource_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.UntagResource" ~service
         ~output_deserializer:Json_deserializers.untag_resource_result_of_yojson ~error_deserializer)

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateEventDestination = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.pinpointsmsvoicev2#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : update_event_destination_request) -> [])
         ~input_serializer:(fun (request : update_event_destination_request) ->
           Json_serializers.update_event_destination_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.UpdateEventDestination" ~service
         ~output_deserializer:Json_deserializers.update_event_destination_result_of_yojson
         ~error_deserializer)

  let request context (request : update_event_destination_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_event_destination_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateNotifyConfiguration = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.pinpointsmsvoicev2#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : update_notify_configuration_request) -> [])
         ~input_serializer:(fun (request : update_notify_configuration_request) ->
           Json_serializers.update_notify_configuration_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.UpdateNotifyConfiguration" ~service
         ~output_deserializer:Json_deserializers.update_notify_configuration_result_of_yojson
         ~error_deserializer)

  let request context (request : update_notify_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_notify_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdatePhoneNumber = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.pinpointsmsvoicev2#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : update_phone_number_request) -> [])
         ~input_serializer:(fun (request : update_phone_number_request) ->
           Json_serializers.update_phone_number_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.UpdatePhoneNumber" ~service
         ~output_deserializer:Json_deserializers.update_phone_number_result_of_yojson
         ~error_deserializer)

  let request context (request : update_phone_number_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_phone_number_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdatePool = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.pinpointsmsvoicev2#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : update_pool_request) -> [])
         ~input_serializer:(fun (request : update_pool_request) ->
           Json_serializers.update_pool_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.UpdatePool" ~service
         ~output_deserializer:Json_deserializers.update_pool_result_of_yojson ~error_deserializer)

  let request context (request : update_pool_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_pool_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateProtectConfiguration = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : update_protect_configuration_request) -> [])
         ~input_serializer:(fun (request : update_protect_configuration_request) ->
           Json_serializers.update_protect_configuration_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.UpdateProtectConfiguration" ~service
         ~output_deserializer:Json_deserializers.update_protect_configuration_result_of_yojson
         ~error_deserializer)

  let request context (request : update_protect_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_protect_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateProtectConfigurationCountryRuleSet = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : update_protect_configuration_country_rule_set_request) -> [])
         ~input_serializer:(fun (request : update_protect_configuration_country_rule_set_request) ->
           Json_serializers.update_protect_configuration_country_rule_set_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.UpdateProtectConfigurationCountryRuleSet" ~service
         ~output_deserializer:
           Json_deserializers.update_protect_configuration_country_rule_set_result_of_yojson
         ~error_deserializer)

  let request context (request : update_protect_configuration_country_rule_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : update_protect_configuration_country_rule_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateRcsAgent = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.pinpointsmsvoicev2#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : update_rcs_agent_request) -> [])
         ~input_serializer:(fun (request : update_rcs_agent_request) ->
           Json_serializers.update_rcs_agent_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.UpdateRcsAgent" ~service
         ~output_deserializer:Json_deserializers.update_rcs_agent_result_of_yojson
         ~error_deserializer)

  let request context (request : update_rcs_agent_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_rcs_agent_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateSenderId = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : update_sender_id_request) -> [])
         ~input_serializer:(fun (request : update_sender_id_request) ->
           Json_serializers.update_sender_id_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.UpdateSenderId" ~service
         ~output_deserializer:Json_deserializers.update_sender_id_result_of_yojson
         ~error_deserializer)

  let request context (request : update_sender_id_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_sender_id_request) =
    Smaws_Lib.Direct.call context operation request
end

module VerifyDestinationNumber = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pinpointsmsvoicev2#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.pinpointsmsvoicev2#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.pinpointsmsvoicev2#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pinpointsmsvoicev2#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pinpointsmsvoicev2#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pinpointsmsvoicev2#ValidationException"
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
         ~endpoint_params:(fun (_ : verify_destination_number_request) -> [])
         ~input_serializer:(fun (request : verify_destination_number_request) ->
           Json_serializers.verify_destination_number_request_to_yojson request)
         ~shape_name:"PinpointSMSVoiceV2.VerifyDestinationNumber" ~service
         ~output_deserializer:Json_deserializers.verify_destination_number_result_of_yojson
         ~error_deserializer)

  let request context (request : verify_destination_number_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : verify_destination_number_request) =
    Smaws_Lib.Direct.call context operation request
end
