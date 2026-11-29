open Types
open Service_metadata

module AddTagsToResource = struct
  let error_to_string = function
    | `CloudHsmInternalException _ -> "com.amazonaws.cloudhsm#CloudHsmInternalException"
    | `CloudHsmServiceException _ -> "com.amazonaws.cloudhsm#CloudHsmServiceException"
    | `InvalidRequestException _ -> "com.amazonaws.cloudhsm#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "CloudHsmInternalException" ->
          `CloudHsmInternalException
            (Json_deserializers.cloud_hsm_internal_exception_of_yojson tree path)
      | _, "CloudHsmServiceException" ->
          `CloudHsmServiceException
            (Json_deserializers.cloud_hsm_service_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : add_tags_to_resource_request) -> [])
      ~input_serializer:(fun (request : add_tags_to_resource_request) ->
        Json_serializers.add_tags_to_resource_request_to_yojson request)
      ~shape_name:"CloudHsmFrontendService.AddTagsToResource" ~service
      ~output_deserializer:Json_deserializers.add_tags_to_resource_response_of_yojson
      ~error_deserializer

  let request context (request : add_tags_to_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : add_tags_to_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateHapg = struct
  let error_to_string = function
    | `CloudHsmInternalException _ -> "com.amazonaws.cloudhsm#CloudHsmInternalException"
    | `CloudHsmServiceException _ -> "com.amazonaws.cloudhsm#CloudHsmServiceException"
    | `InvalidRequestException _ -> "com.amazonaws.cloudhsm#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "CloudHsmInternalException" ->
          `CloudHsmInternalException
            (Json_deserializers.cloud_hsm_internal_exception_of_yojson tree path)
      | _, "CloudHsmServiceException" ->
          `CloudHsmServiceException
            (Json_deserializers.cloud_hsm_service_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_hapg_request) -> [])
      ~input_serializer:(fun (request : create_hapg_request) ->
        Json_serializers.create_hapg_request_to_yojson request)
      ~shape_name:"CloudHsmFrontendService.CreateHapg" ~service
      ~output_deserializer:Json_deserializers.create_hapg_response_of_yojson ~error_deserializer

  let request context (request : create_hapg_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_hapg_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateHsm = struct
  let error_to_string = function
    | `CloudHsmInternalException _ -> "com.amazonaws.cloudhsm#CloudHsmInternalException"
    | `CloudHsmServiceException _ -> "com.amazonaws.cloudhsm#CloudHsmServiceException"
    | `InvalidRequestException _ -> "com.amazonaws.cloudhsm#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "CloudHsmInternalException" ->
          `CloudHsmInternalException
            (Json_deserializers.cloud_hsm_internal_exception_of_yojson tree path)
      | _, "CloudHsmServiceException" ->
          `CloudHsmServiceException
            (Json_deserializers.cloud_hsm_service_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_hsm_request) -> [])
      ~input_serializer:(fun (request : create_hsm_request) ->
        Json_serializers.create_hsm_request_to_yojson request)
      ~shape_name:"CloudHsmFrontendService.CreateHsm" ~service
      ~output_deserializer:Json_deserializers.create_hsm_response_of_yojson ~error_deserializer

  let request context (request : create_hsm_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_hsm_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateLunaClient = struct
  let error_to_string = function
    | `CloudHsmInternalException _ -> "com.amazonaws.cloudhsm#CloudHsmInternalException"
    | `CloudHsmServiceException _ -> "com.amazonaws.cloudhsm#CloudHsmServiceException"
    | `InvalidRequestException _ -> "com.amazonaws.cloudhsm#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "CloudHsmInternalException" ->
          `CloudHsmInternalException
            (Json_deserializers.cloud_hsm_internal_exception_of_yojson tree path)
      | _, "CloudHsmServiceException" ->
          `CloudHsmServiceException
            (Json_deserializers.cloud_hsm_service_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_luna_client_request) -> [])
      ~input_serializer:(fun (request : create_luna_client_request) ->
        Json_serializers.create_luna_client_request_to_yojson request)
      ~shape_name:"CloudHsmFrontendService.CreateLunaClient" ~service
      ~output_deserializer:Json_deserializers.create_luna_client_response_of_yojson
      ~error_deserializer

  let request context (request : create_luna_client_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_luna_client_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteHapg = struct
  let error_to_string = function
    | `CloudHsmInternalException _ -> "com.amazonaws.cloudhsm#CloudHsmInternalException"
    | `CloudHsmServiceException _ -> "com.amazonaws.cloudhsm#CloudHsmServiceException"
    | `InvalidRequestException _ -> "com.amazonaws.cloudhsm#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "CloudHsmInternalException" ->
          `CloudHsmInternalException
            (Json_deserializers.cloud_hsm_internal_exception_of_yojson tree path)
      | _, "CloudHsmServiceException" ->
          `CloudHsmServiceException
            (Json_deserializers.cloud_hsm_service_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_hapg_request) -> [])
      ~input_serializer:(fun (request : delete_hapg_request) ->
        Json_serializers.delete_hapg_request_to_yojson request)
      ~shape_name:"CloudHsmFrontendService.DeleteHapg" ~service
      ~output_deserializer:Json_deserializers.delete_hapg_response_of_yojson ~error_deserializer

  let request context (request : delete_hapg_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_hapg_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteHsm = struct
  let error_to_string = function
    | `CloudHsmInternalException _ -> "com.amazonaws.cloudhsm#CloudHsmInternalException"
    | `CloudHsmServiceException _ -> "com.amazonaws.cloudhsm#CloudHsmServiceException"
    | `InvalidRequestException _ -> "com.amazonaws.cloudhsm#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "CloudHsmInternalException" ->
          `CloudHsmInternalException
            (Json_deserializers.cloud_hsm_internal_exception_of_yojson tree path)
      | _, "CloudHsmServiceException" ->
          `CloudHsmServiceException
            (Json_deserializers.cloud_hsm_service_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_hsm_request) -> [])
      ~input_serializer:(fun (request : delete_hsm_request) ->
        Json_serializers.delete_hsm_request_to_yojson request)
      ~shape_name:"CloudHsmFrontendService.DeleteHsm" ~service
      ~output_deserializer:Json_deserializers.delete_hsm_response_of_yojson ~error_deserializer

  let request context (request : delete_hsm_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_hsm_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteLunaClient = struct
  let error_to_string = function
    | `CloudHsmInternalException _ -> "com.amazonaws.cloudhsm#CloudHsmInternalException"
    | `CloudHsmServiceException _ -> "com.amazonaws.cloudhsm#CloudHsmServiceException"
    | `InvalidRequestException _ -> "com.amazonaws.cloudhsm#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "CloudHsmInternalException" ->
          `CloudHsmInternalException
            (Json_deserializers.cloud_hsm_internal_exception_of_yojson tree path)
      | _, "CloudHsmServiceException" ->
          `CloudHsmServiceException
            (Json_deserializers.cloud_hsm_service_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_luna_client_request) -> [])
      ~input_serializer:(fun (request : delete_luna_client_request) ->
        Json_serializers.delete_luna_client_request_to_yojson request)
      ~shape_name:"CloudHsmFrontendService.DeleteLunaClient" ~service
      ~output_deserializer:Json_deserializers.delete_luna_client_response_of_yojson
      ~error_deserializer

  let request context (request : delete_luna_client_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_luna_client_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeHapg = struct
  let error_to_string = function
    | `CloudHsmInternalException _ -> "com.amazonaws.cloudhsm#CloudHsmInternalException"
    | `CloudHsmServiceException _ -> "com.amazonaws.cloudhsm#CloudHsmServiceException"
    | `InvalidRequestException _ -> "com.amazonaws.cloudhsm#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "CloudHsmInternalException" ->
          `CloudHsmInternalException
            (Json_deserializers.cloud_hsm_internal_exception_of_yojson tree path)
      | _, "CloudHsmServiceException" ->
          `CloudHsmServiceException
            (Json_deserializers.cloud_hsm_service_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_hapg_request) -> [])
      ~input_serializer:(fun (request : describe_hapg_request) ->
        Json_serializers.describe_hapg_request_to_yojson request)
      ~shape_name:"CloudHsmFrontendService.DescribeHapg" ~service
      ~output_deserializer:Json_deserializers.describe_hapg_response_of_yojson ~error_deserializer

  let request context (request : describe_hapg_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_hapg_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeHsm = struct
  let error_to_string = function
    | `CloudHsmInternalException _ -> "com.amazonaws.cloudhsm#CloudHsmInternalException"
    | `CloudHsmServiceException _ -> "com.amazonaws.cloudhsm#CloudHsmServiceException"
    | `InvalidRequestException _ -> "com.amazonaws.cloudhsm#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "CloudHsmInternalException" ->
          `CloudHsmInternalException
            (Json_deserializers.cloud_hsm_internal_exception_of_yojson tree path)
      | _, "CloudHsmServiceException" ->
          `CloudHsmServiceException
            (Json_deserializers.cloud_hsm_service_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_hsm_request) -> [])
      ~input_serializer:(fun (request : describe_hsm_request) ->
        Json_serializers.describe_hsm_request_to_yojson request)
      ~shape_name:"CloudHsmFrontendService.DescribeHsm" ~service
      ~output_deserializer:Json_deserializers.describe_hsm_response_of_yojson ~error_deserializer

  let request context (request : describe_hsm_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_hsm_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeLunaClient = struct
  let error_to_string = function
    | `CloudHsmInternalException _ -> "com.amazonaws.cloudhsm#CloudHsmInternalException"
    | `CloudHsmServiceException _ -> "com.amazonaws.cloudhsm#CloudHsmServiceException"
    | `InvalidRequestException _ -> "com.amazonaws.cloudhsm#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "CloudHsmInternalException" ->
          `CloudHsmInternalException
            (Json_deserializers.cloud_hsm_internal_exception_of_yojson tree path)
      | _, "CloudHsmServiceException" ->
          `CloudHsmServiceException
            (Json_deserializers.cloud_hsm_service_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_luna_client_request) -> [])
      ~input_serializer:(fun (request : describe_luna_client_request) ->
        Json_serializers.describe_luna_client_request_to_yojson request)
      ~shape_name:"CloudHsmFrontendService.DescribeLunaClient" ~service
      ~output_deserializer:Json_deserializers.describe_luna_client_response_of_yojson
      ~error_deserializer

  let request context (request : describe_luna_client_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_luna_client_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetConfig = struct
  let error_to_string = function
    | `CloudHsmInternalException _ -> "com.amazonaws.cloudhsm#CloudHsmInternalException"
    | `CloudHsmServiceException _ -> "com.amazonaws.cloudhsm#CloudHsmServiceException"
    | `InvalidRequestException _ -> "com.amazonaws.cloudhsm#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "CloudHsmInternalException" ->
          `CloudHsmInternalException
            (Json_deserializers.cloud_hsm_internal_exception_of_yojson tree path)
      | _, "CloudHsmServiceException" ->
          `CloudHsmServiceException
            (Json_deserializers.cloud_hsm_service_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_config_request) -> [])
      ~input_serializer:(fun (request : get_config_request) ->
        Json_serializers.get_config_request_to_yojson request)
      ~shape_name:"CloudHsmFrontendService.GetConfig" ~service
      ~output_deserializer:Json_deserializers.get_config_response_of_yojson ~error_deserializer

  let request context (request : get_config_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_config_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListAvailableZones = struct
  let error_to_string = function
    | `CloudHsmInternalException _ -> "com.amazonaws.cloudhsm#CloudHsmInternalException"
    | `CloudHsmServiceException _ -> "com.amazonaws.cloudhsm#CloudHsmServiceException"
    | `InvalidRequestException _ -> "com.amazonaws.cloudhsm#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "CloudHsmInternalException" ->
          `CloudHsmInternalException
            (Json_deserializers.cloud_hsm_internal_exception_of_yojson tree path)
      | _, "CloudHsmServiceException" ->
          `CloudHsmServiceException
            (Json_deserializers.cloud_hsm_service_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_available_zones_request) -> [])
      ~input_serializer:(fun (request : list_available_zones_request) ->
        Json_serializers.list_available_zones_request_to_yojson request)
      ~shape_name:"CloudHsmFrontendService.ListAvailableZones" ~service
      ~output_deserializer:Json_deserializers.list_available_zones_response_of_yojson
      ~error_deserializer

  let request context (request : list_available_zones_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_available_zones_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListHapgs = struct
  let error_to_string = function
    | `CloudHsmInternalException _ -> "com.amazonaws.cloudhsm#CloudHsmInternalException"
    | `CloudHsmServiceException _ -> "com.amazonaws.cloudhsm#CloudHsmServiceException"
    | `InvalidRequestException _ -> "com.amazonaws.cloudhsm#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "CloudHsmInternalException" ->
          `CloudHsmInternalException
            (Json_deserializers.cloud_hsm_internal_exception_of_yojson tree path)
      | _, "CloudHsmServiceException" ->
          `CloudHsmServiceException
            (Json_deserializers.cloud_hsm_service_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_hapgs_request) -> [])
      ~input_serializer:(fun (request : list_hapgs_request) ->
        Json_serializers.list_hapgs_request_to_yojson request)
      ~shape_name:"CloudHsmFrontendService.ListHapgs" ~service
      ~output_deserializer:Json_deserializers.list_hapgs_response_of_yojson ~error_deserializer

  let request context (request : list_hapgs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_hapgs_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListHsms = struct
  let error_to_string = function
    | `CloudHsmInternalException _ -> "com.amazonaws.cloudhsm#CloudHsmInternalException"
    | `CloudHsmServiceException _ -> "com.amazonaws.cloudhsm#CloudHsmServiceException"
    | `InvalidRequestException _ -> "com.amazonaws.cloudhsm#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "CloudHsmInternalException" ->
          `CloudHsmInternalException
            (Json_deserializers.cloud_hsm_internal_exception_of_yojson tree path)
      | _, "CloudHsmServiceException" ->
          `CloudHsmServiceException
            (Json_deserializers.cloud_hsm_service_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_hsms_request) -> [])
      ~input_serializer:(fun (request : list_hsms_request) ->
        Json_serializers.list_hsms_request_to_yojson request)
      ~shape_name:"CloudHsmFrontendService.ListHsms" ~service
      ~output_deserializer:Json_deserializers.list_hsms_response_of_yojson ~error_deserializer

  let request context (request : list_hsms_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_hsms_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListLunaClients = struct
  let error_to_string = function
    | `CloudHsmInternalException _ -> "com.amazonaws.cloudhsm#CloudHsmInternalException"
    | `CloudHsmServiceException _ -> "com.amazonaws.cloudhsm#CloudHsmServiceException"
    | `InvalidRequestException _ -> "com.amazonaws.cloudhsm#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "CloudHsmInternalException" ->
          `CloudHsmInternalException
            (Json_deserializers.cloud_hsm_internal_exception_of_yojson tree path)
      | _, "CloudHsmServiceException" ->
          `CloudHsmServiceException
            (Json_deserializers.cloud_hsm_service_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_luna_clients_request) -> [])
      ~input_serializer:(fun (request : list_luna_clients_request) ->
        Json_serializers.list_luna_clients_request_to_yojson request)
      ~shape_name:"CloudHsmFrontendService.ListLunaClients" ~service
      ~output_deserializer:Json_deserializers.list_luna_clients_response_of_yojson
      ~error_deserializer

  let request context (request : list_luna_clients_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_luna_clients_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListTagsForResource = struct
  let error_to_string = function
    | `CloudHsmInternalException _ -> "com.amazonaws.cloudhsm#CloudHsmInternalException"
    | `CloudHsmServiceException _ -> "com.amazonaws.cloudhsm#CloudHsmServiceException"
    | `InvalidRequestException _ -> "com.amazonaws.cloudhsm#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "CloudHsmInternalException" ->
          `CloudHsmInternalException
            (Json_deserializers.cloud_hsm_internal_exception_of_yojson tree path)
      | _, "CloudHsmServiceException" ->
          `CloudHsmServiceException
            (Json_deserializers.cloud_hsm_service_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_tags_for_resource_request) -> [])
      ~input_serializer:(fun (request : list_tags_for_resource_request) ->
        Json_serializers.list_tags_for_resource_request_to_yojson request)
      ~shape_name:"CloudHsmFrontendService.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_response_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyHapg = struct
  let error_to_string = function
    | `CloudHsmInternalException _ -> "com.amazonaws.cloudhsm#CloudHsmInternalException"
    | `CloudHsmServiceException _ -> "com.amazonaws.cloudhsm#CloudHsmServiceException"
    | `InvalidRequestException _ -> "com.amazonaws.cloudhsm#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "CloudHsmInternalException" ->
          `CloudHsmInternalException
            (Json_deserializers.cloud_hsm_internal_exception_of_yojson tree path)
      | _, "CloudHsmServiceException" ->
          `CloudHsmServiceException
            (Json_deserializers.cloud_hsm_service_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : modify_hapg_request) -> [])
      ~input_serializer:(fun (request : modify_hapg_request) ->
        Json_serializers.modify_hapg_request_to_yojson request)
      ~shape_name:"CloudHsmFrontendService.ModifyHapg" ~service
      ~output_deserializer:Json_deserializers.modify_hapg_response_of_yojson ~error_deserializer

  let request context (request : modify_hapg_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_hapg_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyHsm = struct
  let error_to_string = function
    | `CloudHsmInternalException _ -> "com.amazonaws.cloudhsm#CloudHsmInternalException"
    | `CloudHsmServiceException _ -> "com.amazonaws.cloudhsm#CloudHsmServiceException"
    | `InvalidRequestException _ -> "com.amazonaws.cloudhsm#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "CloudHsmInternalException" ->
          `CloudHsmInternalException
            (Json_deserializers.cloud_hsm_internal_exception_of_yojson tree path)
      | _, "CloudHsmServiceException" ->
          `CloudHsmServiceException
            (Json_deserializers.cloud_hsm_service_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : modify_hsm_request) -> [])
      ~input_serializer:(fun (request : modify_hsm_request) ->
        Json_serializers.modify_hsm_request_to_yojson request)
      ~shape_name:"CloudHsmFrontendService.ModifyHsm" ~service
      ~output_deserializer:Json_deserializers.modify_hsm_response_of_yojson ~error_deserializer

  let request context (request : modify_hsm_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_hsm_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyLunaClient = struct
  let error_to_string = function
    | `CloudHsmServiceException _ -> "com.amazonaws.cloudhsm#CloudHsmServiceException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "CloudHsmServiceException" ->
          `CloudHsmServiceException
            (Json_deserializers.cloud_hsm_service_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : modify_luna_client_request) -> [])
      ~input_serializer:(fun (request : modify_luna_client_request) ->
        Json_serializers.modify_luna_client_request_to_yojson request)
      ~shape_name:"CloudHsmFrontendService.ModifyLunaClient" ~service
      ~output_deserializer:Json_deserializers.modify_luna_client_response_of_yojson
      ~error_deserializer

  let request context (request : modify_luna_client_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_luna_client_request) =
    Smaws_Lib.Direct.call context operation request
end

module RemoveTagsFromResource = struct
  let error_to_string = function
    | `CloudHsmInternalException _ -> "com.amazonaws.cloudhsm#CloudHsmInternalException"
    | `CloudHsmServiceException _ -> "com.amazonaws.cloudhsm#CloudHsmServiceException"
    | `InvalidRequestException _ -> "com.amazonaws.cloudhsm#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "CloudHsmInternalException" ->
          `CloudHsmInternalException
            (Json_deserializers.cloud_hsm_internal_exception_of_yojson tree path)
      | _, "CloudHsmServiceException" ->
          `CloudHsmServiceException
            (Json_deserializers.cloud_hsm_service_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : remove_tags_from_resource_request) -> [])
      ~input_serializer:(fun (request : remove_tags_from_resource_request) ->
        Json_serializers.remove_tags_from_resource_request_to_yojson request)
      ~shape_name:"CloudHsmFrontendService.RemoveTagsFromResource" ~service
      ~output_deserializer:Json_deserializers.remove_tags_from_resource_response_of_yojson
      ~error_deserializer

  let request context (request : remove_tags_from_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : remove_tags_from_resource_request) =
    Smaws_Lib.Direct.call context operation request
end
