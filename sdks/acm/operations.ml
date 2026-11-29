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
