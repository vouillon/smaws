open Types
open Service_metadata

module CreateCertificateAuthority = struct
  let error_to_string = function
    | `InvalidArgsException _ -> "com.amazonaws.acmpca#InvalidArgsException"
    | `InvalidPolicyException _ -> "com.amazonaws.acmpca#InvalidPolicyException"
    | `InvalidTagException _ -> "com.amazonaws.acmpca#InvalidTagException"
    | `LimitExceededException _ -> "com.amazonaws.acmpca#LimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidArgsException" ->
          `InvalidArgsException (Json_deserializers.invalid_args_exception_of_yojson tree path)
      | _, "InvalidPolicyException" ->
          `InvalidPolicyException (Json_deserializers.invalid_policy_exception_of_yojson tree path)
      | _, "InvalidTagException" ->
          `InvalidTagException (Json_deserializers.invalid_tag_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_certificate_authority_request) -> [])
      ~input_serializer:(fun (request : create_certificate_authority_request) ->
        Json_serializers.create_certificate_authority_request_to_yojson request)
      ~shape_name:"ACMPrivateCA.CreateCertificateAuthority" ~service
      ~output_deserializer:Json_deserializers.create_certificate_authority_response_of_yojson
      ~error_deserializer

  let request context (request : create_certificate_authority_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_certificate_authority_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateCertificateAuthorityAuditReport = struct
  let error_to_string = function
    | `InvalidArgsException _ -> "com.amazonaws.acmpca#InvalidArgsException"
    | `InvalidArnException _ -> "com.amazonaws.acmpca#InvalidArnException"
    | `InvalidStateException _ -> "com.amazonaws.acmpca#InvalidStateException"
    | `RequestFailedException _ -> "com.amazonaws.acmpca#RequestFailedException"
    | `RequestInProgressException _ -> "com.amazonaws.acmpca#RequestInProgressException"
    | `ResourceNotFoundException _ -> "com.amazonaws.acmpca#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidArgsException" ->
          `InvalidArgsException (Json_deserializers.invalid_args_exception_of_yojson tree path)
      | _, "InvalidArnException" ->
          `InvalidArnException (Json_deserializers.invalid_arn_exception_of_yojson tree path)
      | _, "InvalidStateException" ->
          `InvalidStateException (Json_deserializers.invalid_state_exception_of_yojson tree path)
      | _, "RequestFailedException" ->
          `RequestFailedException (Json_deserializers.request_failed_exception_of_yojson tree path)
      | _, "RequestInProgressException" ->
          `RequestInProgressException
            (Json_deserializers.request_in_progress_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_certificate_authority_audit_report_request) -> [])
      ~input_serializer:(fun (request : create_certificate_authority_audit_report_request) ->
        Json_serializers.create_certificate_authority_audit_report_request_to_yojson request)
      ~shape_name:"ACMPrivateCA.CreateCertificateAuthorityAuditReport" ~service
      ~output_deserializer:
        Json_deserializers.create_certificate_authority_audit_report_response_of_yojson
      ~error_deserializer

  let request context (request : create_certificate_authority_audit_report_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_certificate_authority_audit_report_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreatePermission = struct
  let error_to_string = function
    | `InvalidArnException _ -> "com.amazonaws.acmpca#InvalidArnException"
    | `InvalidStateException _ -> "com.amazonaws.acmpca#InvalidStateException"
    | `LimitExceededException _ -> "com.amazonaws.acmpca#LimitExceededException"
    | `PermissionAlreadyExistsException _ -> "com.amazonaws.acmpca#PermissionAlreadyExistsException"
    | `RequestFailedException _ -> "com.amazonaws.acmpca#RequestFailedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.acmpca#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidArnException" ->
          `InvalidArnException (Json_deserializers.invalid_arn_exception_of_yojson tree path)
      | _, "InvalidStateException" ->
          `InvalidStateException (Json_deserializers.invalid_state_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "PermissionAlreadyExistsException" ->
          `PermissionAlreadyExistsException
            (Json_deserializers.permission_already_exists_exception_of_yojson tree path)
      | _, "RequestFailedException" ->
          `RequestFailedException (Json_deserializers.request_failed_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_permission_request) -> [])
      ~input_serializer:(fun (request : create_permission_request) ->
        Json_serializers.create_permission_request_to_yojson request)
      ~shape_name:"ACMPrivateCA.CreatePermission" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : create_permission_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_permission_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteCertificateAuthority = struct
  let error_to_string = function
    | `ConcurrentModificationException _ -> "com.amazonaws.acmpca#ConcurrentModificationException"
    | `InvalidArnException _ -> "com.amazonaws.acmpca#InvalidArnException"
    | `InvalidStateException _ -> "com.amazonaws.acmpca#InvalidStateException"
    | `ResourceNotFoundException _ -> "com.amazonaws.acmpca#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InvalidArnException" ->
          `InvalidArnException (Json_deserializers.invalid_arn_exception_of_yojson tree path)
      | _, "InvalidStateException" ->
          `InvalidStateException (Json_deserializers.invalid_state_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_certificate_authority_request) -> [])
      ~input_serializer:(fun (request : delete_certificate_authority_request) ->
        Json_serializers.delete_certificate_authority_request_to_yojson request)
      ~shape_name:"ACMPrivateCA.DeleteCertificateAuthority" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_certificate_authority_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_certificate_authority_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeletePermission = struct
  let error_to_string = function
    | `InvalidArnException _ -> "com.amazonaws.acmpca#InvalidArnException"
    | `InvalidStateException _ -> "com.amazonaws.acmpca#InvalidStateException"
    | `RequestFailedException _ -> "com.amazonaws.acmpca#RequestFailedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.acmpca#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidArnException" ->
          `InvalidArnException (Json_deserializers.invalid_arn_exception_of_yojson tree path)
      | _, "InvalidStateException" ->
          `InvalidStateException (Json_deserializers.invalid_state_exception_of_yojson tree path)
      | _, "RequestFailedException" ->
          `RequestFailedException (Json_deserializers.request_failed_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_permission_request) -> [])
      ~input_serializer:(fun (request : delete_permission_request) ->
        Json_serializers.delete_permission_request_to_yojson request)
      ~shape_name:"ACMPrivateCA.DeletePermission" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_permission_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_permission_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeletePolicy = struct
  let error_to_string = function
    | `ConcurrentModificationException _ -> "com.amazonaws.acmpca#ConcurrentModificationException"
    | `InvalidArnException _ -> "com.amazonaws.acmpca#InvalidArnException"
    | `InvalidStateException _ -> "com.amazonaws.acmpca#InvalidStateException"
    | `LockoutPreventedException _ -> "com.amazonaws.acmpca#LockoutPreventedException"
    | `RequestFailedException _ -> "com.amazonaws.acmpca#RequestFailedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.acmpca#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InvalidArnException" ->
          `InvalidArnException (Json_deserializers.invalid_arn_exception_of_yojson tree path)
      | _, "InvalidStateException" ->
          `InvalidStateException (Json_deserializers.invalid_state_exception_of_yojson tree path)
      | _, "LockoutPreventedException" ->
          `LockoutPreventedException
            (Json_deserializers.lockout_prevented_exception_of_yojson tree path)
      | _, "RequestFailedException" ->
          `RequestFailedException (Json_deserializers.request_failed_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_policy_request) -> [])
      ~input_serializer:(fun (request : delete_policy_request) ->
        Json_serializers.delete_policy_request_to_yojson request)
      ~shape_name:"ACMPrivateCA.DeletePolicy" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeCertificateAuthority = struct
  let error_to_string = function
    | `InvalidArnException _ -> "com.amazonaws.acmpca#InvalidArnException"
    | `ResourceNotFoundException _ -> "com.amazonaws.acmpca#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidArnException" ->
          `InvalidArnException (Json_deserializers.invalid_arn_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_certificate_authority_request) -> [])
      ~input_serializer:(fun (request : describe_certificate_authority_request) ->
        Json_serializers.describe_certificate_authority_request_to_yojson request)
      ~shape_name:"ACMPrivateCA.DescribeCertificateAuthority" ~service
      ~output_deserializer:Json_deserializers.describe_certificate_authority_response_of_yojson
      ~error_deserializer

  let request context (request : describe_certificate_authority_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_certificate_authority_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeCertificateAuthorityAuditReport = struct
  let error_to_string = function
    | `InvalidArgsException _ -> "com.amazonaws.acmpca#InvalidArgsException"
    | `InvalidArnException _ -> "com.amazonaws.acmpca#InvalidArnException"
    | `ResourceNotFoundException _ -> "com.amazonaws.acmpca#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidArgsException" ->
          `InvalidArgsException (Json_deserializers.invalid_args_exception_of_yojson tree path)
      | _, "InvalidArnException" ->
          `InvalidArnException (Json_deserializers.invalid_arn_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_certificate_authority_audit_report_request) -> [])
      ~input_serializer:(fun (request : describe_certificate_authority_audit_report_request) ->
        Json_serializers.describe_certificate_authority_audit_report_request_to_yojson request)
      ~shape_name:"ACMPrivateCA.DescribeCertificateAuthorityAuditReport" ~service
      ~output_deserializer:
        Json_deserializers.describe_certificate_authority_audit_report_response_of_yojson
      ~error_deserializer

  let request context (request : describe_certificate_authority_audit_report_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_certificate_authority_audit_report_request)
      =
    Smaws_Lib.Direct.call context operation request
