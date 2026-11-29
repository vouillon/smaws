open Types
open Service_metadata

module AcceptEngagementInvitation = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralselling#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.partnercentralselling#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralselling#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralselling#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralselling#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralselling#ValidationException"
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : accept_engagement_invitation_request) -> [])
      ~input_serializer:(fun (request : accept_engagement_invitation_request) ->
        Json_serializers.accept_engagement_invitation_request_to_yojson request)
      ~shape_name:"AWSPartnerCentralSelling.AcceptEngagementInvitation" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : accept_engagement_invitation_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : accept_engagement_invitation_request) =
    Smaws_Lib.Direct.call context operation request
end

module AssignOpportunity = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralselling#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralselling#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralselling#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralselling#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralselling#ValidationException"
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : assign_opportunity_request) -> [])
      ~input_serializer:(fun (request : assign_opportunity_request) ->
        Json_serializers.assign_opportunity_request_to_yojson request)
      ~shape_name:"AWSPartnerCentralSelling.AssignOpportunity" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : assign_opportunity_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : assign_opportunity_request) =
    Smaws_Lib.Direct.call context operation request
end

module AssociateOpportunity = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralselling#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralselling#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralselling#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralselling#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralselling#ValidationException"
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : associate_opportunity_request) -> [])
      ~input_serializer:(fun (request : associate_opportunity_request) ->
        Json_serializers.associate_opportunity_request_to_yojson request)
      ~shape_name:"AWSPartnerCentralSelling.AssociateOpportunity" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : associate_opportunity_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : associate_opportunity_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateEngagement = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralselling#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.partnercentralselling#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralselling#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralselling#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.partnercentralselling#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralselling#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralselling#ValidationException"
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_engagement_request) -> [])
      ~input_serializer:(fun (request : create_engagement_request) ->
        Json_serializers.create_engagement_request_to_yojson request)
      ~shape_name:"AWSPartnerCentralSelling.CreateEngagement" ~service
      ~output_deserializer:Json_deserializers.create_engagement_response_of_yojson
      ~error_deserializer

  let request context (request : create_engagement_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_engagement_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateEngagementContext = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralselling#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.partnercentralselling#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralselling#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralselling#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.partnercentralselling#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralselling#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralselling#ValidationException"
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_engagement_context_request) -> [])
      ~input_serializer:(fun (request : create_engagement_context_request) ->
        Json_serializers.create_engagement_context_request_to_yojson request)
      ~shape_name:"AWSPartnerCentralSelling.CreateEngagementContext" ~service
      ~output_deserializer:Json_deserializers.create_engagement_context_response_of_yojson
      ~error_deserializer

  let request context (request : create_engagement_context_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_engagement_context_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateEngagementInvitation = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralselling#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.partnercentralselling#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralselling#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralselling#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.partnercentralselling#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralselling#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralselling#ValidationException"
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_engagement_invitation_request) -> [])
      ~input_serializer:(fun (request : create_engagement_invitation_request) ->
        Json_serializers.create_engagement_invitation_request_to_yojson request)
      ~shape_name:"AWSPartnerCentralSelling.CreateEngagementInvitation" ~service
      ~output_deserializer:Json_deserializers.create_engagement_invitation_response_of_yojson
      ~error_deserializer

  let request context (request : create_engagement_invitation_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_engagement_invitation_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateOpportunity = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralselling#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.partnercentralselling#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralselling#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralselling#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralselling#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralselling#ValidationException"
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_opportunity_request) -> [])
      ~input_serializer:(fun (request : create_opportunity_request) ->
        Json_serializers.create_opportunity_request_to_yojson request)
      ~shape_name:"AWSPartnerCentralSelling.CreateOpportunity" ~service
      ~output_deserializer:Json_deserializers.create_opportunity_response_of_yojson
      ~error_deserializer

  let request context (request : create_opportunity_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_opportunity_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateResourceSnapshot = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralselling#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.partnercentralselling#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralselling#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralselling#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.partnercentralselling#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralselling#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralselling#ValidationException"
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_resource_snapshot_request) -> [])
      ~input_serializer:(fun (request : create_resource_snapshot_request) ->
        Json_serializers.create_resource_snapshot_request_to_yojson request)
      ~shape_name:"AWSPartnerCentralSelling.CreateResourceSnapshot" ~service
      ~output_deserializer:Json_deserializers.create_resource_snapshot_response_of_yojson
      ~error_deserializer

  let request context (request : create_resource_snapshot_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_resource_snapshot_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateResourceSnapshotJob = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralselling#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.partnercentralselling#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralselling#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralselling#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.partnercentralselling#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralselling#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralselling#ValidationException"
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_resource_snapshot_job_request) -> [])
      ~input_serializer:(fun (request : create_resource_snapshot_job_request) ->
        Json_serializers.create_resource_snapshot_job_request_to_yojson request)
      ~shape_name:"AWSPartnerCentralSelling.CreateResourceSnapshotJob" ~service
      ~output_deserializer:Json_deserializers.create_resource_snapshot_job_response_of_yojson
      ~error_deserializer

  let request context (request : create_resource_snapshot_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_resource_snapshot_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteResourceSnapshotJob = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralselling#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.partnercentralselling#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralselling#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralselling#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralselling#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralselling#ValidationException"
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_resource_snapshot_job_request) -> [])
      ~input_serializer:(fun (request : delete_resource_snapshot_job_request) ->
        Json_serializers.delete_resource_snapshot_job_request_to_yojson request)
      ~shape_name:"AWSPartnerCentralSelling.DeleteResourceSnapshotJob" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_resource_snapshot_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_resource_snapshot_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisassociateOpportunity = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralselling#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralselling#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralselling#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralselling#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralselling#ValidationException"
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : disassociate_opportunity_request) -> [])
      ~input_serializer:(fun (request : disassociate_opportunity_request) ->
        Json_serializers.disassociate_opportunity_request_to_yojson request)
      ~shape_name:"AWSPartnerCentralSelling.DisassociateOpportunity" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : disassociate_opportunity_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disassociate_opportunity_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetAwsOpportunitySummary = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralselling#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralselling#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralselling#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralselling#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralselling#ValidationException"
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_aws_opportunity_summary_request) -> [])
      ~input_serializer:(fun (request : get_aws_opportunity_summary_request) ->
        Json_serializers.get_aws_opportunity_summary_request_to_yojson request)
      ~shape_name:"AWSPartnerCentralSelling.GetAwsOpportunitySummary" ~service
      ~output_deserializer:Json_deserializers.get_aws_opportunity_summary_response_of_yojson
      ~error_deserializer

  let request context (request : get_aws_opportunity_summary_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_aws_opportunity_summary_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetEngagement = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralselling#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralselling#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralselling#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralselling#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralselling#ValidationException"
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_engagement_request) -> [])
      ~input_serializer:(fun (request : get_engagement_request) ->
        Json_serializers.get_engagement_request_to_yojson request)
      ~shape_name:"AWSPartnerCentralSelling.GetEngagement" ~service
      ~output_deserializer:Json_deserializers.get_engagement_response_of_yojson ~error_deserializer

  let request context (request : get_engagement_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_engagement_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetEngagementInvitation = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralselling#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralselling#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralselling#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralselling#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralselling#ValidationException"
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_engagement_invitation_request) -> [])
      ~input_serializer:(fun (request : get_engagement_invitation_request) ->
        Json_serializers.get_engagement_invitation_request_to_yojson request)
      ~shape_name:"AWSPartnerCentralSelling.GetEngagementInvitation" ~service
      ~output_deserializer:Json_deserializers.get_engagement_invitation_response_of_yojson
      ~error_deserializer

  let request context (request : get_engagement_invitation_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_engagement_invitation_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetOpportunity = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralselling#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralselling#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralselling#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralselling#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralselling#ValidationException"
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_opportunity_request) -> [])
      ~input_serializer:(fun (request : get_opportunity_request) ->
        Json_serializers.get_opportunity_request_to_yojson request)
      ~shape_name:"AWSPartnerCentralSelling.GetOpportunity" ~service
      ~output_deserializer:Json_deserializers.get_opportunity_response_of_yojson ~error_deserializer

  let request context (request : get_opportunity_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_opportunity_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetProspectingFromEngagementTask = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralselling#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralselling#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralselling#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralselling#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralselling#ValidationException"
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_prospecting_from_engagement_task_request) -> [])
      ~input_serializer:(fun (request : get_prospecting_from_engagement_task_request) ->
        Json_serializers.get_prospecting_from_engagement_task_request_to_yojson request)
      ~shape_name:"AWSPartnerCentralSelling.GetProspectingFromEngagementTask" ~service
      ~output_deserializer:
        Json_deserializers.get_prospecting_from_engagement_task_response_of_yojson
      ~error_deserializer

  let request context (request : get_prospecting_from_engagement_task_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_prospecting_from_engagement_task_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetResourceSnapshot = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralselling#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralselling#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralselling#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralselling#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralselling#ValidationException"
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_resource_snapshot_request) -> [])
      ~input_serializer:(fun (request : get_resource_snapshot_request) ->
        Json_serializers.get_resource_snapshot_request_to_yojson request)
      ~shape_name:"AWSPartnerCentralSelling.GetResourceSnapshot" ~service
      ~output_deserializer:Json_deserializers.get_resource_snapshot_response_of_yojson
      ~error_deserializer

  let request context (request : get_resource_snapshot_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_resource_snapshot_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetResourceSnapshotJob = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralselling#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralselling#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralselling#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralselling#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralselling#ValidationException"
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_resource_snapshot_job_request) -> [])
      ~input_serializer:(fun (request : get_resource_snapshot_job_request) ->
        Json_serializers.get_resource_snapshot_job_request_to_yojson request)
      ~shape_name:"AWSPartnerCentralSelling.GetResourceSnapshotJob" ~service
      ~output_deserializer:Json_deserializers.get_resource_snapshot_job_response_of_yojson
      ~error_deserializer

  let request context (request : get_resource_snapshot_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_resource_snapshot_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetSellingSystemSettings = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralselling#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralselling#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralselling#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralselling#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralselling#ValidationException"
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_selling_system_settings_request) -> [])
      ~input_serializer:(fun (request : get_selling_system_settings_request) ->
        Json_serializers.get_selling_system_settings_request_to_yojson request)
      ~shape_name:"AWSPartnerCentralSelling.GetSellingSystemSettings" ~service
      ~output_deserializer:Json_deserializers.get_selling_system_settings_response_of_yojson
      ~error_deserializer

  let request context (request : get_selling_system_settings_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_selling_system_settings_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListEngagementByAcceptingInvitationTasks = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralselling#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralselling#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralselling#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralselling#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralselling#ValidationException"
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_engagement_by_accepting_invitation_tasks_request) -> [])
      ~input_serializer:(fun (request : list_engagement_by_accepting_invitation_tasks_request) ->
        Json_serializers.list_engagement_by_accepting_invitation_tasks_request_to_yojson request)
      ~shape_name:"AWSPartnerCentralSelling.ListEngagementByAcceptingInvitationTasks" ~service
      ~output_deserializer:
        Json_deserializers.list_engagement_by_accepting_invitation_tasks_response_of_yojson
      ~error_deserializer

  let request context (request : list_engagement_by_accepting_invitation_tasks_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : list_engagement_by_accepting_invitation_tasks_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_engagement_by_accepting_invitation_tasks_request)
          (output : list_engagement_by_accepting_invitation_tasks_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_engagement_by_accepting_invitation_tasks_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_engagement_by_accepting_invitation_tasks_response) =
    match output.task_summaries with Some items -> items | None -> []
