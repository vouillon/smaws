(** Live smoke test against real AWS: one read-only call per protocol and endpoint shape.

    - STS GetCallerIdentity (awsQuery, regional endpoint)
    - IAM ListUsers (awsQuery, global endpoint signed for us-east-1)
    - DynamoDB ListTables (awsJson 1.0, account-id endpoint rules)
    - SQS ListQueues (awsJson 1.0, awsQueryCompatible)
    - KMS ListKeys (awsJson 1.1)

    Nothing is created, modified or deleted. Each line shows the endpoint the rule set resolved to
    and the outcome. Resource names are not printed, only counts, and 12-digit account ids (in
    account-based endpoints or error messages) are masked.

    Run: [dune exec sdks_examples/live_smoke_test.exe -- [region] [profile]]

    The region defaults to AWS_REGION, then AWS_DEFAULT_REGION, then us-east-1; credentials come
    from the default chain (environment, the given profile of ~/.aws or AWS_PROFILE, container
    endpoint, EC2 instance metadata). AWS_USE_FIPS_ENDPOINT=true or AWS_USE_DUALSTACK_ENDPOINT=true
    switch the endpoint variants. *)

open Smaws_Lib

let count = function None -> 0 | Some l -> List.length l

(* Endpoints can embed the account id (DynamoDB's <account>.ddb hosts) and AWS error messages
   often quote ARNs: hide every 12-digit account id. *)
let mask_account_ids =
  Str.global_replace
    (Str.regexp (String.concat "" (List.init 12 (fun _ -> "[0-9]"))))
    "<account-id>"

let report ~config ~service name result =
  let endpoint =
    match Service.request_endpoint ~params:[] ~config ~service () with
    | Ok endpoint -> Uri.to_string endpoint.uri
    | Error message -> "<no endpoint: " ^ message ^ ">"
    | exception Auth.AuthError message -> "<no credentials: " ^ message ^ ">"
  in
  let outcome, ok =
    match result with Ok summary -> ("OK    " ^ summary, true) | Error e -> ("FAILED " ^ e, false)
  in
  Fmt.pr "%s@." (mask_account_ids (Printf.sprintf "%-28s %-50s %s" name endpoint outcome));
  ok

let with_request_id summary (r : _ Response.t) =
  summary r.response ^ " (request id " ^ Option.value r.metadata.request_id ~default:"-" ^ ")"

let () =
  let region =
    match Sys.argv with
    | [| _; region |] | [| _; region; _ |] -> region
    | _ -> (
        match Sys.getenv_opt "AWS_REGION" with
        | Some region -> region
        | None -> Sys.getenv_opt "AWS_DEFAULT_REGION" |> Option.value ~default:"us-east-1")
  in
  let profile_name = match Sys.argv with [| _; _; profile |] -> Some profile | _ -> None in
  Eio_main.run @@ fun env ->
  Eio.Switch.run @@ fun sw ->
  let config =
    Config.make
      ~resolveRegion:(fun () -> region)
      ~resolveAuth:(fun () -> raise (Auth.AuthError "replaced by the default chain"))
      ()
  in
  let getenv name =
    match (profile_name, name) with
    | Some profile, "AWS_PROFILE" -> Some profile
    | _ -> Sys.getenv_opt name
  in
  let context =
    Context.make_with_eio_http ~sw ~config env |> Direct.use_default_credentials ~getenv
  in
  let config = Context.config context in
  Fmt.pr "Region %s, FIPS %b, dual-stack %b@.@." region config.use_fips config.use_dual_stack;
  let results =
    let open Smaws_Clients in
    [
      report ~config ~service:STS.Service_metadata.service "STS GetCallerIdentity"
        (STS.GetCallerIdentity.request_with_metadata context
           (STS.make_get_caller_identity_request ())
        |> Result.map (with_request_id (fun _ -> "caller identity returned"))
        |> Result.map_error (fun (e, _) -> STS.GetCallerIdentity.error_to_string e));
      report ~config ~service:IAM.Service_metadata.service "IAM ListUsers"
        (IAM.ListUsers.request_with_metadata context (IAM.make_list_users_request ())
        |> Result.map
             (with_request_id (fun (r : IAM.Types.list_users_response) ->
                  Printf.sprintf "%d user(s)" (List.length r.users)))
        |> Result.map_error (fun (e, _) -> IAM.ListUsers.error_to_string e));
      report ~config ~service:DynamoDB.Service_metadata.service "DynamoDB ListTables"
        (DynamoDB.ListTables.request_with_metadata context (DynamoDB.make_list_tables_input ())
        |> Result.map
             (with_request_id (fun (r : DynamoDB.Types.list_tables_output) ->
                  Printf.sprintf "%d table(s)" (count r.table_names)))
        |> Result.map_error (fun (e, _) -> DynamoDB.ListTables.error_to_string e));
      report ~config ~service:SQS.Service_metadata.service "SQS ListQueues"
        (SQS.ListQueues.request_with_metadata context (SQS.make_list_queues_request ())
        |> Result.map
             (with_request_id (fun (r : SQS.Types.list_queues_result) ->
                  Printf.sprintf "%d queue(s)" (count r.queue_urls)))
        |> Result.map_error (fun (e, _) -> SQS.ListQueues.error_to_string e));
      report ~config ~service:KMS.Service_metadata.service "KMS ListKeys"
        (KMS.ListKeys.request_with_metadata context (KMS.make_list_keys_request ())
        |> Result.map
             (with_request_id (fun (r : KMS.Types.list_keys_response) ->
                  Printf.sprintf "%d key(s)" (count r.keys)))
        |> Result.map_error (fun (e, _) -> KMS.ListKeys.error_to_string e));
    ]
  in
  let failures = List.length (List.filter not results) in
  Fmt.pr "@.%d/%d calls succeeded@." (List.length results - failures) (List.length results);
  exit (if failures = 0 then 0 else 1)