end

module GetCertificate = struct
  let error_to_string = function
    | `InvalidArnException _ -> "com.amazonaws.acmpca#InvalidArnException"
    | `InvalidStateException _ -> "com.amazonaws.acmpca#InvalidStateException"
    | `RequestFailedException _ -> "com.amazonaws.acmpca#RequestFailedException"
    | `RequestInProgressException _ -> "com.amazonaws.acmpca#RequestInProgressException"
    | `ResourceNotFoundException _ -> "com.amazonaws.acmpca#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidArnException" ->
          `InvalidArnException (Json_deserializers.invalid_arn_exception_of_yojson tree path)
      | _, "InvalidStateException" ->
          `InvalidStateException (Json_deserializers.invalid_state_exception_of_yojson tree path)
      | _, "RequestFailedException" ->
          `RequestFailedException (Json_deserializers.request_failed_exception_of_yojson tree path)
      | _, "RequestInProgressException" ->
          `RequestInProgressException
            (Json_deserializers.request_in_progress_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_certificate_request) -> [])
      ~input_serializer:(fun (request : get_certificate_request) ->
        Json_serializers.get_certificate_request_to_yojson request)
      ~shape_name:"ACMPrivateCA.GetCertificate" ~service
      ~output_deserializer:Json_deserializers.get_certificate_response_of_yojson ~error_deserializer

  let request context (request : get_certificate_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_certificate_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetCertificateAuthorityCertificate = struct
  let error_to_string = function
    | `InvalidArnException _ -> "com.amazonaws.acmpca#InvalidArnException"
    | `InvalidStateException _ -> "com.amazonaws.acmpca#InvalidStateException"
    | `ResourceNotFoundException _ -> "com.amazonaws.acmpca#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidArnException" ->
          `InvalidArnException (Json_deserializers.invalid_arn_exception_of_yojson tree path)
      | _, "InvalidStateException" ->
          `InvalidStateException (Json_deserializers.invalid_state_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_certificate_authority_certificate_request) -> [])
      ~input_serializer:(fun (request : get_certificate_authority_certificate_request) ->
        Json_serializers.get_certificate_authority_certificate_request_to_yojson request)
      ~shape_name:"ACMPrivateCA.GetCertificateAuthorityCertificate" ~service
      ~output_deserializer:
        Json_deserializers.get_certificate_authority_certificate_response_of_yojson
      ~error_deserializer

  let request context (request : get_certificate_authority_certificate_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_certificate_authority_certificate_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetCertificateAuthorityCsr = struct
  let error_to_string = function
    | `InvalidArnException _ -> "com.amazonaws.acmpca#InvalidArnException"
    | `InvalidStateException _ -> "com.amazonaws.acmpca#InvalidStateException"
    | `RequestFailedException _ -> "com.amazonaws.acmpca#RequestFailedException"
    | `RequestInProgressException _ -> "com.amazonaws.acmpca#RequestInProgressException"
    | `ResourceNotFoundException _ -> "com.amazonaws.acmpca#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidArnException" ->
          `InvalidArnException (Json_deserializers.invalid_arn_exception_of_yojson tree path)
      | _, "InvalidStateException" ->
          `InvalidStateException (Json_deserializers.invalid_state_exception_of_yojson tree path)
      | _, "RequestFailedException" ->
          `RequestFailedException (Json_deserializers.request_failed_exception_of_yojson tree path)
      | _, "RequestInProgressException" ->
          `RequestInProgressException
            (Json_deserializers.request_in_progress_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_certificate_authority_csr_request) -> [])
      ~input_serializer:(fun (request : get_certificate_authority_csr_request) ->
        Json_serializers.get_certificate_authority_csr_request_to_yojson request)
      ~shape_name:"ACMPrivateCA.GetCertificateAuthorityCsr" ~service
      ~output_deserializer:Json_deserializers.get_certificate_authority_csr_response_of_yojson
      ~error_deserializer

  let request context (request : get_certificate_authority_csr_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_certificate_authority_csr_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetPolicy = struct
  let error_to_string = function
    | `InvalidArnException _ -> "com.amazonaws.acmpca#InvalidArnException"
    | `InvalidStateException _ -> "com.amazonaws.acmpca#InvalidStateException"
    | `RequestFailedException _ -> "com.amazonaws.acmpca#RequestFailedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.acmpca#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidArnException" ->
          `InvalidArnException (Json_deserializers.invalid_arn_exception_of_yojson tree path)
      | _, "InvalidStateException" ->
          `InvalidStateException (Json_deserializers.invalid_state_exception_of_yojson tree path)
      | _, "RequestFailedException" ->
          `RequestFailedException (Json_deserializers.request_failed_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_policy_request) -> [])
      ~input_serializer:(fun (request : get_policy_request) ->
        Json_serializers.get_policy_request_to_yojson request)
      ~shape_name:"ACMPrivateCA.GetPolicy" ~service
      ~output_deserializer:Json_deserializers.get_policy_response_of_yojson ~error_deserializer

  let request context (request : get_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module ImportCertificateAuthorityCertificate = struct
  let error_to_string = function
    | `CertificateMismatchException _ -> "com.amazonaws.acmpca#CertificateMismatchException"
    | `ConcurrentModificationException _ -> "com.amazonaws.acmpca#ConcurrentModificationException"
    | `InvalidArnException _ -> "com.amazonaws.acmpca#InvalidArnException"
    | `InvalidRequestException _ -> "com.amazonaws.acmpca#InvalidRequestException"
    | `InvalidStateException _ -> "com.amazonaws.acmpca#InvalidStateException"
    | `MalformedCertificateException _ -> "com.amazonaws.acmpca#MalformedCertificateException"
    | `RequestFailedException _ -> "com.amazonaws.acmpca#RequestFailedException"
    | `RequestInProgressException _ -> "com.amazonaws.acmpca#RequestInProgressException"
    | `ResourceNotFoundException _ -> "com.amazonaws.acmpca#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "CertificateMismatchException" ->
          `CertificateMismatchException
            (Json_deserializers.certificate_mismatch_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InvalidArnException" ->
          `InvalidArnException (Json_deserializers.invalid_arn_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "InvalidStateException" ->
          `InvalidStateException (Json_deserializers.invalid_state_exception_of_yojson tree path)
      | _, "MalformedCertificateException" ->
          `MalformedCertificateException
            (Json_deserializers.malformed_certificate_exception_of_yojson tree path)
      | _, "RequestFailedException" ->
          `RequestFailedException (Json_deserializers.request_failed_exception_of_yojson tree path)
      | _, "RequestInProgressException" ->
          `RequestInProgressException
            (Json_deserializers.request_in_progress_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : import_certificate_authority_certificate_request) -> [])
      ~input_serializer:(fun (request : import_certificate_authority_certificate_request) ->
        Json_serializers.import_certificate_authority_certificate_request_to_yojson request)
      ~shape_name:"ACMPrivateCA.ImportCertificateAuthorityCertificate" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : import_certificate_authority_certificate_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : import_certificate_authority_certificate_request) =
    Smaws_Lib.Direct.call context operation request
