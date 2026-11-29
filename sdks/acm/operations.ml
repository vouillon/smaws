open Types
open Service_metadata

module AddTagsToCertificate = struct
  let error_to_string = function
    | `InvalidArnException _ -> "com.amazonaws.acm#InvalidArnException"
    | `InvalidParameterException _ -> "com.amazonaws.acm#InvalidParameterException"
    | `InvalidTagException _ -> "com.amazonaws.acm#InvalidTagException"
    | `ResourceNotFoundException _ -> "com.amazonaws.acm#ResourceNotFoundException"
    | `TagPolicyException _ -> "com.amazonaws.acm#TagPolicyException"
    | `ThrottlingException _ -> "com.amazonaws.acm#ThrottlingException"
    | `TooManyTagsException _ -> "com.amazonaws.acm#TooManyTagsException"
    | `ValidationException _ -> "com.amazonaws.acm#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidArnException" ->
          `InvalidArnException (Json_deserializers.invalid_arn_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "InvalidTagException" ->
          `InvalidTagException (Json_deserializers.invalid_tag_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "TagPolicyException" ->
          `TagPolicyException (Json_deserializers.tag_policy_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (request : add_tags_to_certificate_request) ->
        [ ("ServiceType", Smaws_Lib.Endpoints.String "ACM") ])
      ~input_serializer:(fun (request : add_tags_to_certificate_request) ->
        Json_serializers.add_tags_to_certificate_request_to_yojson request)
      ~shape_name:"CertificateManager.AddTagsToCertificate" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : add_tags_to_certificate_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : add_tags_to_certificate_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateAcmeDomainValidation = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.acm#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.acm#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.acm#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.acm#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.acm#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.acm#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.acm#ValidationException"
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
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (request : create_acme_domain_validation_request) ->
           [ ("ServiceType", Smaws_Lib.Endpoints.String "ACM-ACME") ])
         ~input_serializer:(fun (request : create_acme_domain_validation_request) ->
           Json_serializers.create_acme_domain_validation_request_to_yojson request)
         ~shape_name:"CertificateManager.CreateAcmeDomainValidation" ~service
         ~output_deserializer:Json_deserializers.create_acme_domain_validation_response_of_yojson
         ~error_deserializer)

  let request context (request : create_acme_domain_validation_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_acme_domain_validation_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateAcmeEndpoint = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.acm#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.acm#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.acm#InternalServerException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.acm#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.acm#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.acm#ValidationException"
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
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (request : create_acme_endpoint_request) ->
           [ ("ServiceType", Smaws_Lib.Endpoints.String "ACM-ACME") ])
         ~input_serializer:(fun (request : create_acme_endpoint_request) ->
           Json_serializers.create_acme_endpoint_request_to_yojson request)
         ~shape_name:"CertificateManager.CreateAcmeEndpoint" ~service
         ~output_deserializer:Json_deserializers.create_acme_endpoint_response_of_yojson
         ~error_deserializer)

  let request context (request : create_acme_endpoint_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_acme_endpoint_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateAcmeExternalAccountBinding = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.acm#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.acm#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.acm#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.acm#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.acm#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.acm#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.acm#ValidationException"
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
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (request : create_acme_external_account_binding_request) ->
           [ ("ServiceType", Smaws_Lib.Endpoints.String "ACM-ACME") ])
         ~input_serializer:(fun (request : create_acme_external_account_binding_request) ->
           Json_serializers.create_acme_external_account_binding_request_to_yojson request)
         ~shape_name:"CertificateManager.CreateAcmeExternalAccountBinding" ~service
         ~output_deserializer:
           Json_deserializers.create_acme_external_account_binding_response_of_yojson
         ~error_deserializer)

  let request context (request : create_acme_external_account_binding_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_acme_external_account_binding_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteAcmeDomainValidation = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.acm#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.acm#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.acm#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.acm#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.acm#ValidationException"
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
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (request : delete_acme_domain_validation_request) ->
           [ ("ServiceType", Smaws_Lib.Endpoints.String "ACM-ACME") ])
         ~input_serializer:(fun (request : delete_acme_domain_validation_request) ->
           Json_serializers.delete_acme_domain_validation_request_to_yojson request)
         ~shape_name:"CertificateManager.DeleteAcmeDomainValidation" ~service
         ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
         ~error_deserializer)

  let request context (request : delete_acme_domain_validation_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_acme_domain_validation_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteAcmeEndpoint = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.acm#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.acm#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.acm#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.acm#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.acm#ValidationException"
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
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (request : delete_acme_endpoint_request) ->
           [ ("ServiceType", Smaws_Lib.Endpoints.String "ACM-ACME") ])
         ~input_serializer:(fun (request : delete_acme_endpoint_request) ->
           Json_serializers.delete_acme_endpoint_request_to_yojson request)
         ~shape_name:"CertificateManager.DeleteAcmeEndpoint" ~service
         ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
         ~error_deserializer)

  let request context (request : delete_acme_endpoint_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_acme_endpoint_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteAcmeExternalAccountBinding = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.acm#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.acm#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.acm#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.acm#ValidationException"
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
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (request : delete_acme_external_account_binding_request) ->
           [ ("ServiceType", Smaws_Lib.Endpoints.String "ACM-ACME") ])
         ~input_serializer:(fun (request : delete_acme_external_account_binding_request) ->
           Json_serializers.delete_acme_external_account_binding_request_to_yojson request)
         ~shape_name:"CertificateManager.DeleteAcmeExternalAccountBinding" ~service
         ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
         ~error_deserializer)

  let request context (request : delete_acme_external_account_binding_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_acme_external_account_binding_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteCertificate = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.acm#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.acm#ConflictException"
    | `InvalidArnException _ -> "com.amazonaws.acm#InvalidArnException"
    | `ResourceInUseException _ -> "com.amazonaws.acm#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.acm#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.acm#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.acm#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InvalidArnException" ->
          `InvalidArnException (Json_deserializers.invalid_arn_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (request : delete_certificate_request) ->
        [ ("ServiceType", Smaws_Lib.Endpoints.String "ACM") ])
      ~input_serializer:(fun (request : delete_certificate_request) ->
        Json_serializers.delete_certificate_request_to_yojson request)
      ~shape_name:"CertificateManager.DeleteCertificate" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_certificate_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_certificate_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeAcmeAccount = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.acm#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.acm#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.acm#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.acm#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.acm#ValidationException"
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
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (request : describe_acme_account_request) ->
           [ ("ServiceType", Smaws_Lib.Endpoints.String "ACM-ACME") ])
         ~input_serializer:(fun (request : describe_acme_account_request) ->
           Json_serializers.describe_acme_account_request_to_yojson request)
         ~shape_name:"CertificateManager.DescribeAcmeAccount" ~service
         ~output_deserializer:Json_deserializers.describe_acme_account_response_of_yojson
         ~error_deserializer)

  let request context (request : describe_acme_account_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_acme_account_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeAcmeDomainValidation = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.acm#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.acm#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.acm#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.acm#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.acm#ValidationException"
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
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (request : describe_acme_domain_validation_request) ->
           [ ("ServiceType", Smaws_Lib.Endpoints.String "ACM-ACME") ])
         ~input_serializer:(fun (request : describe_acme_domain_validation_request) ->
           Json_serializers.describe_acme_domain_validation_request_to_yojson request)
         ~shape_name:"CertificateManager.DescribeAcmeDomainValidation" ~service
         ~output_deserializer:Json_deserializers.describe_acme_domain_validation_response_of_yojson
         ~error_deserializer)

  let request context (request : describe_acme_domain_validation_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_acme_domain_validation_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeAcmeEndpoint = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.acm#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.acm#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.acm#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.acm#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.acm#ValidationException"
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
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (request : describe_acme_endpoint_request) ->
           [ ("ServiceType", Smaws_Lib.Endpoints.String "ACM-ACME") ])
         ~input_serializer:(fun (request : describe_acme_endpoint_request) ->
           Json_serializers.describe_acme_endpoint_request_to_yojson request)
         ~shape_name:"CertificateManager.DescribeAcmeEndpoint" ~service
         ~output_deserializer:Json_deserializers.describe_acme_endpoint_response_of_yojson
         ~error_deserializer)

  let request context (request : describe_acme_endpoint_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_acme_endpoint_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeAcmeExternalAccountBinding = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.acm#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.acm#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.acm#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.acm#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.acm#ValidationException"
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
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (request : describe_acme_external_account_binding_request) ->
           [ ("ServiceType", Smaws_Lib.Endpoints.String "ACM-ACME") ])
         ~input_serializer:(fun (request : describe_acme_external_account_binding_request) ->
           Json_serializers.describe_acme_external_account_binding_request_to_yojson request)
         ~shape_name:"CertificateManager.DescribeAcmeExternalAccountBinding" ~service
         ~output_deserializer:
           Json_deserializers.describe_acme_external_account_binding_response_of_yojson
         ~error_deserializer)

  let request context (request : describe_acme_external_account_binding_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_acme_external_account_binding_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeCertificate = struct
  let error_to_string = function
    | `InvalidArnException _ -> "com.amazonaws.acm#InvalidArnException"
    | `ResourceNotFoundException _ -> "com.amazonaws.acm#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.acm#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidArnException" ->
          `InvalidArnException (Json_deserializers.invalid_arn_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (request : describe_certificate_request) ->
        [ ("ServiceType", Smaws_Lib.Endpoints.String "ACM") ])
      ~input_serializer:(fun (request : describe_certificate_request) ->
        Json_serializers.describe_certificate_request_to_yojson request)
      ~shape_name:"CertificateManager.DescribeCertificate" ~service
      ~output_deserializer:Json_deserializers.describe_certificate_response_of_yojson
      ~error_deserializer

  let request context (request : describe_certificate_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_certificate_request) =
    Smaws_Lib.Direct.call context operation request
end

module ExportCertificate = struct
  let error_to_string = function
    | `InvalidArnException _ -> "com.amazonaws.acm#InvalidArnException"
    | `RequestInProgressException _ -> "com.amazonaws.acm#RequestInProgressException"
    | `ResourceNotFoundException _ -> "com.amazonaws.acm#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.acm#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.acm#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidArnException" ->
          `InvalidArnException (Json_deserializers.invalid_arn_exception_of_yojson tree path)
      | _, "RequestInProgressException" ->
          `RequestInProgressException
            (Json_deserializers.request_in_progress_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (request : export_certificate_request) ->
        [ ("ServiceType", Smaws_Lib.Endpoints.String "ACM") ])
      ~input_serializer:(fun (request : export_certificate_request) ->
        Json_serializers.export_certificate_request_to_yojson request)
      ~shape_name:"CertificateManager.ExportCertificate" ~service
      ~output_deserializer:Json_deserializers.export_certificate_response_of_yojson
      ~error_deserializer

  let request context (request : export_certificate_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : export_certificate_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetAccountConfiguration = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.acm#AccessDeniedException"
    | `ThrottlingException _ -> "com.amazonaws.acm#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (request : Smaws_Lib.Smithy_api.Types.unit_) ->
        [ ("ServiceType", Smaws_Lib.Endpoints.String "ACM") ])
      ~input_serializer:(fun (request : Smaws_Lib.Smithy_api.Types.unit_) ->
        Smaws_Lib.Smithy_api.Json_serializers.unit__to_yojson request)
      ~shape_name:"CertificateManager.GetAccountConfiguration" ~service
      ~output_deserializer:Json_deserializers.get_account_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.call context operation request
end

module GetAcmeExternalAccountBindingCredentials = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.acm#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.acm#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.acm#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.acm#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.acm#ValidationException"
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
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (request : get_acme_external_account_binding_credentials_request) ->
           [ ("ServiceType", Smaws_Lib.Endpoints.String "ACM-ACME") ])
         ~input_serializer:(fun (request : get_acme_external_account_binding_credentials_request) ->
           Json_serializers.get_acme_external_account_binding_credentials_request_to_yojson request)
         ~shape_name:"CertificateManager.GetAcmeExternalAccountBindingCredentials" ~service
         ~output_deserializer:
           Json_deserializers.get_acme_external_account_binding_credentials_response_of_yojson
         ~error_deserializer)

  let request context (request : get_acme_external_account_binding_credentials_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : get_acme_external_account_binding_credentials_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetCertificate = struct
  let error_to_string = function
    | `InvalidArnException _ -> "com.amazonaws.acm#InvalidArnException"
    | `RequestInProgressException _ -> "com.amazonaws.acm#RequestInProgressException"
    | `ResourceNotFoundException _ -> "com.amazonaws.acm#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.acm#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidArnException" ->
          `InvalidArnException (Json_deserializers.invalid_arn_exception_of_yojson tree path)
      | _, "RequestInProgressException" ->
          `RequestInProgressException
            (Json_deserializers.request_in_progress_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (request : get_certificate_request) ->
        [ ("ServiceType", Smaws_Lib.Endpoints.String "ACM") ])
      ~input_serializer:(fun (request : get_certificate_request) ->
        Json_serializers.get_certificate_request_to_yojson request)
      ~shape_name:"CertificateManager.GetCertificate" ~service
      ~output_deserializer:Json_deserializers.get_certificate_response_of_yojson ~error_deserializer

  let request context (request : get_certificate_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_certificate_request) =
    Smaws_Lib.Direct.call context operation request
end

module ImportCertificate = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.acm#ConflictException"
    | `InvalidArnException _ -> "com.amazonaws.acm#InvalidArnException"
    | `InvalidParameterException _ -> "com.amazonaws.acm#InvalidParameterException"
    | `InvalidTagException _ -> "com.amazonaws.acm#InvalidTagException"
    | `LimitExceededException _ -> "com.amazonaws.acm#LimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.acm#ResourceNotFoundException"
    | `TagPolicyException _ -> "com.amazonaws.acm#TagPolicyException"
    | `TooManyTagsException _ -> "com.amazonaws.acm#TooManyTagsException"
    | `ValidationException _ -> "com.amazonaws.acm#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InvalidArnException" ->
          `InvalidArnException (Json_deserializers.invalid_arn_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "InvalidTagException" ->
          `InvalidTagException (Json_deserializers.invalid_tag_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "TagPolicyException" ->
          `TagPolicyException (Json_deserializers.tag_policy_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (request : import_certificate_request) ->
        [ ("ServiceType", Smaws_Lib.Endpoints.String "ACM") ])
      ~input_serializer:(fun (request : import_certificate_request) ->
        Json_serializers.import_certificate_request_to_yojson request)
      ~shape_name:"CertificateManager.ImportCertificate" ~service
      ~output_deserializer:Json_deserializers.import_certificate_response_of_yojson
      ~error_deserializer

  let request context (request : import_certificate_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : import_certificate_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListAcmeAccounts = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.acm#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.acm#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.acm#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.acm#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.acm#ValidationException"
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
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (request : list_acme_accounts_request) ->
           [ ("ServiceType", Smaws_Lib.Endpoints.String "ACM-ACME") ])
         ~input_serializer:(fun (request : list_acme_accounts_request) ->
           Json_serializers.list_acme_accounts_request_to_yojson request)
         ~shape_name:"CertificateManager.ListAcmeAccounts" ~service
         ~output_deserializer:Json_deserializers.list_acme_accounts_response_of_yojson
         ~error_deserializer)

  let request context (request : list_acme_accounts_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_acme_accounts_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_acme_accounts_request) (output : list_acme_accounts_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_acme_accounts_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_acme_accounts_response) =
    match output.acme_accounts with Some items -> items | None -> []
end

module ListAcmeDomainValidations = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.acm#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.acm#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.acm#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.acm#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.acm#ValidationException"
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
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (request : list_acme_domain_validations_request) ->
           [ ("ServiceType", Smaws_Lib.Endpoints.String "ACM-ACME") ])
         ~input_serializer:(fun (request : list_acme_domain_validations_request) ->
           Json_serializers.list_acme_domain_validations_request_to_yojson request)
         ~shape_name:"CertificateManager.ListAcmeDomainValidations" ~service
         ~output_deserializer:Json_deserializers.list_acme_domain_validations_response_of_yojson
         ~error_deserializer)

  let request context (request : list_acme_domain_validations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_acme_domain_validations_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_acme_domain_validations_request)
          (output : list_acme_domain_validations_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_acme_domain_validations_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_acme_domain_validations_response) =
    match output.acme_domain_validations with Some items -> items | None -> []
