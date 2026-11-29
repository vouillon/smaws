open Types
open Service_metadata

module AcceptAgreementCancellationRequest = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.marketplaceagreement#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.marketplaceagreement#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.marketplaceagreement#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.marketplaceagreement#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.marketplaceagreement#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.marketplaceagreement#ValidationException"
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
      ~endpoint_params:(fun (_ : accept_agreement_cancellation_request_input) -> [])
      ~input_serializer:(fun (request : accept_agreement_cancellation_request_input) ->
        Json_serializers.accept_agreement_cancellation_request_input_to_yojson request)
      ~shape_name:"AWSMPCommerceService_v20200301.AcceptAgreementCancellationRequest" ~service
      ~output_deserializer:Json_deserializers.accept_agreement_cancellation_request_output_of_yojson
      ~error_deserializer

  let request context (request : accept_agreement_cancellation_request_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : accept_agreement_cancellation_request_input) =
    Smaws_Lib.Direct.call context operation request
end

module AcceptAgreementPaymentRequest = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.marketplaceagreement#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.marketplaceagreement#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.marketplaceagreement#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.marketplaceagreement#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.marketplaceagreement#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.marketplaceagreement#ValidationException"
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
      ~endpoint_params:(fun (_ : accept_agreement_payment_request_input) -> [])
      ~input_serializer:(fun (request : accept_agreement_payment_request_input) ->
        Json_serializers.accept_agreement_payment_request_input_to_yojson request)
      ~shape_name:"AWSMPCommerceService_v20200301.AcceptAgreementPaymentRequest" ~service
      ~output_deserializer:Json_deserializers.accept_agreement_payment_request_output_of_yojson
      ~error_deserializer

  let request context (request : accept_agreement_payment_request_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : accept_agreement_payment_request_input) =
    Smaws_Lib.Direct.call context operation request
end

module AcceptAgreementRequest = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.marketplaceagreement#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.marketplaceagreement#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.marketplaceagreement#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.marketplaceagreement#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.marketplaceagreement#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.marketplaceagreement#ValidationException"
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
      ~endpoint_params:(fun (_ : accept_agreement_request_input) -> [])
      ~input_serializer:(fun (request : accept_agreement_request_input) ->
        Json_serializers.accept_agreement_request_input_to_yojson request)
      ~shape_name:"AWSMPCommerceService_v20200301.AcceptAgreementRequest" ~service
      ~output_deserializer:Json_deserializers.accept_agreement_request_output_of_yojson
      ~error_deserializer

  let request context (request : accept_agreement_request_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : accept_agreement_request_input) =
    Smaws_Lib.Direct.call context operation request
end

module BatchCreateBillingAdjustmentRequest = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.marketplaceagreement#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.marketplaceagreement#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.marketplaceagreement#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.marketplaceagreement#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.marketplaceagreement#ValidationException"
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_create_billing_adjustment_request_input) -> [])
      ~input_serializer:(fun (request : batch_create_billing_adjustment_request_input) ->
        Json_serializers.batch_create_billing_adjustment_request_input_to_yojson request)
      ~shape_name:"AWSMPCommerceService_v20200301.BatchCreateBillingAdjustmentRequest" ~service
      ~output_deserializer:
        Json_deserializers.batch_create_billing_adjustment_request_output_of_yojson
      ~error_deserializer

  let request context (request : batch_create_billing_adjustment_request_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_create_billing_adjustment_request_input) =
    Smaws_Lib.Direct.call context operation request
end

module CancelAgreement = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.marketplaceagreement#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.marketplaceagreement#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.marketplaceagreement#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.marketplaceagreement#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.marketplaceagreement#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.marketplaceagreement#ValidationException"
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
      ~endpoint_params:(fun (_ : cancel_agreement_input) -> [])
      ~input_serializer:(fun (request : cancel_agreement_input) ->
        Json_serializers.cancel_agreement_input_to_yojson request)
      ~shape_name:"AWSMPCommerceService_v20200301.CancelAgreement" ~service
      ~output_deserializer:Json_deserializers.cancel_agreement_output_of_yojson ~error_deserializer

  let request context (request : cancel_agreement_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : cancel_agreement_input) =
    Smaws_Lib.Direct.call context operation request
end