end

module IssueCertificate = struct
  let error_to_string = function
    | `InvalidArgsException _ -> "com.amazonaws.acmpca#InvalidArgsException"
    | `InvalidArnException _ -> "com.amazonaws.acmpca#InvalidArnException"
    | `InvalidStateException _ -> "com.amazonaws.acmpca#InvalidStateException"
    | `LimitExceededException _ -> "com.amazonaws.acmpca#LimitExceededException"
    | `MalformedCSRException _ -> "com.amazonaws.acmpca#MalformedCSRException"
    | `ResourceNotFoundException _ -> "com.amazonaws.acmpca#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidArgsException" ->
          `InvalidArgsException (Json_deserializers.invalid_args_exception_of_yojson tree path)
      | _, "InvalidArnException" ->
          `InvalidArnException (Json_deserializers.invalid_arn_exception_of_yojson tree path)
      | _, "InvalidStateException" ->
          `InvalidStateException (Json_deserializers.invalid_state_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "MalformedCSRException" ->
          `MalformedCSRException (Json_deserializers.malformed_csr_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : issue_certificate_request) -> [])
      ~input_serializer:(fun (request : issue_certificate_request) ->
        Json_serializers.issue_certificate_request_to_yojson request)
      ~shape_name:"ACMPrivateCA.IssueCertificate" ~service
      ~output_deserializer:Json_deserializers.issue_certificate_response_of_yojson
      ~error_deserializer

  let request context (request : issue_certificate_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : issue_certificate_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListCertificateAuthorities = struct
  let error_to_string = function
    | `InvalidNextTokenException _ -> "com.amazonaws.acmpca#InvalidNextTokenException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_certificate_authorities_request) -> [])
      ~input_serializer:(fun (request : list_certificate_authorities_request) ->
        Json_serializers.list_certificate_authorities_request_to_yojson request)
      ~shape_name:"ACMPrivateCA.ListCertificateAuthorities" ~service
      ~output_deserializer:Json_deserializers.list_certificate_authorities_response_of_yojson
      ~error_deserializer

  let request context (request : list_certificate_authorities_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_certificate_authorities_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_certificate_authorities_request)
          (output : list_certificate_authorities_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_certificate_authorities_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_certificate_authorities_response) =
    match output.certificate_authorities with Some items -> items | None -> []
end

module ListPermissions = struct
  let error_to_string = function
    | `InvalidArnException _ -> "com.amazonaws.acmpca#InvalidArnException"
    | `InvalidNextTokenException _ -> "com.amazonaws.acmpca#InvalidNextTokenException"
    | `InvalidStateException _ -> "com.amazonaws.acmpca#InvalidStateException"
    | `RequestFailedException _ -> "com.amazonaws.acmpca#RequestFailedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.acmpca#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidArnException" ->
          `InvalidArnException (Json_deserializers.invalid_arn_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "InvalidStateException" ->
          `InvalidStateException (Json_deserializers.invalid_state_exception_of_yojson tree path)
      | _, "RequestFailedException" ->
          `RequestFailedException (Json_deserializers.request_failed_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_permissions_request) -> [])
      ~input_serializer:(fun (request : list_permissions_request) ->
        Json_serializers.list_permissions_request_to_yojson request)
      ~shape_name:"ACMPrivateCA.ListPermissions" ~service
      ~output_deserializer:Json_deserializers.list_permissions_response_of_yojson
      ~error_deserializer

  let request context (request : list_permissions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_permissions_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_permissions_request) (output : list_permissions_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_permissions_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_permissions_response) =
    match output.permissions with Some items -> items | None -> []
end

module ListTags = struct
  let error_to_string = function
    | `InvalidArnException _ -> "com.amazonaws.acmpca#InvalidArnException"
    | `InvalidStateException _ -> "com.amazonaws.acmpca#InvalidStateException"
    | `RequestFailedException _ -> "com.amazonaws.acmpca#RequestFailedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.acmpca#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidArnException" ->
          `InvalidArnException (Json_deserializers.invalid_arn_exception_of_yojson tree path)
      | _, "InvalidStateException" ->
          `InvalidStateException (Json_deserializers.invalid_state_exception_of_yojson tree path)
      | _, "RequestFailedException" ->
          `RequestFailedException (Json_deserializers.request_failed_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_tags_request) -> [])
      ~input_serializer:(fun (request : list_tags_request) ->
        Json_serializers.list_tags_request_to_yojson request)
      ~shape_name:"ACMPrivateCA.ListTags" ~service
      ~output_deserializer:Json_deserializers.list_tags_response_of_yojson ~error_deserializer

  let request context (request : list_tags_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_tags_request) (output : list_tags_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_tags_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_tags_response) =
    match output.tags with Some items -> items | None -> []
