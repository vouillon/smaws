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
      match (string "AccessKeyId", string "SecretAccessKey") with
      | Some access_key_id, Some secret_access_key ->
          Ok
            (Auth.make ?session_token:(string "Token") ?account_id:(string "AccountId") ?expiration
               ~access_key_id ~secret_access_key ())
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

(** Static keys of a profile in the shared credentials and config files ([AWS_PROFILE], default
    "default"; [AWS_SHARED_CREDENTIALS_FILE] / [AWS_CONFIG_FILE] override the paths). Profiles that
    delegate (role_arn, credential_process, SSO) are reported as not supported yet. *)
let shared_files ?(getenv = Sys.getenv_opt) ?profile () =
  let ( let* ) = Result.bind in
  let profile =
    match profile with
    | Some profile -> profile
    | None -> Option.value (getenv_nonempty getenv "AWS_PROFILE") ~default:"default"
  in
  let load variable name =
    match shared_file getenv ~variable ~name with Some path -> sections path | None -> Ok []
  in
  let* credentials = load "AWS_SHARED_CREDENTIALS_FILE" "credentials" in
  let* config = load "AWS_CONFIG_FILE" "config" in
  let values =
    List.concat_map
      (fun sections -> Option.to_list (List.assoc_opt profile sections))
      [ credentials; config_profiles config ]
    |> List.concat
  in
  let value name =
    Option.bind (List.assoc_opt name values) (fun v ->
        match String.trim v with "" -> None | v -> Some v)
  in
  match (value "aws_access_key_id", value "aws_secret_access_key") with
  | Some access_key_id, Some secret_access_key ->
      Ok
        (Auth.make ?session_token:(value "aws_session_token") ?account_id:(value "aws_account_id")
           ~access_key_id ~secret_access_key ())
  | _ ->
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
      Error
        (match (values, delegated) with
        | [], _ -> Printf.sprintf "profile %S not found in the shared files" profile
        | _, [] ->
            Printf.sprintf "profile %S has no aws_access_key_id / aws_secret_access_key" profile
        | _, keys ->
            Printf.sprintf "profile %S uses %s, which is not supported yet" profile
              (String.concat ", " keys))

(* An IPv4 literal in 127.0.0.0/8: four decimal octets, the first being 127. A prefix test would
   also accept host names such as "127.attacker.example". *)
let is_ipv4_loopback host =
  match String.split_on_char '.' host with
  | [ "127"; _; _; _ ] as octets ->
      List.for_all
        (fun octet ->
          octet <> ""
          && String.for_all (function '0' .. '9' -> true | _ -> false) octet
          && int_of_string octet <= 255)
        octets
  | _ -> false

(** Hosts the container credentials endpoint may use over plain HTTP, as the AWS SDKs require. *)
let allowed_container_host uri =
  match (Uri.scheme uri, Uri.host uri) with
  | Some "https", Some _ -> true
  | Some "http", Some host ->
      List.mem host [ "localhost"; "::1"; "169.254.170.2"; "169.254.170.23"; "fd00:ec2::23" ]
      || is_ipv4_loopback host
  | _ -> false
