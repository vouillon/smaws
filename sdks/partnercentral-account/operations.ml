open Types
open Service_metadata

module AcceptConnectionInvitation = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralaccount#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.partnercentralaccount#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralaccount#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralaccount#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.partnercentralaccount#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralaccount#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralaccount#ValidationException"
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
      [ ("InternalServerException", false); ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : accept_connection_invitation_request) -> [])
         ~input_serializer:(fun (request : accept_connection_invitation_request) ->
           Json_serializers.accept_connection_invitation_request_to_yojson request)
         ~shape_name:"PartnerCentralAccount.AcceptConnectionInvitation" ~service
         ~output_deserializer:Json_deserializers.accept_connection_invitation_response_of_yojson
         ~error_deserializer)

  let request context (request : accept_connection_invitation_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : accept_connection_invitation_request) =
    Smaws_Lib.Direct.call context operation request
end

module AssociateAwsTrainingCertificationEmailDomain = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralaccount#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.partnercentralaccount#ConflictException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralaccount#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.partnercentralaccount#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralaccount#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralaccount#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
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
      [ ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : associate_aws_training_certification_email_domain_request) ->
           [])
         ~input_serializer:(fun
             (request : associate_aws_training_certification_email_domain_request) ->
           Json_serializers.associate_aws_training_certification_email_domain_request_to_yojson
             request)
         ~shape_name:"PartnerCentralAccount.AssociateAwsTrainingCertificationEmailDomain" ~service
         ~output_deserializer:
           Json_deserializers.associate_aws_training_certification_email_domain_response_of_yojson
         ~error_deserializer)

  let request context (request : associate_aws_training_certification_email_domain_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : associate_aws_training_certification_email_domain_request) =
    Smaws_Lib.Direct.call context operation request
end

module CancelConnection = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralaccount#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.partnercentralaccount#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralaccount#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralaccount#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralaccount#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralaccount#ValidationException"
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
      [ ("InternalServerException", false); ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : cancel_connection_request) -> [])
         ~input_serializer:(fun (request : cancel_connection_request) ->
           Json_serializers.cancel_connection_request_to_yojson request)
         ~shape_name:"PartnerCentralAccount.CancelConnection" ~service
         ~output_deserializer:Json_deserializers.cancel_connection_response_of_yojson
         ~error_deserializer)

  let request context (request : cancel_connection_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : cancel_connection_request) =
    Smaws_Lib.Direct.call context operation request
end

module CancelConnectionInvitation = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralaccount#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.partnercentralaccount#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralaccount#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralaccount#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralaccount#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralaccount#ValidationException"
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
      [ ("InternalServerException", false); ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : cancel_connection_invitation_request) -> [])
         ~input_serializer:(fun (request : cancel_connection_invitation_request) ->
           Json_serializers.cancel_connection_invitation_request_to_yojson request)
         ~shape_name:"PartnerCentralAccount.CancelConnectionInvitation" ~service
         ~output_deserializer:Json_deserializers.cancel_connection_invitation_response_of_yojson
         ~error_deserializer)

  let request context (request : cancel_connection_invitation_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : cancel_connection_invitation_request) =
    Smaws_Lib.Direct.call context operation request
end