end

module PutPolicy = struct
  let error_to_string = function
    | `ConcurrentModificationException _ -> "com.amazonaws.acmpca#ConcurrentModificationException"
    | `InvalidArnException _ -> "com.amazonaws.acmpca#InvalidArnException"
    | `InvalidPolicyException _ -> "com.amazonaws.acmpca#InvalidPolicyException"
    | `InvalidStateException _ -> "com.amazonaws.acmpca#InvalidStateException"
    | `LockoutPreventedException _ -> "com.amazonaws.acmpca#LockoutPreventedException"
    | `RequestFailedException _ -> "com.amazonaws.acmpca#RequestFailedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.acmpca#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InvalidArnException" ->
          `InvalidArnException (Json_deserializers.invalid_arn_exception_of_yojson tree path)
      | _, "InvalidPolicyException" ->
          `InvalidPolicyException (Json_deserializers.invalid_policy_exception_of_yojson tree path)
      | _, "InvalidStateException" ->
          `InvalidStateException (Json_deserializers.invalid_state_exception_of_yojson tree path)
      | _, "LockoutPreventedException" ->
          `LockoutPreventedException
            (Json_deserializers.lockout_prevented_exception_of_yojson tree path)
      | _, "RequestFailedException" ->
          `RequestFailedException (Json_deserializers.request_failed_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_policy_request) -> [])
      ~input_serializer:(fun (request : put_policy_request) ->
        Json_serializers.put_policy_request_to_yojson request)
      ~shape_name:"ACMPrivateCA.PutPolicy" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : put_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module RestoreCertificateAuthority = struct
  let error_to_string = function
    | `InvalidArnException _ -> "com.amazonaws.acmpca#InvalidArnException"
    | `InvalidStateException _ -> "com.amazonaws.acmpca#InvalidStateException"
    | `ResourceNotFoundException _ -> "com.amazonaws.acmpca#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidArnException" ->
          `InvalidArnException (Json_deserializers.invalid_arn_exception_of_yojson tree path)
      | _, "InvalidStateException" ->
          `InvalidStateException (Json_deserializers.invalid_state_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : restore_certificate_authority_request) -> [])
      ~input_serializer:(fun (request : restore_certificate_authority_request) ->
        Json_serializers.restore_certificate_authority_request_to_yojson request)
      ~shape_name:"ACMPrivateCA.RestoreCertificateAuthority" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : restore_certificate_authority_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : restore_certificate_authority_request) =
    Smaws_Lib.Direct.call context operation request
