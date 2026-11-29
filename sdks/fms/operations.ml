open Types
open Service_metadata

module AssociateAdminAccount = struct
  let error_to_string = function
    | `InternalErrorException _ -> "com.amazonaws.fms#InternalErrorException"
    | `InvalidInputException _ -> "com.amazonaws.fms#InvalidInputException"
    | `InvalidOperationException _ -> "com.amazonaws.fms#InvalidOperationException"
    | `LimitExceededException _ -> "com.amazonaws.fms#LimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.fms#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalErrorException" ->
          `InternalErrorException (Json_deserializers.internal_error_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "InvalidOperationException" ->
          `InvalidOperationException
            (Json_deserializers.invalid_operation_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : associate_admin_account_request) -> [])
      ~input_serializer:(fun (request : associate_admin_account_request) ->
        Json_serializers.associate_admin_account_request_to_yojson request)
      ~shape_name:"AWSFMS_20180101.AssociateAdminAccount" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : associate_admin_account_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : associate_admin_account_request) =
    Smaws_Lib.Direct.call context operation request
end

module AssociateThirdPartyFirewall = struct
  let error_to_string = function
    | `InternalErrorException _ -> "com.amazonaws.fms#InternalErrorException"
    | `InvalidInputException _ -> "com.amazonaws.fms#InvalidInputException"
    | `InvalidOperationException _ -> "com.amazonaws.fms#InvalidOperationException"
    | `ResourceNotFoundException _ -> "com.amazonaws.fms#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalErrorException" ->
          `InternalErrorException (Json_deserializers.internal_error_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "InvalidOperationException" ->
          `InvalidOperationException
            (Json_deserializers.invalid_operation_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : associate_third_party_firewall_request) -> [])
      ~input_serializer:(fun (request : associate_third_party_firewall_request) ->
        Json_serializers.associate_third_party_firewall_request_to_yojson request)
      ~shape_name:"AWSFMS_20180101.AssociateThirdPartyFirewall" ~service
      ~output_deserializer:Json_deserializers.associate_third_party_firewall_response_of_yojson
      ~error_deserializer

  let request context (request : associate_third_party_firewall_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : associate_third_party_firewall_request) =
    Smaws_Lib.Direct.call context operation request
end