end

module ListEngagementFromOpportunityTasks = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralselling#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralselling#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralselling#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralselling#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralselling#ValidationException"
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_engagement_from_opportunity_tasks_request) -> [])
      ~input_serializer:(fun (request : list_engagement_from_opportunity_tasks_request) ->
        Json_serializers.list_engagement_from_opportunity_tasks_request_to_yojson request)
      ~shape_name:"AWSPartnerCentralSelling.ListEngagementFromOpportunityTasks" ~service
      ~output_deserializer:
        Json_deserializers.list_engagement_from_opportunity_tasks_response_of_yojson
      ~error_deserializer

  let request context (request : list_engagement_from_opportunity_tasks_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_engagement_from_opportunity_tasks_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_engagement_from_opportunity_tasks_request)
          (output : list_engagement_from_opportunity_tasks_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_engagement_from_opportunity_tasks_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_engagement_from_opportunity_tasks_response) =
    match output.task_summaries with Some items -> items | None -> []
end

module ListEngagementInvitations = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralselling#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralselling#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralselling#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralselling#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralselling#ValidationException"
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_engagement_invitations_request) -> [])
      ~input_serializer:(fun (request : list_engagement_invitations_request) ->
        Json_serializers.list_engagement_invitations_request_to_yojson request)
      ~shape_name:"AWSPartnerCentralSelling.ListEngagementInvitations" ~service
      ~output_deserializer:Json_deserializers.list_engagement_invitations_response_of_yojson
      ~error_deserializer

  let request context (request : list_engagement_invitations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_engagement_invitations_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_engagement_invitations_request)
          (output : list_engagement_invitations_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_engagement_invitations_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_engagement_invitations_response) =
    match output.engagement_invitation_summaries with Some items -> items | None -> []
