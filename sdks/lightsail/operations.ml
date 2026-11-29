open Types
open Service_metadata

module AllocateStaticIp = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : allocate_static_ip_request) -> [])
      ~input_serializer:(fun (request : allocate_static_ip_request) ->
        Json_serializers.allocate_static_ip_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.AllocateStaticIp" ~service
      ~output_deserializer:Json_deserializers.allocate_static_ip_result_of_yojson
      ~error_deserializer

  let request context (request : allocate_static_ip_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : allocate_static_ip_request) =
    Smaws_Lib.Direct.call context operation request
end

module AttachCertificateToDistribution = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : attach_certificate_to_distribution_request) -> [])
      ~input_serializer:(fun (request : attach_certificate_to_distribution_request) ->
        Json_serializers.attach_certificate_to_distribution_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.AttachCertificateToDistribution" ~service
      ~output_deserializer:Json_deserializers.attach_certificate_to_distribution_result_of_yojson
      ~error_deserializer

  let request context (request : attach_certificate_to_distribution_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : attach_certificate_to_distribution_request) =
    Smaws_Lib.Direct.call context operation request
end

module AttachDisk = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : attach_disk_request) -> [])
      ~input_serializer:(fun (request : attach_disk_request) ->
        Json_serializers.attach_disk_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.AttachDisk" ~service
      ~output_deserializer:Json_deserializers.attach_disk_result_of_yojson ~error_deserializer

  let request context (request : attach_disk_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : attach_disk_request) =
    Smaws_Lib.Direct.call context operation request
end

module AttachInstancesToLoadBalancer = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : attach_instances_to_load_balancer_request) -> [])
      ~input_serializer:(fun (request : attach_instances_to_load_balancer_request) ->
        Json_serializers.attach_instances_to_load_balancer_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.AttachInstancesToLoadBalancer" ~service
      ~output_deserializer:Json_deserializers.attach_instances_to_load_balancer_result_of_yojson
      ~error_deserializer

  let request context (request : attach_instances_to_load_balancer_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : attach_instances_to_load_balancer_request) =
    Smaws_Lib.Direct.call context operation request
end

module AttachLoadBalancerTlsCertificate = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : attach_load_balancer_tls_certificate_request) -> [])
      ~input_serializer:(fun (request : attach_load_balancer_tls_certificate_request) ->
        Json_serializers.attach_load_balancer_tls_certificate_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.AttachLoadBalancerTlsCertificate" ~service
      ~output_deserializer:Json_deserializers.attach_load_balancer_tls_certificate_result_of_yojson
      ~error_deserializer

  let request context (request : attach_load_balancer_tls_certificate_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : attach_load_balancer_tls_certificate_request) =
    Smaws_Lib.Direct.call context operation request
end

module AttachStaticIp = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : attach_static_ip_request) -> [])
      ~input_serializer:(fun (request : attach_static_ip_request) ->
        Json_serializers.attach_static_ip_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.AttachStaticIp" ~service
      ~output_deserializer:Json_deserializers.attach_static_ip_result_of_yojson ~error_deserializer

  let request context (request : attach_static_ip_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : attach_static_ip_request) =
    Smaws_Lib.Direct.call context operation request
end

module CloseInstancePublicPorts = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : close_instance_public_ports_request) -> [])
      ~input_serializer:(fun (request : close_instance_public_ports_request) ->
        Json_serializers.close_instance_public_ports_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.CloseInstancePublicPorts" ~service
      ~output_deserializer:Json_deserializers.close_instance_public_ports_result_of_yojson
      ~error_deserializer

  let request context (request : close_instance_public_ports_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : close_instance_public_ports_request) =
    Smaws_Lib.Direct.call context operation request
end

module CopySnapshot = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : copy_snapshot_request) -> [])
      ~input_serializer:(fun (request : copy_snapshot_request) ->
        Json_serializers.copy_snapshot_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.CopySnapshot" ~service
      ~output_deserializer:Json_deserializers.copy_snapshot_result_of_yojson ~error_deserializer

  let request context (request : copy_snapshot_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : copy_snapshot_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateBucket = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_bucket_request) -> [])
      ~input_serializer:(fun (request : create_bucket_request) ->
        Json_serializers.create_bucket_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.CreateBucket" ~service
      ~output_deserializer:Json_deserializers.create_bucket_result_of_yojson ~error_deserializer

  let request context (request : create_bucket_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_bucket_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateBucketAccessKey = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_bucket_access_key_request) -> [])
      ~input_serializer:(fun (request : create_bucket_access_key_request) ->
        Json_serializers.create_bucket_access_key_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.CreateBucketAccessKey" ~service
      ~output_deserializer:Json_deserializers.create_bucket_access_key_result_of_yojson
      ~error_deserializer

  let request context (request : create_bucket_access_key_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_bucket_access_key_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateCertificate = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_certificate_request) -> [])
      ~input_serializer:(fun (request : create_certificate_request) ->
        Json_serializers.create_certificate_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.CreateCertificate" ~service
      ~output_deserializer:Json_deserializers.create_certificate_result_of_yojson
      ~error_deserializer

  let request context (request : create_certificate_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_certificate_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateCloudFormationStack = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_cloud_formation_stack_request) -> [])
      ~input_serializer:(fun (request : create_cloud_formation_stack_request) ->
        Json_serializers.create_cloud_formation_stack_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.CreateCloudFormationStack" ~service
      ~output_deserializer:Json_deserializers.create_cloud_formation_stack_result_of_yojson
      ~error_deserializer

  let request context (request : create_cloud_formation_stack_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_cloud_formation_stack_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateContactMethod = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_contact_method_request) -> [])
      ~input_serializer:(fun (request : create_contact_method_request) ->
        Json_serializers.create_contact_method_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.CreateContactMethod" ~service
      ~output_deserializer:Json_deserializers.create_contact_method_result_of_yojson
      ~error_deserializer

  let request context (request : create_contact_method_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_contact_method_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateContainerService = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_container_service_request) -> [])
      ~input_serializer:(fun (request : create_container_service_request) ->
        Json_serializers.create_container_service_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.CreateContainerService" ~service
      ~output_deserializer:Json_deserializers.create_container_service_result_of_yojson
      ~error_deserializer

  let request context (request : create_container_service_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_container_service_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateContainerServiceDeployment = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_container_service_deployment_request) -> [])
      ~input_serializer:(fun (request : create_container_service_deployment_request) ->
        Json_serializers.create_container_service_deployment_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.CreateContainerServiceDeployment" ~service
      ~output_deserializer:Json_deserializers.create_container_service_deployment_result_of_yojson
      ~error_deserializer

  let request context (request : create_container_service_deployment_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_container_service_deployment_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateContainerServiceRegistryLogin = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_container_service_registry_login_request) -> [])
      ~input_serializer:(fun (request : create_container_service_registry_login_request) ->
        Json_serializers.create_container_service_registry_login_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.CreateContainerServiceRegistryLogin" ~service
      ~output_deserializer:
        Json_deserializers.create_container_service_registry_login_result_of_yojson
      ~error_deserializer

  let request context (request : create_container_service_registry_login_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_container_service_registry_login_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateDisk = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_disk_request) -> [])
      ~input_serializer:(fun (request : create_disk_request) ->
        Json_serializers.create_disk_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.CreateDisk" ~service
      ~output_deserializer:Json_deserializers.create_disk_result_of_yojson ~error_deserializer

  let request context (request : create_disk_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_disk_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateDiskFromSnapshot = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_disk_from_snapshot_request) -> [])
      ~input_serializer:(fun (request : create_disk_from_snapshot_request) ->
        Json_serializers.create_disk_from_snapshot_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.CreateDiskFromSnapshot" ~service
      ~output_deserializer:Json_deserializers.create_disk_from_snapshot_result_of_yojson
      ~error_deserializer

  let request context (request : create_disk_from_snapshot_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_disk_from_snapshot_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateDiskSnapshot = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_disk_snapshot_request) -> [])
      ~input_serializer:(fun (request : create_disk_snapshot_request) ->
        Json_serializers.create_disk_snapshot_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.CreateDiskSnapshot" ~service
      ~output_deserializer:Json_deserializers.create_disk_snapshot_result_of_yojson
      ~error_deserializer

  let request context (request : create_disk_snapshot_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_disk_snapshot_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateDistribution = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_distribution_request) -> [])
      ~input_serializer:(fun (request : create_distribution_request) ->
        Json_serializers.create_distribution_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.CreateDistribution" ~service
      ~output_deserializer:Json_deserializers.create_distribution_result_of_yojson
      ~error_deserializer

  let request context (request : create_distribution_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_distribution_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateDomain = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_domain_request) -> [])
      ~input_serializer:(fun (request : create_domain_request) ->
        Json_serializers.create_domain_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.CreateDomain" ~service
      ~output_deserializer:Json_deserializers.create_domain_result_of_yojson ~error_deserializer

  let request context (request : create_domain_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_domain_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateDomainEntry = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_domain_entry_request) -> [])
      ~input_serializer:(fun (request : create_domain_entry_request) ->
        Json_serializers.create_domain_entry_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.CreateDomainEntry" ~service
      ~output_deserializer:Json_deserializers.create_domain_entry_result_of_yojson
      ~error_deserializer

  let request context (request : create_domain_entry_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_domain_entry_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateGUISessionAccessDetails = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_gui_session_access_details_request) -> [])
      ~input_serializer:(fun (request : create_gui_session_access_details_request) ->
        Json_serializers.create_gui_session_access_details_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.CreateGUISessionAccessDetails" ~service
      ~output_deserializer:Json_deserializers.create_gui_session_access_details_result_of_yojson
      ~error_deserializer

  let request context (request : create_gui_session_access_details_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_gui_session_access_details_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateInstances = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_instances_request) -> [])
      ~input_serializer:(fun (request : create_instances_request) ->
        Json_serializers.create_instances_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.CreateInstances" ~service
      ~output_deserializer:Json_deserializers.create_instances_result_of_yojson ~error_deserializer

  let request context (request : create_instances_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_instances_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateInstancesFromSnapshot = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_instances_from_snapshot_request) -> [])
      ~input_serializer:(fun (request : create_instances_from_snapshot_request) ->
        Json_serializers.create_instances_from_snapshot_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.CreateInstancesFromSnapshot" ~service
      ~output_deserializer:Json_deserializers.create_instances_from_snapshot_result_of_yojson
      ~error_deserializer

  let request context (request : create_instances_from_snapshot_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_instances_from_snapshot_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateInstanceSnapshot = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_instance_snapshot_request) -> [])
      ~input_serializer:(fun (request : create_instance_snapshot_request) ->
        Json_serializers.create_instance_snapshot_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.CreateInstanceSnapshot" ~service
      ~output_deserializer:Json_deserializers.create_instance_snapshot_result_of_yojson
      ~error_deserializer

  let request context (request : create_instance_snapshot_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_instance_snapshot_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateKeyPair = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_key_pair_request) -> [])
      ~input_serializer:(fun (request : create_key_pair_request) ->
        Json_serializers.create_key_pair_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.CreateKeyPair" ~service
      ~output_deserializer:Json_deserializers.create_key_pair_result_of_yojson ~error_deserializer

  let request context (request : create_key_pair_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_key_pair_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateLoadBalancer = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_load_balancer_request) -> [])
      ~input_serializer:(fun (request : create_load_balancer_request) ->
        Json_serializers.create_load_balancer_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.CreateLoadBalancer" ~service
      ~output_deserializer:Json_deserializers.create_load_balancer_result_of_yojson
      ~error_deserializer

  let request context (request : create_load_balancer_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_load_balancer_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateLoadBalancerTlsCertificate = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_load_balancer_tls_certificate_request) -> [])
      ~input_serializer:(fun (request : create_load_balancer_tls_certificate_request) ->
        Json_serializers.create_load_balancer_tls_certificate_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.CreateLoadBalancerTlsCertificate" ~service
      ~output_deserializer:Json_deserializers.create_load_balancer_tls_certificate_result_of_yojson
      ~error_deserializer

  let request context (request : create_load_balancer_tls_certificate_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_load_balancer_tls_certificate_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateRelationalDatabase = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_relational_database_request) -> [])
      ~input_serializer:(fun (request : create_relational_database_request) ->
        Json_serializers.create_relational_database_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.CreateRelationalDatabase" ~service
      ~output_deserializer:Json_deserializers.create_relational_database_result_of_yojson
      ~error_deserializer

  let request context (request : create_relational_database_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_relational_database_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateRelationalDatabaseFromSnapshot = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_relational_database_from_snapshot_request) -> [])
      ~input_serializer:(fun (request : create_relational_database_from_snapshot_request) ->
        Json_serializers.create_relational_database_from_snapshot_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.CreateRelationalDatabaseFromSnapshot" ~service
      ~output_deserializer:
        Json_deserializers.create_relational_database_from_snapshot_result_of_yojson
      ~error_deserializer

  let request context (request : create_relational_database_from_snapshot_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_relational_database_from_snapshot_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateRelationalDatabaseSnapshot = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_relational_database_snapshot_request) -> [])
      ~input_serializer:(fun (request : create_relational_database_snapshot_request) ->
        Json_serializers.create_relational_database_snapshot_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.CreateRelationalDatabaseSnapshot" ~service
      ~output_deserializer:Json_deserializers.create_relational_database_snapshot_result_of_yojson
      ~error_deserializer

  let request context (request : create_relational_database_snapshot_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_relational_database_snapshot_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteAlarm = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_alarm_request) -> [])
      ~input_serializer:(fun (request : delete_alarm_request) ->
        Json_serializers.delete_alarm_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.DeleteAlarm" ~service
      ~output_deserializer:Json_deserializers.delete_alarm_result_of_yojson ~error_deserializer

  let request context (request : delete_alarm_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_alarm_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteAutoSnapshot = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_auto_snapshot_request) -> [])
      ~input_serializer:(fun (request : delete_auto_snapshot_request) ->
        Json_serializers.delete_auto_snapshot_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.DeleteAutoSnapshot" ~service
      ~output_deserializer:Json_deserializers.delete_auto_snapshot_result_of_yojson
      ~error_deserializer

  let request context (request : delete_auto_snapshot_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_auto_snapshot_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteBucket = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_bucket_request) -> [])
      ~input_serializer:(fun (request : delete_bucket_request) ->
        Json_serializers.delete_bucket_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.DeleteBucket" ~service
      ~output_deserializer:Json_deserializers.delete_bucket_result_of_yojson ~error_deserializer

  let request context (request : delete_bucket_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_bucket_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteBucketAccessKey = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_bucket_access_key_request) -> [])
      ~input_serializer:(fun (request : delete_bucket_access_key_request) ->
        Json_serializers.delete_bucket_access_key_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.DeleteBucketAccessKey" ~service
      ~output_deserializer:Json_deserializers.delete_bucket_access_key_result_of_yojson
      ~error_deserializer

  let request context (request : delete_bucket_access_key_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_bucket_access_key_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteCertificate = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_certificate_request) -> [])
      ~input_serializer:(fun (request : delete_certificate_request) ->
        Json_serializers.delete_certificate_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.DeleteCertificate" ~service
      ~output_deserializer:Json_deserializers.delete_certificate_result_of_yojson
      ~error_deserializer

  let request context (request : delete_certificate_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_certificate_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteContactMethod = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_contact_method_request) -> [])
      ~input_serializer:(fun (request : delete_contact_method_request) ->
        Json_serializers.delete_contact_method_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.DeleteContactMethod" ~service
      ~output_deserializer:Json_deserializers.delete_contact_method_result_of_yojson
      ~error_deserializer

  let request context (request : delete_contact_method_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_contact_method_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteContainerImage = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_container_image_request) -> [])
      ~input_serializer:(fun (request : delete_container_image_request) ->
        Json_serializers.delete_container_image_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.DeleteContainerImage" ~service
      ~output_deserializer:Json_deserializers.delete_container_image_result_of_yojson
      ~error_deserializer

  let request context (request : delete_container_image_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_container_image_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteContainerService = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_container_service_request) -> [])
      ~input_serializer:(fun (request : delete_container_service_request) ->
        Json_serializers.delete_container_service_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.DeleteContainerService" ~service
      ~output_deserializer:Json_deserializers.delete_container_service_result_of_yojson
      ~error_deserializer

  let request context (request : delete_container_service_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_container_service_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteDisk = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_disk_request) -> [])
      ~input_serializer:(fun (request : delete_disk_request) ->
        Json_serializers.delete_disk_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.DeleteDisk" ~service
      ~output_deserializer:Json_deserializers.delete_disk_result_of_yojson ~error_deserializer

  let request context (request : delete_disk_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_disk_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteDiskSnapshot = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_disk_snapshot_request) -> [])
      ~input_serializer:(fun (request : delete_disk_snapshot_request) ->
        Json_serializers.delete_disk_snapshot_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.DeleteDiskSnapshot" ~service
      ~output_deserializer:Json_deserializers.delete_disk_snapshot_result_of_yojson
      ~error_deserializer

  let request context (request : delete_disk_snapshot_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_disk_snapshot_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteDistribution = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_distribution_request) -> [])
      ~input_serializer:(fun (request : delete_distribution_request) ->
        Json_serializers.delete_distribution_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.DeleteDistribution" ~service
      ~output_deserializer:Json_deserializers.delete_distribution_result_of_yojson
      ~error_deserializer

  let request context (request : delete_distribution_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_distribution_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteDomain = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_domain_request) -> [])
      ~input_serializer:(fun (request : delete_domain_request) ->
        Json_serializers.delete_domain_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.DeleteDomain" ~service
      ~output_deserializer:Json_deserializers.delete_domain_result_of_yojson ~error_deserializer

  let request context (request : delete_domain_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_domain_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteDomainEntry = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_domain_entry_request) -> [])
      ~input_serializer:(fun (request : delete_domain_entry_request) ->
        Json_serializers.delete_domain_entry_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.DeleteDomainEntry" ~service
      ~output_deserializer:Json_deserializers.delete_domain_entry_result_of_yojson
      ~error_deserializer

  let request context (request : delete_domain_entry_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_domain_entry_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteInstance = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_instance_request) -> [])
      ~input_serializer:(fun (request : delete_instance_request) ->
        Json_serializers.delete_instance_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.DeleteInstance" ~service
      ~output_deserializer:Json_deserializers.delete_instance_result_of_yojson ~error_deserializer

  let request context (request : delete_instance_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_instance_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteInstanceSnapshot = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_instance_snapshot_request) -> [])
      ~input_serializer:(fun (request : delete_instance_snapshot_request) ->
        Json_serializers.delete_instance_snapshot_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.DeleteInstanceSnapshot" ~service
      ~output_deserializer:Json_deserializers.delete_instance_snapshot_result_of_yojson
      ~error_deserializer

  let request context (request : delete_instance_snapshot_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_instance_snapshot_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteKeyPair = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_key_pair_request) -> [])
      ~input_serializer:(fun (request : delete_key_pair_request) ->
        Json_serializers.delete_key_pair_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.DeleteKeyPair" ~service
      ~output_deserializer:Json_deserializers.delete_key_pair_result_of_yojson ~error_deserializer

  let request context (request : delete_key_pair_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_key_pair_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteKnownHostKeys = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_known_host_keys_request) -> [])
      ~input_serializer:(fun (request : delete_known_host_keys_request) ->
        Json_serializers.delete_known_host_keys_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.DeleteKnownHostKeys" ~service
      ~output_deserializer:Json_deserializers.delete_known_host_keys_result_of_yojson
      ~error_deserializer

  let request context (request : delete_known_host_keys_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_known_host_keys_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteLoadBalancer = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_load_balancer_request) -> [])
      ~input_serializer:(fun (request : delete_load_balancer_request) ->
        Json_serializers.delete_load_balancer_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.DeleteLoadBalancer" ~service
      ~output_deserializer:Json_deserializers.delete_load_balancer_result_of_yojson
      ~error_deserializer

  let request context (request : delete_load_balancer_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_load_balancer_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteLoadBalancerTlsCertificate = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_load_balancer_tls_certificate_request) -> [])
      ~input_serializer:(fun (request : delete_load_balancer_tls_certificate_request) ->
        Json_serializers.delete_load_balancer_tls_certificate_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.DeleteLoadBalancerTlsCertificate" ~service
      ~output_deserializer:Json_deserializers.delete_load_balancer_tls_certificate_result_of_yojson
      ~error_deserializer

  let request context (request : delete_load_balancer_tls_certificate_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_load_balancer_tls_certificate_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteRelationalDatabase = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_relational_database_request) -> [])
      ~input_serializer:(fun (request : delete_relational_database_request) ->
        Json_serializers.delete_relational_database_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.DeleteRelationalDatabase" ~service
      ~output_deserializer:Json_deserializers.delete_relational_database_result_of_yojson
      ~error_deserializer

  let request context (request : delete_relational_database_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_relational_database_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteRelationalDatabaseSnapshot = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_relational_database_snapshot_request) -> [])
      ~input_serializer:(fun (request : delete_relational_database_snapshot_request) ->
        Json_serializers.delete_relational_database_snapshot_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.DeleteRelationalDatabaseSnapshot" ~service
      ~output_deserializer:Json_deserializers.delete_relational_database_snapshot_result_of_yojson
      ~error_deserializer

  let request context (request : delete_relational_database_snapshot_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_relational_database_snapshot_request) =
    Smaws_Lib.Direct.call context operation request
end

module DetachCertificateFromDistribution = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : detach_certificate_from_distribution_request) -> [])
      ~input_serializer:(fun (request : detach_certificate_from_distribution_request) ->
        Json_serializers.detach_certificate_from_distribution_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.DetachCertificateFromDistribution" ~service
      ~output_deserializer:Json_deserializers.detach_certificate_from_distribution_result_of_yojson
      ~error_deserializer

  let request context (request : detach_certificate_from_distribution_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : detach_certificate_from_distribution_request) =
    Smaws_Lib.Direct.call context operation request
end

module DetachDisk = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : detach_disk_request) -> [])
      ~input_serializer:(fun (request : detach_disk_request) ->
        Json_serializers.detach_disk_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.DetachDisk" ~service
      ~output_deserializer:Json_deserializers.detach_disk_result_of_yojson ~error_deserializer

  let request context (request : detach_disk_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : detach_disk_request) =
    Smaws_Lib.Direct.call context operation request
end

module DetachInstancesFromLoadBalancer = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : detach_instances_from_load_balancer_request) -> [])
      ~input_serializer:(fun (request : detach_instances_from_load_balancer_request) ->
        Json_serializers.detach_instances_from_load_balancer_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.DetachInstancesFromLoadBalancer" ~service
      ~output_deserializer:Json_deserializers.detach_instances_from_load_balancer_result_of_yojson
      ~error_deserializer

  let request context (request : detach_instances_from_load_balancer_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : detach_instances_from_load_balancer_request) =
    Smaws_Lib.Direct.call context operation request
end

module DetachStaticIp = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : detach_static_ip_request) -> [])
      ~input_serializer:(fun (request : detach_static_ip_request) ->
        Json_serializers.detach_static_ip_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.DetachStaticIp" ~service
      ~output_deserializer:Json_deserializers.detach_static_ip_result_of_yojson ~error_deserializer

  let request context (request : detach_static_ip_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : detach_static_ip_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisableAddOn = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : disable_add_on_request) -> [])
      ~input_serializer:(fun (request : disable_add_on_request) ->
        Json_serializers.disable_add_on_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.DisableAddOn" ~service
      ~output_deserializer:Json_deserializers.disable_add_on_result_of_yojson ~error_deserializer

  let request context (request : disable_add_on_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disable_add_on_request) =
    Smaws_Lib.Direct.call context operation request
end

module DownloadDefaultKeyPair = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : download_default_key_pair_request) -> [])
      ~input_serializer:(fun (request : download_default_key_pair_request) ->
        Json_serializers.download_default_key_pair_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.DownloadDefaultKeyPair" ~service
      ~output_deserializer:Json_deserializers.download_default_key_pair_result_of_yojson
      ~error_deserializer

  let request context (request : download_default_key_pair_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : download_default_key_pair_request) =
    Smaws_Lib.Direct.call context operation request
end

module EnableAddOn = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : enable_add_on_request) -> [])
      ~input_serializer:(fun (request : enable_add_on_request) ->
        Json_serializers.enable_add_on_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.EnableAddOn" ~service
      ~output_deserializer:Json_deserializers.enable_add_on_result_of_yojson ~error_deserializer

  let request context (request : enable_add_on_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : enable_add_on_request) =
    Smaws_Lib.Direct.call context operation request
end

module ExportSnapshot = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : export_snapshot_request) -> [])
      ~input_serializer:(fun (request : export_snapshot_request) ->
        Json_serializers.export_snapshot_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.ExportSnapshot" ~service
      ~output_deserializer:Json_deserializers.export_snapshot_result_of_yojson ~error_deserializer

  let request context (request : export_snapshot_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : export_snapshot_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetActiveNames = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_active_names_request) -> [])
      ~input_serializer:(fun (request : get_active_names_request) ->
        Json_serializers.get_active_names_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.GetActiveNames" ~service
      ~output_deserializer:Json_deserializers.get_active_names_result_of_yojson ~error_deserializer

  let request context (request : get_active_names_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_active_names_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetAlarms = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_alarms_request) -> [])
      ~input_serializer:(fun (request : get_alarms_request) ->
        Json_serializers.get_alarms_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.GetAlarms" ~service
      ~output_deserializer:Json_deserializers.get_alarms_result_of_yojson ~error_deserializer

  let request context (request : get_alarms_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_alarms_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetAutoSnapshots = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_auto_snapshots_request) -> [])
      ~input_serializer:(fun (request : get_auto_snapshots_request) ->
        Json_serializers.get_auto_snapshots_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.GetAutoSnapshots" ~service
      ~output_deserializer:Json_deserializers.get_auto_snapshots_result_of_yojson
      ~error_deserializer

  let request context (request : get_auto_snapshots_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_auto_snapshots_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetBlueprints = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_blueprints_request) -> [])
      ~input_serializer:(fun (request : get_blueprints_request) ->
        Json_serializers.get_blueprints_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.GetBlueprints" ~service
      ~output_deserializer:Json_deserializers.get_blueprints_result_of_yojson ~error_deserializer

  let request context (request : get_blueprints_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_blueprints_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetBucketAccessKeys = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_bucket_access_keys_request) -> [])
      ~input_serializer:(fun (request : get_bucket_access_keys_request) ->
        Json_serializers.get_bucket_access_keys_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.GetBucketAccessKeys" ~service
      ~output_deserializer:Json_deserializers.get_bucket_access_keys_result_of_yojson
      ~error_deserializer

  let request context (request : get_bucket_access_keys_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_bucket_access_keys_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetBucketBundles = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_bucket_bundles_request) -> [])
      ~input_serializer:(fun (request : get_bucket_bundles_request) ->
        Json_serializers.get_bucket_bundles_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.GetBucketBundles" ~service
      ~output_deserializer:Json_deserializers.get_bucket_bundles_result_of_yojson
      ~error_deserializer

  let request context (request : get_bucket_bundles_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_bucket_bundles_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetBucketMetricData = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_bucket_metric_data_request) -> [])
      ~input_serializer:(fun (request : get_bucket_metric_data_request) ->
        Json_serializers.get_bucket_metric_data_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.GetBucketMetricData" ~service
      ~output_deserializer:Json_deserializers.get_bucket_metric_data_result_of_yojson
      ~error_deserializer

  let request context (request : get_bucket_metric_data_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_bucket_metric_data_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetBuckets = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_buckets_request) -> [])
      ~input_serializer:(fun (request : get_buckets_request) ->
        Json_serializers.get_buckets_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.GetBuckets" ~service
      ~output_deserializer:Json_deserializers.get_buckets_result_of_yojson ~error_deserializer

  let request context (request : get_buckets_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_buckets_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetBundles = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_bundles_request) -> [])
      ~input_serializer:(fun (request : get_bundles_request) ->
        Json_serializers.get_bundles_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.GetBundles" ~service
      ~output_deserializer:Json_deserializers.get_bundles_result_of_yojson ~error_deserializer

  let request context (request : get_bundles_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_bundles_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetCertificates = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_certificates_request) -> [])
      ~input_serializer:(fun (request : get_certificates_request) ->
        Json_serializers.get_certificates_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.GetCertificates" ~service
      ~output_deserializer:Json_deserializers.get_certificates_result_of_yojson ~error_deserializer

  let request context (request : get_certificates_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_certificates_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetCloudFormationStackRecords = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_cloud_formation_stack_records_request) -> [])
      ~input_serializer:(fun (request : get_cloud_formation_stack_records_request) ->
        Json_serializers.get_cloud_formation_stack_records_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.GetCloudFormationStackRecords" ~service
      ~output_deserializer:Json_deserializers.get_cloud_formation_stack_records_result_of_yojson
      ~error_deserializer

  let request context (request : get_cloud_formation_stack_records_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_cloud_formation_stack_records_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetContactMethods = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_contact_methods_request) -> [])
      ~input_serializer:(fun (request : get_contact_methods_request) ->
        Json_serializers.get_contact_methods_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.GetContactMethods" ~service
      ~output_deserializer:Json_deserializers.get_contact_methods_result_of_yojson
      ~error_deserializer

  let request context (request : get_contact_methods_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_contact_methods_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetContainerAPIMetadata = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_container_api_metadata_request) -> [])
      ~input_serializer:(fun (request : get_container_api_metadata_request) ->
        Json_serializers.get_container_api_metadata_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.GetContainerAPIMetadata" ~service
      ~output_deserializer:Json_deserializers.get_container_api_metadata_result_of_yojson
      ~error_deserializer

  let request context (request : get_container_api_metadata_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_container_api_metadata_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetContainerImages = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_container_images_request) -> [])
      ~input_serializer:(fun (request : get_container_images_request) ->
        Json_serializers.get_container_images_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.GetContainerImages" ~service
      ~output_deserializer:Json_deserializers.get_container_images_result_of_yojson
      ~error_deserializer

  let request context (request : get_container_images_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_container_images_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetContainerLog = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_container_log_request) -> [])
      ~input_serializer:(fun (request : get_container_log_request) ->
        Json_serializers.get_container_log_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.GetContainerLog" ~service
      ~output_deserializer:Json_deserializers.get_container_log_result_of_yojson ~error_deserializer

  let request context (request : get_container_log_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_container_log_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetContainerServiceDeployments = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_container_service_deployments_request) -> [])
      ~input_serializer:(fun (request : get_container_service_deployments_request) ->
        Json_serializers.get_container_service_deployments_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.GetContainerServiceDeployments" ~service
      ~output_deserializer:Json_deserializers.get_container_service_deployments_result_of_yojson
      ~error_deserializer

  let request context (request : get_container_service_deployments_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_container_service_deployments_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetContainerServiceMetricData = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_container_service_metric_data_request) -> [])
      ~input_serializer:(fun (request : get_container_service_metric_data_request) ->
        Json_serializers.get_container_service_metric_data_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.GetContainerServiceMetricData" ~service
      ~output_deserializer:Json_deserializers.get_container_service_metric_data_result_of_yojson
      ~error_deserializer

  let request context (request : get_container_service_metric_data_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_container_service_metric_data_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetContainerServicePowers = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_container_service_powers_request) -> [])
      ~input_serializer:(fun (request : get_container_service_powers_request) ->
        Json_serializers.get_container_service_powers_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.GetContainerServicePowers" ~service
      ~output_deserializer:Json_deserializers.get_container_service_powers_result_of_yojson
      ~error_deserializer

  let request context (request : get_container_service_powers_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_container_service_powers_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetContainerServices = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_container_services_request) -> [])
      ~input_serializer:(fun (request : get_container_services_request) ->
        Json_serializers.get_container_services_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.GetContainerServices" ~service
      ~output_deserializer:Json_deserializers.container_services_list_result_of_yojson
      ~error_deserializer

  let request context (request : get_container_services_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_container_services_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetCostEstimate = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_cost_estimate_request) -> [])
      ~input_serializer:(fun (request : get_cost_estimate_request) ->
        Json_serializers.get_cost_estimate_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.GetCostEstimate" ~service
      ~output_deserializer:Json_deserializers.get_cost_estimate_result_of_yojson ~error_deserializer

  let request context (request : get_cost_estimate_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_cost_estimate_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetDisk = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_disk_request) -> [])
      ~input_serializer:(fun (request : get_disk_request) ->
        Json_serializers.get_disk_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.GetDisk" ~service
      ~output_deserializer:Json_deserializers.get_disk_result_of_yojson ~error_deserializer

  let request context (request : get_disk_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_disk_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetDisks = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_disks_request) -> [])
      ~input_serializer:(fun (request : get_disks_request) ->
        Json_serializers.get_disks_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.GetDisks" ~service
      ~output_deserializer:Json_deserializers.get_disks_result_of_yojson ~error_deserializer

  let request context (request : get_disks_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_disks_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetDiskSnapshot = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_disk_snapshot_request) -> [])
      ~input_serializer:(fun (request : get_disk_snapshot_request) ->
        Json_serializers.get_disk_snapshot_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.GetDiskSnapshot" ~service
      ~output_deserializer:Json_deserializers.get_disk_snapshot_result_of_yojson ~error_deserializer

  let request context (request : get_disk_snapshot_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_disk_snapshot_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetDiskSnapshots = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_disk_snapshots_request) -> [])
      ~input_serializer:(fun (request : get_disk_snapshots_request) ->
        Json_serializers.get_disk_snapshots_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.GetDiskSnapshots" ~service
      ~output_deserializer:Json_deserializers.get_disk_snapshots_result_of_yojson
      ~error_deserializer

  let request context (request : get_disk_snapshots_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_disk_snapshots_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetDistributionBundles = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_distribution_bundles_request) -> [])
      ~input_serializer:(fun (request : get_distribution_bundles_request) ->
        Json_serializers.get_distribution_bundles_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.GetDistributionBundles" ~service
      ~output_deserializer:Json_deserializers.get_distribution_bundles_result_of_yojson
      ~error_deserializer

  let request context (request : get_distribution_bundles_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_distribution_bundles_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetDistributionLatestCacheReset = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_distribution_latest_cache_reset_request) -> [])
      ~input_serializer:(fun (request : get_distribution_latest_cache_reset_request) ->
        Json_serializers.get_distribution_latest_cache_reset_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.GetDistributionLatestCacheReset" ~service
      ~output_deserializer:Json_deserializers.get_distribution_latest_cache_reset_result_of_yojson
      ~error_deserializer

  let request context (request : get_distribution_latest_cache_reset_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_distribution_latest_cache_reset_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetDistributionMetricData = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_distribution_metric_data_request) -> [])
      ~input_serializer:(fun (request : get_distribution_metric_data_request) ->
        Json_serializers.get_distribution_metric_data_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.GetDistributionMetricData" ~service
      ~output_deserializer:Json_deserializers.get_distribution_metric_data_result_of_yojson
      ~error_deserializer

  let request context (request : get_distribution_metric_data_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_distribution_metric_data_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetDistributions = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_distributions_request) -> [])
      ~input_serializer:(fun (request : get_distributions_request) ->
        Json_serializers.get_distributions_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.GetDistributions" ~service
      ~output_deserializer:Json_deserializers.get_distributions_result_of_yojson ~error_deserializer

  let request context (request : get_distributions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_distributions_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetDomain = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_domain_request) -> [])
      ~input_serializer:(fun (request : get_domain_request) ->
        Json_serializers.get_domain_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.GetDomain" ~service
      ~output_deserializer:Json_deserializers.get_domain_result_of_yojson ~error_deserializer

  let request context (request : get_domain_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_domain_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetDomains = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_domains_request) -> [])
      ~input_serializer:(fun (request : get_domains_request) ->
        Json_serializers.get_domains_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.GetDomains" ~service
      ~output_deserializer:Json_deserializers.get_domains_result_of_yojson ~error_deserializer

  let request context (request : get_domains_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_domains_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetExportSnapshotRecords = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_export_snapshot_records_request) -> [])
      ~input_serializer:(fun (request : get_export_snapshot_records_request) ->
        Json_serializers.get_export_snapshot_records_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.GetExportSnapshotRecords" ~service
      ~output_deserializer:Json_deserializers.get_export_snapshot_records_result_of_yojson
      ~error_deserializer

  let request context (request : get_export_snapshot_records_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_export_snapshot_records_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetInstance = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_instance_request) -> [])
      ~input_serializer:(fun (request : get_instance_request) ->
        Json_serializers.get_instance_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.GetInstance" ~service
      ~output_deserializer:Json_deserializers.get_instance_result_of_yojson ~error_deserializer

  let request context (request : get_instance_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_instance_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetInstanceAccessDetails = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_instance_access_details_request) -> [])
      ~input_serializer:(fun (request : get_instance_access_details_request) ->
        Json_serializers.get_instance_access_details_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.GetInstanceAccessDetails" ~service
      ~output_deserializer:Json_deserializers.get_instance_access_details_result_of_yojson
      ~error_deserializer

  let request context (request : get_instance_access_details_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_instance_access_details_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetInstanceMetricData = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_instance_metric_data_request) -> [])
      ~input_serializer:(fun (request : get_instance_metric_data_request) ->
        Json_serializers.get_instance_metric_data_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.GetInstanceMetricData" ~service
      ~output_deserializer:Json_deserializers.get_instance_metric_data_result_of_yojson
      ~error_deserializer

  let request context (request : get_instance_metric_data_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_instance_metric_data_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetInstancePortStates = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_instance_port_states_request) -> [])
      ~input_serializer:(fun (request : get_instance_port_states_request) ->
        Json_serializers.get_instance_port_states_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.GetInstancePortStates" ~service
      ~output_deserializer:Json_deserializers.get_instance_port_states_result_of_yojson
      ~error_deserializer

  let request context (request : get_instance_port_states_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_instance_port_states_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetInstances = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_instances_request) -> [])
      ~input_serializer:(fun (request : get_instances_request) ->
        Json_serializers.get_instances_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.GetInstances" ~service
      ~output_deserializer:Json_deserializers.get_instances_result_of_yojson ~error_deserializer

  let request context (request : get_instances_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_instances_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetInstanceSnapshot = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_instance_snapshot_request) -> [])
      ~input_serializer:(fun (request : get_instance_snapshot_request) ->
        Json_serializers.get_instance_snapshot_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.GetInstanceSnapshot" ~service
      ~output_deserializer:Json_deserializers.get_instance_snapshot_result_of_yojson
      ~error_deserializer

  let request context (request : get_instance_snapshot_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_instance_snapshot_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetInstanceSnapshots = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_instance_snapshots_request) -> [])
      ~input_serializer:(fun (request : get_instance_snapshots_request) ->
        Json_serializers.get_instance_snapshots_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.GetInstanceSnapshots" ~service
      ~output_deserializer:Json_deserializers.get_instance_snapshots_result_of_yojson
      ~error_deserializer

  let request context (request : get_instance_snapshots_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_instance_snapshots_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetInstanceState = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_instance_state_request) -> [])
      ~input_serializer:(fun (request : get_instance_state_request) ->
        Json_serializers.get_instance_state_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.GetInstanceState" ~service
      ~output_deserializer:Json_deserializers.get_instance_state_result_of_yojson
      ~error_deserializer

  let request context (request : get_instance_state_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_instance_state_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetKeyPair = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_key_pair_request) -> [])
      ~input_serializer:(fun (request : get_key_pair_request) ->
        Json_serializers.get_key_pair_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.GetKeyPair" ~service
      ~output_deserializer:Json_deserializers.get_key_pair_result_of_yojson ~error_deserializer

  let request context (request : get_key_pair_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_key_pair_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetKeyPairs = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_key_pairs_request) -> [])
      ~input_serializer:(fun (request : get_key_pairs_request) ->
        Json_serializers.get_key_pairs_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.GetKeyPairs" ~service
      ~output_deserializer:Json_deserializers.get_key_pairs_result_of_yojson ~error_deserializer

  let request context (request : get_key_pairs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_key_pairs_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetLoadBalancer = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_load_balancer_request) -> [])
      ~input_serializer:(fun (request : get_load_balancer_request) ->
        Json_serializers.get_load_balancer_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.GetLoadBalancer" ~service
      ~output_deserializer:Json_deserializers.get_load_balancer_result_of_yojson ~error_deserializer

  let request context (request : get_load_balancer_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_load_balancer_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetLoadBalancerMetricData = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_load_balancer_metric_data_request) -> [])
      ~input_serializer:(fun (request : get_load_balancer_metric_data_request) ->
        Json_serializers.get_load_balancer_metric_data_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.GetLoadBalancerMetricData" ~service
      ~output_deserializer:Json_deserializers.get_load_balancer_metric_data_result_of_yojson
      ~error_deserializer

  let request context (request : get_load_balancer_metric_data_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_load_balancer_metric_data_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetLoadBalancers = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_load_balancers_request) -> [])
      ~input_serializer:(fun (request : get_load_balancers_request) ->
        Json_serializers.get_load_balancers_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.GetLoadBalancers" ~service
      ~output_deserializer:Json_deserializers.get_load_balancers_result_of_yojson
      ~error_deserializer

  let request context (request : get_load_balancers_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_load_balancers_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetLoadBalancerTlsCertificates = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_load_balancer_tls_certificates_request) -> [])
      ~input_serializer:(fun (request : get_load_balancer_tls_certificates_request) ->
        Json_serializers.get_load_balancer_tls_certificates_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.GetLoadBalancerTlsCertificates" ~service
      ~output_deserializer:Json_deserializers.get_load_balancer_tls_certificates_result_of_yojson
      ~error_deserializer

  let request context (request : get_load_balancer_tls_certificates_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_load_balancer_tls_certificates_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetLoadBalancerTlsPolicies = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_load_balancer_tls_policies_request) -> [])
      ~input_serializer:(fun (request : get_load_balancer_tls_policies_request) ->
        Json_serializers.get_load_balancer_tls_policies_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.GetLoadBalancerTlsPolicies" ~service
      ~output_deserializer:Json_deserializers.get_load_balancer_tls_policies_result_of_yojson
      ~error_deserializer

  let request context (request : get_load_balancer_tls_policies_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_load_balancer_tls_policies_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetOperation = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_operation_request) -> [])
      ~input_serializer:(fun (request : get_operation_request) ->
        Json_serializers.get_operation_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.GetOperation" ~service
      ~output_deserializer:Json_deserializers.get_operation_result_of_yojson ~error_deserializer

  let request context (request : get_operation_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_operation_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetOperations = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_operations_request) -> [])
      ~input_serializer:(fun (request : get_operations_request) ->
        Json_serializers.get_operations_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.GetOperations" ~service
      ~output_deserializer:Json_deserializers.get_operations_result_of_yojson ~error_deserializer

  let request context (request : get_operations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_operations_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetOperationsForResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_operations_for_resource_request) -> [])
      ~input_serializer:(fun (request : get_operations_for_resource_request) ->
        Json_serializers.get_operations_for_resource_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.GetOperationsForResource" ~service
      ~output_deserializer:Json_deserializers.get_operations_for_resource_result_of_yojson
      ~error_deserializer

  let request context (request : get_operations_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_operations_for_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetRegions = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_regions_request) -> [])
      ~input_serializer:(fun (request : get_regions_request) ->
        Json_serializers.get_regions_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.GetRegions" ~service
      ~output_deserializer:Json_deserializers.get_regions_result_of_yojson ~error_deserializer

  let request context (request : get_regions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_regions_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetRelationalDatabase = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_relational_database_request) -> [])
      ~input_serializer:(fun (request : get_relational_database_request) ->
        Json_serializers.get_relational_database_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.GetRelationalDatabase" ~service
      ~output_deserializer:Json_deserializers.get_relational_database_result_of_yojson
      ~error_deserializer

  let request context (request : get_relational_database_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_relational_database_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetRelationalDatabaseBlueprints = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_relational_database_blueprints_request) -> [])
      ~input_serializer:(fun (request : get_relational_database_blueprints_request) ->
        Json_serializers.get_relational_database_blueprints_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.GetRelationalDatabaseBlueprints" ~service
      ~output_deserializer:Json_deserializers.get_relational_database_blueprints_result_of_yojson
      ~error_deserializer

  let request context (request : get_relational_database_blueprints_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_relational_database_blueprints_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetRelationalDatabaseBundles = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_relational_database_bundles_request) -> [])
      ~input_serializer:(fun (request : get_relational_database_bundles_request) ->
        Json_serializers.get_relational_database_bundles_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.GetRelationalDatabaseBundles" ~service
      ~output_deserializer:Json_deserializers.get_relational_database_bundles_result_of_yojson
      ~error_deserializer

  let request context (request : get_relational_database_bundles_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_relational_database_bundles_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetRelationalDatabaseEvents = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_relational_database_events_request) -> [])
      ~input_serializer:(fun (request : get_relational_database_events_request) ->
        Json_serializers.get_relational_database_events_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.GetRelationalDatabaseEvents" ~service
      ~output_deserializer:Json_deserializers.get_relational_database_events_result_of_yojson
      ~error_deserializer

  let request context (request : get_relational_database_events_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_relational_database_events_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetRelationalDatabaseLogEvents = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_relational_database_log_events_request) -> [])
      ~input_serializer:(fun (request : get_relational_database_log_events_request) ->
        Json_serializers.get_relational_database_log_events_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.GetRelationalDatabaseLogEvents" ~service
      ~output_deserializer:Json_deserializers.get_relational_database_log_events_result_of_yojson
      ~error_deserializer

  let request context (request : get_relational_database_log_events_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_relational_database_log_events_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetRelationalDatabaseLogStreams = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_relational_database_log_streams_request) -> [])
      ~input_serializer:(fun (request : get_relational_database_log_streams_request) ->
        Json_serializers.get_relational_database_log_streams_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.GetRelationalDatabaseLogStreams" ~service
      ~output_deserializer:Json_deserializers.get_relational_database_log_streams_result_of_yojson
      ~error_deserializer

  let request context (request : get_relational_database_log_streams_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_relational_database_log_streams_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetRelationalDatabaseMasterUserPassword = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_relational_database_master_user_password_request) -> [])
      ~input_serializer:(fun (request : get_relational_database_master_user_password_request) ->
        Json_serializers.get_relational_database_master_user_password_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.GetRelationalDatabaseMasterUserPassword" ~service
      ~output_deserializer:
        Json_deserializers.get_relational_database_master_user_password_result_of_yojson
      ~error_deserializer

  let request context (request : get_relational_database_master_user_password_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_relational_database_master_user_password_request)
      =
    Smaws_Lib.Direct.call context operation request
end

module GetRelationalDatabaseMetricData = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_relational_database_metric_data_request) -> [])
      ~input_serializer:(fun (request : get_relational_database_metric_data_request) ->
        Json_serializers.get_relational_database_metric_data_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.GetRelationalDatabaseMetricData" ~service
      ~output_deserializer:Json_deserializers.get_relational_database_metric_data_result_of_yojson
      ~error_deserializer

  let request context (request : get_relational_database_metric_data_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_relational_database_metric_data_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetRelationalDatabaseParameters = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_relational_database_parameters_request) -> [])
      ~input_serializer:(fun (request : get_relational_database_parameters_request) ->
        Json_serializers.get_relational_database_parameters_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.GetRelationalDatabaseParameters" ~service
      ~output_deserializer:Json_deserializers.get_relational_database_parameters_result_of_yojson
      ~error_deserializer

  let request context (request : get_relational_database_parameters_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_relational_database_parameters_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetRelationalDatabases = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_relational_databases_request) -> [])
      ~input_serializer:(fun (request : get_relational_databases_request) ->
        Json_serializers.get_relational_databases_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.GetRelationalDatabases" ~service
      ~output_deserializer:Json_deserializers.get_relational_databases_result_of_yojson
      ~error_deserializer

  let request context (request : get_relational_databases_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_relational_databases_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetRelationalDatabaseSnapshot = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_relational_database_snapshot_request) -> [])
      ~input_serializer:(fun (request : get_relational_database_snapshot_request) ->
        Json_serializers.get_relational_database_snapshot_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.GetRelationalDatabaseSnapshot" ~service
      ~output_deserializer:Json_deserializers.get_relational_database_snapshot_result_of_yojson
      ~error_deserializer

  let request context (request : get_relational_database_snapshot_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_relational_database_snapshot_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetRelationalDatabaseSnapshots = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_relational_database_snapshots_request) -> [])
      ~input_serializer:(fun (request : get_relational_database_snapshots_request) ->
        Json_serializers.get_relational_database_snapshots_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.GetRelationalDatabaseSnapshots" ~service
      ~output_deserializer:Json_deserializers.get_relational_database_snapshots_result_of_yojson
      ~error_deserializer

  let request context (request : get_relational_database_snapshots_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_relational_database_snapshots_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetSetupHistory = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_setup_history_request) -> [])
      ~input_serializer:(fun (request : get_setup_history_request) ->
        Json_serializers.get_setup_history_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.GetSetupHistory" ~service
      ~output_deserializer:Json_deserializers.get_setup_history_result_of_yojson ~error_deserializer

  let request context (request : get_setup_history_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_setup_history_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetStaticIp = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_static_ip_request) -> [])
      ~input_serializer:(fun (request : get_static_ip_request) ->
        Json_serializers.get_static_ip_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.GetStaticIp" ~service
      ~output_deserializer:Json_deserializers.get_static_ip_result_of_yojson ~error_deserializer

  let request context (request : get_static_ip_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_static_ip_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetStaticIps = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_static_ips_request) -> [])
      ~input_serializer:(fun (request : get_static_ips_request) ->
        Json_serializers.get_static_ips_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.GetStaticIps" ~service
      ~output_deserializer:Json_deserializers.get_static_ips_result_of_yojson ~error_deserializer

  let request context (request : get_static_ips_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_static_ips_request) =
    Smaws_Lib.Direct.call context operation request
end

module ImportKeyPair = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : import_key_pair_request) -> [])
      ~input_serializer:(fun (request : import_key_pair_request) ->
        Json_serializers.import_key_pair_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.ImportKeyPair" ~service
      ~output_deserializer:Json_deserializers.import_key_pair_result_of_yojson ~error_deserializer

  let request context (request : import_key_pair_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : import_key_pair_request) =
    Smaws_Lib.Direct.call context operation request
end

module IsVpcPeered = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : is_vpc_peered_request) -> [])
      ~input_serializer:(fun (request : is_vpc_peered_request) ->
        Json_serializers.is_vpc_peered_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.IsVpcPeered" ~service
      ~output_deserializer:Json_deserializers.is_vpc_peered_result_of_yojson ~error_deserializer

  let request context (request : is_vpc_peered_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : is_vpc_peered_request) =
    Smaws_Lib.Direct.call context operation request
end

module OpenInstancePublicPorts = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : open_instance_public_ports_request) -> [])
      ~input_serializer:(fun (request : open_instance_public_ports_request) ->
        Json_serializers.open_instance_public_ports_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.OpenInstancePublicPorts" ~service
      ~output_deserializer:Json_deserializers.open_instance_public_ports_result_of_yojson
      ~error_deserializer

  let request context (request : open_instance_public_ports_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : open_instance_public_ports_request) =
    Smaws_Lib.Direct.call context operation request
end

module PeerVpc = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : peer_vpc_request) -> [])
      ~input_serializer:(fun (request : peer_vpc_request) ->
        Json_serializers.peer_vpc_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.PeerVpc" ~service
      ~output_deserializer:Json_deserializers.peer_vpc_result_of_yojson ~error_deserializer

  let request context (request : peer_vpc_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : peer_vpc_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutAlarm = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_alarm_request) -> [])
      ~input_serializer:(fun (request : put_alarm_request) ->
        Json_serializers.put_alarm_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.PutAlarm" ~service
      ~output_deserializer:Json_deserializers.put_alarm_result_of_yojson ~error_deserializer

  let request context (request : put_alarm_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_alarm_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutInstancePublicPorts = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_instance_public_ports_request) -> [])
      ~input_serializer:(fun (request : put_instance_public_ports_request) ->
        Json_serializers.put_instance_public_ports_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.PutInstancePublicPorts" ~service
      ~output_deserializer:Json_deserializers.put_instance_public_ports_result_of_yojson
      ~error_deserializer

  let request context (request : put_instance_public_ports_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_instance_public_ports_request) =
    Smaws_Lib.Direct.call context operation request
end

module RebootInstance = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : reboot_instance_request) -> [])
      ~input_serializer:(fun (request : reboot_instance_request) ->
        Json_serializers.reboot_instance_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.RebootInstance" ~service
      ~output_deserializer:Json_deserializers.reboot_instance_result_of_yojson ~error_deserializer

  let request context (request : reboot_instance_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : reboot_instance_request) =
    Smaws_Lib.Direct.call context operation request
end

module RebootRelationalDatabase = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : reboot_relational_database_request) -> [])
      ~input_serializer:(fun (request : reboot_relational_database_request) ->
        Json_serializers.reboot_relational_database_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.RebootRelationalDatabase" ~service
      ~output_deserializer:Json_deserializers.reboot_relational_database_result_of_yojson
      ~error_deserializer

  let request context (request : reboot_relational_database_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : reboot_relational_database_request) =
    Smaws_Lib.Direct.call context operation request
end

module RegisterContainerImage = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : register_container_image_request) -> [])
      ~input_serializer:(fun (request : register_container_image_request) ->
        Json_serializers.register_container_image_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.RegisterContainerImage" ~service
      ~output_deserializer:Json_deserializers.register_container_image_result_of_yojson
      ~error_deserializer

  let request context (request : register_container_image_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : register_container_image_request) =
    Smaws_Lib.Direct.call context operation request
end

module ReleaseStaticIp = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : release_static_ip_request) -> [])
      ~input_serializer:(fun (request : release_static_ip_request) ->
        Json_serializers.release_static_ip_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.ReleaseStaticIp" ~service
      ~output_deserializer:Json_deserializers.release_static_ip_result_of_yojson ~error_deserializer

  let request context (request : release_static_ip_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : release_static_ip_request) =
    Smaws_Lib.Direct.call context operation request
end

module ResetDistributionCache = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : reset_distribution_cache_request) -> [])
      ~input_serializer:(fun (request : reset_distribution_cache_request) ->
        Json_serializers.reset_distribution_cache_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.ResetDistributionCache" ~service
      ~output_deserializer:Json_deserializers.reset_distribution_cache_result_of_yojson
      ~error_deserializer

  let request context (request : reset_distribution_cache_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : reset_distribution_cache_request) =
    Smaws_Lib.Direct.call context operation request
end

module SendContactMethodVerification = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : send_contact_method_verification_request) -> [])
      ~input_serializer:(fun (request : send_contact_method_verification_request) ->
        Json_serializers.send_contact_method_verification_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.SendContactMethodVerification" ~service
      ~output_deserializer:Json_deserializers.send_contact_method_verification_result_of_yojson
      ~error_deserializer

  let request context (request : send_contact_method_verification_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : send_contact_method_verification_request) =
    Smaws_Lib.Direct.call context operation request
end

module SetIpAddressType = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : set_ip_address_type_request) -> [])
      ~input_serializer:(fun (request : set_ip_address_type_request) ->
        Json_serializers.set_ip_address_type_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.SetIpAddressType" ~service
      ~output_deserializer:Json_deserializers.set_ip_address_type_result_of_yojson
      ~error_deserializer

  let request context (request : set_ip_address_type_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : set_ip_address_type_request) =
    Smaws_Lib.Direct.call context operation request
end

module SetResourceAccessForBucket = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : set_resource_access_for_bucket_request) -> [])
      ~input_serializer:(fun (request : set_resource_access_for_bucket_request) ->
        Json_serializers.set_resource_access_for_bucket_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.SetResourceAccessForBucket" ~service
      ~output_deserializer:Json_deserializers.set_resource_access_for_bucket_result_of_yojson
      ~error_deserializer

  let request context (request : set_resource_access_for_bucket_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : set_resource_access_for_bucket_request) =
    Smaws_Lib.Direct.call context operation request
end

module SetupInstanceHttps = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : setup_instance_https_request) -> [])
      ~input_serializer:(fun (request : setup_instance_https_request) ->
        Json_serializers.setup_instance_https_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.SetupInstanceHttps" ~service
      ~output_deserializer:Json_deserializers.setup_instance_https_result_of_yojson
      ~error_deserializer

  let request context (request : setup_instance_https_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : setup_instance_https_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartGUISession = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_gui_session_request) -> [])
      ~input_serializer:(fun (request : start_gui_session_request) ->
        Json_serializers.start_gui_session_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.StartGUISession" ~service
      ~output_deserializer:Json_deserializers.start_gui_session_result_of_yojson ~error_deserializer

  let request context (request : start_gui_session_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_gui_session_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartInstance = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_instance_request) -> [])
      ~input_serializer:(fun (request : start_instance_request) ->
        Json_serializers.start_instance_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.StartInstance" ~service
      ~output_deserializer:Json_deserializers.start_instance_result_of_yojson ~error_deserializer

  let request context (request : start_instance_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_instance_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartRelationalDatabase = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_relational_database_request) -> [])
      ~input_serializer:(fun (request : start_relational_database_request) ->
        Json_serializers.start_relational_database_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.StartRelationalDatabase" ~service
      ~output_deserializer:Json_deserializers.start_relational_database_result_of_yojson
      ~error_deserializer

  let request context (request : start_relational_database_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_relational_database_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopGUISession = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_gui_session_request) -> [])
      ~input_serializer:(fun (request : stop_gui_session_request) ->
        Json_serializers.stop_gui_session_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.StopGUISession" ~service
      ~output_deserializer:Json_deserializers.stop_gui_session_result_of_yojson ~error_deserializer

  let request context (request : stop_gui_session_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_gui_session_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopInstance = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_instance_request) -> [])
      ~input_serializer:(fun (request : stop_instance_request) ->
        Json_serializers.stop_instance_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.StopInstance" ~service
      ~output_deserializer:Json_deserializers.stop_instance_result_of_yojson ~error_deserializer

  let request context (request : stop_instance_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_instance_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopRelationalDatabase = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_relational_database_request) -> [])
      ~input_serializer:(fun (request : stop_relational_database_request) ->
        Json_serializers.stop_relational_database_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.StopRelationalDatabase" ~service
      ~output_deserializer:Json_deserializers.stop_relational_database_result_of_yojson
      ~error_deserializer

  let request context (request : stop_relational_database_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_relational_database_request) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : tag_resource_request) -> [])
      ~input_serializer:(fun (request : tag_resource_request) ->
        Json_serializers.tag_resource_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.TagResource" ~service
      ~output_deserializer:Json_deserializers.tag_resource_result_of_yojson ~error_deserializer

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module TestAlarm = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : test_alarm_request) -> [])
      ~input_serializer:(fun (request : test_alarm_request) ->
        Json_serializers.test_alarm_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.TestAlarm" ~service
      ~output_deserializer:Json_deserializers.test_alarm_result_of_yojson ~error_deserializer

  let request context (request : test_alarm_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : test_alarm_request) =
    Smaws_Lib.Direct.call context operation request
end

module UnpeerVpc = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : unpeer_vpc_request) -> [])
      ~input_serializer:(fun (request : unpeer_vpc_request) ->
        Json_serializers.unpeer_vpc_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.UnpeerVpc" ~service
      ~output_deserializer:Json_deserializers.unpeer_vpc_result_of_yojson ~error_deserializer

  let request context (request : unpeer_vpc_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : unpeer_vpc_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : untag_resource_request) -> [])
      ~input_serializer:(fun (request : untag_resource_request) ->
        Json_serializers.untag_resource_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.UntagResource" ~service
      ~output_deserializer:Json_deserializers.untag_resource_result_of_yojson ~error_deserializer

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateBucket = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_bucket_request) -> [])
      ~input_serializer:(fun (request : update_bucket_request) ->
        Json_serializers.update_bucket_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.UpdateBucket" ~service
      ~output_deserializer:Json_deserializers.update_bucket_result_of_yojson ~error_deserializer

  let request context (request : update_bucket_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_bucket_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateBucketBundle = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_bucket_bundle_request) -> [])
      ~input_serializer:(fun (request : update_bucket_bundle_request) ->
        Json_serializers.update_bucket_bundle_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.UpdateBucketBundle" ~service
      ~output_deserializer:Json_deserializers.update_bucket_bundle_result_of_yojson
      ~error_deserializer

  let request context (request : update_bucket_bundle_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_bucket_bundle_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateContainerService = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_container_service_request) -> [])
      ~input_serializer:(fun (request : update_container_service_request) ->
        Json_serializers.update_container_service_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.UpdateContainerService" ~service
      ~output_deserializer:Json_deserializers.update_container_service_result_of_yojson
      ~error_deserializer

  let request context (request : update_container_service_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_container_service_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateDistribution = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_distribution_request) -> [])
      ~input_serializer:(fun (request : update_distribution_request) ->
        Json_serializers.update_distribution_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.UpdateDistribution" ~service
      ~output_deserializer:Json_deserializers.update_distribution_result_of_yojson
      ~error_deserializer

  let request context (request : update_distribution_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_distribution_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateDistributionBundle = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_distribution_bundle_request) -> [])
      ~input_serializer:(fun (request : update_distribution_bundle_request) ->
        Json_serializers.update_distribution_bundle_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.UpdateDistributionBundle" ~service
      ~output_deserializer:Json_deserializers.update_distribution_bundle_result_of_yojson
      ~error_deserializer

  let request context (request : update_distribution_bundle_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_distribution_bundle_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateDomainEntry = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_domain_entry_request) -> [])
      ~input_serializer:(fun (request : update_domain_entry_request) ->
        Json_serializers.update_domain_entry_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.UpdateDomainEntry" ~service
      ~output_deserializer:Json_deserializers.update_domain_entry_result_of_yojson
      ~error_deserializer

  let request context (request : update_domain_entry_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_domain_entry_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateInstanceMetadataOptions = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_instance_metadata_options_request) -> [])
      ~input_serializer:(fun (request : update_instance_metadata_options_request) ->
        Json_serializers.update_instance_metadata_options_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.UpdateInstanceMetadataOptions" ~service
      ~output_deserializer:Json_deserializers.update_instance_metadata_options_result_of_yojson
      ~error_deserializer

  let request context (request : update_instance_metadata_options_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_instance_metadata_options_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateLoadBalancerAttribute = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_load_balancer_attribute_request) -> [])
      ~input_serializer:(fun (request : update_load_balancer_attribute_request) ->
        Json_serializers.update_load_balancer_attribute_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.UpdateLoadBalancerAttribute" ~service
      ~output_deserializer:Json_deserializers.update_load_balancer_attribute_result_of_yojson
      ~error_deserializer

  let request context (request : update_load_balancer_attribute_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_load_balancer_attribute_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateRelationalDatabase = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_relational_database_request) -> [])
      ~input_serializer:(fun (request : update_relational_database_request) ->
        Json_serializers.update_relational_database_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.UpdateRelationalDatabase" ~service
      ~output_deserializer:Json_deserializers.update_relational_database_result_of_yojson
      ~error_deserializer

  let request context (request : update_relational_database_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_relational_database_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateRelationalDatabaseParameters = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lightsail#AccessDeniedException"
    | `AccountSetupInProgressException _ ->
        "com.amazonaws.lightsail#AccountSetupInProgressException"
    | `InvalidInputException _ -> "com.amazonaws.lightsail#InvalidInputException"
    | `NotFoundException _ -> "com.amazonaws.lightsail#NotFoundException"
    | `OperationFailureException _ -> "com.amazonaws.lightsail#OperationFailureException"
    | `RegionSetupInProgressException _ -> "com.amazonaws.lightsail#RegionSetupInProgressException"
    | `ServiceException _ -> "com.amazonaws.lightsail#ServiceException"
    | `UnauthenticatedException _ -> "com.amazonaws.lightsail#UnauthenticatedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AccountSetupInProgressException" ->
          `AccountSetupInProgressException
            (Json_deserializers.account_setup_in_progress_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "OperationFailureException" ->
          `OperationFailureException
            (Json_deserializers.operation_failure_exception_of_yojson tree path)
      | _, "RegionSetupInProgressException" ->
          `RegionSetupInProgressException
            (Json_deserializers.region_setup_in_progress_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "UnauthenticatedException" ->
          `UnauthenticatedException
            (Json_deserializers.unauthenticated_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_relational_database_parameters_request) -> [])
      ~input_serializer:(fun (request : update_relational_database_parameters_request) ->
        Json_serializers.update_relational_database_parameters_request_to_yojson request)
      ~shape_name:"Lightsail_20161128.UpdateRelationalDatabaseParameters" ~service
      ~output_deserializer:Json_deserializers.update_relational_database_parameters_result_of_yojson
      ~error_deserializer

  let request context (request : update_relational_database_parameters_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_relational_database_parameters_request) =
    Smaws_Lib.Direct.call context operation request
end
