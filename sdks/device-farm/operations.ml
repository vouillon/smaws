open Types
open Service_metadata

module CreateDevicePool = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.devicefarm#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.devicefarm#NotFoundException"
    | `ServiceAccountException _ -> "com.amazonaws.devicefarm#ServiceAccountException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ServiceAccountException" ->
          `ServiceAccountException
            (Json_deserializers.service_account_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_device_pool_request) -> [])
      ~input_serializer:(fun (request : create_device_pool_request) ->
        Json_serializers.create_device_pool_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.CreateDevicePool" ~service
      ~output_deserializer:Json_deserializers.create_device_pool_result_of_yojson
      ~error_deserializer

  let request context (request : create_device_pool_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_device_pool_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateInstanceProfile = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.devicefarm#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.devicefarm#NotFoundException"
    | `ServiceAccountException _ -> "com.amazonaws.devicefarm#ServiceAccountException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ServiceAccountException" ->
          `ServiceAccountException
            (Json_deserializers.service_account_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_instance_profile_request) -> [])
      ~input_serializer:(fun (request : create_instance_profile_request) ->
        Json_serializers.create_instance_profile_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.CreateInstanceProfile" ~service
      ~output_deserializer:Json_deserializers.create_instance_profile_result_of_yojson
      ~error_deserializer

  let request context (request : create_instance_profile_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_instance_profile_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateNetworkProfile = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.devicefarm#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.devicefarm#NotFoundException"
    | `ServiceAccountException _ -> "com.amazonaws.devicefarm#ServiceAccountException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ServiceAccountException" ->
          `ServiceAccountException
            (Json_deserializers.service_account_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_network_profile_request) -> [])
      ~input_serializer:(fun (request : create_network_profile_request) ->
        Json_serializers.create_network_profile_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.CreateNetworkProfile" ~service
      ~output_deserializer:Json_deserializers.create_network_profile_result_of_yojson
      ~error_deserializer

  let request context (request : create_network_profile_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_network_profile_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateProject = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.devicefarm#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.devicefarm#NotFoundException"
    | `ServiceAccountException _ -> "com.amazonaws.devicefarm#ServiceAccountException"
    | `TagOperationException _ -> "com.amazonaws.devicefarm#TagOperationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ServiceAccountException" ->
          `ServiceAccountException
            (Json_deserializers.service_account_exception_of_yojson tree path)
      | _, "TagOperationException" ->
          `TagOperationException (Json_deserializers.tag_operation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_project_request) -> [])
      ~input_serializer:(fun (request : create_project_request) ->
        Json_serializers.create_project_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.CreateProject" ~service
      ~output_deserializer:Json_deserializers.create_project_result_of_yojson ~error_deserializer

  let request context (request : create_project_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_project_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateRemoteAccessSession = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.devicefarm#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.devicefarm#NotFoundException"
    | `ServiceAccountException _ -> "com.amazonaws.devicefarm#ServiceAccountException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ServiceAccountException" ->
          `ServiceAccountException
            (Json_deserializers.service_account_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_remote_access_session_request) -> [])
      ~input_serializer:(fun (request : create_remote_access_session_request) ->
        Json_serializers.create_remote_access_session_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.CreateRemoteAccessSession" ~service
      ~output_deserializer:Json_deserializers.create_remote_access_session_result_of_yojson
      ~error_deserializer

  let request context (request : create_remote_access_session_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_remote_access_session_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateTestGridProject = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `InternalServiceException _ -> "com.amazonaws.devicefarm#InternalServiceException"
    | `LimitExceededException _ -> "com.amazonaws.devicefarm#LimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_test_grid_project_request) -> [])
      ~input_serializer:(fun (request : create_test_grid_project_request) ->
        Json_serializers.create_test_grid_project_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.CreateTestGridProject" ~service
      ~output_deserializer:Json_deserializers.create_test_grid_project_result_of_yojson
      ~error_deserializer

  let request context (request : create_test_grid_project_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_test_grid_project_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateTestGridUrl = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `InternalServiceException _ -> "com.amazonaws.devicefarm#InternalServiceException"
    | `NotFoundException _ -> "com.amazonaws.devicefarm#NotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_test_grid_url_request) -> [])
      ~input_serializer:(fun (request : create_test_grid_url_request) ->
        Json_serializers.create_test_grid_url_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.CreateTestGridUrl" ~service
      ~output_deserializer:Json_deserializers.create_test_grid_url_result_of_yojson
      ~error_deserializer

  let request context (request : create_test_grid_url_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_test_grid_url_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateUpload = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.devicefarm#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.devicefarm#NotFoundException"
    | `ServiceAccountException _ -> "com.amazonaws.devicefarm#ServiceAccountException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ServiceAccountException" ->
          `ServiceAccountException
            (Json_deserializers.service_account_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_upload_request) -> [])
      ~input_serializer:(fun (request : create_upload_request) ->
        Json_serializers.create_upload_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.CreateUpload" ~service
      ~output_deserializer:Json_deserializers.create_upload_result_of_yojson ~error_deserializer

  let request context (request : create_upload_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_upload_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateVPCEConfiguration = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.devicefarm#LimitExceededException"
    | `ServiceAccountException _ -> "com.amazonaws.devicefarm#ServiceAccountException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ServiceAccountException" ->
          `ServiceAccountException
            (Json_deserializers.service_account_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_vpce_configuration_request) -> [])
      ~input_serializer:(fun (request : create_vpce_configuration_request) ->
        Json_serializers.create_vpce_configuration_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.CreateVPCEConfiguration" ~service
      ~output_deserializer:Json_deserializers.create_vpce_configuration_result_of_yojson
      ~error_deserializer

  let request context (request : create_vpce_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_vpce_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteDevicePool = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.devicefarm#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.devicefarm#NotFoundException"
    | `ServiceAccountException _ -> "com.amazonaws.devicefarm#ServiceAccountException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ServiceAccountException" ->
          `ServiceAccountException
            (Json_deserializers.service_account_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_device_pool_request) -> [])
      ~input_serializer:(fun (request : delete_device_pool_request) ->
        Json_serializers.delete_device_pool_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.DeleteDevicePool" ~service
      ~output_deserializer:Json_deserializers.delete_device_pool_result_of_yojson
      ~error_deserializer

  let request context (request : delete_device_pool_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_device_pool_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteInstanceProfile = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.devicefarm#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.devicefarm#NotFoundException"
    | `ServiceAccountException _ -> "com.amazonaws.devicefarm#ServiceAccountException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ServiceAccountException" ->
          `ServiceAccountException
            (Json_deserializers.service_account_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_instance_profile_request) -> [])
      ~input_serializer:(fun (request : delete_instance_profile_request) ->
        Json_serializers.delete_instance_profile_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.DeleteInstanceProfile" ~service
      ~output_deserializer:Json_deserializers.delete_instance_profile_result_of_yojson
      ~error_deserializer

  let request context (request : delete_instance_profile_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_instance_profile_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteNetworkProfile = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.devicefarm#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.devicefarm#NotFoundException"
    | `ServiceAccountException _ -> "com.amazonaws.devicefarm#ServiceAccountException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ServiceAccountException" ->
          `ServiceAccountException
            (Json_deserializers.service_account_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_network_profile_request) -> [])
      ~input_serializer:(fun (request : delete_network_profile_request) ->
        Json_serializers.delete_network_profile_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.DeleteNetworkProfile" ~service
      ~output_deserializer:Json_deserializers.delete_network_profile_result_of_yojson
      ~error_deserializer

  let request context (request : delete_network_profile_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_network_profile_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteProject = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.devicefarm#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.devicefarm#NotFoundException"
    | `ServiceAccountException _ -> "com.amazonaws.devicefarm#ServiceAccountException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ServiceAccountException" ->
          `ServiceAccountException
            (Json_deserializers.service_account_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_project_request) -> [])
      ~input_serializer:(fun (request : delete_project_request) ->
        Json_serializers.delete_project_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.DeleteProject" ~service
      ~output_deserializer:Json_deserializers.delete_project_result_of_yojson ~error_deserializer

  let request context (request : delete_project_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_project_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteRemoteAccessSession = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.devicefarm#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.devicefarm#NotFoundException"
    | `ServiceAccountException _ -> "com.amazonaws.devicefarm#ServiceAccountException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ServiceAccountException" ->
          `ServiceAccountException
            (Json_deserializers.service_account_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_remote_access_session_request) -> [])
      ~input_serializer:(fun (request : delete_remote_access_session_request) ->
        Json_serializers.delete_remote_access_session_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.DeleteRemoteAccessSession" ~service
      ~output_deserializer:Json_deserializers.delete_remote_access_session_result_of_yojson
      ~error_deserializer

  let request context (request : delete_remote_access_session_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_remote_access_session_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteRun = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.devicefarm#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.devicefarm#NotFoundException"
    | `ServiceAccountException _ -> "com.amazonaws.devicefarm#ServiceAccountException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ServiceAccountException" ->
          `ServiceAccountException
            (Json_deserializers.service_account_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_run_request) -> [])
      ~input_serializer:(fun (request : delete_run_request) ->
        Json_serializers.delete_run_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.DeleteRun" ~service
      ~output_deserializer:Json_deserializers.delete_run_result_of_yojson ~error_deserializer

  let request context (request : delete_run_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_run_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteTestGridProject = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `CannotDeleteException _ -> "com.amazonaws.devicefarm#CannotDeleteException"
    | `InternalServiceException _ -> "com.amazonaws.devicefarm#InternalServiceException"
    | `NotFoundException _ -> "com.amazonaws.devicefarm#NotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "CannotDeleteException" ->
          `CannotDeleteException (Json_deserializers.cannot_delete_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_test_grid_project_request) -> [])
      ~input_serializer:(fun (request : delete_test_grid_project_request) ->
        Json_serializers.delete_test_grid_project_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.DeleteTestGridProject" ~service
      ~output_deserializer:Json_deserializers.delete_test_grid_project_result_of_yojson
      ~error_deserializer

  let request context (request : delete_test_grid_project_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_test_grid_project_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteUpload = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.devicefarm#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.devicefarm#NotFoundException"
    | `ServiceAccountException _ -> "com.amazonaws.devicefarm#ServiceAccountException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ServiceAccountException" ->
          `ServiceAccountException
            (Json_deserializers.service_account_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_upload_request) -> [])
      ~input_serializer:(fun (request : delete_upload_request) ->
        Json_serializers.delete_upload_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.DeleteUpload" ~service
      ~output_deserializer:Json_deserializers.delete_upload_result_of_yojson ~error_deserializer

  let request context (request : delete_upload_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_upload_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteVPCEConfiguration = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `InvalidOperationException _ -> "com.amazonaws.devicefarm#InvalidOperationException"
    | `NotFoundException _ -> "com.amazonaws.devicefarm#NotFoundException"
    | `ServiceAccountException _ -> "com.amazonaws.devicefarm#ServiceAccountException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "InvalidOperationException" ->
          `InvalidOperationException
            (Json_deserializers.invalid_operation_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ServiceAccountException" ->
          `ServiceAccountException
            (Json_deserializers.service_account_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_vpce_configuration_request) -> [])
      ~input_serializer:(fun (request : delete_vpce_configuration_request) ->
        Json_serializers.delete_vpce_configuration_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.DeleteVPCEConfiguration" ~service
      ~output_deserializer:Json_deserializers.delete_vpce_configuration_result_of_yojson
      ~error_deserializer

  let request context (request : delete_vpce_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_vpce_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetAccountSettings = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.devicefarm#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.devicefarm#NotFoundException"
    | `ServiceAccountException _ -> "com.amazonaws.devicefarm#ServiceAccountException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ServiceAccountException" ->
          `ServiceAccountException
            (Json_deserializers.service_account_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_account_settings_request) -> [])
      ~input_serializer:(fun (request : get_account_settings_request) ->
        Json_serializers.get_account_settings_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.GetAccountSettings" ~service
      ~output_deserializer:Json_deserializers.get_account_settings_result_of_yojson
      ~error_deserializer

  let request context (request : get_account_settings_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_account_settings_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetDevice = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.devicefarm#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.devicefarm#NotFoundException"
    | `ServiceAccountException _ -> "com.amazonaws.devicefarm#ServiceAccountException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ServiceAccountException" ->
          `ServiceAccountException
            (Json_deserializers.service_account_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_device_request) -> [])
      ~input_serializer:(fun (request : get_device_request) ->
        Json_serializers.get_device_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.GetDevice" ~service
      ~output_deserializer:Json_deserializers.get_device_result_of_yojson ~error_deserializer

  let request context (request : get_device_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_device_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetDeviceInstance = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.devicefarm#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.devicefarm#NotFoundException"
    | `ServiceAccountException _ -> "com.amazonaws.devicefarm#ServiceAccountException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ServiceAccountException" ->
          `ServiceAccountException
            (Json_deserializers.service_account_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_device_instance_request) -> [])
      ~input_serializer:(fun (request : get_device_instance_request) ->
        Json_serializers.get_device_instance_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.GetDeviceInstance" ~service
      ~output_deserializer:Json_deserializers.get_device_instance_result_of_yojson
      ~error_deserializer

  let request context (request : get_device_instance_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_device_instance_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetDevicePool = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.devicefarm#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.devicefarm#NotFoundException"
    | `ServiceAccountException _ -> "com.amazonaws.devicefarm#ServiceAccountException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ServiceAccountException" ->
          `ServiceAccountException
            (Json_deserializers.service_account_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_device_pool_request) -> [])
      ~input_serializer:(fun (request : get_device_pool_request) ->
        Json_serializers.get_device_pool_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.GetDevicePool" ~service
      ~output_deserializer:Json_deserializers.get_device_pool_result_of_yojson ~error_deserializer

  let request context (request : get_device_pool_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_device_pool_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetDevicePoolCompatibility = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.devicefarm#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.devicefarm#NotFoundException"
    | `ServiceAccountException _ -> "com.amazonaws.devicefarm#ServiceAccountException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ServiceAccountException" ->
          `ServiceAccountException
            (Json_deserializers.service_account_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_device_pool_compatibility_request) -> [])
      ~input_serializer:(fun (request : get_device_pool_compatibility_request) ->
        Json_serializers.get_device_pool_compatibility_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.GetDevicePoolCompatibility" ~service
      ~output_deserializer:Json_deserializers.get_device_pool_compatibility_result_of_yojson
      ~error_deserializer

  let request context (request : get_device_pool_compatibility_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_device_pool_compatibility_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetInstanceProfile = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.devicefarm#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.devicefarm#NotFoundException"
    | `ServiceAccountException _ -> "com.amazonaws.devicefarm#ServiceAccountException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ServiceAccountException" ->
          `ServiceAccountException
            (Json_deserializers.service_account_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_instance_profile_request) -> [])
      ~input_serializer:(fun (request : get_instance_profile_request) ->
        Json_serializers.get_instance_profile_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.GetInstanceProfile" ~service
      ~output_deserializer:Json_deserializers.get_instance_profile_result_of_yojson
      ~error_deserializer

  let request context (request : get_instance_profile_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_instance_profile_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetJob = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.devicefarm#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.devicefarm#NotFoundException"
    | `ServiceAccountException _ -> "com.amazonaws.devicefarm#ServiceAccountException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ServiceAccountException" ->
          `ServiceAccountException
            (Json_deserializers.service_account_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_job_request) -> [])
      ~input_serializer:(fun (request : get_job_request) ->
        Json_serializers.get_job_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.GetJob" ~service
      ~output_deserializer:Json_deserializers.get_job_result_of_yojson ~error_deserializer

  let request context (request : get_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetNetworkProfile = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.devicefarm#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.devicefarm#NotFoundException"
    | `ServiceAccountException _ -> "com.amazonaws.devicefarm#ServiceAccountException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ServiceAccountException" ->
          `ServiceAccountException
            (Json_deserializers.service_account_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_network_profile_request) -> [])
      ~input_serializer:(fun (request : get_network_profile_request) ->
        Json_serializers.get_network_profile_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.GetNetworkProfile" ~service
      ~output_deserializer:Json_deserializers.get_network_profile_result_of_yojson
      ~error_deserializer

  let request context (request : get_network_profile_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_network_profile_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetOfferingStatus = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.devicefarm#LimitExceededException"
    | `NotEligibleException _ -> "com.amazonaws.devicefarm#NotEligibleException"
    | `NotFoundException _ -> "com.amazonaws.devicefarm#NotFoundException"
    | `ServiceAccountException _ -> "com.amazonaws.devicefarm#ServiceAccountException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotEligibleException" ->
          `NotEligibleException (Json_deserializers.not_eligible_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ServiceAccountException" ->
          `ServiceAccountException
            (Json_deserializers.service_account_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_offering_status_request) -> [])
      ~input_serializer:(fun (request : get_offering_status_request) ->
        Json_serializers.get_offering_status_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.GetOfferingStatus" ~service
      ~output_deserializer:Json_deserializers.get_offering_status_result_of_yojson
      ~error_deserializer

  let request context (request : get_offering_status_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_offering_status_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_offering_status_request) (output : get_offering_status_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { next_token = Some token });
    }

  let pages context (input : get_offering_status_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module GetProject = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.devicefarm#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.devicefarm#NotFoundException"
    | `ServiceAccountException _ -> "com.amazonaws.devicefarm#ServiceAccountException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ServiceAccountException" ->
          `ServiceAccountException
            (Json_deserializers.service_account_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_project_request) -> [])
      ~input_serializer:(fun (request : get_project_request) ->
        Json_serializers.get_project_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.GetProject" ~service
      ~output_deserializer:Json_deserializers.get_project_result_of_yojson ~error_deserializer

  let request context (request : get_project_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_project_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetRemoteAccessSession = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.devicefarm#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.devicefarm#NotFoundException"
    | `ServiceAccountException _ -> "com.amazonaws.devicefarm#ServiceAccountException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ServiceAccountException" ->
          `ServiceAccountException
            (Json_deserializers.service_account_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_remote_access_session_request) -> [])
      ~input_serializer:(fun (request : get_remote_access_session_request) ->
        Json_serializers.get_remote_access_session_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.GetRemoteAccessSession" ~service
      ~output_deserializer:Json_deserializers.get_remote_access_session_result_of_yojson
      ~error_deserializer

  let request context (request : get_remote_access_session_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_remote_access_session_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetRun = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.devicefarm#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.devicefarm#NotFoundException"
    | `ServiceAccountException _ -> "com.amazonaws.devicefarm#ServiceAccountException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ServiceAccountException" ->
          `ServiceAccountException
            (Json_deserializers.service_account_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_run_request) -> [])
      ~input_serializer:(fun (request : get_run_request) ->
        Json_serializers.get_run_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.GetRun" ~service
      ~output_deserializer:Json_deserializers.get_run_result_of_yojson ~error_deserializer

  let request context (request : get_run_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_run_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetSuite = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.devicefarm#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.devicefarm#NotFoundException"
    | `ServiceAccountException _ -> "com.amazonaws.devicefarm#ServiceAccountException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ServiceAccountException" ->
          `ServiceAccountException
            (Json_deserializers.service_account_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_suite_request) -> [])
      ~input_serializer:(fun (request : get_suite_request) ->
        Json_serializers.get_suite_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.GetSuite" ~service
      ~output_deserializer:Json_deserializers.get_suite_result_of_yojson ~error_deserializer

  let request context (request : get_suite_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_suite_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetTest = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.devicefarm#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.devicefarm#NotFoundException"
    | `ServiceAccountException _ -> "com.amazonaws.devicefarm#ServiceAccountException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ServiceAccountException" ->
          `ServiceAccountException
            (Json_deserializers.service_account_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_test_request) -> [])
      ~input_serializer:(fun (request : get_test_request) ->
        Json_serializers.get_test_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.GetTest" ~service
      ~output_deserializer:Json_deserializers.get_test_result_of_yojson ~error_deserializer

  let request context (request : get_test_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_test_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetTestGridProject = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `InternalServiceException _ -> "com.amazonaws.devicefarm#InternalServiceException"
    | `NotFoundException _ -> "com.amazonaws.devicefarm#NotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_test_grid_project_request) -> [])
      ~input_serializer:(fun (request : get_test_grid_project_request) ->
        Json_serializers.get_test_grid_project_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.GetTestGridProject" ~service
      ~output_deserializer:Json_deserializers.get_test_grid_project_result_of_yojson
      ~error_deserializer

  let request context (request : get_test_grid_project_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_test_grid_project_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetTestGridSession = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `InternalServiceException _ -> "com.amazonaws.devicefarm#InternalServiceException"
    | `NotFoundException _ -> "com.amazonaws.devicefarm#NotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_test_grid_session_request) -> [])
      ~input_serializer:(fun (request : get_test_grid_session_request) ->
        Json_serializers.get_test_grid_session_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.GetTestGridSession" ~service
      ~output_deserializer:Json_deserializers.get_test_grid_session_result_of_yojson
      ~error_deserializer

  let request context (request : get_test_grid_session_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_test_grid_session_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetUpload = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.devicefarm#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.devicefarm#NotFoundException"
    | `ServiceAccountException _ -> "com.amazonaws.devicefarm#ServiceAccountException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ServiceAccountException" ->
          `ServiceAccountException
            (Json_deserializers.service_account_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_upload_request) -> [])
      ~input_serializer:(fun (request : get_upload_request) ->
        Json_serializers.get_upload_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.GetUpload" ~service
      ~output_deserializer:Json_deserializers.get_upload_result_of_yojson ~error_deserializer

  let request context (request : get_upload_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_upload_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetVPCEConfiguration = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `NotFoundException _ -> "com.amazonaws.devicefarm#NotFoundException"
    | `ServiceAccountException _ -> "com.amazonaws.devicefarm#ServiceAccountException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ServiceAccountException" ->
          `ServiceAccountException
            (Json_deserializers.service_account_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_vpce_configuration_request) -> [])
      ~input_serializer:(fun (request : get_vpce_configuration_request) ->
        Json_serializers.get_vpce_configuration_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.GetVPCEConfiguration" ~service
      ~output_deserializer:Json_deserializers.get_vpce_configuration_result_of_yojson
      ~error_deserializer

  let request context (request : get_vpce_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_vpce_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module InstallToRemoteAccessSession = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.devicefarm#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.devicefarm#NotFoundException"
    | `ServiceAccountException _ -> "com.amazonaws.devicefarm#ServiceAccountException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ServiceAccountException" ->
          `ServiceAccountException
            (Json_deserializers.service_account_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : install_to_remote_access_session_request) -> [])
      ~input_serializer:(fun (request : install_to_remote_access_session_request) ->
        Json_serializers.install_to_remote_access_session_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.InstallToRemoteAccessSession" ~service
      ~output_deserializer:Json_deserializers.install_to_remote_access_session_result_of_yojson
      ~error_deserializer

  let request context (request : install_to_remote_access_session_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : install_to_remote_access_session_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListArtifacts = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.devicefarm#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.devicefarm#NotFoundException"
    | `ServiceAccountException _ -> "com.amazonaws.devicefarm#ServiceAccountException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ServiceAccountException" ->
          `ServiceAccountException
            (Json_deserializers.service_account_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_artifacts_request) -> [])
      ~input_serializer:(fun (request : list_artifacts_request) ->
        Json_serializers.list_artifacts_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.ListArtifacts" ~service
      ~output_deserializer:Json_deserializers.list_artifacts_result_of_yojson ~error_deserializer

  let request context (request : list_artifacts_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_artifacts_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_artifacts_request) (output : list_artifacts_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_artifacts_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_artifacts_result) =
    match output.artifacts with Some items -> items | None -> []
end

module ListDeviceInstances = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.devicefarm#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.devicefarm#NotFoundException"
    | `ServiceAccountException _ -> "com.amazonaws.devicefarm#ServiceAccountException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ServiceAccountException" ->
          `ServiceAccountException
            (Json_deserializers.service_account_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_device_instances_request) -> [])
      ~input_serializer:(fun (request : list_device_instances_request) ->
        Json_serializers.list_device_instances_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.ListDeviceInstances" ~service
      ~output_deserializer:Json_deserializers.list_device_instances_result_of_yojson
      ~error_deserializer

  let request context (request : list_device_instances_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_device_instances_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListDevicePools = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.devicefarm#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.devicefarm#NotFoundException"
    | `ServiceAccountException _ -> "com.amazonaws.devicefarm#ServiceAccountException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ServiceAccountException" ->
          `ServiceAccountException
            (Json_deserializers.service_account_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_device_pools_request) -> [])
      ~input_serializer:(fun (request : list_device_pools_request) ->
        Json_serializers.list_device_pools_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.ListDevicePools" ~service
      ~output_deserializer:Json_deserializers.list_device_pools_result_of_yojson ~error_deserializer

  let request context (request : list_device_pools_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_device_pools_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_device_pools_request) (output : list_device_pools_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_device_pools_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_device_pools_result) =
    match output.device_pools with Some items -> items | None -> []
end

module ListDevices = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.devicefarm#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.devicefarm#NotFoundException"
    | `ServiceAccountException _ -> "com.amazonaws.devicefarm#ServiceAccountException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ServiceAccountException" ->
          `ServiceAccountException
            (Json_deserializers.service_account_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_devices_request) -> [])
      ~input_serializer:(fun (request : list_devices_request) ->
        Json_serializers.list_devices_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.ListDevices" ~service
      ~output_deserializer:Json_deserializers.list_devices_result_of_yojson ~error_deserializer

  let request context (request : list_devices_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_devices_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_devices_request) (output : list_devices_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_devices_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_devices_result) =
    match output.devices with Some items -> items | None -> []
end

module ListInstanceProfiles = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.devicefarm#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.devicefarm#NotFoundException"
    | `ServiceAccountException _ -> "com.amazonaws.devicefarm#ServiceAccountException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ServiceAccountException" ->
          `ServiceAccountException
            (Json_deserializers.service_account_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_instance_profiles_request) -> [])
      ~input_serializer:(fun (request : list_instance_profiles_request) ->
        Json_serializers.list_instance_profiles_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.ListInstanceProfiles" ~service
      ~output_deserializer:Json_deserializers.list_instance_profiles_result_of_yojson
      ~error_deserializer

  let request context (request : list_instance_profiles_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_instance_profiles_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListJobs = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.devicefarm#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.devicefarm#NotFoundException"
    | `ServiceAccountException _ -> "com.amazonaws.devicefarm#ServiceAccountException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ServiceAccountException" ->
          `ServiceAccountException
            (Json_deserializers.service_account_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_jobs_request) -> [])
      ~input_serializer:(fun (request : list_jobs_request) ->
        Json_serializers.list_jobs_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.ListJobs" ~service
      ~output_deserializer:Json_deserializers.list_jobs_result_of_yojson ~error_deserializer

  let request context (request : list_jobs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_jobs_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_jobs_request) (output : list_jobs_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_jobs_request) = Smaws_Lib.Direct.pages context paginator input
  let items (output : list_jobs_result) = match output.jobs with Some items -> items | None -> []
end

module ListNetworkProfiles = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.devicefarm#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.devicefarm#NotFoundException"
    | `ServiceAccountException _ -> "com.amazonaws.devicefarm#ServiceAccountException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ServiceAccountException" ->
          `ServiceAccountException
            (Json_deserializers.service_account_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_network_profiles_request) -> [])
      ~input_serializer:(fun (request : list_network_profiles_request) ->
        Json_serializers.list_network_profiles_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.ListNetworkProfiles" ~service
      ~output_deserializer:Json_deserializers.list_network_profiles_result_of_yojson
      ~error_deserializer

  let request context (request : list_network_profiles_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_network_profiles_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListOfferingPromotions = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.devicefarm#LimitExceededException"
    | `NotEligibleException _ -> "com.amazonaws.devicefarm#NotEligibleException"
    | `NotFoundException _ -> "com.amazonaws.devicefarm#NotFoundException"
    | `ServiceAccountException _ -> "com.amazonaws.devicefarm#ServiceAccountException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotEligibleException" ->
          `NotEligibleException (Json_deserializers.not_eligible_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ServiceAccountException" ->
          `ServiceAccountException
            (Json_deserializers.service_account_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_offering_promotions_request) -> [])
      ~input_serializer:(fun (request : list_offering_promotions_request) ->
        Json_serializers.list_offering_promotions_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.ListOfferingPromotions" ~service
      ~output_deserializer:Json_deserializers.list_offering_promotions_result_of_yojson
      ~error_deserializer

  let request context (request : list_offering_promotions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_offering_promotions_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListOfferingTransactions = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.devicefarm#LimitExceededException"
    | `NotEligibleException _ -> "com.amazonaws.devicefarm#NotEligibleException"
    | `NotFoundException _ -> "com.amazonaws.devicefarm#NotFoundException"
    | `ServiceAccountException _ -> "com.amazonaws.devicefarm#ServiceAccountException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotEligibleException" ->
          `NotEligibleException (Json_deserializers.not_eligible_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ServiceAccountException" ->
          `ServiceAccountException
            (Json_deserializers.service_account_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_offering_transactions_request) -> [])
      ~input_serializer:(fun (request : list_offering_transactions_request) ->
        Json_serializers.list_offering_transactions_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.ListOfferingTransactions" ~service
      ~output_deserializer:Json_deserializers.list_offering_transactions_result_of_yojson
      ~error_deserializer

  let request context (request : list_offering_transactions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_offering_transactions_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_offering_transactions_request)
          (output : list_offering_transactions_result)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { next_token = Some token });
    }

  let pages context (input : list_offering_transactions_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_offering_transactions_result) =
    match output.offering_transactions with Some items -> items | None -> []
end

module ListOfferings = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.devicefarm#LimitExceededException"
    | `NotEligibleException _ -> "com.amazonaws.devicefarm#NotEligibleException"
    | `NotFoundException _ -> "com.amazonaws.devicefarm#NotFoundException"
    | `ServiceAccountException _ -> "com.amazonaws.devicefarm#ServiceAccountException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotEligibleException" ->
          `NotEligibleException (Json_deserializers.not_eligible_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ServiceAccountException" ->
          `ServiceAccountException
            (Json_deserializers.service_account_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_offerings_request) -> [])
      ~input_serializer:(fun (request : list_offerings_request) ->
        Json_serializers.list_offerings_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.ListOfferings" ~service
      ~output_deserializer:Json_deserializers.list_offerings_result_of_yojson ~error_deserializer

  let request context (request : list_offerings_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_offerings_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_offerings_request) (output : list_offerings_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { next_token = Some token });
    }

  let pages context (input : list_offerings_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_offerings_result) =
    match output.offerings with Some items -> items | None -> []
end

module ListProjects = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.devicefarm#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.devicefarm#NotFoundException"
    | `ServiceAccountException _ -> "com.amazonaws.devicefarm#ServiceAccountException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ServiceAccountException" ->
          `ServiceAccountException
            (Json_deserializers.service_account_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_projects_request) -> [])
      ~input_serializer:(fun (request : list_projects_request) ->
        Json_serializers.list_projects_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.ListProjects" ~service
      ~output_deserializer:Json_deserializers.list_projects_result_of_yojson ~error_deserializer

  let request context (request : list_projects_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_projects_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_projects_request) (output : list_projects_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_projects_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_projects_result) =
    match output.projects with Some items -> items | None -> []
end

module ListRemoteAccessSessions = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.devicefarm#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.devicefarm#NotFoundException"
    | `ServiceAccountException _ -> "com.amazonaws.devicefarm#ServiceAccountException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ServiceAccountException" ->
          `ServiceAccountException
            (Json_deserializers.service_account_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_remote_access_sessions_request) -> [])
      ~input_serializer:(fun (request : list_remote_access_sessions_request) ->
        Json_serializers.list_remote_access_sessions_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.ListRemoteAccessSessions" ~service
      ~output_deserializer:Json_deserializers.list_remote_access_sessions_result_of_yojson
      ~error_deserializer

  let request context (request : list_remote_access_sessions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_remote_access_sessions_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListRuns = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.devicefarm#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.devicefarm#NotFoundException"
    | `ServiceAccountException _ -> "com.amazonaws.devicefarm#ServiceAccountException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ServiceAccountException" ->
          `ServiceAccountException
            (Json_deserializers.service_account_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_runs_request) -> [])
      ~input_serializer:(fun (request : list_runs_request) ->
        Json_serializers.list_runs_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.ListRuns" ~service
      ~output_deserializer:Json_deserializers.list_runs_result_of_yojson ~error_deserializer

  let request context (request : list_runs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_runs_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_runs_request) (output : list_runs_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_runs_request) = Smaws_Lib.Direct.pages context paginator input
  let items (output : list_runs_result) = match output.runs with Some items -> items | None -> []
end

module ListSamples = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.devicefarm#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.devicefarm#NotFoundException"
    | `ServiceAccountException _ -> "com.amazonaws.devicefarm#ServiceAccountException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ServiceAccountException" ->
          `ServiceAccountException
            (Json_deserializers.service_account_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_samples_request) -> [])
      ~input_serializer:(fun (request : list_samples_request) ->
        Json_serializers.list_samples_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.ListSamples" ~service
      ~output_deserializer:Json_deserializers.list_samples_result_of_yojson ~error_deserializer

  let request context (request : list_samples_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_samples_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_samples_request) (output : list_samples_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_samples_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_samples_result) =
    match output.samples with Some items -> items | None -> []
end

module ListSuites = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.devicefarm#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.devicefarm#NotFoundException"
    | `ServiceAccountException _ -> "com.amazonaws.devicefarm#ServiceAccountException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ServiceAccountException" ->
          `ServiceAccountException
            (Json_deserializers.service_account_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_suites_request) -> [])
      ~input_serializer:(fun (request : list_suites_request) ->
        Json_serializers.list_suites_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.ListSuites" ~service
      ~output_deserializer:Json_deserializers.list_suites_result_of_yojson ~error_deserializer

  let request context (request : list_suites_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_suites_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_suites_request) (output : list_suites_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_suites_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_suites_result) =
    match output.suites with Some items -> items | None -> []
end

module ListTagsForResource = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `NotFoundException _ -> "com.amazonaws.devicefarm#NotFoundException"
    | `TagOperationException _ -> "com.amazonaws.devicefarm#TagOperationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "TagOperationException" ->
          `TagOperationException (Json_deserializers.tag_operation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_tags_for_resource_request) -> [])
      ~input_serializer:(fun (request : list_tags_for_resource_request) ->
        Json_serializers.list_tags_for_resource_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_response_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListTestGridProjects = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `InternalServiceException _ -> "com.amazonaws.devicefarm#InternalServiceException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_test_grid_projects_request) -> [])
      ~input_serializer:(fun (request : list_test_grid_projects_request) ->
        Json_serializers.list_test_grid_projects_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.ListTestGridProjects" ~service
      ~output_deserializer:Json_deserializers.list_test_grid_projects_result_of_yojson
      ~error_deserializer

  let request context (request : list_test_grid_projects_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_test_grid_projects_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_test_grid_projects_request) (output : list_test_grid_projects_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_test_grid_projects_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListTestGridSessionActions = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `InternalServiceException _ -> "com.amazonaws.devicefarm#InternalServiceException"
    | `NotFoundException _ -> "com.amazonaws.devicefarm#NotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_test_grid_session_actions_request) -> [])
      ~input_serializer:(fun (request : list_test_grid_session_actions_request) ->
        Json_serializers.list_test_grid_session_actions_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.ListTestGridSessionActions" ~service
      ~output_deserializer:Json_deserializers.list_test_grid_session_actions_result_of_yojson
      ~error_deserializer

  let request context (request : list_test_grid_session_actions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_test_grid_session_actions_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_test_grid_session_actions_request)
          (output : list_test_grid_session_actions_result)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_test_grid_session_actions_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListTestGridSessionArtifacts = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `InternalServiceException _ -> "com.amazonaws.devicefarm#InternalServiceException"
    | `NotFoundException _ -> "com.amazonaws.devicefarm#NotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_test_grid_session_artifacts_request) -> [])
      ~input_serializer:(fun (request : list_test_grid_session_artifacts_request) ->
        Json_serializers.list_test_grid_session_artifacts_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.ListTestGridSessionArtifacts" ~service
      ~output_deserializer:Json_deserializers.list_test_grid_session_artifacts_result_of_yojson
      ~error_deserializer

  let request context (request : list_test_grid_session_artifacts_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_test_grid_session_artifacts_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_test_grid_session_artifacts_request)
          (output : list_test_grid_session_artifacts_result)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_test_grid_session_artifacts_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListTestGridSessions = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `InternalServiceException _ -> "com.amazonaws.devicefarm#InternalServiceException"
    | `NotFoundException _ -> "com.amazonaws.devicefarm#NotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_test_grid_sessions_request) -> [])
      ~input_serializer:(fun (request : list_test_grid_sessions_request) ->
        Json_serializers.list_test_grid_sessions_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.ListTestGridSessions" ~service
      ~output_deserializer:Json_deserializers.list_test_grid_sessions_result_of_yojson
      ~error_deserializer

  let request context (request : list_test_grid_sessions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_test_grid_sessions_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_test_grid_sessions_request) (output : list_test_grid_sessions_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_test_grid_sessions_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListTests = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.devicefarm#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.devicefarm#NotFoundException"
    | `ServiceAccountException _ -> "com.amazonaws.devicefarm#ServiceAccountException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ServiceAccountException" ->
          `ServiceAccountException
            (Json_deserializers.service_account_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_tests_request) -> [])
      ~input_serializer:(fun (request : list_tests_request) ->
        Json_serializers.list_tests_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.ListTests" ~service
      ~output_deserializer:Json_deserializers.list_tests_result_of_yojson ~error_deserializer

  let request context (request : list_tests_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tests_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_tests_request) (output : list_tests_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_tests_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_tests_result) =
    match output.tests with Some items -> items | None -> []
end

module ListUniqueProblems = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.devicefarm#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.devicefarm#NotFoundException"
    | `ServiceAccountException _ -> "com.amazonaws.devicefarm#ServiceAccountException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ServiceAccountException" ->
          `ServiceAccountException
            (Json_deserializers.service_account_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_unique_problems_request) -> [])
      ~input_serializer:(fun (request : list_unique_problems_request) ->
        Json_serializers.list_unique_problems_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.ListUniqueProblems" ~service
      ~output_deserializer:Json_deserializers.list_unique_problems_result_of_yojson
      ~error_deserializer

  let request context (request : list_unique_problems_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_unique_problems_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_unique_problems_request) (output : list_unique_problems_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_unique_problems_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_unique_problems_result) =
    match output.unique_problems with Some items -> items | None -> []
end

module ListUploads = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.devicefarm#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.devicefarm#NotFoundException"
    | `ServiceAccountException _ -> "com.amazonaws.devicefarm#ServiceAccountException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ServiceAccountException" ->
          `ServiceAccountException
            (Json_deserializers.service_account_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_uploads_request) -> [])
      ~input_serializer:(fun (request : list_uploads_request) ->
        Json_serializers.list_uploads_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.ListUploads" ~service
      ~output_deserializer:Json_deserializers.list_uploads_result_of_yojson ~error_deserializer

  let request context (request : list_uploads_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_uploads_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_uploads_request) (output : list_uploads_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_uploads_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_uploads_result) =
    match output.uploads with Some items -> items | None -> []
end

module ListVPCEConfigurations = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `ServiceAccountException _ -> "com.amazonaws.devicefarm#ServiceAccountException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "ServiceAccountException" ->
          `ServiceAccountException
            (Json_deserializers.service_account_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_vpce_configurations_request) -> [])
      ~input_serializer:(fun (request : list_vpce_configurations_request) ->
        Json_serializers.list_vpce_configurations_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.ListVPCEConfigurations" ~service
      ~output_deserializer:Json_deserializers.list_vpce_configurations_result_of_yojson
      ~error_deserializer

  let request context (request : list_vpce_configurations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_vpce_configurations_request) =
    Smaws_Lib.Direct.call context operation request
end

module PurchaseOffering = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.devicefarm#LimitExceededException"
    | `NotEligibleException _ -> "com.amazonaws.devicefarm#NotEligibleException"
    | `NotFoundException _ -> "com.amazonaws.devicefarm#NotFoundException"
    | `ServiceAccountException _ -> "com.amazonaws.devicefarm#ServiceAccountException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotEligibleException" ->
          `NotEligibleException (Json_deserializers.not_eligible_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ServiceAccountException" ->
          `ServiceAccountException
            (Json_deserializers.service_account_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : purchase_offering_request) -> [])
      ~input_serializer:(fun (request : purchase_offering_request) ->
        Json_serializers.purchase_offering_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.PurchaseOffering" ~service
      ~output_deserializer:Json_deserializers.purchase_offering_result_of_yojson ~error_deserializer

  let request context (request : purchase_offering_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : purchase_offering_request) =
    Smaws_Lib.Direct.call context operation request
end

module RenewOffering = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.devicefarm#LimitExceededException"
    | `NotEligibleException _ -> "com.amazonaws.devicefarm#NotEligibleException"
    | `NotFoundException _ -> "com.amazonaws.devicefarm#NotFoundException"
    | `ServiceAccountException _ -> "com.amazonaws.devicefarm#ServiceAccountException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotEligibleException" ->
          `NotEligibleException (Json_deserializers.not_eligible_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ServiceAccountException" ->
          `ServiceAccountException
            (Json_deserializers.service_account_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : renew_offering_request) -> [])
      ~input_serializer:(fun (request : renew_offering_request) ->
        Json_serializers.renew_offering_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.RenewOffering" ~service
      ~output_deserializer:Json_deserializers.renew_offering_result_of_yojson ~error_deserializer

  let request context (request : renew_offering_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : renew_offering_request) =
    Smaws_Lib.Direct.call context operation request
end

module ScheduleRun = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `IdempotencyException _ -> "com.amazonaws.devicefarm#IdempotencyException"
    | `LimitExceededException _ -> "com.amazonaws.devicefarm#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.devicefarm#NotFoundException"
    | `ServiceAccountException _ -> "com.amazonaws.devicefarm#ServiceAccountException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "IdempotencyException" ->
          `IdempotencyException (Json_deserializers.idempotency_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ServiceAccountException" ->
          `ServiceAccountException
            (Json_deserializers.service_account_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : schedule_run_request) -> [])
      ~input_serializer:(fun (request : schedule_run_request) ->
        Json_serializers.schedule_run_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.ScheduleRun" ~service
      ~output_deserializer:Json_deserializers.schedule_run_result_of_yojson ~error_deserializer

  let request context (request : schedule_run_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : schedule_run_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopJob = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.devicefarm#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.devicefarm#NotFoundException"
    | `ServiceAccountException _ -> "com.amazonaws.devicefarm#ServiceAccountException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ServiceAccountException" ->
          `ServiceAccountException
            (Json_deserializers.service_account_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_job_request) -> [])
      ~input_serializer:(fun (request : stop_job_request) ->
        Json_serializers.stop_job_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.StopJob" ~service
      ~output_deserializer:Json_deserializers.stop_job_result_of_yojson ~error_deserializer

  let request context (request : stop_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopRemoteAccessSession = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.devicefarm#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.devicefarm#NotFoundException"
    | `ServiceAccountException _ -> "com.amazonaws.devicefarm#ServiceAccountException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ServiceAccountException" ->
          `ServiceAccountException
            (Json_deserializers.service_account_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_remote_access_session_request) -> [])
      ~input_serializer:(fun (request : stop_remote_access_session_request) ->
        Json_serializers.stop_remote_access_session_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.StopRemoteAccessSession" ~service
      ~output_deserializer:Json_deserializers.stop_remote_access_session_result_of_yojson
      ~error_deserializer

  let request context (request : stop_remote_access_session_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_remote_access_session_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopRun = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.devicefarm#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.devicefarm#NotFoundException"
    | `ServiceAccountException _ -> "com.amazonaws.devicefarm#ServiceAccountException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ServiceAccountException" ->
          `ServiceAccountException
            (Json_deserializers.service_account_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_run_request) -> [])
      ~input_serializer:(fun (request : stop_run_request) ->
        Json_serializers.stop_run_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.StopRun" ~service
      ~output_deserializer:Json_deserializers.stop_run_result_of_yojson ~error_deserializer

  let request context (request : stop_run_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_run_request) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `NotFoundException _ -> "com.amazonaws.devicefarm#NotFoundException"
    | `TagOperationException _ -> "com.amazonaws.devicefarm#TagOperationException"
    | `TagPolicyException _ -> "com.amazonaws.devicefarm#TagPolicyException"
    | `TooManyTagsException _ -> "com.amazonaws.devicefarm#TooManyTagsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "TagOperationException" ->
          `TagOperationException (Json_deserializers.tag_operation_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : tag_resource_request) -> [])
      ~input_serializer:(fun (request : tag_resource_request) ->
        Json_serializers.tag_resource_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.TagResource" ~service
      ~output_deserializer:Json_deserializers.tag_resource_response_of_yojson ~error_deserializer

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `NotFoundException _ -> "com.amazonaws.devicefarm#NotFoundException"
    | `TagOperationException _ -> "com.amazonaws.devicefarm#TagOperationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "TagOperationException" ->
          `TagOperationException (Json_deserializers.tag_operation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : untag_resource_request) -> [])
      ~input_serializer:(fun (request : untag_resource_request) ->
        Json_serializers.untag_resource_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.UntagResource" ~service
      ~output_deserializer:Json_deserializers.untag_resource_response_of_yojson ~error_deserializer

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateDeviceInstance = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.devicefarm#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.devicefarm#NotFoundException"
    | `ServiceAccountException _ -> "com.amazonaws.devicefarm#ServiceAccountException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ServiceAccountException" ->
          `ServiceAccountException
            (Json_deserializers.service_account_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_device_instance_request) -> [])
      ~input_serializer:(fun (request : update_device_instance_request) ->
        Json_serializers.update_device_instance_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.UpdateDeviceInstance" ~service
      ~output_deserializer:Json_deserializers.update_device_instance_result_of_yojson
      ~error_deserializer

  let request context (request : update_device_instance_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_device_instance_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateDevicePool = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.devicefarm#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.devicefarm#NotFoundException"
    | `ServiceAccountException _ -> "com.amazonaws.devicefarm#ServiceAccountException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ServiceAccountException" ->
          `ServiceAccountException
            (Json_deserializers.service_account_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_device_pool_request) -> [])
      ~input_serializer:(fun (request : update_device_pool_request) ->
        Json_serializers.update_device_pool_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.UpdateDevicePool" ~service
      ~output_deserializer:Json_deserializers.update_device_pool_result_of_yojson
      ~error_deserializer

  let request context (request : update_device_pool_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_device_pool_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateInstanceProfile = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.devicefarm#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.devicefarm#NotFoundException"
    | `ServiceAccountException _ -> "com.amazonaws.devicefarm#ServiceAccountException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ServiceAccountException" ->
          `ServiceAccountException
            (Json_deserializers.service_account_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_instance_profile_request) -> [])
      ~input_serializer:(fun (request : update_instance_profile_request) ->
        Json_serializers.update_instance_profile_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.UpdateInstanceProfile" ~service
      ~output_deserializer:Json_deserializers.update_instance_profile_result_of_yojson
      ~error_deserializer

  let request context (request : update_instance_profile_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_instance_profile_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateNetworkProfile = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.devicefarm#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.devicefarm#NotFoundException"
    | `ServiceAccountException _ -> "com.amazonaws.devicefarm#ServiceAccountException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ServiceAccountException" ->
          `ServiceAccountException
            (Json_deserializers.service_account_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_network_profile_request) -> [])
      ~input_serializer:(fun (request : update_network_profile_request) ->
        Json_serializers.update_network_profile_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.UpdateNetworkProfile" ~service
      ~output_deserializer:Json_deserializers.update_network_profile_result_of_yojson
      ~error_deserializer

  let request context (request : update_network_profile_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_network_profile_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateProject = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.devicefarm#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.devicefarm#NotFoundException"
    | `ServiceAccountException _ -> "com.amazonaws.devicefarm#ServiceAccountException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ServiceAccountException" ->
          `ServiceAccountException
            (Json_deserializers.service_account_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_project_request) -> [])
      ~input_serializer:(fun (request : update_project_request) ->
        Json_serializers.update_project_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.UpdateProject" ~service
      ~output_deserializer:Json_deserializers.update_project_result_of_yojson ~error_deserializer

  let request context (request : update_project_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_project_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateTestGridProject = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `InternalServiceException _ -> "com.amazonaws.devicefarm#InternalServiceException"
    | `LimitExceededException _ -> "com.amazonaws.devicefarm#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.devicefarm#NotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_test_grid_project_request) -> [])
      ~input_serializer:(fun (request : update_test_grid_project_request) ->
        Json_serializers.update_test_grid_project_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.UpdateTestGridProject" ~service
      ~output_deserializer:Json_deserializers.update_test_grid_project_result_of_yojson
      ~error_deserializer

  let request context (request : update_test_grid_project_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_test_grid_project_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateUpload = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.devicefarm#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.devicefarm#NotFoundException"
    | `ServiceAccountException _ -> "com.amazonaws.devicefarm#ServiceAccountException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ServiceAccountException" ->
          `ServiceAccountException
            (Json_deserializers.service_account_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_upload_request) -> [])
      ~input_serializer:(fun (request : update_upload_request) ->
        Json_serializers.update_upload_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.UpdateUpload" ~service
      ~output_deserializer:Json_deserializers.update_upload_result_of_yojson ~error_deserializer

  let request context (request : update_upload_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_upload_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateVPCEConfiguration = struct
  let error_to_string = function
    | `ArgumentException _ -> "com.amazonaws.devicefarm#ArgumentException"
    | `InvalidOperationException _ -> "com.amazonaws.devicefarm#InvalidOperationException"
    | `NotFoundException _ -> "com.amazonaws.devicefarm#NotFoundException"
    | `ServiceAccountException _ -> "com.amazonaws.devicefarm#ServiceAccountException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArgumentException" ->
          `ArgumentException (Json_deserializers.argument_exception_of_yojson tree path)
      | _, "InvalidOperationException" ->
          `InvalidOperationException
            (Json_deserializers.invalid_operation_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ServiceAccountException" ->
          `ServiceAccountException
            (Json_deserializers.service_account_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_vpce_configuration_request) -> [])
      ~input_serializer:(fun (request : update_vpce_configuration_request) ->
        Json_serializers.update_vpce_configuration_request_to_yojson request)
      ~shape_name:"DeviceFarm_20150623.UpdateVPCEConfiguration" ~service
      ~output_deserializer:Json_deserializers.update_vpce_configuration_result_of_yojson
      ~error_deserializer

  let request context (request : update_vpce_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_vpce_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end