end

module ListEngagementMembers = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralselling#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralselling#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralselling#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralselling#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralselling#ValidationException"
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_engagement_members_request) -> [])
      ~input_serializer:(fun (request : list_engagement_members_request) ->
        Json_serializers.list_engagement_members_request_to_yojson request)
      ~shape_name:"AWSPartnerCentralSelling.ListEngagementMembers" ~service
      ~output_deserializer:Json_deserializers.list_engagement_members_response_of_yojson
      ~error_deserializer

  let request context (request : list_engagement_members_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_engagement_members_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_engagement_members_request)
          (output : list_engagement_members_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_engagement_members_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_engagement_members_response) =
    match Some output.engagement_member_list with Some items -> items | None -> []
end

module ListEngagementResourceAssociations = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralselling#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralselling#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralselling#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralselling#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralselling#ValidationException"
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_engagement_resource_associations_request) -> [])
      ~input_serializer:(fun (request : list_engagement_resource_associations_request) ->
        Json_serializers.list_engagement_resource_associations_request_to_yojson request)
      ~shape_name:"AWSPartnerCentralSelling.ListEngagementResourceAssociations" ~service
      ~output_deserializer:
        Json_deserializers.list_engagement_resource_associations_response_of_yojson
      ~error_deserializer

  let request context (request : list_engagement_resource_associations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_engagement_resource_associations_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_engagement_resource_associations_request)
          (output : list_engagement_resource_associations_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_engagement_resource_associations_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_engagement_resource_associations_response) =
    match Some output.engagement_resource_association_summaries with
    | Some items -> items
    | None -> []
