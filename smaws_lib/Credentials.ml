(** Credential sources that need no I/O beyond reading environment variables and local files.
    Sources that need HTTP (container endpoint, EC2 instance metadata) and caching live in
    {!Runner.Make}, so every transport gets them. *)

type getenv = string -> string option

let getenv_nonempty (getenv : getenv) name =
  Option.bind (getenv name) (fun value ->
      match String.trim value with "" -> None | value -> Some value)

(** Parse the JSON document served by the container credentials endpoint and by EC2 instance
    metadata ([AccessKeyId], [SecretAccessKey], [Token], [Expiration], optional [AccountId]). *)
let of_json body : (Auth.t, string) result =
  match Yojson.Safe.from_string body with
  | exception Yojson.Json_error message -> Error ("invalid credentials document: " ^ message)
  | `Assoc fields -> (
      let string name =
        match List.assoc_opt name fields with Some (`String s) -> Some s | _ -> None
      in
      let expiration =
        Option.bind (string "Expiration") (fun s ->
            match Ptime.of_rfc3339 s with
            | Ok (time, _, _) -> Some (Ptime.to_float_s time)
            | Error _ -> None)
      in
      let session_token =
        match string "Token" with Some _ as t -> t | None -> string "SessionToken"
      in
      match (string "AccessKeyId", string "SecretAccessKey") with
      | Some access_key_id, Some secret_access_key ->
          Ok
            (Auth.make ?session_token ?account_id:(string "AccountId") ?expiration ~access_key_id
               ~secret_access_key ())
      | _ ->
          Error
            (Printf.sprintf "credentials document without keys%s"
               (match string "Message" with Some m -> ": " ^ m | None -> "")))
  | _ -> Error "credentials document is not a JSON object"