module CancelProfileUpdateTask = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralaccount#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.partnercentralaccount#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralaccount#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralaccount#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralaccount#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralaccount#ValidationException"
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
      [ ("InternalServerException", false); ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : cancel_profile_update_task_request) -> [])
         ~input_serializer:(fun (request : cancel_profile_update_task_request) ->
           Json_serializers.cancel_profile_update_task_request_to_yojson request)
         ~shape_name:"PartnerCentralAccount.CancelProfileUpdateTask" ~service
         ~output_deserializer:Json_deserializers.cancel_profile_update_task_response_of_yojson
         ~error_deserializer)

  let request context (request : cancel_profile_update_task_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : cancel_profile_update_task_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateConnectionInvitation = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralaccount#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.partnercentralaccount#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralaccount#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralaccount#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.partnercentralaccount#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralaccount#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralaccount#ValidationException"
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
      [ ("InternalServerException", false); ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : create_connection_invitation_request) -> [])
         ~input_serializer:(fun (request : create_connection_invitation_request) ->
           Json_serializers.create_connection_invitation_request_to_yojson request)
         ~shape_name:"PartnerCentralAccount.CreateConnectionInvitation" ~service
         ~output_deserializer:Json_deserializers.create_connection_invitation_response_of_yojson
         ~error_deserializer)

  let request context (request : create_connection_invitation_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_connection_invitation_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreatePartner = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralaccount#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.partnercentralaccount#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralaccount#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralaccount#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralaccount#ValidationException"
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
      [ ("InternalServerException", false); ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : create_partner_request) -> [])
         ~input_serializer:(fun (request : create_partner_request) ->
           Json_serializers.create_partner_request_to_yojson request)
         ~shape_name:"PartnerCentralAccount.CreatePartner" ~service
         ~output_deserializer:Json_deserializers.create_partner_response_of_yojson
         ~error_deserializer)

  let request context (request : create_partner_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_partner_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisassociateAwsTrainingCertificationEmailDomain = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralaccount#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.partnercentralaccount#ConflictException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralaccount#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralaccount#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralaccount#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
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
      [ ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : disassociate_aws_training_certification_email_domain_request) ->
           [])
         ~input_serializer:(fun
             (request : disassociate_aws_training_certification_email_domain_request) ->
           Json_serializers.disassociate_aws_training_certification_email_domain_request_to_yojson
             request)
         ~shape_name:"PartnerCentralAccount.DisassociateAwsTrainingCertificationEmailDomain"
         ~service
         ~output_deserializer:
           Json_deserializers
           .disassociate_aws_training_certification_email_domain_response_of_yojson
         ~error_deserializer)

  let request context (request : disassociate_aws_training_certification_email_domain_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : disassociate_aws_training_certification_email_domain_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetAllianceLeadContact = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralaccount#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralaccount#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralaccount#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralaccount#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralaccount#ValidationException"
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
      [ ("InternalServerException", false); ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : get_alliance_lead_contact_request) -> [])
         ~input_serializer:(fun (request : get_alliance_lead_contact_request) ->
           Json_serializers.get_alliance_lead_contact_request_to_yojson request)
         ~shape_name:"PartnerCentralAccount.GetAllianceLeadContact" ~service
         ~output_deserializer:Json_deserializers.get_alliance_lead_contact_response_of_yojson
         ~error_deserializer)

  let request context (request : get_alliance_lead_contact_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_alliance_lead_contact_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetConnection = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralaccount#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralaccount#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralaccount#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralaccount#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralaccount#ValidationException"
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
      [ ("InternalServerException", false); ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : get_connection_request) -> [])
         ~input_serializer:(fun (request : get_connection_request) ->
           Json_serializers.get_connection_request_to_yojson request)
         ~shape_name:"PartnerCentralAccount.GetConnection" ~service
         ~output_deserializer:Json_deserializers.get_connection_response_of_yojson
         ~error_deserializer)

  let request context (request : get_connection_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_connection_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetConnectionInvitation = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralaccount#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralaccount#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralaccount#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralaccount#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralaccount#ValidationException"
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
      [ ("InternalServerException", false); ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : get_connection_invitation_request) -> [])
         ~input_serializer:(fun (request : get_connection_invitation_request) ->
           Json_serializers.get_connection_invitation_request_to_yojson request)
         ~shape_name:"PartnerCentralAccount.GetConnectionInvitation" ~service
         ~output_deserializer:Json_deserializers.get_connection_invitation_response_of_yojson
         ~error_deserializer)

  let request context (request : get_connection_invitation_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_connection_invitation_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetConnectionPreferences = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralaccount#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralaccount#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralaccount#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralaccount#ValidationException"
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
      [ ("InternalServerException", false); ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : get_connection_preferences_request) -> [])
         ~input_serializer:(fun (request : get_connection_preferences_request) ->
           Json_serializers.get_connection_preferences_request_to_yojson request)
         ~shape_name:"PartnerCentralAccount.GetConnectionPreferences" ~service
         ~output_deserializer:Json_deserializers.get_connection_preferences_response_of_yojson
         ~error_deserializer)

  let request context (request : get_connection_preferences_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_connection_preferences_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetPartner = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralaccount#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralaccount#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralaccount#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralaccount#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralaccount#ValidationException"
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
      [ ("InternalServerException", false); ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : get_partner_request) -> [])
         ~input_serializer:(fun (request : get_partner_request) ->
           Json_serializers.get_partner_request_to_yojson request)
         ~shape_name:"PartnerCentralAccount.GetPartner" ~service
         ~output_deserializer:Json_deserializers.get_partner_response_of_yojson ~error_deserializer)

  let request context (request : get_partner_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_partner_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetProfileUpdateTask = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralaccount#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralaccount#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralaccount#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralaccount#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralaccount#ValidationException"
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
      [ ("InternalServerException", false); ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : get_profile_update_task_request) -> [])
         ~input_serializer:(fun (request : get_profile_update_task_request) ->
           Json_serializers.get_profile_update_task_request_to_yojson request)
         ~shape_name:"PartnerCentralAccount.GetProfileUpdateTask" ~service
         ~output_deserializer:Json_deserializers.get_profile_update_task_response_of_yojson
         ~error_deserializer)

  let request context (request : get_profile_update_task_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_profile_update_task_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetProfileVisibility = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralaccount#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralaccount#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralaccount#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralaccount#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralaccount#ValidationException"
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
      [ ("InternalServerException", false); ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : get_profile_visibility_request) -> [])
         ~input_serializer:(fun (request : get_profile_visibility_request) ->
           Json_serializers.get_profile_visibility_request_to_yojson request)
         ~shape_name:"PartnerCentralAccount.GetProfileVisibility" ~service
         ~output_deserializer:Json_deserializers.get_profile_visibility_response_of_yojson
         ~error_deserializer)

  let request context (request : get_profile_visibility_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_profile_visibility_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListConnectionInvitations = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralaccount#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralaccount#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralaccount#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralaccount#ValidationException"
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
      [ ("InternalServerException", false); ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : list_connection_invitations_request) -> [])
         ~input_serializer:(fun (request : list_connection_invitations_request) ->
           Json_serializers.list_connection_invitations_request_to_yojson request)
         ~shape_name:"PartnerCentralAccount.ListConnectionInvitations" ~service
         ~output_deserializer:Json_deserializers.list_connection_invitations_response_of_yojson
         ~error_deserializer)

  let request context (request : list_connection_invitations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_connection_invitations_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_connection_invitations_request)
          (output : list_connection_invitations_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_connection_invitations_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_connection_invitations_response) =
    match Some output.connection_invitation_summaries with Some items -> items | None -> []