end

module ListAcmeEndpoints = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.acm#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.acm#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.acm#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.acm#ValidationException"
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
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (request : list_acme_endpoints_request) ->
           [ ("ServiceType", Smaws_Lib.Endpoints.String "ACM-ACME") ])
         ~input_serializer:(fun (request : list_acme_endpoints_request) ->
           Json_serializers.list_acme_endpoints_request_to_yojson request)
         ~shape_name:"CertificateManager.ListAcmeEndpoints" ~service
         ~output_deserializer:Json_deserializers.list_acme_endpoints_response_of_yojson
         ~error_deserializer)

  let request context (request : list_acme_endpoints_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_acme_endpoints_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_acme_endpoints_request) (output : list_acme_endpoints_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_acme_endpoints_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_acme_endpoints_response) =
    match output.acme_endpoints with Some items -> items | None -> []
end

module ListAcmeExternalAccountBindings = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.acm#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.acm#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.acm#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.acm#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.acm#ValidationException"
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
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (request : list_acme_external_account_bindings_request) ->
           [ ("ServiceType", Smaws_Lib.Endpoints.String "ACM-ACME") ])
         ~input_serializer:(fun (request : list_acme_external_account_bindings_request) ->
           Json_serializers.list_acme_external_account_bindings_request_to_yojson request)
         ~shape_name:"CertificateManager.ListAcmeExternalAccountBindings" ~service
         ~output_deserializer:
           Json_deserializers.list_acme_external_account_bindings_response_of_yojson
         ~error_deserializer)

  let request context (request : list_acme_external_account_bindings_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_acme_external_account_bindings_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_acme_external_account_bindings_request)
          (output : list_acme_external_account_bindings_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_acme_external_account_bindings_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_acme_external_account_bindings_response) =
    match output.external_account_bindings with Some items -> items | None -> []