end

module RevokeCertificate = struct
  let error_to_string = function
    | `ConcurrentModificationException _ -> "com.amazonaws.acmpca#ConcurrentModificationException"
    | `InvalidArnException _ -> "com.amazonaws.acmpca#InvalidArnException"
    | `InvalidRequestException _ -> "com.amazonaws.acmpca#InvalidRequestException"
    | `InvalidStateException _ -> "com.amazonaws.acmpca#InvalidStateException"
    | `LimitExceededException _ -> "com.amazonaws.acmpca#LimitExceededException"
    | `RequestAlreadyProcessedException _ -> "com.amazonaws.acmpca#RequestAlreadyProcessedException"
    | `RequestFailedException _ -> "com.amazonaws.acmpca#RequestFailedException"
    | `RequestInProgressException _ -> "com.amazonaws.acmpca#RequestInProgressException"
    | `ResourceNotFoundException _ -> "com.amazonaws.acmpca#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InvalidArnException" ->
          `InvalidArnException (Json_deserializers.invalid_arn_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "InvalidStateException" ->
          `InvalidStateException (Json_deserializers.invalid_state_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "RequestAlreadyProcessedException" ->
          `RequestAlreadyProcessedException
            (Json_deserializers.request_already_processed_exception_of_yojson tree path)
      | _, "RequestFailedException" ->
          `RequestFailedException (Json_deserializers.request_failed_exception_of_yojson tree path)
      | _, "RequestInProgressException" ->
          `RequestInProgressException
            (Json_deserializers.request_in_progress_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : revoke_certificate_request) -> [])
      ~input_serializer:(fun (request : revoke_certificate_request) ->
        Json_serializers.revoke_certificate_request_to_yojson request)
      ~shape_name:"ACMPrivateCA.RevokeCertificate" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : revoke_certificate_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : revoke_certificate_request) =
    Smaws_Lib.Direct.call context operation request