end

module ListConnections = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralaccount#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralaccount#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralaccount#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralaccount#ValidationException"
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
      [ ("InternalServerException", false); ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : list_connections_request) -> [])
         ~input_serializer:(fun (request : list_connections_request) ->
           Json_serializers.list_connections_request_to_yojson request)
         ~shape_name:"PartnerCentralAccount.ListConnections" ~service
         ~output_deserializer:Json_deserializers.list_connections_response_of_yojson
         ~error_deserializer)

  let request context (request : list_connections_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_connections_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_connections_request) (output : list_connections_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_connections_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_connections_response) =
    match Some output.connection_summaries with Some items -> items | None -> []
end

module ListPartners = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralaccount#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralaccount#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralaccount#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralaccount#ValidationException"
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
      [ ("InternalServerException", false); ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : list_partners_request) -> [])
         ~input_serializer:(fun (request : list_partners_request) ->
           Json_serializers.list_partners_request_to_yojson request)
         ~shape_name:"PartnerCentralAccount.ListPartners" ~service
         ~output_deserializer:Json_deserializers.list_partners_response_of_yojson
         ~error_deserializer)

  let request context (request : list_partners_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_partners_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_partners_request) (output : list_partners_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_partners_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_partners_response) =
    match Some output.partner_summary_list with Some items -> items | None -> []
end

module GetVerification = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralaccount#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralaccount#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralaccount#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralaccount#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralaccount#ValidationException"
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
      [ ("InternalServerException", false); ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : get_verification_request) -> [])
         ~input_serializer:(fun (request : get_verification_request) ->
           Json_serializers.get_verification_request_to_yojson request)
         ~shape_name:"PartnerCentralAccount.GetVerification" ~service
         ~output_deserializer:Json_deserializers.get_verification_response_of_yojson
         ~error_deserializer)

  let request context (request : get_verification_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_verification_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListTagsForResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralaccount#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralaccount#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralaccount#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralaccount#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralaccount#ValidationException"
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
      [ ("InternalServerException", false); ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : list_tags_for_resource_request) -> [])
         ~input_serializer:(fun (request : list_tags_for_resource_request) ->
           Json_serializers.list_tags_for_resource_request_to_yojson request)
         ~shape_name:"PartnerCentralAccount.ListTagsForResource" ~service
         ~output_deserializer:Json_deserializers.list_tags_for_resource_response_of_yojson
         ~error_deserializer)

  let request context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutAllianceLeadContact = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralaccount#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralaccount#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralaccount#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralaccount#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralaccount#ValidationException"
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
      [ ("InternalServerException", false); ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : put_alliance_lead_contact_request) -> [])
         ~input_serializer:(fun (request : put_alliance_lead_contact_request) ->
           Json_serializers.put_alliance_lead_contact_request_to_yojson request)
         ~shape_name:"PartnerCentralAccount.PutAllianceLeadContact" ~service
         ~output_deserializer:Json_deserializers.put_alliance_lead_contact_response_of_yojson
         ~error_deserializer)

  let request context (request : put_alliance_lead_contact_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_alliance_lead_contact_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutProfileVisibility = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralaccount#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralaccount#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralaccount#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.partnercentralaccount#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralaccount#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralaccount#ValidationException"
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
      [ ("InternalServerException", false); ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : put_profile_visibility_request) -> [])
         ~input_serializer:(fun (request : put_profile_visibility_request) ->
           Json_serializers.put_profile_visibility_request_to_yojson request)
         ~shape_name:"PartnerCentralAccount.PutProfileVisibility" ~service
         ~output_deserializer:Json_deserializers.put_profile_visibility_response_of_yojson
         ~error_deserializer)

  let request context (request : put_profile_visibility_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_profile_visibility_request) =
    Smaws_Lib.Direct.call context operation request