end

module ListCertificates = struct
  let error_to_string = function
    | `InvalidArgsException _ -> "com.amazonaws.acm#InvalidArgsException"
    | `ValidationException _ -> "com.amazonaws.acm#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidArgsException" ->
          `InvalidArgsException (Json_deserializers.invalid_args_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (request : list_certificates_request) ->
        [ ("ServiceType", Smaws_Lib.Endpoints.String "ACM") ])
      ~input_serializer:(fun (request : list_certificates_request) ->
        Json_serializers.list_certificates_request_to_yojson request)
      ~shape_name:"CertificateManager.ListCertificates" ~service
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
    match output.certificate_summary_list with Some items -> items | None -> []
end

module ListTagsForCertificate = struct
  let error_to_string = function
    | `InvalidArnException _ -> "com.amazonaws.acm#InvalidArnException"
    | `ResourceNotFoundException _ -> "com.amazonaws.acm#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.acm#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidArnException" ->
          `InvalidArnException (Json_deserializers.invalid_arn_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (request : list_tags_for_certificate_request) ->
        [ ("ServiceType", Smaws_Lib.Endpoints.String "ACM") ])
      ~input_serializer:(fun (request : list_tags_for_certificate_request) ->
        Json_serializers.list_tags_for_certificate_request_to_yojson request)
      ~shape_name:"CertificateManager.ListTagsForCertificate" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_certificate_response_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_certificate_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_certificate_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListTagsForResource = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.acm#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.acm#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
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
      ~endpoint_params:(fun (request : list_tags_for_resource_request) ->
        [ ("ServiceType", Smaws_Lib.Endpoints.String "ACM") ])
      ~input_serializer:(fun (request : list_tags_for_resource_request) ->
        Json_serializers.list_tags_for_resource_request_to_yojson request)
      ~shape_name:"CertificateManager.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_response_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutAccountConfiguration = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.acm#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.acm#ConflictException"
    | `ThrottlingException _ -> "com.amazonaws.acm#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.acm#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (request : put_account_configuration_request) ->
        [ ("ServiceType", Smaws_Lib.Endpoints.String "ACM") ])
      ~input_serializer:(fun (request : put_account_configuration_request) ->
        Json_serializers.put_account_configuration_request_to_yojson request)
      ~shape_name:"CertificateManager.PutAccountConfiguration" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : put_account_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_account_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module RemoveTagsFromCertificate = struct
  let error_to_string = function
    | `InvalidArnException _ -> "com.amazonaws.acm#InvalidArnException"
    | `InvalidParameterException _ -> "com.amazonaws.acm#InvalidParameterException"
    | `InvalidTagException _ -> "com.amazonaws.acm#InvalidTagException"
    | `ResourceNotFoundException _ -> "com.amazonaws.acm#ResourceNotFoundException"
    | `TagPolicyException _ -> "com.amazonaws.acm#TagPolicyException"
    | `ThrottlingException _ -> "com.amazonaws.acm#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.acm#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidArnException" ->
          `InvalidArnException (Json_deserializers.invalid_arn_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "InvalidTagException" ->
          `InvalidTagException (Json_deserializers.invalid_tag_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "TagPolicyException" ->
          `TagPolicyException (Json_deserializers.tag_policy_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (request : remove_tags_from_certificate_request) ->
        [ ("ServiceType", Smaws_Lib.Endpoints.String "ACM") ])
      ~input_serializer:(fun (request : remove_tags_from_certificate_request) ->
        Json_serializers.remove_tags_from_certificate_request_to_yojson request)
      ~shape_name:"CertificateManager.RemoveTagsFromCertificate" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : remove_tags_from_certificate_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : remove_tags_from_certificate_request) =
    Smaws_Lib.Direct.call context operation request