(** [AWS_ACCESS_KEY_ID], [AWS_SECRET_ACCESS_KEY], optional [AWS_SESSION_TOKEN] and [AWS_ACCOUNT_ID].
    This is also how AWS Lambda provides the function's credentials. *)
let environment ?(getenv = Sys.getenv_opt) () =
  let var = getenv_nonempty getenv in
  match (var "AWS_ACCESS_KEY_ID", var "AWS_SECRET_ACCESS_KEY") with
  | Some access_key_id, Some secret_access_key ->
      Ok
        (Auth.make ?session_token:(var "AWS_SESSION_TOKEN") ?account_id:(var "AWS_ACCOUNT_ID")
           ~access_key_id ~secret_access_key ())
  | _ -> Error "AWS_ACCESS_KEY_ID / AWS_SECRET_ACCESS_KEY not set"

let home getenv = getenv_nonempty getenv "HOME"

let shared_file getenv ~variable ~name =
  match getenv_nonempty getenv variable with
  | Some path -> Some path
  | None ->
      Option.map (fun home -> Filename.concat (Filename.concat home ".aws") name) (home getenv)

let sections path =
  if Sys.file_exists path then (
    match Ini.load_file path with
    | sections -> Ok sections
    | exception (Ini.InvalidFormat message | Sys_error message) ->
        Error (Printf.sprintf "%s: %s" path message))
  else Ok []

(* In ~/.aws/config, profiles are "[profile name]" except "[default]". *)
let config_profiles sections =
  List.filter_map
    (fun (name, values) ->
      if String.equal name "default" then Some (name, values)
      else if String.starts_with ~prefix:"profile " name then
        Some (String.trim (String.sub name 8 (String.length name - 8)), values)
      else None)
    sections

let profile_name ?(getenv = Sys.getenv_opt) ?profile () =
  match profile with
  | Some profile -> profile
  | None -> Option.value (getenv_nonempty getenv "AWS_PROFILE") ~default:"default"

(* The sections of the shared credentials file and of the shared config file. *)
let load_shared_files getenv =
  let ( let* ) = Result.bind in
  let load variable name =
    match shared_file getenv ~variable ~name with Some path -> sections path | None -> Ok []
  in
  let* credentials = load "AWS_SHARED_CREDENTIALS_FILE" "credentials" in
  let* config = load "AWS_CONFIG_FILE" "config" in
  Ok (credentials, config)

let trimmed values name =
  Option.bind (List.assoc_opt name values) (fun v ->
      match String.trim v with "" -> None | v -> Some v)

(** The settings of [profile] from the shared credentials file and the shared config file (where
    profiles are "[profile name]"), credentials file first; [[]] when the profile is in neither. *)
let profile_values ?(getenv = Sys.getenv_opt) ~profile () =
  load_shared_files getenv
  |> Result.map (fun (credentials, config) ->
      List.concat_map
        (fun sections -> Option.to_list (List.assoc_opt profile sections))
        [ credentials; config_profiles config ]
      |> List.concat)

(** The [[sso-session name]] section of the shared config file. *)
let sso_session ?(getenv = Sys.getenv_opt) name =
  load_shared_files getenv
  |> Result.map (fun (_, config) -> List.assoc_opt ("sso-session " ^ name) config)

let static_keys ~profile values =
  match (trimmed values "aws_access_key_id", trimmed values "aws_secret_access_key") with
  | Some access_key_id, Some secret_access_key ->
      Ok
        (Auth.make
           ?session_token:(trimmed values "aws_session_token")
           ?account_id:(trimmed values "aws_account_id") ~access_key_id ~secret_access_key ())
  | _ ->
      Error (Printf.sprintf "profile %S has no aws_access_key_id / aws_secret_access_key" profile)

(** Static keys of a profile in the shared credentials and config files ([AWS_PROFILE], default
    "default"; [AWS_SHARED_CREDENTIALS_FILE] / [AWS_CONFIG_FILE] override the paths). Profiles that
    delegate (role_arn, credential_process, SSO) are resolved by [Runner.Make.profile] instead. *)
let shared_files ?(getenv = Sys.getenv_opt) ?profile () =
  let profile = profile_name ~getenv ?profile () in
  Result.bind (profile_values ~getenv ~profile ()) (fun values ->
      if values = [] then Error (Printf.sprintf "profile %S not found in the shared files" profile)
      else (
        match static_keys ~profile values with
        | Ok credentials -> Ok credentials
        | Error _ as error -> (
            let delegated =
              List.filter
                (fun key -> List.mem_assoc key values)
                [
                  "role_arn";
                  "credential_process";
                  "sso_session";
                  "sso_start_url";
                  "web_identity_token_file";
                ]
            in
            match delegated with
            | [] -> error
            | keys ->
                Error
                  (Printf.sprintf "profile %S uses %s, which needs Runner.Make.profile" profile
                     (String.concat ", " keys)))))

(** The region from [AWS_REGION], then [AWS_DEFAULT_REGION], then the profile's [region] setting, as
    the AWS SDKs resolve it. *)
let region ?(getenv = Sys.getenv_opt) ?profile () =
  match (getenv_nonempty getenv "AWS_REGION", getenv_nonempty getenv "AWS_DEFAULT_REGION") with
  | Some region, _ | None, Some region -> Some region
  | None, None ->
      let profile = profile_name ~getenv ?profile () in
      Option.bind
        (Result.to_option (profile_values ~getenv ~profile ()))
        (fun values -> trimmed values "region")

(** The account of an IAM ARN ([arn:aws:iam::123456789012:role/name]). *)
let account_of_arn arn =
  match String.split_on_char ':' arn with
  | "arn" :: _ :: _ :: _ :: account :: _ when account <> "" -> Some account
  | _ -> None

(** Run a [credential_process] command (through [/bin/sh], as the AWS SDKs do) and parse its output:
    [{"Version": 1, "AccessKeyId", "SecretAccessKey", "SessionToken", "Expiration"}]. The call
    blocks; such commands are expected to be short-lived. *)
let rec close_process_in_retry channel =
  try Ok (Unix.close_process_in channel) with
  | Unix.Unix_error (Unix.EINTR, _, _) -> close_process_in_retry channel
  | Unix.Unix_error (error, _, _) -> Error (Unix.error_message error)
  | Sys_error message -> Error message

let process command =
  match Unix.open_process_in command with
  | exception Unix.Unix_error (error, _, _) -> Error (Unix.error_message error)
  | channel -> (
      let output =
        try Ok (In_channel.input_all channel) with Sys_error message -> Error message
      in
      let status = close_process_in_retry channel in
      match (output, status) with
      | Error message, _ -> Error ("credential_process read failed: " ^ message)
      | _, Error message -> Error ("credential_process close failed: " ^ message)
      | Ok output, Ok (Unix.WEXITED 0) -> (
          match Yojson.Safe.from_string output with
          | exception Yojson.Json_error message -> Error ("credential_process output: " ^ message)
          | `Assoc fields when List.assoc_opt "Version" fields <> Some (`Int 1) ->
              Error "credential_process output must have \"Version\": 1"
          | _ -> of_json output)
      | Ok _, Ok (Unix.WEXITED code) ->
          Error (Printf.sprintf "credential_process exited with code %d" code)
      | Ok _, Ok (Unix.WSIGNALED _ | Unix.WSTOPPED _) -> Error "credential_process was killed")

(** The SSO token cache file for an [sso_session] name or a legacy start URL. *)
let sso_cache_file ?(getenv = Sys.getenv_opt) key =
  Option.map
    (fun home ->
      List.fold_left Filename.concat home
        [ ".aws"; "sso"; "cache"; Digestif.SHA1.(to_hex (digest_string key)) ^ ".json" ])
    (home getenv)

(* An IPv4 literal in 127.0.0.0/8: four decimal octets, the first being 127. A prefix test would
   also accept host names such as "127.attacker.example". *)
let is_ipv4_loopback host =
  match String.split_on_char '.' host with
  | [ "127"; _; _; _ ] as octets ->
      List.for_all
        (fun octet ->
          octet <> ""
          && String.for_all (function '0' .. '9' -> true | _ -> false) octet
          && match int_of_string_opt octet with Some n -> n <= 255 | None -> false)
        octets
  | _ -> false

(** Hosts the container credentials endpoint may use over plain HTTP, as the AWS SDKs require. *)
let allowed_container_host uri =
  match (Option.map String.lowercase_ascii (Uri.scheme uri), Uri.host uri) with
  | Some "https", Some _ -> true
  | Some "http", Some host ->
      let host = String.lowercase_ascii host in
      List.mem host [ "localhost"; "::1"; "169.254.170.2"; "169.254.170.23"; "fd00:ec2::23" ]
      || is_ipv4_loopback host
  | _ -> false