module CancelAgreementCancellationRequest = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.marketplaceagreement#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.marketplaceagreement#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.marketplaceagreement#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.marketplaceagreement#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.marketplaceagreement#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.marketplaceagreement#ValidationException"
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
      ~endpoint_params:(fun (_ : cancel_agreement_cancellation_request_input) -> [])
      ~input_serializer:(fun (request : cancel_agreement_cancellation_request_input) ->
        Json_serializers.cancel_agreement_cancellation_request_input_to_yojson request)
      ~shape_name:"AWSMPCommerceService_v20200301.CancelAgreementCancellationRequest" ~service
      ~output_deserializer:Json_deserializers.cancel_agreement_cancellation_request_output_of_yojson
      ~error_deserializer

  let request context (request : cancel_agreement_cancellation_request_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : cancel_agreement_cancellation_request_input) =
    Smaws_Lib.Direct.call context operation request
end

module CancelAgreementPaymentRequest = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.marketplaceagreement#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.marketplaceagreement#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.marketplaceagreement#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.marketplaceagreement#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.marketplaceagreement#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.marketplaceagreement#ValidationException"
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
      ~endpoint_params:(fun (_ : cancel_agreement_payment_request_input) -> [])
      ~input_serializer:(fun (request : cancel_agreement_payment_request_input) ->
        Json_serializers.cancel_agreement_payment_request_input_to_yojson request)
      ~shape_name:"AWSMPCommerceService_v20200301.CancelAgreementPaymentRequest" ~service
      ~output_deserializer:Json_deserializers.cancel_agreement_payment_request_output_of_yojson
      ~error_deserializer

  let request context (request : cancel_agreement_payment_request_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : cancel_agreement_payment_request_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateAgreementRequest = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.marketplaceagreement#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.marketplaceagreement#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.marketplaceagreement#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.marketplaceagreement#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.marketplaceagreement#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.marketplaceagreement#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.marketplaceagreement#ValidationException"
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
      ~endpoint_params:(fun (_ : create_agreement_request_input) -> [])
      ~input_serializer:(fun (request : create_agreement_request_input) ->
        Json_serializers.create_agreement_request_input_to_yojson request)
      ~shape_name:"AWSMPCommerceService_v20200301.CreateAgreementRequest" ~service
      ~output_deserializer:Json_deserializers.create_agreement_request_output_of_yojson
      ~error_deserializer

  let request context (request : create_agreement_request_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_agreement_request_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeAgreement = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.marketplaceagreement#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.marketplaceagreement#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.marketplaceagreement#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.marketplaceagreement#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.marketplaceagreement#ValidationException"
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
      ~endpoint_params:(fun (_ : describe_agreement_input) -> [])
      ~input_serializer:(fun (request : describe_agreement_input) ->
        Json_serializers.describe_agreement_input_to_yojson request)
      ~shape_name:"AWSMPCommerceService_v20200301.DescribeAgreement" ~service
      ~output_deserializer:Json_deserializers.describe_agreement_output_of_yojson
      ~error_deserializer

  let request context (request : describe_agreement_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_agreement_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetAgreementCancellationRequest = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.marketplaceagreement#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.marketplaceagreement#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.marketplaceagreement#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.marketplaceagreement#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.marketplaceagreement#ValidationException"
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
      ~endpoint_params:(fun (_ : get_agreement_cancellation_request_input) -> [])
      ~input_serializer:(fun (request : get_agreement_cancellation_request_input) ->
        Json_serializers.get_agreement_cancellation_request_input_to_yojson request)
      ~shape_name:"AWSMPCommerceService_v20200301.GetAgreementCancellationRequest" ~service
      ~output_deserializer:Json_deserializers.get_agreement_cancellation_request_output_of_yojson
      ~error_deserializer

  let request context (request : get_agreement_cancellation_request_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_agreement_cancellation_request_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetAgreementEntitlements = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.marketplaceagreement#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.marketplaceagreement#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.marketplaceagreement#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.marketplaceagreement#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.marketplaceagreement#ValidationException"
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
      ~endpoint_params:(fun (_ : get_agreement_entitlements_input) -> [])
      ~input_serializer:(fun (request : get_agreement_entitlements_input) ->
        Json_serializers.get_agreement_entitlements_input_to_yojson request)
      ~shape_name:"AWSMPCommerceService_v20200301.GetAgreementEntitlements" ~service
      ~output_deserializer:Json_deserializers.get_agreement_entitlements_output_of_yojson
      ~error_deserializer

  let request context (request : get_agreement_entitlements_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_agreement_entitlements_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_agreement_entitlements_input)
          (output : get_agreement_entitlements_output)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_agreement_entitlements_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : get_agreement_entitlements_output) =
    match output.agreement_entitlements with Some items -> items | None -> []
end

module GetAgreementPaymentRequest = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.marketplaceagreement#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.marketplaceagreement#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.marketplaceagreement#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.marketplaceagreement#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.marketplaceagreement#ValidationException"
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
      ~endpoint_params:(fun (_ : get_agreement_payment_request_input) -> [])
      ~input_serializer:(fun (request : get_agreement_payment_request_input) ->
        Json_serializers.get_agreement_payment_request_input_to_yojson request)
      ~shape_name:"AWSMPCommerceService_v20200301.GetAgreementPaymentRequest" ~service
      ~output_deserializer:Json_deserializers.get_agreement_payment_request_output_of_yojson
      ~error_deserializer

  let request context (request : get_agreement_payment_request_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_agreement_payment_request_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetAgreementTerms = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.marketplaceagreement#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.marketplaceagreement#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.marketplaceagreement#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.marketplaceagreement#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.marketplaceagreement#ValidationException"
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
      ~endpoint_params:(fun (_ : get_agreement_terms_input) -> [])
      ~input_serializer:(fun (request : get_agreement_terms_input) ->
        Json_serializers.get_agreement_terms_input_to_yojson request)
      ~shape_name:"AWSMPCommerceService_v20200301.GetAgreementTerms" ~service
      ~output_deserializer:Json_deserializers.get_agreement_terms_output_of_yojson
      ~error_deserializer

  let request context (request : get_agreement_terms_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_agreement_terms_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_agreement_terms_input) (output : get_agreement_terms_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_agreement_terms_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : get_agreement_terms_output) =
    match output.accepted_terms with Some items -> items | None -> []
end

module GetBillingAdjustmentRequest = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.marketplaceagreement#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.marketplaceagreement#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.marketplaceagreement#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.marketplaceagreement#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.marketplaceagreement#ValidationException"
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
      ~endpoint_params:(fun (_ : get_billing_adjustment_request_input) -> [])
      ~input_serializer:(fun (request : get_billing_adjustment_request_input) ->
        Json_serializers.get_billing_adjustment_request_input_to_yojson request)
      ~shape_name:"AWSMPCommerceService_v20200301.GetBillingAdjustmentRequest" ~service
      ~output_deserializer:Json_deserializers.get_billing_adjustment_request_output_of_yojson
      ~error_deserializer

  let request context (request : get_billing_adjustment_request_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_billing_adjustment_request_input) =
    Smaws_Lib.Direct.call context operation request
end

module ListAgreementCancellationRequests = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.marketplaceagreement#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.marketplaceagreement#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.marketplaceagreement#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.marketplaceagreement#ValidationException"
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
      ~endpoint_params:(fun (_ : list_agreement_cancellation_requests_input) -> [])
      ~input_serializer:(fun (request : list_agreement_cancellation_requests_input) ->
        Json_serializers.list_agreement_cancellation_requests_input_to_yojson request)
      ~shape_name:"AWSMPCommerceService_v20200301.ListAgreementCancellationRequests" ~service
      ~output_deserializer:Json_deserializers.list_agreement_cancellation_requests_output_of_yojson
      ~error_deserializer

  let request context (request : list_agreement_cancellation_requests_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_agreement_cancellation_requests_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_agreement_cancellation_requests_input)
          (output : list_agreement_cancellation_requests_output)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_agreement_cancellation_requests_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_agreement_cancellation_requests_output) =
    match output.items with Some items -> items | None -> []
end

module ListAgreementCharges = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.marketplaceagreement#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.marketplaceagreement#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.marketplaceagreement#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.marketplaceagreement#ValidationException"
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
      ~endpoint_params:(fun (_ : list_agreement_charges_input) -> [])
      ~input_serializer:(fun (request : list_agreement_charges_input) ->
        Json_serializers.list_agreement_charges_input_to_yojson request)
      ~shape_name:"AWSMPCommerceService_v20200301.ListAgreementCharges" ~service
      ~output_deserializer:Json_deserializers.list_agreement_charges_output_of_yojson
      ~error_deserializer

  let request context (request : list_agreement_charges_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_agreement_charges_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_agreement_charges_input) (output : list_agreement_charges_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_agreement_charges_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_agreement_charges_output) =
    match output.items with Some items -> items | None -> []
end

module ListAgreementInvoiceLineItems = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.marketplaceagreement#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.marketplaceagreement#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.marketplaceagreement#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.marketplaceagreement#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.marketplaceagreement#ValidationException"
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
      ~endpoint_params:(fun (_ : list_agreement_invoice_line_items_input) -> [])
      ~input_serializer:(fun (request : list_agreement_invoice_line_items_input) ->
        Json_serializers.list_agreement_invoice_line_items_input_to_yojson request)
      ~shape_name:"AWSMPCommerceService_v20200301.ListAgreementInvoiceLineItems" ~service
      ~output_deserializer:Json_deserializers.list_agreement_invoice_line_items_output_of_yojson
      ~error_deserializer

  let request context (request : list_agreement_invoice_line_items_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_agreement_invoice_line_items_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_agreement_invoice_line_items_input)
          (output : list_agreement_invoice_line_items_output)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_agreement_invoice_line_items_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_agreement_invoice_line_items_output) =
    match output.agreement_invoice_line_item_group_summaries with Some items -> items | None -> []
end

module ListAgreementPaymentRequests = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.marketplaceagreement#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.marketplaceagreement#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.marketplaceagreement#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.marketplaceagreement#ValidationException"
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
      ~endpoint_params:(fun (_ : list_agreement_payment_requests_input) -> [])
      ~input_serializer:(fun (request : list_agreement_payment_requests_input) ->
        Json_serializers.list_agreement_payment_requests_input_to_yojson request)
      ~shape_name:"AWSMPCommerceService_v20200301.ListAgreementPaymentRequests" ~service
      ~output_deserializer:Json_deserializers.list_agreement_payment_requests_output_of_yojson
      ~error_deserializer

  let request context (request : list_agreement_payment_requests_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_agreement_payment_requests_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_agreement_payment_requests_input)
          (output : list_agreement_payment_requests_output)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_agreement_payment_requests_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_agreement_payment_requests_output) =
    match Some output.items with Some items -> items | None -> []
end

module ListBillingAdjustmentRequests = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.marketplaceagreement#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.marketplaceagreement#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.marketplaceagreement#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.marketplaceagreement#ValidationException"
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
      ~endpoint_params:(fun (_ : list_billing_adjustment_requests_input) -> [])
      ~input_serializer:(fun (request : list_billing_adjustment_requests_input) ->
        Json_serializers.list_billing_adjustment_requests_input_to_yojson request)
      ~shape_name:"AWSMPCommerceService_v20200301.ListBillingAdjustmentRequests" ~service
      ~output_deserializer:Json_deserializers.list_billing_adjustment_requests_output_of_yojson
      ~error_deserializer

  let request context (request : list_billing_adjustment_requests_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_billing_adjustment_requests_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_billing_adjustment_requests_input)
          (output : list_billing_adjustment_requests_output)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_billing_adjustment_requests_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_billing_adjustment_requests_output) =
    match Some output.items with Some items -> items | None -> []