end

module RejectConnectionInvitation = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralaccount#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.partnercentralaccount#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralaccount#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralaccount#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralaccount#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralaccount#ValidationException"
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
      [ ("InternalServerException", false); ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : reject_connection_invitation_request) -> [])
         ~input_serializer:(fun (request : reject_connection_invitation_request) ->
           Json_serializers.reject_connection_invitation_request_to_yojson request)
         ~shape_name:"PartnerCentralAccount.RejectConnectionInvitation" ~service
         ~output_deserializer:Json_deserializers.reject_connection_invitation_response_of_yojson
         ~error_deserializer)

  let request context (request : reject_connection_invitation_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : reject_connection_invitation_request) =
    Smaws_Lib.Direct.call context operation request
end

module SendEmailVerificationCode = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralaccount#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralaccount#InternalServerException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.partnercentralaccount#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralaccount#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralaccount#ValidationException"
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
      [ ("InternalServerException", false); ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : send_email_verification_code_request) -> [])
         ~input_serializer:(fun (request : send_email_verification_code_request) ->
           Json_serializers.send_email_verification_code_request_to_yojson request)
         ~shape_name:"PartnerCentralAccount.SendEmailVerificationCode" ~service
         ~output_deserializer:Json_deserializers.send_email_verification_code_response_of_yojson
         ~error_deserializer)

  let request context (request : send_email_verification_code_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : send_email_verification_code_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartProfileUpdateTask = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralaccount#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.partnercentralaccount#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralaccount#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralaccount#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.partnercentralaccount#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralaccount#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralaccount#ValidationException"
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
      [ ("InternalServerException", false); ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : start_profile_update_task_request) -> [])
         ~input_serializer:(fun (request : start_profile_update_task_request) ->
           Json_serializers.start_profile_update_task_request_to_yojson request)
         ~shape_name:"PartnerCentralAccount.StartProfileUpdateTask" ~service
         ~output_deserializer:Json_deserializers.start_profile_update_task_response_of_yojson
         ~error_deserializer)

  let request context (request : start_profile_update_task_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_profile_update_task_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartVerification = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralaccount#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.partnercentralaccount#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralaccount#InternalServerException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.partnercentralaccount#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralaccount#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralaccount#ValidationException"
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
      [ ("InternalServerException", false); ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : start_verification_request) -> [])
         ~input_serializer:(fun (request : start_verification_request) ->
           Json_serializers.start_verification_request_to_yojson request)
         ~shape_name:"PartnerCentralAccount.StartVerification" ~service
         ~output_deserializer:Json_deserializers.start_verification_response_of_yojson
         ~error_deserializer)

  let request context (request : start_verification_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_verification_request) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralaccount#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.partnercentralaccount#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralaccount#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralaccount#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralaccount#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralaccount#ValidationException"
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
      [ ("InternalServerException", false); ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : tag_resource_request) -> [])
         ~input_serializer:(fun (request : tag_resource_request) ->
           Json_serializers.tag_resource_request_to_yojson request)
         ~shape_name:"PartnerCentralAccount.TagResource" ~service
         ~output_deserializer:Json_deserializers.tag_resource_response_of_yojson ~error_deserializer)

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralaccount#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.partnercentralaccount#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralaccount#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralaccount#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralaccount#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralaccount#ValidationException"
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
      [ ("InternalServerException", false); ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : untag_resource_request) -> [])
         ~input_serializer:(fun (request : untag_resource_request) ->
           Json_serializers.untag_resource_request_to_yojson request)
         ~shape_name:"PartnerCentralAccount.UntagResource" ~service
         ~output_deserializer:Json_deserializers.untag_resource_response_of_yojson
         ~error_deserializer)

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateConnectionPreferences = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralaccount#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.partnercentralaccount#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralaccount#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralaccount#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralaccount#ValidationException"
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
      [ ("InternalServerException", false); ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : update_connection_preferences_request) -> [])
         ~input_serializer:(fun (request : update_connection_preferences_request) ->
           Json_serializers.update_connection_preferences_request_to_yojson request)
         ~shape_name:"PartnerCentralAccount.UpdateConnectionPreferences" ~service
         ~output_deserializer:Json_deserializers.update_connection_preferences_response_of_yojson
         ~error_deserializer)

  let request context (request : update_connection_preferences_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_connection_preferences_request) =
    Smaws_Lib.Direct.call context operation request
end
