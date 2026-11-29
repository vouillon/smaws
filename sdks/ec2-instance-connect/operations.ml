open Types
open Service_metadata

module Errors = struct
  type t =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AuthException of auth_exception
    | `EC2InstanceNotFoundException of ec2_instance_not_found_exception
    | `EC2InstanceStateInvalidException of ec2_instance_state_invalid_exception
    | `EC2InstanceUnavailableException of ec2_instance_unavailable_exception
    | `InvalidArgsException of invalid_args_exception
    | `ServiceException of service_exception
    | `ThrottlingException of throttling_exception
    | `EC2InstanceTypeInvalidException of ec2_instance_type_invalid_exception
    | `SerialConsoleAccessDisabledException of serial_console_access_disabled_exception
    | `SerialConsoleSessionLimitExceededException of serial_console_session_limit_exceeded_exception
    | `SerialConsoleSessionUnavailableException of serial_console_session_unavailable_exception
    | `SerialConsoleSessionUnsupportedException of serial_console_session_unsupported_exception ]

  let error_to_string = function
    | `AuthException _ -> "com.amazonaws.ec2instanceconnect#AuthException"
    | `EC2InstanceNotFoundException _ ->
        "com.amazonaws.ec2instanceconnect#EC2InstanceNotFoundException"
    | `EC2InstanceStateInvalidException _ ->
        "com.amazonaws.ec2instanceconnect#EC2InstanceStateInvalidException"
    | `EC2InstanceUnavailableException _ ->
        "com.amazonaws.ec2instanceconnect#EC2InstanceUnavailableException"
    | `InvalidArgsException _ -> "com.amazonaws.ec2instanceconnect#InvalidArgsException"
    | `ServiceException _ -> "com.amazonaws.ec2instanceconnect#ServiceException"
    | `ThrottlingException _ -> "com.amazonaws.ec2instanceconnect#ThrottlingException"
    | `EC2InstanceTypeInvalidException _ ->
        "com.amazonaws.ec2instanceconnect#EC2InstanceTypeInvalidException"
    | `SerialConsoleAccessDisabledException _ ->
        "com.amazonaws.ec2instanceconnect#SerialConsoleAccessDisabledException"
    | `SerialConsoleSessionLimitExceededException _ ->
        "com.amazonaws.ec2instanceconnect#SerialConsoleSessionLimitExceededException"
    | `SerialConsoleSessionUnavailableException _ ->
        "com.amazonaws.ec2instanceconnect#SerialConsoleSessionUnavailableException"
    | `SerialConsoleSessionUnsupportedException _ ->
        "com.amazonaws.ec2instanceconnect#SerialConsoleSessionUnsupportedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AuthException" -> `AuthException (Json_deserializers.auth_exception_of_yojson tree path)
      | _, "EC2InstanceNotFoundException" ->
          `EC2InstanceNotFoundException
            (Json_deserializers.ec2_instance_not_found_exception_of_yojson tree path)
      | _, "EC2InstanceStateInvalidException" ->
          `EC2InstanceStateInvalidException
            (Json_deserializers.ec2_instance_state_invalid_exception_of_yojson tree path)
      | _, "EC2InstanceUnavailableException" ->
          `EC2InstanceUnavailableException
            (Json_deserializers.ec2_instance_unavailable_exception_of_yojson tree path)
      | _, "InvalidArgsException" ->
          `InvalidArgsException (Json_deserializers.invalid_args_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "EC2InstanceTypeInvalidException" ->
          `EC2InstanceTypeInvalidException
            (Json_deserializers.ec2_instance_type_invalid_exception_of_yojson tree path)
      | _, "SerialConsoleAccessDisabledException" ->
          `SerialConsoleAccessDisabledException
            (Json_deserializers.serial_console_access_disabled_exception_of_yojson tree path)
      | _, "SerialConsoleSessionLimitExceededException" ->
          `SerialConsoleSessionLimitExceededException
            (Json_deserializers.serial_console_session_limit_exceeded_exception_of_yojson tree path)
      | _, "SerialConsoleSessionUnavailableException" ->
          `SerialConsoleSessionUnavailableException
            (Json_deserializers.serial_console_session_unavailable_exception_of_yojson tree path)
      | _, "SerialConsoleSessionUnsupportedException" ->
          `SerialConsoleSessionUnsupportedException
            (Json_deserializers.serial_console_session_unsupported_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)
end

module SendSSHPublicKey = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AuthException of auth_exception
    | `EC2InstanceNotFoundException of ec2_instance_not_found_exception
    | `EC2InstanceStateInvalidException of ec2_instance_state_invalid_exception
    | `EC2InstanceUnavailableException of ec2_instance_unavailable_exception
    | `InvalidArgsException of invalid_args_exception
    | `ServiceException of service_exception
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
      ~endpoint_params:(fun (_ : send_ssh_public_key_request) -> [])
      ~input_serializer:(fun (request : send_ssh_public_key_request) ->
        Json_serializers.send_ssh_public_key_request_to_yojson request)
      ~shape_name:"AWSEC2InstanceConnectService.SendSSHPublicKey" ~service
      ~output_deserializer:Json_deserializers.send_ssh_public_key_response_of_yojson
      ~error_deserializer

  let request context (request : send_ssh_public_key_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : send_ssh_public_key_request) =
    Smaws_Lib.Direct.call context operation request
end

module SendSerialConsoleSSHPublicKey = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AuthException of auth_exception
    | `EC2InstanceNotFoundException of ec2_instance_not_found_exception
    | `EC2InstanceStateInvalidException of ec2_instance_state_invalid_exception
    | `EC2InstanceTypeInvalidException of ec2_instance_type_invalid_exception
    | `EC2InstanceUnavailableException of ec2_instance_unavailable_exception
    | `InvalidArgsException of invalid_args_exception
    | `SerialConsoleAccessDisabledException of serial_console_access_disabled_exception
    | `SerialConsoleSessionLimitExceededException of serial_console_session_limit_exceeded_exception
    | `SerialConsoleSessionUnavailableException of serial_console_session_unavailable_exception
    | `SerialConsoleSessionUnsupportedException of serial_console_session_unsupported_exception
    | `ServiceException of service_exception
    | `ThrottlingException of throttling_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)
  let error_deserializer tree path = Errors.error_deserializer tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : send_serial_console_ssh_public_key_request) -> [])
      ~input_serializer:(fun (request : send_serial_console_ssh_public_key_request) ->
        Json_serializers.send_serial_console_ssh_public_key_request_to_yojson request)
      ~shape_name:"AWSEC2InstanceConnectService.SendSerialConsoleSSHPublicKey" ~service
      ~output_deserializer:Json_deserializers.send_serial_console_ssh_public_key_response_of_yojson
      ~error_deserializer

  let request context (request : send_serial_console_ssh_public_key_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : send_serial_console_ssh_public_key_request) =
    Smaws_Lib.Direct.call context operation request
end