module BatchAssociateResource = struct
  let error_to_string = function
    | `InternalErrorException _ -> "com.amazonaws.fms#InternalErrorException"
    | `InvalidInputException _ -> "com.amazonaws.fms#InvalidInputException"
    | `InvalidOperationException _ -> "com.amazonaws.fms#InvalidOperationException"
    | `LimitExceededException _ -> "com.amazonaws.fms#LimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.fms#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalErrorException" ->
          `InternalErrorException (Json_deserializers.internal_error_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "InvalidOperationException" ->
          `InvalidOperationException
            (Json_deserializers.invalid_operation_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_associate_resource_request) -> [])
      ~input_serializer:(fun (request : batch_associate_resource_request) ->
        Json_serializers.batch_associate_resource_request_to_yojson request)
      ~shape_name:"AWSFMS_20180101.BatchAssociateResource" ~service
      ~output_deserializer:Json_deserializers.batch_associate_resource_response_of_yojson
      ~error_deserializer

  let request context (request : batch_associate_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_associate_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module BatchDisassociateResource = struct
  let error_to_string = function
    | `InternalErrorException _ -> "com.amazonaws.fms#InternalErrorException"
    | `InvalidInputException _ -> "com.amazonaws.fms#InvalidInputException"
    | `InvalidOperationException _ -> "com.amazonaws.fms#InvalidOperationException"
    | `ResourceNotFoundException _ -> "com.amazonaws.fms#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalErrorException" ->
          `InternalErrorException (Json_deserializers.internal_error_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "InvalidOperationException" ->
          `InvalidOperationException
            (Json_deserializers.invalid_operation_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_disassociate_resource_request) -> [])
      ~input_serializer:(fun (request : batch_disassociate_resource_request) ->
        Json_serializers.batch_disassociate_resource_request_to_yojson request)
      ~shape_name:"AWSFMS_20180101.BatchDisassociateResource" ~service
      ~output_deserializer:Json_deserializers.batch_disassociate_resource_response_of_yojson
      ~error_deserializer

  let request context (request : batch_disassociate_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_disassociate_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteAppsList = struct
  let error_to_string = function
    | `InternalErrorException _ -> "com.amazonaws.fms#InternalErrorException"
    | `InvalidOperationException _ -> "com.amazonaws.fms#InvalidOperationException"
    | `ResourceNotFoundException _ -> "com.amazonaws.fms#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalErrorException" ->
          `InternalErrorException (Json_deserializers.internal_error_exception_of_yojson tree path)
      | _, "InvalidOperationException" ->
          `InvalidOperationException
            (Json_deserializers.invalid_operation_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_apps_list_request) -> [])
      ~input_serializer:(fun (request : delete_apps_list_request) ->
        Json_serializers.delete_apps_list_request_to_yojson request)
      ~shape_name:"AWSFMS_20180101.DeleteAppsList" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_apps_list_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_apps_list_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteNotificationChannel = struct
  let error_to_string = function
    | `InternalErrorException _ -> "com.amazonaws.fms#InternalErrorException"
    | `InvalidOperationException _ -> "com.amazonaws.fms#InvalidOperationException"
    | `ResourceNotFoundException _ -> "com.amazonaws.fms#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalErrorException" ->
          `InternalErrorException (Json_deserializers.internal_error_exception_of_yojson tree path)
      | _, "InvalidOperationException" ->
          `InvalidOperationException
            (Json_deserializers.invalid_operation_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_notification_channel_request) -> [])
      ~input_serializer:(fun (request : delete_notification_channel_request) ->
        Json_serializers.delete_notification_channel_request_to_yojson request)
      ~shape_name:"AWSFMS_20180101.DeleteNotificationChannel" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_notification_channel_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_notification_channel_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeletePolicy = struct
  let error_to_string = function
    | `InternalErrorException _ -> "com.amazonaws.fms#InternalErrorException"
    | `InvalidInputException _ -> "com.amazonaws.fms#InvalidInputException"
    | `InvalidOperationException _ -> "com.amazonaws.fms#InvalidOperationException"
    | `LimitExceededException _ -> "com.amazonaws.fms#LimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.fms#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalErrorException" ->
          `InternalErrorException (Json_deserializers.internal_error_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "InvalidOperationException" ->
          `InvalidOperationException
            (Json_deserializers.invalid_operation_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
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
      ~shape_name:"AWSFMS_20180101.DeletePolicy" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteProtocolsList = struct
  let error_to_string = function
    | `InternalErrorException _ -> "com.amazonaws.fms#InternalErrorException"
    | `InvalidOperationException _ -> "com.amazonaws.fms#InvalidOperationException"
    | `ResourceNotFoundException _ -> "com.amazonaws.fms#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalErrorException" ->
          `InternalErrorException (Json_deserializers.internal_error_exception_of_yojson tree path)
      | _, "InvalidOperationException" ->
          `InvalidOperationException
            (Json_deserializers.invalid_operation_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_protocols_list_request) -> [])
      ~input_serializer:(fun (request : delete_protocols_list_request) ->
        Json_serializers.delete_protocols_list_request_to_yojson request)
      ~shape_name:"AWSFMS_20180101.DeleteProtocolsList" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_protocols_list_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_protocols_list_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteResourceSet = struct
  let error_to_string = function
    | `InternalErrorException _ -> "com.amazonaws.fms#InternalErrorException"
    | `InvalidInputException _ -> "com.amazonaws.fms#InvalidInputException"
    | `InvalidOperationException _ -> "com.amazonaws.fms#InvalidOperationException"
    | `ResourceNotFoundException _ -> "com.amazonaws.fms#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalErrorException" ->
          `InternalErrorException (Json_deserializers.internal_error_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "InvalidOperationException" ->
          `InvalidOperationException
            (Json_deserializers.invalid_operation_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_resource_set_request) -> [])
      ~input_serializer:(fun (request : delete_resource_set_request) ->
        Json_serializers.delete_resource_set_request_to_yojson request)
      ~shape_name:"AWSFMS_20180101.DeleteResourceSet" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_resource_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_resource_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisassociateAdminAccount = struct
  let error_to_string = function
    | `InternalErrorException _ -> "com.amazonaws.fms#InternalErrorException"
    | `InvalidOperationException _ -> "com.amazonaws.fms#InvalidOperationException"
    | `ResourceNotFoundException _ -> "com.amazonaws.fms#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalErrorException" ->
          `InternalErrorException (Json_deserializers.internal_error_exception_of_yojson tree path)
      | _, "InvalidOperationException" ->
          `InvalidOperationException
            (Json_deserializers.invalid_operation_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : disassociate_admin_account_request) -> [])
      ~input_serializer:(fun (request : disassociate_admin_account_request) ->
        Json_serializers.disassociate_admin_account_request_to_yojson request)
      ~shape_name:"AWSFMS_20180101.DisassociateAdminAccount" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : disassociate_admin_account_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disassociate_admin_account_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisassociateThirdPartyFirewall = struct
  let error_to_string = function
    | `InternalErrorException _ -> "com.amazonaws.fms#InternalErrorException"
    | `InvalidInputException _ -> "com.amazonaws.fms#InvalidInputException"
    | `InvalidOperationException _ -> "com.amazonaws.fms#InvalidOperationException"
    | `ResourceNotFoundException _ -> "com.amazonaws.fms#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalErrorException" ->
          `InternalErrorException (Json_deserializers.internal_error_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "InvalidOperationException" ->
          `InvalidOperationException
            (Json_deserializers.invalid_operation_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : disassociate_third_party_firewall_request) -> [])
      ~input_serializer:(fun (request : disassociate_third_party_firewall_request) ->
        Json_serializers.disassociate_third_party_firewall_request_to_yojson request)
      ~shape_name:"AWSFMS_20180101.DisassociateThirdPartyFirewall" ~service
      ~output_deserializer:Json_deserializers.disassociate_third_party_firewall_response_of_yojson
      ~error_deserializer

  let request context (request : disassociate_third_party_firewall_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disassociate_third_party_firewall_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetAdminAccount = struct
  let error_to_string = function
    | `InternalErrorException _ -> "com.amazonaws.fms#InternalErrorException"
    | `InvalidOperationException _ -> "com.amazonaws.fms#InvalidOperationException"
    | `ResourceNotFoundException _ -> "com.amazonaws.fms#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalErrorException" ->
          `InternalErrorException (Json_deserializers.internal_error_exception_of_yojson tree path)
      | _, "InvalidOperationException" ->
          `InvalidOperationException
            (Json_deserializers.invalid_operation_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_admin_account_request) -> [])
      ~input_serializer:(fun (request : get_admin_account_request) ->
        Json_serializers.get_admin_account_request_to_yojson request)
      ~shape_name:"AWSFMS_20180101.GetAdminAccount" ~service
      ~output_deserializer:Json_deserializers.get_admin_account_response_of_yojson
      ~error_deserializer

  let request context (request : get_admin_account_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_admin_account_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetAdminScope = struct
  let error_to_string = function
    | `InternalErrorException _ -> "com.amazonaws.fms#InternalErrorException"
    | `InvalidInputException _ -> "com.amazonaws.fms#InvalidInputException"
    | `InvalidOperationException _ -> "com.amazonaws.fms#InvalidOperationException"
    | `LimitExceededException _ -> "com.amazonaws.fms#LimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.fms#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalErrorException" ->
          `InternalErrorException (Json_deserializers.internal_error_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "InvalidOperationException" ->
          `InvalidOperationException
            (Json_deserializers.invalid_operation_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_admin_scope_request) -> [])
      ~input_serializer:(fun (request : get_admin_scope_request) ->
        Json_serializers.get_admin_scope_request_to_yojson request)
      ~shape_name:"AWSFMS_20180101.GetAdminScope" ~service
      ~output_deserializer:Json_deserializers.get_admin_scope_response_of_yojson ~error_deserializer

  let request context (request : get_admin_scope_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_admin_scope_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetAppsList = struct
  let error_to_string = function
    | `InternalErrorException _ -> "com.amazonaws.fms#InternalErrorException"
    | `InvalidOperationException _ -> "com.amazonaws.fms#InvalidOperationException"
    | `ResourceNotFoundException _ -> "com.amazonaws.fms#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalErrorException" ->
          `InternalErrorException (Json_deserializers.internal_error_exception_of_yojson tree path)
      | _, "InvalidOperationException" ->
          `InvalidOperationException
            (Json_deserializers.invalid_operation_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_apps_list_request) -> [])
      ~input_serializer:(fun (request : get_apps_list_request) ->
        Json_serializers.get_apps_list_request_to_yojson request)
      ~shape_name:"AWSFMS_20180101.GetAppsList" ~service
      ~output_deserializer:Json_deserializers.get_apps_list_response_of_yojson ~error_deserializer

  let request context (request : get_apps_list_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_apps_list_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetComplianceDetail = struct
  let error_to_string = function
    | `InternalErrorException _ -> "com.amazonaws.fms#InternalErrorException"
    | `InvalidInputException _ -> "com.amazonaws.fms#InvalidInputException"
    | `InvalidOperationException _ -> "com.amazonaws.fms#InvalidOperationException"
    | `ResourceNotFoundException _ -> "com.amazonaws.fms#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalErrorException" ->
          `InternalErrorException (Json_deserializers.internal_error_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "InvalidOperationException" ->
          `InvalidOperationException
            (Json_deserializers.invalid_operation_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_compliance_detail_request) -> [])
      ~input_serializer:(fun (request : get_compliance_detail_request) ->
        Json_serializers.get_compliance_detail_request_to_yojson request)
      ~shape_name:"AWSFMS_20180101.GetComplianceDetail" ~service
      ~output_deserializer:Json_deserializers.get_compliance_detail_response_of_yojson
      ~error_deserializer

  let request context (request : get_compliance_detail_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_compliance_detail_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetNotificationChannel = struct
  let error_to_string = function
    | `InternalErrorException _ -> "com.amazonaws.fms#InternalErrorException"
    | `InvalidOperationException _ -> "com.amazonaws.fms#InvalidOperationException"
    | `ResourceNotFoundException _ -> "com.amazonaws.fms#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalErrorException" ->
          `InternalErrorException (Json_deserializers.internal_error_exception_of_yojson tree path)
      | _, "InvalidOperationException" ->
          `InvalidOperationException
            (Json_deserializers.invalid_operation_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_notification_channel_request) -> [])
      ~input_serializer:(fun (request : get_notification_channel_request) ->
        Json_serializers.get_notification_channel_request_to_yojson request)
      ~shape_name:"AWSFMS_20180101.GetNotificationChannel" ~service
      ~output_deserializer:Json_deserializers.get_notification_channel_response_of_yojson
      ~error_deserializer

  let request context (request : get_notification_channel_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_notification_channel_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetPolicy = struct
  let error_to_string = function
    | `InternalErrorException _ -> "com.amazonaws.fms#InternalErrorException"
    | `InvalidOperationException _ -> "com.amazonaws.fms#InvalidOperationException"
    | `InvalidTypeException _ -> "com.amazonaws.fms#InvalidTypeException"
    | `ResourceNotFoundException _ -> "com.amazonaws.fms#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalErrorException" ->
          `InternalErrorException (Json_deserializers.internal_error_exception_of_yojson tree path)
      | _, "InvalidOperationException" ->
          `InvalidOperationException
            (Json_deserializers.invalid_operation_exception_of_yojson tree path)
      | _, "InvalidTypeException" ->
          `InvalidTypeException (Json_deserializers.invalid_type_exception_of_yojson tree path)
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
      ~shape_name:"AWSFMS_20180101.GetPolicy" ~service
      ~output_deserializer:Json_deserializers.get_policy_response_of_yojson ~error_deserializer

  let request context (request : get_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetProtectionStatus = struct
  let error_to_string = function
    | `InternalErrorException _ -> "com.amazonaws.fms#InternalErrorException"
    | `InvalidInputException _ -> "com.amazonaws.fms#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.fms#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalErrorException" ->
          `InternalErrorException (Json_deserializers.internal_error_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_protection_status_request) -> [])
      ~input_serializer:(fun (request : get_protection_status_request) ->
        Json_serializers.get_protection_status_request_to_yojson request)
      ~shape_name:"AWSFMS_20180101.GetProtectionStatus" ~service
      ~output_deserializer:Json_deserializers.get_protection_status_response_of_yojson
      ~error_deserializer

  let request context (request : get_protection_status_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_protection_status_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetProtocolsList = struct
  let error_to_string = function
    | `InternalErrorException _ -> "com.amazonaws.fms#InternalErrorException"
    | `InvalidOperationException _ -> "com.amazonaws.fms#InvalidOperationException"
    | `ResourceNotFoundException _ -> "com.amazonaws.fms#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalErrorException" ->
          `InternalErrorException (Json_deserializers.internal_error_exception_of_yojson tree path)
      | _, "InvalidOperationException" ->
          `InvalidOperationException
            (Json_deserializers.invalid_operation_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_protocols_list_request) -> [])
      ~input_serializer:(fun (request : get_protocols_list_request) ->
        Json_serializers.get_protocols_list_request_to_yojson request)
      ~shape_name:"AWSFMS_20180101.GetProtocolsList" ~service
      ~output_deserializer:Json_deserializers.get_protocols_list_response_of_yojson
      ~error_deserializer

  let request context (request : get_protocols_list_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_protocols_list_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetResourceSet = struct
  let error_to_string = function
    | `InternalErrorException _ -> "com.amazonaws.fms#InternalErrorException"
    | `InvalidInputException _ -> "com.amazonaws.fms#InvalidInputException"
    | `InvalidOperationException _ -> "com.amazonaws.fms#InvalidOperationException"
    | `ResourceNotFoundException _ -> "com.amazonaws.fms#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalErrorException" ->
          `InternalErrorException (Json_deserializers.internal_error_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "InvalidOperationException" ->
          `InvalidOperationException
            (Json_deserializers.invalid_operation_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_resource_set_request) -> [])
      ~input_serializer:(fun (request : get_resource_set_request) ->
        Json_serializers.get_resource_set_request_to_yojson request)
      ~shape_name:"AWSFMS_20180101.GetResourceSet" ~service
      ~output_deserializer:Json_deserializers.get_resource_set_response_of_yojson
      ~error_deserializer

  let request context (request : get_resource_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_resource_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetThirdPartyFirewallAssociationStatus = struct
  let error_to_string = function
    | `InternalErrorException _ -> "com.amazonaws.fms#InternalErrorException"
    | `InvalidInputException _ -> "com.amazonaws.fms#InvalidInputException"
    | `InvalidOperationException _ -> "com.amazonaws.fms#InvalidOperationException"
    | `ResourceNotFoundException _ -> "com.amazonaws.fms#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalErrorException" ->
          `InternalErrorException (Json_deserializers.internal_error_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "InvalidOperationException" ->
          `InvalidOperationException
            (Json_deserializers.invalid_operation_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_third_party_firewall_association_status_request) -> [])
      ~input_serializer:(fun (request : get_third_party_firewall_association_status_request) ->
        Json_serializers.get_third_party_firewall_association_status_request_to_yojson request)
      ~shape_name:"AWSFMS_20180101.GetThirdPartyFirewallAssociationStatus" ~service
      ~output_deserializer:
        Json_deserializers.get_third_party_firewall_association_status_response_of_yojson
      ~error_deserializer

  let request context (request : get_third_party_firewall_association_status_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_third_party_firewall_association_status_request)
      =
    Smaws_Lib.Direct.call context operation request
end

module GetViolationDetails = struct
  let error_to_string = function
    | `InternalErrorException _ -> "com.amazonaws.fms#InternalErrorException"
    | `InvalidInputException _ -> "com.amazonaws.fms#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.fms#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalErrorException" ->
          `InternalErrorException (Json_deserializers.internal_error_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_violation_details_request) -> [])
      ~input_serializer:(fun (request : get_violation_details_request) ->
        Json_serializers.get_violation_details_request_to_yojson request)
      ~shape_name:"AWSFMS_20180101.GetViolationDetails" ~service
      ~output_deserializer:Json_deserializers.get_violation_details_response_of_yojson
      ~error_deserializer

  let request context (request : get_violation_details_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_violation_details_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListAdminAccountsForOrganization = struct
  let error_to_string = function
    | `InternalErrorException _ -> "com.amazonaws.fms#InternalErrorException"
    | `InvalidOperationException _ -> "com.amazonaws.fms#InvalidOperationException"
    | `LimitExceededException _ -> "com.amazonaws.fms#LimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.fms#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalErrorException" ->
          `InternalErrorException (Json_deserializers.internal_error_exception_of_yojson tree path)
      | _, "InvalidOperationException" ->
          `InvalidOperationException
            (Json_deserializers.invalid_operation_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_admin_accounts_for_organization_request) -> [])
      ~input_serializer:(fun (request : list_admin_accounts_for_organization_request) ->
        Json_serializers.list_admin_accounts_for_organization_request_to_yojson request)
      ~shape_name:"AWSFMS_20180101.ListAdminAccountsForOrganization" ~service
      ~output_deserializer:
        Json_deserializers.list_admin_accounts_for_organization_response_of_yojson
      ~error_deserializer

  let request context (request : list_admin_accounts_for_organization_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_admin_accounts_for_organization_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_admin_accounts_for_organization_request)
          (output : list_admin_accounts_for_organization_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_admin_accounts_for_organization_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_admin_accounts_for_organization_response) =
    match output.admin_accounts with Some items -> items | None -> []
end

module ListAdminsManagingAccount = struct
  let error_to_string = function
    | `InternalErrorException _ -> "com.amazonaws.fms#InternalErrorException"
    | `InvalidInputException _ -> "com.amazonaws.fms#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.fms#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalErrorException" ->
          `InternalErrorException (Json_deserializers.internal_error_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_admins_managing_account_request) -> [])
      ~input_serializer:(fun (request : list_admins_managing_account_request) ->
        Json_serializers.list_admins_managing_account_request_to_yojson request)
      ~shape_name:"AWSFMS_20180101.ListAdminsManagingAccount" ~service
      ~output_deserializer:Json_deserializers.list_admins_managing_account_response_of_yojson
      ~error_deserializer

  let request context (request : list_admins_managing_account_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_admins_managing_account_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_admins_managing_account_request)
          (output : list_admins_managing_account_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_admins_managing_account_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_admins_managing_account_response) =
    match output.admin_accounts with Some items -> items | None -> []
end

module ListAppsLists = struct
  let error_to_string = function
    | `InternalErrorException _ -> "com.amazonaws.fms#InternalErrorException"
    | `InvalidOperationException _ -> "com.amazonaws.fms#InvalidOperationException"
    | `LimitExceededException _ -> "com.amazonaws.fms#LimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.fms#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalErrorException" ->
          `InternalErrorException (Json_deserializers.internal_error_exception_of_yojson tree path)
      | _, "InvalidOperationException" ->
          `InvalidOperationException
            (Json_deserializers.invalid_operation_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_apps_lists_request) -> [])
      ~input_serializer:(fun (request : list_apps_lists_request) ->
        Json_serializers.list_apps_lists_request_to_yojson request)
      ~shape_name:"AWSFMS_20180101.ListAppsLists" ~service
      ~output_deserializer:Json_deserializers.list_apps_lists_response_of_yojson ~error_deserializer

  let request context (request : list_apps_lists_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_apps_lists_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_apps_lists_request) (output : list_apps_lists_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_apps_lists_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_apps_lists_response) =
    match output.apps_lists with Some items -> items | None -> []
