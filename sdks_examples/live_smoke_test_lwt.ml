(** The Lwt twin of [live_smoke_test]: the same read-only calls, run with [smaws-lwt] over
    cohttp-lwt-unix from the generated [operation] values.

    Run: [dune exec sdks_examples/live_smoke_test_lwt.exe -- [region] [profile]]

    Credentials come from the Lwt default chain (environment, the given profile or AWS_PROFILE,
    container endpoint, EC2 instance metadata). Nothing is created, modified or deleted; resource
    names are not printed and 12-digit account ids are masked. *)

open Smaws_Lib
open Lwt.Syntax

let count = function None -> 0 | Some l -> List.length l

let mask_account_ids =
  Str.global_replace
    (Str.regexp (String.concat "" (List.init 12 (fun _ -> "[0-9]"))))
    "<account-id>"

let report ~credentials ~config ~service name (result : (string, string) result Lwt.t) =
  let* endpoint =
    let* creds = credentials () in
    Lwt.return
      (match creds with
      | Error message -> "<no credentials: " ^ message ^ ">"
      | Ok credentials -> (
          match Service.resolve_with_credentials ~credentials ~params:[] ~config ~service () with
          | Ok endpoint -> Uri.to_string endpoint.uri
          | Error message -> "<no endpoint: " ^ message ^ ">"))
  in
  let+ result = result in
  let outcome, ok =
    match result with Ok summary -> ("OK    " ^ summary, true) | Error e -> ("FAILED " ^ e, false)
  in
  Fmt.pr "%s@." (mask_account_ids (Printf.sprintf "%-28s %-50s %s" name endpoint outcome));
  ok

let summarise ~error_to_string summary call =
  Lwt.map
    (function
      | Ok (r : _ Response.t) ->
          Ok
            (summary r.response ^ " (request id "
            ^ Option.value r.metadata.request_id ~default:"-"
            ^ ")")
      | Error (e, _) -> Error (error_to_string e))
    call

let () =
  let region =
    match Sys.argv with
    | [| _; region |] | [| _; region; _ |] -> region
    | _ -> (
        match Sys.getenv_opt "AWS_REGION" with
        | Some region -> region
        | None -> Sys.getenv_opt "AWS_DEFAULT_REGION" |> Option.value ~default:"us-east-1")
  in
  let getenv name =
    match (Sys.argv, name) with
    | [| _; _; profile |], "AWS_PROFILE" -> Some profile
    | _ -> Sys.getenv_opt name
  in
  let config =
    Config.make
      ~resolveRegion:(fun () -> region)
      ~resolveAuth:(fun () -> raise (Auth.AuthError "not used by smaws-lwt"))
      ()
  in
  let credentials = Smaws_lwt.Run.default ~getenv ~config () in
  let ctx = Smaws_lwt.make ~config ~credentials () in
  Fmt.pr "Region %s, FIPS %b, dual-stack %b (Lwt)@.@." region config.use_fips config.use_dual_stack;
  let report = report ~credentials ~config in
  let results =
    Lwt_main.run
      (let open Smaws_Clients in
       Lwt_list.map_s Fun.id
         [
           report ~service:STS.Service_metadata.service "STS GetCallerIdentity"
             (summarise ~error_to_string:STS.GetCallerIdentity.error_to_string
                (fun _ -> "caller identity returned")
                (Smaws_lwt.call ctx STS.GetCallerIdentity.operation
                   (STS.make_get_caller_identity_request ())));
           report ~service:IAM.Service_metadata.service "IAM ListUsers"
             (summarise ~error_to_string:IAM.ListUsers.error_to_string
                (fun (r : IAM.Types.list_users_response) ->
                  Printf.sprintf "%d user(s)" (List.length r.users))
                (Smaws_lwt.call ctx IAM.ListUsers.operation (IAM.make_list_users_request ())));
           report ~service:DynamoDB.Service_metadata.service "DynamoDB ListTables"
             (summarise ~error_to_string:DynamoDB.ListTables.error_to_string
                (fun (r : DynamoDB.Types.list_tables_output) ->
                  Printf.sprintf "%d table(s)" (count r.table_names))
                (Smaws_lwt.call ctx DynamoDB.ListTables.operation
                   (DynamoDB.make_list_tables_input ())));
           report ~service:SQS.Service_metadata.service "SQS ListQueues"
             (summarise ~error_to_string:SQS.ListQueues.error_to_string
                (fun (r : SQS.Types.list_queues_result) ->
                  Printf.sprintf "%d queue(s)" (count r.queue_urls))
                (Smaws_lwt.call ctx SQS.ListQueues.operation (SQS.make_list_queues_request ())));
           report ~service:KMS.Service_metadata.service "KMS ListKeys"
             (summarise ~error_to_string:KMS.ListKeys.error_to_string
                (fun (r : KMS.Types.list_keys_response) ->
                  Printf.sprintf "%d key(s)" (count r.keys))
                (Smaws_lwt.call ctx KMS.ListKeys.operation (KMS.make_list_keys_request ())));
         ])
  in
  let failures = List.length (List.filter not results) in
  Fmt.pr "@.%d/%d calls succeeded@." (List.length results - failures) (List.length results);
  exit (if failures = 0 then 0 else 1)
