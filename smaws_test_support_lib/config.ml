let dummy : Smaws_Lib.Config.t =
  {
    resolveRegion = (fun () -> "us-east-1");
    endpoint = None;
    use_fips = false;
    use_dual_stack = false;
    account_id_endpoint_mode = Preferred;
    sts_use_global_endpoint = false;
    retry_mode = Standard;
    max_attempts = 1;
  }

(** Fixed credentials, so that tests never fall back to the default chain (and the developer's own
    credentials). *)
let credentials () : Smaws_Lib.Auth.t =
  {
    access_key_id = "hello";
    secret_access_key = "world";
    session_token = None;
    account_id = None;
    expiration = None;
  }