end

module ListEngagements = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralselling#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralselling#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralselling#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralselling#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralselling#ValidationException"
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_engagements_request) -> [])
      ~input_serializer:(fun (request : list_engagements_request) ->
        Json_serializers.list_engagements_request_to_yojson request)
      ~shape_name:"AWSPartnerCentralSelling.ListEngagements" ~service
      ~output_deserializer:Json_deserializers.list_engagements_response_of_yojson
      ~error_deserializer

  let request context (request : list_engagements_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_engagements_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_engagements_request) (output : list_engagements_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_engagements_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_engagements_response) =
    match Some output.engagement_summary_list with Some items -> items | None -> []
end

module ListOpportunities = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralselling#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralselling#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralselling#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralselling#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralselling#ValidationException"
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_opportunities_request) -> [])
      ~input_serializer:(fun (request : list_opportunities_request) ->
        Json_serializers.list_opportunities_request_to_yojson request)
      ~shape_name:"AWSPartnerCentralSelling.ListOpportunities" ~service
      ~output_deserializer:Json_deserializers.list_opportunities_response_of_yojson
      ~error_deserializer

  let request context (request : list_opportunities_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_opportunities_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_opportunities_request) (output : list_opportunities_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_opportunities_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_opportunities_response) =
    match Some output.opportunity_summaries with Some items -> items | None -> []
