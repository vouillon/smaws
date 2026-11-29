open Types
open Service_metadata

module Errors = struct
  type t =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DisabledApiException of disabled_api_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidCustomerIdentifierException of invalid_customer_identifier_exception
    | `InvalidLicenseException of invalid_license_exception
    | `InvalidProductCodeException of invalid_product_code_exception
    | `InvalidTagException of invalid_tag_exception
    | `InvalidUsageAllocationsException of invalid_usage_allocations_exception
    | `InvalidUsageDimensionException of invalid_usage_dimension_exception
    | `ThrottlingException of throttling_exception
    | `TimestampOutOfBoundsException of timestamp_out_of_bounds_exception
    | `CustomerNotEntitledException of customer_not_entitled_exception
    | `DuplicateRequestException of duplicate_request_exception
    | `IdempotencyConflictException of idempotency_conflict_exception
    | `InvalidEndpointRegionException of invalid_endpoint_region_exception
    | `InvalidPublicKeyVersionException of invalid_public_key_version_exception
    | `InvalidRegionException of invalid_region_exception
    | `PlatformNotSupportedException of platform_not_supported_exception
    | `ExpiredTokenException of expired_token_exception
    | `InvalidTokenException of invalid_token_exception ]

  let error_to_string = function
    | `DisabledApiException _ -> "com.amazonaws.marketplacemetering#DisabledApiException"
    | `InternalServiceErrorException _ ->
        "com.amazonaws.marketplacemetering#InternalServiceErrorException"
    | `InvalidCustomerIdentifierException _ ->
        "com.amazonaws.marketplacemetering#InvalidCustomerIdentifierException"
    | `InvalidLicenseException _ -> "com.amazonaws.marketplacemetering#InvalidLicenseException"
    | `InvalidProductCodeException _ ->
        "com.amazonaws.marketplacemetering#InvalidProductCodeException"
    | `InvalidTagException _ -> "com.amazonaws.marketplacemetering#InvalidTagException"
    | `InvalidUsageAllocationsException _ ->
        "com.amazonaws.marketplacemetering#InvalidUsageAllocationsException"
    | `InvalidUsageDimensionException _ ->
        "com.amazonaws.marketplacemetering#InvalidUsageDimensionException"
    | `ThrottlingException _ -> "com.amazonaws.marketplacemetering#ThrottlingException"
    | `TimestampOutOfBoundsException _ ->
        "com.amazonaws.marketplacemetering#TimestampOutOfBoundsException"
    | `CustomerNotEntitledException _ ->
        "com.amazonaws.marketplacemetering#CustomerNotEntitledException"
    | `DuplicateRequestException _ -> "com.amazonaws.marketplacemetering#DuplicateRequestException"
    | `IdempotencyConflictException _ ->
        "com.amazonaws.marketplacemetering#IdempotencyConflictException"
    | `InvalidEndpointRegionException _ ->
        "com.amazonaws.marketplacemetering#InvalidEndpointRegionException"
    | `InvalidPublicKeyVersionException _ ->
        "com.amazonaws.marketplacemetering#InvalidPublicKeyVersionException"
    | `InvalidRegionException _ -> "com.amazonaws.marketplacemetering#InvalidRegionException"
    | `PlatformNotSupportedException _ ->
        "com.amazonaws.marketplacemetering#PlatformNotSupportedException"
    | `ExpiredTokenException _ -> "com.amazonaws.marketplacemetering#ExpiredTokenException"
    | `InvalidTokenException _ -> "com.amazonaws.marketplacemetering#InvalidTokenException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DisabledApiException" ->
          `DisabledApiException (Json_deserializers.disabled_api_exception_of_yojson tree path)
      | _, "InternalServiceErrorException" ->
          `InternalServiceErrorException
            (Json_deserializers.internal_service_error_exception_of_yojson tree path)
      | _, "InvalidCustomerIdentifierException" ->
          `InvalidCustomerIdentifierException
            (Json_deserializers.invalid_customer_identifier_exception_of_yojson tree path)
      | _, "InvalidLicenseException" ->
          `InvalidLicenseException
            (Json_deserializers.invalid_license_exception_of_yojson tree path)
      | _, "InvalidProductCodeException" ->
          `InvalidProductCodeException
            (Json_deserializers.invalid_product_code_exception_of_yojson tree path)
      | _, "InvalidTagException" ->
          `InvalidTagException (Json_deserializers.invalid_tag_exception_of_yojson tree path)
      | _, "InvalidUsageAllocationsException" ->
          `InvalidUsageAllocationsException
            (Json_deserializers.invalid_usage_allocations_exception_of_yojson tree path)
      | _, "InvalidUsageDimensionException" ->
          `InvalidUsageDimensionException
            (Json_deserializers.invalid_usage_dimension_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "TimestampOutOfBoundsException" ->
          `TimestampOutOfBoundsException
            (Json_deserializers.timestamp_out_of_bounds_exception_of_yojson tree path)
      | _, "CustomerNotEntitledException" ->
          `CustomerNotEntitledException
            (Json_deserializers.customer_not_entitled_exception_of_yojson tree path)
      | _, "DuplicateRequestException" ->
          `DuplicateRequestException
            (Json_deserializers.duplicate_request_exception_of_yojson tree path)
      | _, "IdempotencyConflictException" ->
          `IdempotencyConflictException
            (Json_deserializers.idempotency_conflict_exception_of_yojson tree path)
      | _, "InvalidEndpointRegionException" ->
          `InvalidEndpointRegionException
            (Json_deserializers.invalid_endpoint_region_exception_of_yojson tree path)
      | _, "InvalidPublicKeyVersionException" ->
          `InvalidPublicKeyVersionException
            (Json_deserializers.invalid_public_key_version_exception_of_yojson tree path)
      | _, "InvalidRegionException" ->
          `InvalidRegionException (Json_deserializers.invalid_region_exception_of_yojson tree path)
      | _, "PlatformNotSupportedException" ->
          `PlatformNotSupportedException
            (Json_deserializers.platform_not_supported_exception_of_yojson tree path)
      | _, "ExpiredTokenException" ->
          `ExpiredTokenException (Json_deserializers.expired_token_exception_of_yojson tree path)
      | _, "InvalidTokenException" ->
          `InvalidTokenException (Json_deserializers.invalid_token_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)
end

module BatchMeterUsage = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DisabledApiException of disabled_api_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidCustomerIdentifierException of invalid_customer_identifier_exception
    | `InvalidLicenseException of invalid_license_exception
    | `InvalidProductCodeException of invalid_product_code_exception
    | `InvalidTagException of invalid_tag_exception
    | `InvalidUsageAllocationsException of invalid_usage_allocations_exception
    | `InvalidUsageDimensionException of invalid_usage_dimension_exception
    | `ThrottlingException of throttling_exception
    | `TimestampOutOfBoundsException of timestamp_out_of_bounds_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_meter_usage_request) -> [])
      ~input_serializer:(fun (request : batch_meter_usage_request) ->
        Json_serializers.batch_meter_usage_request_to_yojson request)
      ~shape_name:"AWSMPMeteringService.BatchMeterUsage" ~service
      ~output_deserializer:Json_deserializers.batch_meter_usage_result_of_yojson ~error_deserializer

  let request context (request : batch_meter_usage_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_meter_usage_request) =
    Smaws_Lib.Direct.call context operation request