end

module RejectAgreementCancellationRequest = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.marketplaceagreement#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.marketplaceagreement#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.marketplaceagreement#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.marketplaceagreement#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.marketplaceagreement#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.marketplaceagreement#ValidationException"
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
      ~endpoint_params:(fun (_ : reject_agreement_cancellation_request_input) -> [])
      ~input_serializer:(fun (request : reject_agreement_cancellation_request_input) ->
        Json_serializers.reject_agreement_cancellation_request_input_to_yojson request)
      ~shape_name:"AWSMPCommerceService_v20200301.RejectAgreementCancellationRequest" ~service
      ~output_deserializer:Json_deserializers.reject_agreement_cancellation_request_output_of_yojson
      ~error_deserializer

  let request context (request : reject_agreement_cancellation_request_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : reject_agreement_cancellation_request_input) =
    Smaws_Lib.Direct.call context operation request
end

module RejectAgreementPaymentRequest = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.marketplaceagreement#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.marketplaceagreement#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.marketplaceagreement#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.marketplaceagreement#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.marketplaceagreement#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.marketplaceagreement#ValidationException"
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
      ~endpoint_params:(fun (_ : reject_agreement_payment_request_input) -> [])
      ~input_serializer:(fun (request : reject_agreement_payment_request_input) ->
        Json_serializers.reject_agreement_payment_request_input_to_yojson request)
      ~shape_name:"AWSMPCommerceService_v20200301.RejectAgreementPaymentRequest" ~service
      ~output_deserializer:Json_deserializers.reject_agreement_payment_request_output_of_yojson
      ~error_deserializer

  let request context (request : reject_agreement_payment_request_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : reject_agreement_payment_request_input) =
    Smaws_Lib.Direct.call context operation request