end

module ListOpportunityFromEngagementTasks = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralselling#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralselling#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralselling#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralselling#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralselling#ValidationException"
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_opportunity_from_engagement_tasks_request) -> [])
      ~input_serializer:(fun (request : list_opportunity_from_engagement_tasks_request) ->
        Json_serializers.list_opportunity_from_engagement_tasks_request_to_yojson request)
      ~shape_name:"AWSPartnerCentralSelling.ListOpportunityFromEngagementTasks" ~service
      ~output_deserializer:
        Json_deserializers.list_opportunity_from_engagement_tasks_response_of_yojson
      ~error_deserializer

  let request context (request : list_opportunity_from_engagement_tasks_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_opportunity_from_engagement_tasks_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_opportunity_from_engagement_tasks_request)
          (output : list_opportunity_from_engagement_tasks_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_opportunity_from_engagement_tasks_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_opportunity_from_engagement_tasks_response) =
    match output.task_summaries with Some items -> items | None -> []
end

module ListProspectingFromEngagementTasks = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralselling#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralselling#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralselling#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralselling#ValidationException"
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_prospecting_from_engagement_tasks_request) -> [])
      ~input_serializer:(fun (request : list_prospecting_from_engagement_tasks_request) ->
        Json_serializers.list_prospecting_from_engagement_tasks_request_to_yojson request)
      ~shape_name:"AWSPartnerCentralSelling.ListProspectingFromEngagementTasks" ~service
      ~output_deserializer:
        Json_deserializers.list_prospecting_from_engagement_tasks_response_of_yojson
      ~error_deserializer

  let request context (request : list_prospecting_from_engagement_tasks_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_prospecting_from_engagement_tasks_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_prospecting_from_engagement_tasks_request)
          (output : list_prospecting_from_engagement_tasks_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_prospecting_from_engagement_tasks_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_prospecting_from_engagement_tasks_response) =
    match Some output.task_summaries with Some items -> items | None -> []
end

module ListResourceSnapshotJobs = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralselling#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralselling#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralselling#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralselling#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralselling#ValidationException"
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_resource_snapshot_jobs_request) -> [])
      ~input_serializer:(fun (request : list_resource_snapshot_jobs_request) ->
        Json_serializers.list_resource_snapshot_jobs_request_to_yojson request)
      ~shape_name:"AWSPartnerCentralSelling.ListResourceSnapshotJobs" ~service
      ~output_deserializer:Json_deserializers.list_resource_snapshot_jobs_response_of_yojson
      ~error_deserializer

  let request context (request : list_resource_snapshot_jobs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_resource_snapshot_jobs_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_resource_snapshot_jobs_request)
          (output : list_resource_snapshot_jobs_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_resource_snapshot_jobs_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_resource_snapshot_jobs_response) =
    match Some output.resource_snapshot_job_summaries with Some items -> items | None -> []
end

module ListResourceSnapshots = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralselling#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralselling#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralselling#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralselling#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralselling#ValidationException"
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_resource_snapshots_request) -> [])
      ~input_serializer:(fun (request : list_resource_snapshots_request) ->
        Json_serializers.list_resource_snapshots_request_to_yojson request)
      ~shape_name:"AWSPartnerCentralSelling.ListResourceSnapshots" ~service
      ~output_deserializer:Json_deserializers.list_resource_snapshots_response_of_yojson
      ~error_deserializer

  let request context (request : list_resource_snapshots_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_resource_snapshots_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_resource_snapshots_request)
          (output : list_resource_snapshots_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_resource_snapshots_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_resource_snapshots_response) =
    match Some output.resource_snapshot_summaries with Some items -> items | None -> []
end

module ListSolutions = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralselling#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralselling#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralselling#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralselling#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralselling#ValidationException"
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_solutions_request) -> [])
      ~input_serializer:(fun (request : list_solutions_request) ->
        Json_serializers.list_solutions_request_to_yojson request)
      ~shape_name:"AWSPartnerCentralSelling.ListSolutions" ~service
      ~output_deserializer:Json_deserializers.list_solutions_response_of_yojson ~error_deserializer

  let request context (request : list_solutions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_solutions_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_solutions_request) (output : list_solutions_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_solutions_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_solutions_response) =
    match Some output.solution_summaries with Some items -> items | None -> []