end

module MeterUsage = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `CustomerNotEntitledException of customer_not_entitled_exception
    | `DuplicateRequestException of duplicate_request_exception
    | `IdempotencyConflictException of idempotency_conflict_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidEndpointRegionException of invalid_endpoint_region_exception
    | `InvalidProductCodeException of invalid_product_code_exception
    | `InvalidTagException of invalid_tag_exception
    | `InvalidUsageAllocationsException of invalid_usage_allocations_exception
    | `InvalidUsageDimensionException of invalid_usage_dimension_exception
    | `ThrottlingException of throttling_exception
    | `TimestampOutOfBoundsException of timestamp_out_of_bounds_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : meter_usage_request) -> [])
      ~input_serializer:(fun (request : meter_usage_request) ->
        Json_serializers.meter_usage_request_to_yojson request)
      ~shape_name:"AWSMPMeteringService.MeterUsage" ~service
      ~output_deserializer:Json_deserializers.meter_usage_result_of_yojson ~error_deserializer

  let request context (request : meter_usage_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : meter_usage_request) =
    Smaws_Lib.Direct.call context operation request
end

module RegisterUsage = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `CustomerNotEntitledException of customer_not_entitled_exception
    | `DisabledApiException of disabled_api_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidProductCodeException of invalid_product_code_exception
    | `InvalidPublicKeyVersionException of invalid_public_key_version_exception
    | `InvalidRegionException of invalid_region_exception
    | `PlatformNotSupportedException of platform_not_supported_exception
    | `ThrottlingException of throttling_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : register_usage_request) -> [])
      ~input_serializer:(fun (request : register_usage_request) ->
        Json_serializers.register_usage_request_to_yojson request)
      ~shape_name:"AWSMPMeteringService.RegisterUsage" ~service
      ~output_deserializer:Json_deserializers.register_usage_result_of_yojson ~error_deserializer

  let request context (request : register_usage_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : register_usage_request) =
    Smaws_Lib.Direct.call context operation request
end

module ResolveCustomer = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DisabledApiException of disabled_api_exception
    | `ExpiredTokenException of expired_token_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidTokenException of invalid_token_exception
    | `ThrottlingException of throttling_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : resolve_customer_request) -> [])
      ~input_serializer:(fun (request : resolve_customer_request) ->
        Json_serializers.resolve_customer_request_to_yojson request)
      ~shape_name:"AWSMPMeteringService.ResolveCustomer" ~service
      ~output_deserializer:Json_deserializers.resolve_customer_result_of_yojson ~error_deserializer

  let request context (request : resolve_customer_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : resolve_customer_request) =
    Smaws_Lib.Direct.call context operation request
end