end

module SearchAgreements = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.marketplaceagreement#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.marketplaceagreement#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.marketplaceagreement#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.marketplaceagreement#ValidationException"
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
      ~endpoint_params:(fun (_ : search_agreements_input) -> [])
      ~input_serializer:(fun (request : search_agreements_input) ->
        Json_serializers.search_agreements_input_to_yojson request)
      ~shape_name:"AWSMPCommerceService_v20200301.SearchAgreements" ~service
      ~output_deserializer:Json_deserializers.search_agreements_output_of_yojson ~error_deserializer

  let request context (request : search_agreements_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : search_agreements_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : search_agreements_input) (output : search_agreements_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : search_agreements_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : search_agreements_output) =
    match output.agreement_view_summaries with Some items -> items | None -> []
end

module SendAgreementCancellationRequest = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.marketplaceagreement#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.marketplaceagreement#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.marketplaceagreement#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.marketplaceagreement#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.marketplaceagreement#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.marketplaceagreement#ValidationException"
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
      ~endpoint_params:(fun (_ : send_agreement_cancellation_request_input) -> [])
      ~input_serializer:(fun (request : send_agreement_cancellation_request_input) ->
        Json_serializers.send_agreement_cancellation_request_input_to_yojson request)
      ~shape_name:"AWSMPCommerceService_v20200301.SendAgreementCancellationRequest" ~service
      ~output_deserializer:Json_deserializers.send_agreement_cancellation_request_output_of_yojson
      ~error_deserializer

  let request context (request : send_agreement_cancellation_request_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : send_agreement_cancellation_request_input) =
    Smaws_Lib.Direct.call context operation request