end

module RenewCertificate = struct
  let error_to_string = function
    | `InvalidArnException _ -> "com.amazonaws.acm#InvalidArnException"
    | `RequestInProgressException _ -> "com.amazonaws.acm#RequestInProgressException"
    | `ResourceNotFoundException _ -> "com.amazonaws.acm#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.acm#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidArnException" ->
          `InvalidArnException (Json_deserializers.invalid_arn_exception_of_yojson tree path)
      | _, "RequestInProgressException" ->
          `RequestInProgressException
            (Json_deserializers.request_in_progress_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (request : renew_certificate_request) ->
        [ ("ServiceType", Smaws_Lib.Endpoints.String "ACM") ])
      ~input_serializer:(fun (request : renew_certificate_request) ->
        Json_serializers.renew_certificate_request_to_yojson request)
      ~shape_name:"CertificateManager.RenewCertificate" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : renew_certificate_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : renew_certificate_request) =
    Smaws_Lib.Direct.call context operation request
end

module RequestCertificate = struct
  let error_to_string = function
    | `InvalidArnException _ -> "com.amazonaws.acm#InvalidArnException"
    | `InvalidDomainValidationOptionsException _ ->
        "com.amazonaws.acm#InvalidDomainValidationOptionsException"
    | `InvalidParameterException _ -> "com.amazonaws.acm#InvalidParameterException"
    | `InvalidTagException _ -> "com.amazonaws.acm#InvalidTagException"
    | `LimitExceededException _ -> "com.amazonaws.acm#LimitExceededException"
    | `TagPolicyException _ -> "com.amazonaws.acm#TagPolicyException"
    | `TooManyTagsException _ -> "com.amazonaws.acm#TooManyTagsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidArnException" ->
          `InvalidArnException (Json_deserializers.invalid_arn_exception_of_yojson tree path)
      | _, "InvalidDomainValidationOptionsException" ->
          `InvalidDomainValidationOptionsException
            (Json_deserializers.invalid_domain_validation_options_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "InvalidTagException" ->
          `InvalidTagException (Json_deserializers.invalid_tag_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "TagPolicyException" ->
          `TagPolicyException (Json_deserializers.tag_policy_exception_of_yojson tree path)
      | _, "TooManyTagsException" ->
          `TooManyTagsException (Json_deserializers.too_many_tags_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (request : request_certificate_request) ->
        [ ("ServiceType", Smaws_Lib.Endpoints.String "ACM") ])
      ~input_serializer:(fun (request : request_certificate_request) ->
        Json_serializers.request_certificate_request_to_yojson request)
      ~shape_name:"CertificateManager.RequestCertificate" ~service
      ~output_deserializer:Json_deserializers.request_certificate_response_of_yojson
      ~error_deserializer

  let request context (request : request_certificate_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : request_certificate_request) =
    Smaws_Lib.Direct.call context operation request
end

module ResendValidationEmail = struct
  let error_to_string = function
    | `InvalidArnException _ -> "com.amazonaws.acm#InvalidArnException"
    | `InvalidDomainValidationOptionsException _ ->
        "com.amazonaws.acm#InvalidDomainValidationOptionsException"
    | `InvalidStateException _ -> "com.amazonaws.acm#InvalidStateException"
    | `ResourceNotFoundException _ -> "com.amazonaws.acm#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.acm#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidArnException" ->
          `InvalidArnException (Json_deserializers.invalid_arn_exception_of_yojson tree path)
      | _, "InvalidDomainValidationOptionsException" ->
          `InvalidDomainValidationOptionsException
            (Json_deserializers.invalid_domain_validation_options_exception_of_yojson tree path)
      | _, "InvalidStateException" ->
          `InvalidStateException (Json_deserializers.invalid_state_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (request : resend_validation_email_request) ->
        [ ("ServiceType", Smaws_Lib.Endpoints.String "ACM") ])
      ~input_serializer:(fun (request : resend_validation_email_request) ->
        Json_serializers.resend_validation_email_request_to_yojson request)
      ~shape_name:"CertificateManager.ResendValidationEmail" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : resend_validation_email_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : resend_validation_email_request) =
    Smaws_Lib.Direct.call context operation request
end

module RevokeAcmeAccount = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.acm#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.acm#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.acm#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.acm#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.acm#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.acm#ValidationException"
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
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (request : revoke_acme_account_request) ->
           [ ("ServiceType", Smaws_Lib.Endpoints.String "ACM-ACME") ])
         ~input_serializer:(fun (request : revoke_acme_account_request) ->
           Json_serializers.revoke_acme_account_request_to_yojson request)
         ~shape_name:"CertificateManager.RevokeAcmeAccount" ~service
         ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
         ~error_deserializer)

  let request context (request : revoke_acme_account_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : revoke_acme_account_request) =
    Smaws_Lib.Direct.call context operation request
end

module RevokeAcmeExternalAccountBinding = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.acm#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.acm#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.acm#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.acm#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.acm#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.acm#ValidationException"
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
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (request : revoke_acme_external_account_binding_request) ->
           [ ("ServiceType", Smaws_Lib.Endpoints.String "ACM-ACME") ])
         ~input_serializer:(fun (request : revoke_acme_external_account_binding_request) ->
           Json_serializers.revoke_acme_external_account_binding_request_to_yojson request)
         ~shape_name:"CertificateManager.RevokeAcmeExternalAccountBinding" ~service
         ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
         ~error_deserializer)

  let request context (request : revoke_acme_external_account_binding_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : revoke_acme_external_account_binding_request) =
    Smaws_Lib.Direct.call context operation request
end