end

module ListComplianceStatus = struct
  let error_to_string = function
    | `InternalErrorException _ -> "com.amazonaws.fms#InternalErrorException"
    | `ResourceNotFoundException _ -> "com.amazonaws.fms#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalErrorException" ->
          `InternalErrorException (Json_deserializers.internal_error_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_compliance_status_request) -> [])
      ~input_serializer:(fun (request : list_compliance_status_request) ->
        Json_serializers.list_compliance_status_request_to_yojson request)
      ~shape_name:"AWSFMS_20180101.ListComplianceStatus" ~service
      ~output_deserializer:Json_deserializers.list_compliance_status_response_of_yojson
      ~error_deserializer

  let request context (request : list_compliance_status_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_compliance_status_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_compliance_status_request) (output : list_compliance_status_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_compliance_status_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_compliance_status_response) =
    match output.policy_compliance_status_list with Some items -> items | None -> []
end

module ListDiscoveredResources = struct
  let error_to_string = function
    | `InternalErrorException _ -> "com.amazonaws.fms#InternalErrorException"
    | `InvalidInputException _ -> "com.amazonaws.fms#InvalidInputException"
    | `InvalidOperationException _ -> "com.amazonaws.fms#InvalidOperationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalErrorException" ->
          `InternalErrorException (Json_deserializers.internal_error_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "InvalidOperationException" ->
          `InvalidOperationException
            (Json_deserializers.invalid_operation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_discovered_resources_request) -> [])
      ~input_serializer:(fun (request : list_discovered_resources_request) ->
        Json_serializers.list_discovered_resources_request_to_yojson request)
      ~shape_name:"AWSFMS_20180101.ListDiscoveredResources" ~service
      ~output_deserializer:Json_deserializers.list_discovered_resources_response_of_yojson
      ~error_deserializer

  let request context (request : list_discovered_resources_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_discovered_resources_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListMemberAccounts = struct
  let error_to_string = function
    | `InternalErrorException _ -> "com.amazonaws.fms#InternalErrorException"
    | `ResourceNotFoundException _ -> "com.amazonaws.fms#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalErrorException" ->
          `InternalErrorException (Json_deserializers.internal_error_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_member_accounts_request) -> [])
      ~input_serializer:(fun (request : list_member_accounts_request) ->
        Json_serializers.list_member_accounts_request_to_yojson request)
      ~shape_name:"AWSFMS_20180101.ListMemberAccounts" ~service
      ~output_deserializer:Json_deserializers.list_member_accounts_response_of_yojson
      ~error_deserializer

  let request context (request : list_member_accounts_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_member_accounts_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_member_accounts_request) (output : list_member_accounts_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_member_accounts_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_member_accounts_response) =
    match output.member_accounts with Some items -> items | None -> []
end

module ListPolicies = struct
  let error_to_string = function
    | `InternalErrorException _ -> "com.amazonaws.fms#InternalErrorException"
    | `InvalidOperationException _ -> "com.amazonaws.fms#InvalidOperationException"
    | `LimitExceededException _ -> "com.amazonaws.fms#LimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.fms#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalErrorException" ->
          `InternalErrorException (Json_deserializers.internal_error_exception_of_yojson tree path)
      | _, "InvalidOperationException" ->
          `InvalidOperationException
            (Json_deserializers.invalid_operation_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_policies_request) -> [])
      ~input_serializer:(fun (request : list_policies_request) ->
        Json_serializers.list_policies_request_to_yojson request)
      ~shape_name:"AWSFMS_20180101.ListPolicies" ~service
      ~output_deserializer:Json_deserializers.list_policies_response_of_yojson ~error_deserializer

  let request context (request : list_policies_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_policies_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_policies_request) (output : list_policies_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_policies_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_policies_response) =
    match output.policy_list with Some items -> items | None -> []