end

module TagCertificateAuthority = struct
  let error_to_string = function
    | `InvalidArnException _ -> "com.amazonaws.acmpca#InvalidArnException"
    | `InvalidStateException _ -> "com.amazonaws.acmpca#InvalidStateException"
    | `InvalidTagException _ -> "com.amazonaws.acmpca#InvalidTagException"
    | `ResourceNotFoundException _ -> "com.amazonaws.acmpca#ResourceNotFoundException"
    | `TooManyTagsException _ -> "com.amazonaws.acmpca#TooManyTagsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidArnException" ->
          `InvalidArnException (Json_deserializers.invalid_arn_exception_of_yojson tree path)
      | _, "InvalidStateException" ->
          `InvalidStateException (Json_deserializers.invalid_state_exception_of_yojson tree path)
      | _, "InvalidTagException" ->
          `InvalidTagException (Json_deserializers.invalid_tag_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "TooManyTagsException" ->
          `TooManyTagsException (Json_deserializers.too_many_tags_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : tag_certificate_authority_request) -> [])
      ~input_serializer:(fun (request : tag_certificate_authority_request) ->
        Json_serializers.tag_certificate_authority_request_to_yojson request)
      ~shape_name:"ACMPrivateCA.TagCertificateAuthority" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : tag_certificate_authority_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_certificate_authority_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagCertificateAuthority = struct
  let error_to_string = function
    | `InvalidArnException _ -> "com.amazonaws.acmpca#InvalidArnException"
    | `InvalidStateException _ -> "com.amazonaws.acmpca#InvalidStateException"
    | `InvalidTagException _ -> "com.amazonaws.acmpca#InvalidTagException"
    | `ResourceNotFoundException _ -> "com.amazonaws.acmpca#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidArnException" ->
          `InvalidArnException (Json_deserializers.invalid_arn_exception_of_yojson tree path)
      | _, "InvalidStateException" ->
          `InvalidStateException (Json_deserializers.invalid_state_exception_of_yojson tree path)
      | _, "InvalidTagException" ->
          `InvalidTagException (Json_deserializers.invalid_tag_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : untag_certificate_authority_request) -> [])
      ~input_serializer:(fun (request : untag_certificate_authority_request) ->
        Json_serializers.untag_certificate_authority_request_to_yojson request)
      ~shape_name:"ACMPrivateCA.UntagCertificateAuthority" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : untag_certificate_authority_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_certificate_authority_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateCertificateAuthority = struct
  let error_to_string = function
    | `ConcurrentModificationException _ -> "com.amazonaws.acmpca#ConcurrentModificationException"
    | `InvalidArgsException _ -> "com.amazonaws.acmpca#InvalidArgsException"
    | `InvalidArnException _ -> "com.amazonaws.acmpca#InvalidArnException"
    | `InvalidPolicyException _ -> "com.amazonaws.acmpca#InvalidPolicyException"
    | `InvalidStateException _ -> "com.amazonaws.acmpca#InvalidStateException"
    | `ResourceNotFoundException _ -> "com.amazonaws.acmpca#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InvalidArgsException" ->
          `InvalidArgsException (Json_deserializers.invalid_args_exception_of_yojson tree path)
      | _, "InvalidArnException" ->
          `InvalidArnException (Json_deserializers.invalid_arn_exception_of_yojson tree path)
      | _, "InvalidPolicyException" ->
          `InvalidPolicyException (Json_deserializers.invalid_policy_exception_of_yojson tree path)
      | _, "InvalidStateException" ->
          `InvalidStateException (Json_deserializers.invalid_state_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_certificate_authority_request) -> [])
      ~input_serializer:(fun (request : update_certificate_authority_request) ->
        Json_serializers.update_certificate_authority_request_to_yojson request)
      ~shape_name:"ACMPrivateCA.UpdateCertificateAuthority" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : update_certificate_authority_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_certificate_authority_request) =
    Smaws_Lib.Direct.call context operation request