end

module ListTagsForResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralselling#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralselling#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralselling#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralselling#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralselling#ValidationException"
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_tags_for_resource_request) -> [])
      ~input_serializer:(fun (request : list_tags_for_resource_request) ->
        Json_serializers.list_tags_for_resource_request_to_yojson request)
      ~shape_name:"AWSPartnerCentralSelling.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_response_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutSellingSystemSettings = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralselling#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralselling#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralselling#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralselling#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralselling#ValidationException"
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_selling_system_settings_request) -> [])
      ~input_serializer:(fun (request : put_selling_system_settings_request) ->
        Json_serializers.put_selling_system_settings_request_to_yojson request)
      ~shape_name:"AWSPartnerCentralSelling.PutSellingSystemSettings" ~service
      ~output_deserializer:Json_deserializers.put_selling_system_settings_response_of_yojson
      ~error_deserializer

  let request context (request : put_selling_system_settings_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_selling_system_settings_request) =
    Smaws_Lib.Direct.call context operation request
end

module RejectEngagementInvitation = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralselling#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.partnercentralselling#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralselling#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralselling#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralselling#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralselling#ValidationException"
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : reject_engagement_invitation_request) -> [])
      ~input_serializer:(fun (request : reject_engagement_invitation_request) ->
        Json_serializers.reject_engagement_invitation_request_to_yojson request)
      ~shape_name:"AWSPartnerCentralSelling.RejectEngagementInvitation" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : reject_engagement_invitation_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : reject_engagement_invitation_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartEngagementByAcceptingInvitationTask = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralselling#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.partnercentralselling#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralselling#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralselling#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.partnercentralselling#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralselling#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralselling#ValidationException"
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_engagement_by_accepting_invitation_task_request) -> [])
      ~input_serializer:(fun (request : start_engagement_by_accepting_invitation_task_request) ->
        Json_serializers.start_engagement_by_accepting_invitation_task_request_to_yojson request)
      ~shape_name:"AWSPartnerCentralSelling.StartEngagementByAcceptingInvitationTask" ~service
      ~output_deserializer:
        Json_deserializers.start_engagement_by_accepting_invitation_task_response_of_yojson
      ~error_deserializer

  let request context (request : start_engagement_by_accepting_invitation_task_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : start_engagement_by_accepting_invitation_task_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartEngagementFromOpportunityTask = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralselling#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.partnercentralselling#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralselling#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralselling#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.partnercentralselling#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralselling#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralselling#ValidationException"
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_engagement_from_opportunity_task_request) -> [])
      ~input_serializer:(fun (request : start_engagement_from_opportunity_task_request) ->
        Json_serializers.start_engagement_from_opportunity_task_request_to_yojson request)
      ~shape_name:"AWSPartnerCentralSelling.StartEngagementFromOpportunityTask" ~service
      ~output_deserializer:
        Json_deserializers.start_engagement_from_opportunity_task_response_of_yojson
      ~error_deserializer

  let request context (request : start_engagement_from_opportunity_task_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_engagement_from_opportunity_task_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartOpportunityFromEngagementTask = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralselling#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.partnercentralselling#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralselling#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralselling#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.partnercentralselling#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralselling#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralselling#ValidationException"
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_opportunity_from_engagement_task_request) -> [])
      ~input_serializer:(fun (request : start_opportunity_from_engagement_task_request) ->
        Json_serializers.start_opportunity_from_engagement_task_request_to_yojson request)
      ~shape_name:"AWSPartnerCentralSelling.StartOpportunityFromEngagementTask" ~service
      ~output_deserializer:
        Json_deserializers.start_opportunity_from_engagement_task_response_of_yojson
      ~error_deserializer

  let request context (request : start_opportunity_from_engagement_task_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_opportunity_from_engagement_task_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartProspectingFromEngagementTask = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralselling#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.partnercentralselling#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralselling#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralselling#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralselling#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralselling#ValidationException"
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_prospecting_from_engagement_task_request) -> [])
      ~input_serializer:(fun (request : start_prospecting_from_engagement_task_request) ->
        Json_serializers.start_prospecting_from_engagement_task_request_to_yojson request)
      ~shape_name:"AWSPartnerCentralSelling.StartProspectingFromEngagementTask" ~service
      ~output_deserializer:
        Json_deserializers.start_prospecting_from_engagement_task_response_of_yojson
      ~error_deserializer

  let request context (request : start_prospecting_from_engagement_task_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_prospecting_from_engagement_task_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartResourceSnapshotJob = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralselling#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralselling#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralselling#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralselling#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralselling#ValidationException"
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_resource_snapshot_job_request) -> [])
      ~input_serializer:(fun (request : start_resource_snapshot_job_request) ->
        Json_serializers.start_resource_snapshot_job_request_to_yojson request)
      ~shape_name:"AWSPartnerCentralSelling.StartResourceSnapshotJob" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : start_resource_snapshot_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_resource_snapshot_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopResourceSnapshotJob = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralselling#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralselling#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralselling#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralselling#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralselling#ValidationException"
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_resource_snapshot_job_request) -> [])
      ~input_serializer:(fun (request : stop_resource_snapshot_job_request) ->
        Json_serializers.stop_resource_snapshot_job_request_to_yojson request)
      ~shape_name:"AWSPartnerCentralSelling.StopResourceSnapshotJob" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : stop_resource_snapshot_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_resource_snapshot_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module SubmitOpportunity = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralselling#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralselling#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralselling#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralselling#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralselling#ValidationException"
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : submit_opportunity_request) -> [])
      ~input_serializer:(fun (request : submit_opportunity_request) ->
        Json_serializers.submit_opportunity_request_to_yojson request)
      ~shape_name:"AWSPartnerCentralSelling.SubmitOpportunity" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : submit_opportunity_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : submit_opportunity_request) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralselling#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.partnercentralselling#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralselling#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralselling#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralselling#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralselling#ValidationException"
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : tag_resource_request) -> [])
      ~input_serializer:(fun (request : tag_resource_request) ->
        Json_serializers.tag_resource_request_to_yojson request)
      ~shape_name:"AWSPartnerCentralSelling.TagResource" ~service
      ~output_deserializer:Json_deserializers.tag_resource_response_of_yojson ~error_deserializer

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralselling#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.partnercentralselling#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralselling#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralselling#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralselling#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralselling#ValidationException"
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : untag_resource_request) -> [])
      ~input_serializer:(fun (request : untag_resource_request) ->
        Json_serializers.untag_resource_request_to_yojson request)
      ~shape_name:"AWSPartnerCentralSelling.UntagResource" ~service
      ~output_deserializer:Json_deserializers.untag_resource_response_of_yojson ~error_deserializer

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateEngagementContext = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralselling#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.partnercentralselling#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralselling#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralselling#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.partnercentralselling#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralselling#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralselling#ValidationException"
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_engagement_context_request) -> [])
      ~input_serializer:(fun (request : update_engagement_context_request) ->
        Json_serializers.update_engagement_context_request_to_yojson request)
      ~shape_name:"AWSPartnerCentralSelling.UpdateEngagementContext" ~service
      ~output_deserializer:Json_deserializers.update_engagement_context_response_of_yojson
      ~error_deserializer

  let request context (request : update_engagement_context_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_engagement_context_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateOpportunity = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralselling#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.partnercentralselling#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralselling#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralselling#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralselling#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralselling#ValidationException"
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_opportunity_request) -> [])
      ~input_serializer:(fun (request : update_opportunity_request) ->
        Json_serializers.update_opportunity_request_to_yojson request)
      ~shape_name:"AWSPartnerCentralSelling.UpdateOpportunity" ~service
      ~output_deserializer:Json_deserializers.update_opportunity_response_of_yojson
      ~error_deserializer

  let request context (request : update_opportunity_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_opportunity_request) =
    Smaws_Lib.Direct.call context operation request
end