end

module ListProtocolsLists = struct
  let error_to_string = function
    | `InternalErrorException _ -> "com.amazonaws.fms#InternalErrorException"
    | `InvalidOperationException _ -> "com.amazonaws.fms#InvalidOperationException"
    | `ResourceNotFoundException _ -> "com.amazonaws.fms#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalErrorException" ->
          `InternalErrorException (Json_deserializers.internal_error_exception_of_yojson tree path)
      | _, "InvalidOperationException" ->
          `InvalidOperationException
            (Json_deserializers.invalid_operation_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_protocols_lists_request) -> [])
      ~input_serializer:(fun (request : list_protocols_lists_request) ->
        Json_serializers.list_protocols_lists_request_to_yojson request)
      ~shape_name:"AWSFMS_20180101.ListProtocolsLists" ~service
      ~output_deserializer:Json_deserializers.list_protocols_lists_response_of_yojson
      ~error_deserializer

  let request context (request : list_protocols_lists_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_protocols_lists_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_protocols_lists_request) (output : list_protocols_lists_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_protocols_lists_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_protocols_lists_response) =
    match output.protocols_lists with Some items -> items | None -> []
end

module ListResourceSetResources = struct
  let error_to_string = function
    | `InternalErrorException _ -> "com.amazonaws.fms#InternalErrorException"
    | `InvalidInputException _ -> "com.amazonaws.fms#InvalidInputException"
    | `InvalidOperationException _ -> "com.amazonaws.fms#InvalidOperationException"
    | `ResourceNotFoundException _ -> "com.amazonaws.fms#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalErrorException" ->
          `InternalErrorException (Json_deserializers.internal_error_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "InvalidOperationException" ->
          `InvalidOperationException
            (Json_deserializers.invalid_operation_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_resource_set_resources_request) -> [])
      ~input_serializer:(fun (request : list_resource_set_resources_request) ->
        Json_serializers.list_resource_set_resources_request_to_yojson request)
      ~shape_name:"AWSFMS_20180101.ListResourceSetResources" ~service
      ~output_deserializer:Json_deserializers.list_resource_set_resources_response_of_yojson
      ~error_deserializer

  let request context (request : list_resource_set_resources_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_resource_set_resources_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListResourceSets = struct
  let error_to_string = function
    | `InternalErrorException _ -> "com.amazonaws.fms#InternalErrorException"
    | `InvalidInputException _ -> "com.amazonaws.fms#InvalidInputException"
    | `InvalidOperationException _ -> "com.amazonaws.fms#InvalidOperationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalErrorException" ->
          `InternalErrorException (Json_deserializers.internal_error_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "InvalidOperationException" ->
          `InvalidOperationException
            (Json_deserializers.invalid_operation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_resource_sets_request) -> [])
      ~input_serializer:(fun (request : list_resource_sets_request) ->
        Json_serializers.list_resource_sets_request_to_yojson request)
      ~shape_name:"AWSFMS_20180101.ListResourceSets" ~service
      ~output_deserializer:Json_deserializers.list_resource_sets_response_of_yojson
      ~error_deserializer

  let request context (request : list_resource_sets_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_resource_sets_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListTagsForResource = struct
  let error_to_string = function
    | `InternalErrorException _ -> "com.amazonaws.fms#InternalErrorException"
    | `InvalidInputException _ -> "com.amazonaws.fms#InvalidInputException"
    | `InvalidOperationException _ -> "com.amazonaws.fms#InvalidOperationException"
    | `ResourceNotFoundException _ -> "com.amazonaws.fms#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalErrorException" ->
          `InternalErrorException (Json_deserializers.internal_error_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "InvalidOperationException" ->
          `InvalidOperationException
            (Json_deserializers.invalid_operation_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_tags_for_resource_request) -> [])
      ~input_serializer:(fun (request : list_tags_for_resource_request) ->
        Json_serializers.list_tags_for_resource_request_to_yojson request)
      ~shape_name:"AWSFMS_20180101.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_response_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListThirdPartyFirewallFirewallPolicies = struct
  let error_to_string = function
    | `InternalErrorException _ -> "com.amazonaws.fms#InternalErrorException"
    | `InvalidInputException _ -> "com.amazonaws.fms#InvalidInputException"
    | `InvalidOperationException _ -> "com.amazonaws.fms#InvalidOperationException"
    | `ResourceNotFoundException _ -> "com.amazonaws.fms#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalErrorException" ->
          `InternalErrorException (Json_deserializers.internal_error_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "InvalidOperationException" ->
          `InvalidOperationException
            (Json_deserializers.invalid_operation_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_third_party_firewall_firewall_policies_request) -> [])
      ~input_serializer:(fun (request : list_third_party_firewall_firewall_policies_request) ->
        Json_serializers.list_third_party_firewall_firewall_policies_request_to_yojson request)
      ~shape_name:"AWSFMS_20180101.ListThirdPartyFirewallFirewallPolicies" ~service
      ~output_deserializer:
        Json_deserializers.list_third_party_firewall_firewall_policies_response_of_yojson
      ~error_deserializer

  let request context (request : list_third_party_firewall_firewall_policies_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_third_party_firewall_firewall_policies_request)
      =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_third_party_firewall_firewall_policies_request)
          (output : list_third_party_firewall_firewall_policies_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_third_party_firewall_firewall_policies_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_third_party_firewall_firewall_policies_response) =
    match output.third_party_firewall_firewall_policies with Some items -> items | None -> []
