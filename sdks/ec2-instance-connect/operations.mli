open Types

module Errors : sig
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

  val error_to_string : t -> string
end
[@@ocaml.doc
  "The errors of the service's operations: the protocol's errors and every error that an operation \
   declares. Each operation narrows it to its own [errors]."]

module SendSSHPublicKey : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AuthException of auth_exception
    | `EC2InstanceNotFoundException of ec2_instance_not_found_exception
    | `EC2InstanceStateInvalidException of ec2_instance_state_invalid_exception
    | `EC2InstanceUnavailableException of ec2_instance_unavailable_exception
    | `InvalidArgsException of invalid_args_exception
    | `ServiceException of service_exception
    | `ThrottlingException of throttling_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (send_ssh_public_key_request, send_ssh_public_key_response, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    send_ssh_public_key_request ->
    (send_ssh_public_key_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    send_ssh_public_key_request ->
    ( send_ssh_public_key_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Pushes an SSH public key to the specified EC2 instance for use by the specified user. The key \
   remains for 60 seconds. For more information, see {{: \
   https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/Connect-using-EC2-Instance-Connect.html \
   }Connect to your Linux instance using EC2 Instance Connect} in the {i Amazon EC2 User Guide}."]

module SendSerialConsoleSSHPublicKey : sig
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
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( send_serial_console_ssh_public_key_request,
      send_serial_console_ssh_public_key_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    send_serial_console_ssh_public_key_request ->
    (send_serial_console_ssh_public_key_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    send_serial_console_ssh_public_key_request ->
    ( send_serial_console_ssh_public_key_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Pushes an SSH public key to the specified EC2 instance. The key remains for 60 seconds, which \
   gives you 60 seconds to establish a serial console connection to the instance using SSH. For \
   more information, see {{: \
   https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-serial-console.html }EC2 Serial \
   Console} in the {i Amazon EC2 User Guide}."]