end

module Waiters = struct
  let rec jmespath_of_describe_certificate_authority_audit_report_response
      (x : describe_certificate_authority_audit_report_response) =
    Smaws_Lib.Jmespath.Object
      [
        ( "CreatedAt",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.created_at );
        ("S3Key", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.s3_key);
        ( "S3BucketName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.s3_bucket_name
        );
        ( "AuditReportStatus",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_audit_report_status v)
            x.audit_report_status );
      ]

  and jmespath_of_audit_report_status (x : audit_report_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | FAILED -> "FAILED"
      | SUCCESS -> "SUCCESS"
      | CREATING -> "CREATING"
      | Unknown_value v -> v)

  let audit_report_created =
    {
      Smaws_Lib.Waiter.name = "AuditReportCreated";
      operation = DescribeCertificateAuthorityAuditReport.operation;
      to_jmespath = jmespath_of_describe_certificate_authority_audit_report_response;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "AuditReportStatus";
                  expected = "SUCCESS";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "AuditReportStatus";
                  expected = "FAILED";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher = Smaws_Lib.Waiter.Error_type "AccessDeniedException";
          };
        ];
      min_delay = 3.;
      max_delay = 180.;
    }

  let wait_until_audit_report_created context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait audit_report_created input

  let certificate_issued =
    {
      Smaws_Lib.Waiter.name = "CertificateIssued";
      operation = GetCertificate.operation;
      to_jmespath = (fun _ -> Smaws_Lib.Jmespath.Null);
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher = Smaws_Lib.Waiter.Succeeded true;
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Retry;
            matcher = Smaws_Lib.Waiter.Error_type "RequestInProgressException";
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher = Smaws_Lib.Waiter.Error_type "AccessDeniedException";
          };
        ];
      min_delay = 1.;
      max_delay = 60.;
    }

  let wait_until_certificate_issued context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait certificate_issued input

  let certificate_authority_csr_created =
    {
      Smaws_Lib.Waiter.name = "CertificateAuthorityCSRCreated";
      operation = GetCertificateAuthorityCsr.operation;
      to_jmespath = (fun _ -> Smaws_Lib.Jmespath.Null);
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher = Smaws_Lib.Waiter.Succeeded true;
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Retry;
            matcher = Smaws_Lib.Waiter.Error_type "RequestInProgressException";
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher = Smaws_Lib.Waiter.Error_type "AccessDeniedException";
          };
        ];
      min_delay = 3.;
      max_delay = 180.;
    }

  let wait_until_certificate_authority_csr_created context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait certificate_authority_csr_created input
end
