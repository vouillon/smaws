open Smaws_Lib.Auth

let load_ini_file_res file_path =
  try Ok (Ini.load_ini file_path) with
  | Eio.Exn.Io _ as ex ->
      Error
        (AuthError (Fmt.str "Unable to load %s: %a" (Eio.Path.native_exn file_path) Eio.Exn.pp ex))
  | Smaws_Lib.Ini.InvalidFormat message ->
      Error
        (AuthError (Fmt.str "Invalid INI format in %s: %s" (Eio.Path.native_exn file_path) message))

let shared_file_path env ~variable ~name =
  match Sys.getenv_opt variable |> Option.map String.trim with
  | Some path when path <> "" -> Eio.Path.(Eio.Stdenv.fs env / path)
  | _ ->
      let home_dir = Sys.getenv "HOME" in
      Eio.Path.(Eio.Stdenv.fs env / home_dir / ".aws" / name)

let load_credentials_profiles env =
  load_ini_file_res
    (shared_file_path env ~variable:"AWS_SHARED_CREDENTIALS_FILE" ~name:"credentials")

let load_config_profiles env =
  load_ini_file_res (shared_file_path env ~variable:"AWS_CONFIG_FILE" ~name:"config")
  |> Result.map (fun kvps ->
      List.filter_map
        (fun (section_name, values) ->
          match section_name with
          | "default" -> Some (section_name, values)
          | s when String.starts_with ~prefix:"profile " s ->
              Some (String.sub s 8 (String.length s - 8) |> String.trim, values)
          | _ -> None)
        kvps)

type profile = {
  aws_access_key_id : string;
  aws_secret_access_key : string;
  aws_session_token : string option;
  aws_account_id : string option;
}

let read_profile profile_name profile_values =
  match profile_values with
  | [] -> raise (AuthError (Fmt.str "Unable to find profile '%s' in credentials file" profile_name))
  | profile_values -> (
      match
        ( profile_values |> List.assoc_opt "aws_access_key_id",
          profile_values |> List.assoc_opt "aws_secret_access_key",
          profile_values |> List.assoc_opt "aws_session_token" )
      with
      | Some aws_access_key, Some aws_secret_key, aws_session_token ->
          {
            aws_access_key_id = aws_access_key;
            aws_secret_access_key = aws_secret_key;
            aws_session_token;
            aws_account_id = List.assoc_opt "aws_account_id" profile_values;
          }
      | _ ->
          raise
            (AuthError
               (Fmt.str "Profile '%s' missing aws_access_key_id or aws_secret_access_key"
                  profile_name)))

let resolve env ?profile_name () =
  try
    let profile_name =
      match profile_name with
      | Some profile_name -> profile_name
      | None -> (
          match Sys.getenv_opt "AWS_PROFILE" |> Option.map String.trim with
          | Some profile_name when profile_name <> "" -> profile_name
          | _ -> "default")
    in
    Logs.debug (fun s -> s "fromProfile: using profile %s" profile_name);
    let credentials_file = load_credentials_profiles env in
    let config_file = load_config_profiles env in

    (* Merge values from both files for the requested profile, credentials file first. *)
    let profile_values =
      match (credentials_file, config_file) with
      | Error e, Error _ -> raise e
      | credentials_file, config_file ->
          let values_of = function
            | Ok sections -> Option.value (List.assoc_opt profile_name sections) ~default:[]
            | Error _ -> []
          in
          values_of credentials_file @ values_of config_file
    in

    let { aws_access_key_id; aws_secret_access_key; aws_session_token; aws_account_id } =
      read_profile profile_name profile_values
    in
    make ?session_token:aws_session_token ?account_id:aws_account_id
      ~access_key_id:aws_access_key_id ~secret_access_key:aws_secret_access_key ()
  with Not_found ->
    raise (AuthError "Unable to find $HOME in environment for loading AWS profile")