module RevokeCertificate = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.acm#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.acm#ConflictException"
    | `InvalidArnException _ -> "com.amazonaws.acm#InvalidArnException"
    | `ResourceInUseException _ -> "com.amazonaws.acm#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.acm#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.acm#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.acm#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InvalidArnException" ->
          `InvalidArnException (Json_deserializers.invalid_arn_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (request : revoke_certificate_request) ->
        [ ("ServiceType", Smaws_Lib.Endpoints.String "ACM") ])
      ~input_serializer:(fun (request : revoke_certificate_request) ->
        Json_serializers.revoke_certificate_request_to_yojson request)
      ~shape_name:"CertificateManager.RevokeCertificate" ~service
      ~output_deserializer:Json_deserializers.revoke_certificate_response_of_yojson
      ~error_deserializer

  let request context (request : revoke_certificate_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : revoke_certificate_request) =
    Smaws_Lib.Direct.call context operation request
end

module SearchCertificates = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.acm#AccessDeniedException"
    | `ThrottlingException _ -> "com.amazonaws.acm#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.acm#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (request : search_certificates_request) ->
        [ ("ServiceType", Smaws_Lib.Endpoints.String "ACM") ])
      ~input_serializer:(fun (request : search_certificates_request) ->
        Json_serializers.search_certificates_request_to_yojson request)
      ~shape_name:"CertificateManager.SearchCertificates" ~service
      ~output_deserializer:Json_deserializers.search_certificates_response_of_yojson
      ~error_deserializer

  let request context (request : search_certificates_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : search_certificates_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : search_certificates_request) (output : search_certificates_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : search_certificates_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : search_certificates_response) =
    match output.results with Some items -> items | None -> []
end

module TagResource = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.acm#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.acm#ServiceQuotaExceededException"
    | `ValidationException _ -> "com.amazonaws.acm#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (request : tag_resource_request) ->
        [ ("ServiceType", Smaws_Lib.Endpoints.String "ACM") ])
      ~input_serializer:(fun (request : tag_resource_request) ->
        Json_serializers.tag_resource_request_to_yojson request)
      ~shape_name:"CertificateManager.TagResource" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.acm#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.acm#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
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
      ~endpoint_params:(fun (request : untag_resource_request) ->
        [ ("ServiceType", Smaws_Lib.Endpoints.String "ACM") ])
      ~input_serializer:(fun (request : untag_resource_request) ->
        Json_serializers.untag_resource_request_to_yojson request)
      ~shape_name:"CertificateManager.UntagResource" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateAcmeDomainValidation = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.acm#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.acm#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.acm#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.acm#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.acm#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.acm#ValidationException"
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
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (request : update_acme_domain_validation_request) ->
           [ ("ServiceType", Smaws_Lib.Endpoints.String "ACM-ACME") ])
         ~input_serializer:(fun (request : update_acme_domain_validation_request) ->
           Json_serializers.update_acme_domain_validation_request_to_yojson request)
         ~shape_name:"CertificateManager.UpdateAcmeDomainValidation" ~service
         ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
         ~error_deserializer)

  let request context (request : update_acme_domain_validation_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_acme_domain_validation_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateAcmeEndpoint = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.acm#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.acm#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.acm#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.acm#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.acm#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.acm#ValidationException"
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
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (request : update_acme_endpoint_request) ->
           [ ("ServiceType", Smaws_Lib.Endpoints.String "ACM-ACME") ])
         ~input_serializer:(fun (request : update_acme_endpoint_request) ->
           Json_serializers.update_acme_endpoint_request_to_yojson request)
         ~shape_name:"CertificateManager.UpdateAcmeEndpoint" ~service
         ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
         ~error_deserializer)

  let request context (request : update_acme_endpoint_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_acme_endpoint_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateCertificateOptions = struct
  let error_to_string = function
    | `InvalidArnException _ -> "com.amazonaws.acm#InvalidArnException"
    | `InvalidStateException _ -> "com.amazonaws.acm#InvalidStateException"
    | `LimitExceededException _ -> "com.amazonaws.acm#LimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.acm#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.acm#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidArnException" ->
          `InvalidArnException (Json_deserializers.invalid_arn_exception_of_yojson tree path)
      | _, "InvalidStateException" ->
          `InvalidStateException (Json_deserializers.invalid_state_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (request : update_certificate_options_request) ->
        [ ("ServiceType", Smaws_Lib.Endpoints.String "ACM") ])
      ~input_serializer:(fun (request : update_certificate_options_request) ->
        Json_serializers.update_certificate_options_request_to_yojson request)
      ~shape_name:"CertificateManager.UpdateCertificateOptions" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : update_certificate_options_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_certificate_options_request) =
    Smaws_Lib.Direct.call context operation request
end