end

module SendAgreementPaymentRequest = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.marketplaceagreement#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.marketplaceagreement#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.marketplaceagreement#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.marketplaceagreement#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.marketplaceagreement#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.marketplaceagreement#ValidationException"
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
      ~endpoint_params:(fun (_ : send_agreement_payment_request_input) -> [])
      ~input_serializer:(fun (request : send_agreement_payment_request_input) ->
        Json_serializers.send_agreement_payment_request_input_to_yojson request)
      ~shape_name:"AWSMPCommerceService_v20200301.SendAgreementPaymentRequest" ~service
      ~output_deserializer:Json_deserializers.send_agreement_payment_request_output_of_yojson
      ~error_deserializer

  let request context (request : send_agreement_payment_request_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : send_agreement_payment_request_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdatePurchaseOrders = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.marketplaceagreement#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.marketplaceagreement#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.marketplaceagreement#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.marketplaceagreement#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.marketplaceagreement#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.marketplaceagreement#ValidationException"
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
      ~endpoint_params:(fun (_ : update_purchase_orders_input) -> [])
      ~input_serializer:(fun (request : update_purchase_orders_input) ->
        Json_serializers.update_purchase_orders_input_to_yojson request)
      ~shape_name:"AWSMPCommerceService_v20200301.UpdatePurchaseOrders" ~service
      ~output_deserializer:Json_deserializers.update_purchase_orders_output_of_yojson
      ~error_deserializer

  let request context (request : update_purchase_orders_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_purchase_orders_input) =
    Smaws_Lib.Direct.call context operation request
end
