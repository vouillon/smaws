open Smaws_Lib.Json.SerializeHelpers
open Types

let serial_port_to_yojson = int_to_yojson
let instance_id_to_yojson = string_to_yojson
let ssh_public_key_to_yojson = string_to_yojson

let send_serial_console_ssh_public_key_request_to_yojson
    (x : send_serial_console_ssh_public_key_request) =
  assoc_to_yojson
    [
      ("SSHPublicKey", Some (ssh_public_key_to_yojson x.ssh_public_key));
      ("SerialPort", option_to_yojson serial_port_to_yojson x.serial_port);
      ("InstanceId", Some (instance_id_to_yojson x.instance_id));
    ]

let instance_os_user_to_yojson = string_to_yojson
let availability_zone_to_yojson = string_to_yojson

let send_ssh_public_key_request_to_yojson (x : send_ssh_public_key_request) =
  assoc_to_yojson
    [
      ("AvailabilityZone", option_to_yojson availability_zone_to_yojson x.availability_zone);
      ("SSHPublicKey", Some (ssh_public_key_to_yojson x.ssh_public_key));
      ("InstanceOSUser", Some (instance_os_user_to_yojson x.instance_os_user));
      ("InstanceId", Some (instance_id_to_yojson x.instance_id));
    ]