end

module PutAdminAccount = struct
  let error_to_string = function
    | `InternalErrorException _ -> "com.amazonaws.fms#InternalErrorException"
    | `InvalidInputException _ -> "com.amazonaws.fms#InvalidInputException"
    | `InvalidOperationException _ -> "com.amazonaws.fms#InvalidOperationException"
    | `LimitExceededException _ -> "com.amazonaws.fms#LimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalErrorException" ->
          `InternalErrorException (Json_deserializers.internal_error_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "InvalidOperationException" ->
          `InvalidOperationException
            (Json_deserializers.invalid_operation_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_admin_account_request) -> [])
      ~input_serializer:(fun (request : put_admin_account_request) ->
        Json_serializers.put_admin_account_request_to_yojson request)
      ~shape_name:"AWSFMS_20180101.PutAdminAccount" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : put_admin_account_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_admin_account_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutAppsList = struct
  let error_to_string = function
    | `InternalErrorException _ -> "com.amazonaws.fms#InternalErrorException"
    | `InvalidInputException _ -> "com.amazonaws.fms#InvalidInputException"
    | `InvalidOperationException _ -> "com.amazonaws.fms#InvalidOperationException"
    | `LimitExceededException _ -> "com.amazonaws.fms#LimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.fms#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalErrorException" ->
          `InternalErrorException (Json_deserializers.internal_error_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "InvalidOperationException" ->
          `InvalidOperationException
            (Json_deserializers.invalid_operation_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_apps_list_request) -> [])
      ~input_serializer:(fun (request : put_apps_list_request) ->
        Json_serializers.put_apps_list_request_to_yojson request)
      ~shape_name:"AWSFMS_20180101.PutAppsList" ~service
      ~output_deserializer:Json_deserializers.put_apps_list_response_of_yojson ~error_deserializer

  let request context (request : put_apps_list_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_apps_list_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutNotificationChannel = struct
  let error_to_string = function
    | `InternalErrorException _ -> "com.amazonaws.fms#InternalErrorException"
    | `InvalidOperationException _ -> "com.amazonaws.fms#InvalidOperationException"
    | `ResourceNotFoundException _ -> "com.amazonaws.fms#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalErrorException" ->
          `InternalErrorException (Json_deserializers.internal_error_exception_of_yojson tree path)
      | _, "InvalidOperationException" ->
          `InvalidOperationException
            (Json_deserializers.invalid_operation_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_notification_channel_request) -> [])
      ~input_serializer:(fun (request : put_notification_channel_request) ->
        Json_serializers.put_notification_channel_request_to_yojson request)
      ~shape_name:"AWSFMS_20180101.PutNotificationChannel" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : put_notification_channel_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_notification_channel_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutPolicy = struct
  let error_to_string = function
    | `InternalErrorException _ -> "com.amazonaws.fms#InternalErrorException"
    | `InvalidInputException _ -> "com.amazonaws.fms#InvalidInputException"
    | `InvalidOperationException _ -> "com.amazonaws.fms#InvalidOperationException"
    | `InvalidTypeException _ -> "com.amazonaws.fms#InvalidTypeException"
    | `LimitExceededException _ -> "com.amazonaws.fms#LimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.fms#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalErrorException" ->
          `InternalErrorException (Json_deserializers.internal_error_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "InvalidOperationException" ->
          `InvalidOperationException
            (Json_deserializers.invalid_operation_exception_of_yojson tree path)
      | _, "InvalidTypeException" ->
          `InvalidTypeException (Json_deserializers.invalid_type_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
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
      ~shape_name:"AWSFMS_20180101.PutPolicy" ~service
      ~output_deserializer:Json_deserializers.put_policy_response_of_yojson ~error_deserializer

  let request context (request : put_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutProtocolsList = struct
  let error_to_string = function
    | `InternalErrorException _ -> "com.amazonaws.fms#InternalErrorException"
    | `InvalidInputException _ -> "com.amazonaws.fms#InvalidInputException"
    | `InvalidOperationException _ -> "com.amazonaws.fms#InvalidOperationException"
    | `LimitExceededException _ -> "com.amazonaws.fms#LimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.fms#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalErrorException" ->
          `InternalErrorException (Json_deserializers.internal_error_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "InvalidOperationException" ->
          `InvalidOperationException
            (Json_deserializers.invalid_operation_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_protocols_list_request) -> [])
      ~input_serializer:(fun (request : put_protocols_list_request) ->
        Json_serializers.put_protocols_list_request_to_yojson request)
      ~shape_name:"AWSFMS_20180101.PutProtocolsList" ~service
      ~output_deserializer:Json_deserializers.put_protocols_list_response_of_yojson
      ~error_deserializer

  let request context (request : put_protocols_list_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_protocols_list_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutResourceSet = struct
  let error_to_string = function
    | `InternalErrorException _ -> "com.amazonaws.fms#InternalErrorException"
    | `InvalidInputException _ -> "com.amazonaws.fms#InvalidInputException"
    | `InvalidOperationException _ -> "com.amazonaws.fms#InvalidOperationException"
    | `LimitExceededException _ -> "com.amazonaws.fms#LimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalErrorException" ->
          `InternalErrorException (Json_deserializers.internal_error_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "InvalidOperationException" ->
          `InvalidOperationException
            (Json_deserializers.invalid_operation_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_resource_set_request) -> [])
      ~input_serializer:(fun (request : put_resource_set_request) ->
        Json_serializers.put_resource_set_request_to_yojson request)
      ~shape_name:"AWSFMS_20180101.PutResourceSet" ~service
      ~output_deserializer:Json_deserializers.put_resource_set_response_of_yojson
      ~error_deserializer

  let request context (request : put_resource_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_resource_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  let error_to_string = function
    | `InternalErrorException _ -> "com.amazonaws.fms#InternalErrorException"
    | `InvalidInputException _ -> "com.amazonaws.fms#InvalidInputException"
    | `InvalidOperationException _ -> "com.amazonaws.fms#InvalidOperationException"
    | `LimitExceededException _ -> "com.amazonaws.fms#LimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.fms#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalErrorException" ->
          `InternalErrorException (Json_deserializers.internal_error_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "InvalidOperationException" ->
          `InvalidOperationException
            (Json_deserializers.invalid_operation_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : tag_resource_request) -> [])
      ~input_serializer:(fun (request : tag_resource_request) ->
        Json_serializers.tag_resource_request_to_yojson request)
      ~shape_name:"AWSFMS_20180101.TagResource" ~service
      ~output_deserializer:Json_deserializers.tag_resource_response_of_yojson ~error_deserializer

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  let error_to_string = function
    | `InternalErrorException _ -> "com.amazonaws.fms#InternalErrorException"
    | `InvalidInputException _ -> "com.amazonaws.fms#InvalidInputException"
    | `InvalidOperationException _ -> "com.amazonaws.fms#InvalidOperationException"
    | `ResourceNotFoundException _ -> "com.amazonaws.fms#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalErrorException" ->
          `InternalErrorException (Json_deserializers.internal_error_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "InvalidOperationException" ->
          `InvalidOperationException
            (Json_deserializers.invalid_operation_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : untag_resource_request) -> [])
      ~input_serializer:(fun (request : untag_resource_request) ->
        Json_serializers.untag_resource_request_to_yojson request)
      ~shape_name:"AWSFMS_20180101.UntagResource" ~service
      ~output_deserializer:Json_deserializers.untag_resource_response_of_yojson ~error_deserializer

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end
