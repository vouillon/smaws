type custom_endpoint = { uri : Uri.t option; headers : (string * string) list option }

type account_id_endpoint_mode =
  | Preferred  (** Use account-based endpoints when the account id is known *)
  | Disabled  (** Never use account-based endpoints *)
  | Required  (** Fail when the account id is unknown *)

type t = {
  resolveRegion : unit -> string;
  endpoint : custom_endpoint option;
  use_fips : bool;  (** Bound to the [AWS::UseFIPS] endpoint built-in *)
  use_dual_stack : bool;  (** Bound to the [AWS::UseDualStack] endpoint built-in *)
  account_id_endpoint_mode : account_id_endpoint_mode;
      (** Bound to the [AWS::Auth::AccountIdEndpointMode] endpoint built-in *)
  sts_use_global_endpoint : bool;
      (** Bound to the [AWS::STS::UseGlobalEndpoint] endpoint built-in: whether STS requests in the
          legacy global regions go to the global endpoint ([sts.amazonaws.com]) *)
  retry_mode : Retry.mode;  (** [AWS_RETRY_MODE] or the profile's [retry_mode] *)
  max_attempts : int;
      (** Attempts per call, the first included ([AWS_MAX_ATTEMPTS] or the profile's [max_attempts];
          3 by default) *)
}

let string_of_account_id_endpoint_mode = function
  | Preferred -> "preferred"
  | Disabled -> "disabled"
  | Required -> "required"

(* Empty values count as unset. *)
let env_setting name =
  Option.bind (Sys.getenv_opt name) (fun value ->
      match String.lowercase_ascii (String.trim value) with "" -> None | value -> Some value)

let invalid_setting name value =
  invalid_arg (Printf.sprintf "Invalid value %S for the %s environment variable" value name)

let env_flag name = env_setting name |> Option.map (( = ) "true") |> Option.value ~default:false
let default_use_fips () = env_flag "AWS_USE_FIPS_ENDPOINT"
let default_use_dual_stack () = env_flag "AWS_USE_DUALSTACK_ENDPOINT"

(** [AWS_ACCOUNT_ID_ENDPOINT_MODE], [preferred] by default. *)
let default_account_id_endpoint_mode () =
  let name = "AWS_ACCOUNT_ID_ENDPOINT_MODE" in
  env_setting name
  |> Option.map (function
    | "preferred" -> Preferred
    | "disabled" -> Disabled
    | "required" -> Required
    | value -> invalid_setting name value)
  |> Option.value ~default:Preferred

(** [AWS_STS_REGIONAL_ENDPOINTS]: [legacy] selects the global endpoint, [regional] (the default) the
    regional ones. *)
let default_sts_use_global_endpoint () =
  let name = "AWS_STS_REGIONAL_ENDPOINTS" in
  env_setting name
  |> Option.map (function
    | "legacy" -> true
    | "regional" -> false
    | value -> invalid_setting name value)
  |> Option.value ~default:false

(* A setting from the environment, then the AWS_PROFILE profile of the shared files. *)
let setting ~env ~profile_key =
  match env_setting env with
  | Some value -> Some (env, value)
  | None ->
      let profile = Credentials.profile_name () in
      Option.bind
        (Result.to_option (Credentials.profile_values ~profile ()))
        (fun values ->
          Option.map
            (fun value -> (profile_key, String.lowercase_ascii value))
            (Credentials.trimmed values profile_key))

(** [AWS_RETRY_MODE] / [retry_mode]: [standard] (the default; [legacy] means the same here) or
    [adaptive]. *)
let default_retry_mode () =
  match setting ~env:"AWS_RETRY_MODE" ~profile_key:"retry_mode" with
  | None | Some (_, ("standard" | "legacy")) -> Retry.Standard
  | Some (_, "adaptive") -> Retry.Adaptive
  | Some (name, value) -> invalid_setting name value

(** [AWS_MAX_ATTEMPTS] / [max_attempts]: a positive integer, 3 by default. *)
let default_max_attempts () =
  match setting ~env:"AWS_MAX_ATTEMPTS" ~profile_key:"max_attempts" with
  | None -> 3
  | Some (name, value) -> (
      match int_of_string_opt value with Some n when n >= 1 -> n | _ -> invalid_setting name value)

(** The default configuration: settings from the environment and the [AWS_PROFILE] profile.
    Credentials are not part of the configuration: contexts resolve them (see {!Context.make}). *)
let defaultConfig () =
  (* AWS_REGION, AWS_DEFAULT_REGION, then the profile's region setting; us-east-1 otherwise.
     Resolved once so requests do not re-read ~/.aws/{config,credentials} on every call. *)
  let region = Credentials.region () |> Option.value ~default:"us-east-1" in
  let resolveRegion () = region in
  {
    resolveRegion;
    endpoint = None;
    use_fips = default_use_fips ();
    use_dual_stack = default_use_dual_stack ();
    account_id_endpoint_mode = default_account_id_endpoint_mode ();
    sts_use_global_endpoint = default_sts_use_global_endpoint ();
    retry_mode = default_retry_mode ();
    max_attempts = default_max_attempts ();
  }

let make ?endpoint ?(use_fips = default_use_fips ()) ?(use_dual_stack = default_use_dual_stack ())
    ?(account_id_endpoint_mode = default_account_id_endpoint_mode ())
    ?(sts_use_global_endpoint = default_sts_use_global_endpoint ())
    ?(retry_mode = default_retry_mode ()) ?(max_attempts = default_max_attempts ()) ~resolveRegion
    () =
  {
    resolveRegion;
    endpoint;
    use_fips;
    use_dual_stack;
    account_id_endpoint_mode;
    sts_use_global_endpoint;
    retry_mode;
    max_attempts;
  }