module Waiters = struct
  let rec jmespath_of_describe_acme_domain_validation_response
      (x : describe_acme_domain_validation_response) =
    Smaws_Lib.Jmespath.Object
      [
        ( "AcmeDomainValidation",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_acme_domain_validation v)
            x.acme_domain_validation );
      ]

  and jmespath_of_acme_domain_validation (x : acme_domain_validation) =
    Smaws_Lib.Jmespath.Object
      [
        ( "UpdatedAt",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.updated_at );
        ( "CreatedAt",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.created_at );
        ( "FailureDetails",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_failure_details v)
            x.failure_details );
        ( "Status",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_acme_domain_validation_status v)
            x.status );
        ( "PrevalidationDetails",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_prevalidation_details v)
            x.prevalidation_details );
        ( "PrevalidationType",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_prevalidation_type v)
            x.prevalidation_type );
        ( "DomainName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.domain_name );
        ( "AcmeEndpointArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.acme_endpoint_arn );
        ( "AcmeDomainValidationArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.acme_domain_validation_arn );
      ]

  and jmespath_of_failure_details (x : failure_details) =
    Smaws_Lib.Jmespath.Object
      [
        ( "Message",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.message );
        ( "Reason",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_acme_domain_validation_failure_reason v)
            x.reason );
      ]

  and jmespath_of_acme_domain_validation_failure_reason (x : acme_domain_validation_failure_reason)
      =
    Smaws_Lib.Jmespath.String
      (match x with
      | TIMED_OUT -> "TIMED_OUT"
      | INVALID_PUBLIC_DOMAIN -> "INVALID_PUBLIC_DOMAIN"
      | INVALID_CHANGE_BATCH -> "INVALID_CHANGE_BATCH"
      | INTERNAL_FAILURE -> "INTERNAL_FAILURE"
      | HOSTED_ZONE_NOT_FOUND -> "HOSTED_ZONE_NOT_FOUND"
      | ENDPOINT_NOT_ACTIVE -> "ENDPOINT_NOT_ACTIVE"
      | DOMAIN_NOT_ALLOWED -> "DOMAIN_NOT_ALLOWED"
      | DOMAIN_MISMATCH -> "DOMAIN_MISMATCH"
      | ACCESS_DENIED -> "ACCESS_DENIED"
      | Unknown_value v -> v)

  and jmespath_of_acme_domain_validation_status (x : acme_domain_validation_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | DELETING -> "DELETING"
      | INVALID -> "INVALID"
      | VALID -> "VALID"
      | VALIDATING -> "VALIDATING"
      | Unknown_value v -> v)

  and jmespath_of_prevalidation_details (x : prevalidation_details) =
    match x with
    | DnsPrevalidation v ->
        Smaws_Lib.Jmespath.Object [ ("DnsPrevalidation", jmespath_of_dns_prevalidation_details v) ]
    | Unknown_value _ -> Smaws_Lib.Jmespath.Object []

  and jmespath_of_dns_prevalidation_details (x : dns_prevalidation_details) =
    Smaws_Lib.Jmespath.Object
      [
        ( "ResourceRecord",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_resource_record v)
            x.resource_record );
        ( "HostedZoneId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.hosted_zone_id
        );
        ( "DomainScope",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_domain_scope v) x.domain_scope );
      ]

  and jmespath_of_resource_record (x : resource_record) =
    Smaws_Lib.Jmespath.Object
      [
        ("Value", Smaws_Lib.Jmespath.String x.value);
        ("Type", jmespath_of_record_type x.type_);
        ("Name", Smaws_Lib.Jmespath.String x.name);
      ]

  and jmespath_of_record_type (x : record_type) =
    Smaws_Lib.Jmespath.String (match x with CNAME -> "CNAME" | Unknown_value v -> v)

  and jmespath_of_domain_scope (x : domain_scope) =
    Smaws_Lib.Jmespath.Object
      [
        ( "Wildcards",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_domain_scope_option v)
            x.wildcards );
        ( "Subdomains",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_domain_scope_option v)
            x.subdomains );
        ( "ExactDomain",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_domain_scope_option v)
            x.exact_domain );
      ]

  and jmespath_of_domain_scope_option (x : domain_scope_option) =
    Smaws_Lib.Jmespath.String
      (match x with DISABLED -> "DISABLED" | ENABLED -> "ENABLED" | Unknown_value v -> v)

  and jmespath_of_prevalidation_type (x : prevalidation_type) =
    Smaws_Lib.Jmespath.String
      (match x with DNS_PREVALIDATION -> "DNS_PREVALIDATION" | Unknown_value v -> v)

  and jmespath_of_describe_acme_endpoint_response (x : describe_acme_endpoint_response) =
    Smaws_Lib.Jmespath.Object
      [
        ( "AcmeEndpoint",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_acme_endpoint v) x.acme_endpoint
        );
      ]

  and jmespath_of_acme_endpoint (x : acme_endpoint) =
    Smaws_Lib.Jmespath.Object
      [
        ( "UpdatedAt",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.updated_at );
        ( "CreatedAt",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.created_at );
        ( "CertificateTags",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_tag_list v) x.certificate_tags );
        ( "CertificateAuthority",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_certificate_authority v)
            x.certificate_authority );
        ( "Contact",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_acme_contact v) x.contact );
        ( "AuthorizationBehavior",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_acme_authorization_behavior v)
            x.authorization_behavior );
        ( "FailureReason",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.failure_reason
        );
        ( "Status",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_acme_endpoint_status v) x.status
        );
        ( "EndpointUrl",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.endpoint_url
        );
        ( "AcmeEndpointArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.acme_endpoint_arn );
      ]

  and jmespath_of_tag_list (x : tag_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_tag v) x)

  and jmespath_of_tag (x : tag) =
    Smaws_Lib.Jmespath.Object
      [
        ("Value", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.value);
        ("Key", Smaws_Lib.Jmespath.String x.key);
      ]

  and jmespath_of_certificate_authority (x : certificate_authority) =
    match x with
    | PublicCertificateAuthority v ->
        Smaws_Lib.Jmespath.Object
          [ ("PublicCertificateAuthority", jmespath_of_public_certificate_authority v) ]
    | Unknown_value _ -> Smaws_Lib.Jmespath.Object []

  and jmespath_of_public_certificate_authority (x : public_certificate_authority) =
    Smaws_Lib.Jmespath.Object
      [
        ( "AllowedKeyAlgorithms",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_public_key_algorithm_list v)
            x.allowed_key_algorithms );
      ]

  and jmespath_of_public_key_algorithm_list (x : public_key_algorithm_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_public_key_algorithm v) x)

  and jmespath_of_public_key_algorithm (x : public_key_algorithm) =
    Smaws_Lib.Jmespath.String
      (match x with
      | EC_SECP384_R1 -> "EC_secp384r1"
      | EC_PRIME256_V1 -> "EC_prime256v1"
      | RSA_2048 -> "RSA_2048"
      | Unknown_value v -> v)

  and jmespath_of_acme_contact (x : acme_contact) =
    Smaws_Lib.Jmespath.String
      (match x with
      | NOT_REQUIRED -> "NOT_REQUIRED"
      | REQUIRED -> "REQUIRED"
      | Unknown_value v -> v)

  and jmespath_of_acme_authorization_behavior (x : acme_authorization_behavior) =
    Smaws_Lib.Jmespath.String (match x with PRE_APPROVED -> "PRE_APPROVED" | Unknown_value v -> v)

  and jmespath_of_acme_endpoint_status (x : acme_endpoint_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | FAILED -> "FAILED"
      | DELETING -> "DELETING"
      | ACTIVE -> "ACTIVE"
      | CREATING -> "CREATING"
      | Unknown_value v -> v)

  and jmespath_of_describe_certificate_response (x : describe_certificate_response) =
    Smaws_Lib.Jmespath.Object
      [
        ( "Certificate",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_certificate_detail v)
            x.certificate );
      ]

  and jmespath_of_certificate_detail (x : certificate_detail) =
    Smaws_Lib.Jmespath.Object
      [
        ( "AcmeAccountId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.acme_account_id );
        ( "AcmeEndpointArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.acme_endpoint_arn );
        ( "CertificateKeyPairOrigin",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_certificate_key_pair_origin v)
            x.certificate_key_pair_origin );
        ( "Options",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_certificate_options v) x.options
        );
        ( "RenewalEligibility",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_renewal_eligibility v)
            x.renewal_eligibility );
        ( "CertificateAuthorityArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.certificate_authority_arn );
        ( "ExtendedKeyUsages",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_extended_key_usage_list v)
            x.extended_key_usages );
        ( "KeyUsages",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_key_usage_list v) x.key_usages );
        ( "RenewalSummary",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_renewal_summary v)
            x.renewal_summary );
        ( "Type",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_certificate_type v) x.type_ );
        ( "FailureReason",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_failure_reason v)
            x.failure_reason );
        ( "InUseBy",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_in_use_list v) x.in_use_by );
        ( "SignatureAlgorithm",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.signature_algorithm );
        ( "KeyAlgorithm",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_key_algorithm v) x.key_algorithm
        );
        ( "NotAfter",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.not_after );
        ( "NotBefore",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.not_before );
        ( "RevocationReason",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_revocation_reason v)
            x.revocation_reason );
        ( "RevokedAt",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.revoked_at );
        ( "Status",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_certificate_status v) x.status );
        ( "ImportedAt",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.imported_at );
        ( "IssuedAt",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.issued_at );
        ( "CreatedAt",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.created_at );
        ( "Issuer",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.issuer );
        ( "Subject",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.subject );
        ( "Serial",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.serial );
        ( "DomainValidationOptions",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_domain_validation_list v)
            x.domain_validation_options );
        ( "ManagedBy",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_certificate_managed_by v)
            x.managed_by );
        ( "SubjectAlternativeNames",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_domain_list v)
            x.subject_alternative_names );
        ( "DomainName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.domain_name );
        ( "CertificateArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.certificate_arn );
      ]

  and jmespath_of_certificate_key_pair_origin (x : certificate_key_pair_origin) =
    Smaws_Lib.Jmespath.String
      (match x with
      | CUSTOMER_PROVIDED -> "CUSTOMER_PROVIDED"
      | ACME -> "ACME"
      | AWS_MANAGED -> "AWS_MANAGED"
      | Unknown_value v -> v)

  and jmespath_of_certificate_options (x : certificate_options) =
    Smaws_Lib.Jmespath.Object
      [
        ( "Export",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_certificate_export v) x.export_
        );
        ( "CertificateTransparencyLoggingPreference",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_certificate_transparency_logging_preference v)
            x.certificate_transparency_logging_preference );
      ]

  and jmespath_of_certificate_export (x : certificate_export) =
    Smaws_Lib.Jmespath.String
      (match x with DISABLED -> "DISABLED" | ENABLED -> "ENABLED" | Unknown_value v -> v)

  and jmespath_of_certificate_transparency_logging_preference
      (x : certificate_transparency_logging_preference) =
    Smaws_Lib.Jmespath.String
      (match x with DISABLED -> "DISABLED" | ENABLED -> "ENABLED" | Unknown_value v -> v)

  and jmespath_of_renewal_eligibility (x : renewal_eligibility) =
    Smaws_Lib.Jmespath.String
      (match x with INELIGIBLE -> "INELIGIBLE" | ELIGIBLE -> "ELIGIBLE" | Unknown_value v -> v)

  and jmespath_of_extended_key_usage_list (x : extended_key_usage_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_extended_key_usage v) x)

  and jmespath_of_extended_key_usage (x : extended_key_usage) =
    Smaws_Lib.Jmespath.Object
      [
        ("OID", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.oi_d);
        ( "Name",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_extended_key_usage_name v) x.name
        );
      ]

  and jmespath_of_extended_key_usage_name (x : extended_key_usage_name) =
    Smaws_Lib.Jmespath.String
      (match x with
      | CUSTOM -> "CUSTOM"
      | NONE -> "NONE"
      | ANY -> "ANY"
      | IPSEC_USER -> "IPSEC_USER"
      | IPSEC_TUNNEL -> "IPSEC_TUNNEL"
      | IPSEC_END_SYSTEM -> "IPSEC_END_SYSTEM"
      | OCSP_SIGNING -> "OCSP_SIGNING"
      | TIME_STAMPING -> "TIME_STAMPING"
      | EMAIL_PROTECTION -> "EMAIL_PROTECTION"
      | CODE_SIGNING -> "CODE_SIGNING"
      | TLS_WEB_CLIENT_AUTHENTICATION -> "TLS_WEB_CLIENT_AUTHENTICATION"
      | TLS_WEB_SERVER_AUTHENTICATION -> "TLS_WEB_SERVER_AUTHENTICATION"
      | Unknown_value v -> v)

  and jmespath_of_key_usage_list (x : key_usage_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_key_usage v) x)

  and jmespath_of_key_usage (x : key_usage) =
    Smaws_Lib.Jmespath.Object
      [
        ("Name", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_key_usage_name v) x.name);
      ]

  and jmespath_of_key_usage_name (x : key_usage_name) =
    Smaws_Lib.Jmespath.String
      (match x with
      | CUSTOM -> "CUSTOM"
      | ANY -> "ANY"
      | DECIPHER_ONLY -> "DECIPHER_ONLY"
      | ENCHIPER_ONLY -> "ENCIPHER_ONLY"
      | CRL_SIGNING -> "CRL_SIGNING"
      | CERTIFICATE_SIGNING -> "CERTIFICATE_SIGNING"
      | KEY_AGREEMENT -> "KEY_AGREEMENT"
      | DATA_ENCIPHERMENT -> "DATA_ENCIPHERMENT"
      | KEY_ENCIPHERMENT -> "KEY_ENCIPHERMENT"
      | NON_REPUDATION -> "NON_REPUDIATION"
      | DIGITAL_SIGNATURE -> "DIGITAL_SIGNATURE"
      | Unknown_value v -> v)

  and jmespath_of_renewal_summary (x : renewal_summary) =
    Smaws_Lib.Jmespath.Object
      [
        ("UpdatedAt", Smaws_Lib.Waiter.Convert.of_timestamp x.updated_at);
        ( "RenewalStatusReason",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_failure_reason v)
            x.renewal_status_reason );
        ("DomainValidationOptions", jmespath_of_domain_validation_list x.domain_validation_options);
        ("RenewalStatus", jmespath_of_renewal_status x.renewal_status);
      ]

  and jmespath_of_failure_reason (x : failure_reason) =
    Smaws_Lib.Jmespath.String
      (match x with
      | OTHER -> "OTHER"
      | SLR_NOT_FOUND -> "SLR_NOT_FOUND"
      | PCA_ACCESS_DENIED -> "PCA_ACCESS_DENIED"
      | PCA_INVALID_DURATION -> "PCA_INVALID_DURATION"
      | PCA_INVALID_ARGS -> "PCA_INVALID_ARGS"
      | PCA_RESOURCE_NOT_FOUND -> "PCA_RESOURCE_NOT_FOUND"
      | PCA_NAME_CONSTRAINTS_VALIDATION -> "PCA_NAME_CONSTRAINTS_VALIDATION"
      | PCA_REQUEST_FAILED -> "PCA_REQUEST_FAILED"
      | PCA_INVALID_STATE -> "PCA_INVALID_STATE"
      | PCA_INVALID_ARN -> "PCA_INVALID_ARN"
      | PCA_LIMIT_EXCEEDED -> "PCA_LIMIT_EXCEEDED"
      | CAA_ERROR -> "CAA_ERROR"
      | DOMAIN_VALIDATION_DENIED -> "DOMAIN_VALIDATION_DENIED"
      | INVALID_PUBLIC_DOMAIN -> "INVALID_PUBLIC_DOMAIN"
      | DOMAIN_NOT_ALLOWED -> "DOMAIN_NOT_ALLOWED"
      | ADDITIONAL_VERIFICATION_REQUIRED -> "ADDITIONAL_VERIFICATION_REQUIRED"
      | NO_AVAILABLE_CONTACTS -> "NO_AVAILABLE_CONTACTS"
      | Unknown_value v -> v)

  and jmespath_of_domain_validation_list (x : domain_validation_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_domain_validation v) x)

  and jmespath_of_domain_validation (x : domain_validation) =
    Smaws_Lib.Jmespath.Object
      [
        ( "ValidationMethod",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_validation_method v)
            x.validation_method );
        ( "HttpRedirect",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_http_redirect v) x.http_redirect
        );
        ( "ResourceRecord",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_resource_record v)
            x.resource_record );
        ( "ValidationStatus",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_domain_status v)
            x.validation_status );
        ( "ValidationDomain",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.validation_domain );
        ( "ValidationEmails",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_validation_email_list v)
            x.validation_emails );
        ("DomainName", Smaws_Lib.Jmespath.String x.domain_name);
      ]

  and jmespath_of_validation_method (x : validation_method) =
    Smaws_Lib.Jmespath.String
      (match x with HTTP -> "HTTP" | DNS -> "DNS" | EMAIL -> "EMAIL" | Unknown_value v -> v)

  and jmespath_of_http_redirect (x : http_redirect) =
    Smaws_Lib.Jmespath.Object
      [
        ( "RedirectTo",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.redirect_to );
        ( "RedirectFrom",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.redirect_from
        );
      ]

  and jmespath_of_domain_status (x : domain_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | FAILED -> "FAILED"
      | SUCCESS -> "SUCCESS"
      | PENDING_VALIDATION -> "PENDING_VALIDATION"
      | Unknown_value v -> v)

  and jmespath_of_validation_email_list (x : validation_email_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_renewal_status (x : renewal_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | FAILED -> "FAILED"
      | SUCCESS -> "SUCCESS"
      | PENDING_VALIDATION -> "PENDING_VALIDATION"
      | PENDING_AUTO_RENEWAL -> "PENDING_AUTO_RENEWAL"
      | Unknown_value v -> v)

  and jmespath_of_certificate_type (x : certificate_type) =
    Smaws_Lib.Jmespath.String
      (match x with
      | PRIVATE -> "PRIVATE"
      | AMAZON_ISSUED -> "AMAZON_ISSUED"
      | IMPORTED -> "IMPORTED"
      | Unknown_value v -> v)

  and jmespath_of_in_use_list (x : in_use_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_key_algorithm (x : key_algorithm) =
    Smaws_Lib.Jmespath.String
      (match x with
      | EC_secp521r1 -> "EC_secp521r1"
      | EC_secp384r1 -> "EC_secp384r1"
      | EC_prime256v1 -> "EC_prime256v1"
      | RSA_4096 -> "RSA_4096"
      | RSA_3072 -> "RSA_3072"
      | RSA_2048 -> "RSA_2048"
      | RSA_1024 -> "RSA_1024"
      | Unknown_value v -> v)

  and jmespath_of_revocation_reason (x : revocation_reason) =
    Smaws_Lib.Jmespath.String
      (match x with
      | A_A_COMPROMISE -> "A_A_COMPROMISE"
      | PRIVILEGE_WITHDRAWN -> "PRIVILEGE_WITHDRAWN"
      | REMOVE_FROM_CRL -> "REMOVE_FROM_CRL"
      | CERTIFICATE_HOLD -> "CERTIFICATE_HOLD"
      | CESSATION_OF_OPERATION -> "CESSATION_OF_OPERATION"
      | SUPERSEDED -> "SUPERSEDED"
      | SUPERCEDED -> "SUPERCEDED"
      | AFFILIATION_CHANGED -> "AFFILIATION_CHANGED"
      | CA_COMPROMISE -> "CA_COMPROMISE"
      | KEY_COMPROMISE -> "KEY_COMPROMISE"
      | UNSPECIFIED -> "UNSPECIFIED"
      | Unknown_value v -> v)

  and jmespath_of_certificate_status (x : certificate_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | FAILED -> "FAILED"
      | REVOKED -> "REVOKED"
      | VALIDATION_TIMED_OUT -> "VALIDATION_TIMED_OUT"
      | EXPIRED -> "EXPIRED"
      | INACTIVE -> "INACTIVE"
      | ISSUED -> "ISSUED"
      | PENDING_VALIDATION -> "PENDING_VALIDATION"
      | Unknown_value v -> v)

  and jmespath_of_certificate_managed_by (x : certificate_managed_by) =
    Smaws_Lib.Jmespath.String (match x with CLOUDFRONT -> "CLOUDFRONT" | Unknown_value v -> v)

  and jmespath_of_domain_list (x : domain_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  let acme_domain_validation_validated =
    {
      Smaws_Lib.Waiter.name = "AcmeDomainValidationValidated";
      operation = DescribeAcmeDomainValidation.operation;
      to_jmespath = jmespath_of_describe_acme_domain_validation_response;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "AcmeDomainValidation.Status";
                  expected = "VALID";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "AcmeDomainValidation.Status";
                  expected = "INVALID";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Retry;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "AcmeDomainValidation.Status";
                  expected = "VALIDATING";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
        ];
      min_delay = 5.;
      max_delay = 300.;
    }

  let wait_until_acme_domain_validation_validated context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait acme_domain_validation_validated input

  let acme_domain_validation_deleted =
    {
      Smaws_Lib.Waiter.name = "AcmeDomainValidationDeleted";
      operation = DescribeAcmeDomainValidation.operation;
      to_jmespath = jmespath_of_describe_acme_domain_validation_response;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher = Smaws_Lib.Waiter.Error_type "ResourceNotFoundException";
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Retry;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "AcmeDomainValidation.Status";
                  expected = "DELETING";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
        ];
      min_delay = 5.;
      max_delay = 300.;
    }

  let wait_until_acme_domain_validation_deleted context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait acme_domain_validation_deleted input

  let acme_endpoint_active =
    {
      Smaws_Lib.Waiter.name = "AcmeEndpointActive";
      operation = DescribeAcmeEndpoint.operation;
      to_jmespath = jmespath_of_describe_acme_endpoint_response;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "AcmeEndpoint.Status";
                  expected = "ACTIVE";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "AcmeEndpoint.Status";
                  expected = "FAILED";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Retry;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "AcmeEndpoint.Status";
                  expected = "CREATING";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
        ];
      min_delay = 5.;
      max_delay = 300.;
    }

  let wait_until_acme_endpoint_active context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait acme_endpoint_active input

  let acme_endpoint_deleted =
    {
      Smaws_Lib.Waiter.name = "AcmeEndpointDeleted";
      operation = DescribeAcmeEndpoint.operation;
      to_jmespath = jmespath_of_describe_acme_endpoint_response;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher = Smaws_Lib.Waiter.Error_type "ResourceNotFoundException";
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Retry;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "AcmeEndpoint.Status";
                  expected = "DELETING";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
        ];
      min_delay = 5.;
      max_delay = 300.;
    }

  let wait_until_acme_endpoint_deleted context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait acme_endpoint_deleted input

  let certificate_validated =
    {
      Smaws_Lib.Waiter.name = "CertificateValidated";
      operation = DescribeCertificate.operation;
      to_jmespath = jmespath_of_describe_certificate_response;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Certificate.DomainValidationOptions[].ValidationStatus";
                  expected = "SUCCESS";
                  comparator = Smaws_Lib.Waiter.All_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Retry;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Certificate.DomainValidationOptions[].ValidationStatus";
                  expected = "PENDING_VALIDATION";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Certificate.Status";
                  expected = "FAILED";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher = Smaws_Lib.Waiter.Error_type "ResourceNotFoundException";
          };
        ];
      min_delay = 60.;
      max_delay = 120.;
    }

  let wait_until_certificate_validated context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait certificate_validated input
end
