(* Run the generated smoke tests (smoke_cases.ml) against real AWS, with the Eio or the Lwt
   backend and the default credential chain. Account ids are masked in the output. *)

open Smaws_Lib

let mask_account_ids =
  Str.global_replace
    (Str.regexp (String.concat "" (List.init 12 (fun _ -> "[0-9]"))))
    "<account-id>"

let config_for ~resolveAuth ~default_region (case : _ Smoke.case) =
  Config.make
    ?endpoint:
      (Option.map (fun uri -> { Config.uri = Some (Uri.of_string uri); headers = None }) case.uri)
    ~use_fips:case.use_fips ~use_dual_stack:case.use_dualstack
    ~resolveRegion:(fun () -> Option.value case.region ~default:default_region)
    ~resolveAuth ()

let describe (case : _ Smoke.case) =
  Printf.sprintf "%s %s (%s, expects %s)" case.service case.id case.operation
    (match case.expectation with
    | Success -> "success"
    | Failure None -> "an error"
    | Failure (Some error) -> error)

let report ~skipped results =
  List.iter
    (fun (service, id, reason) -> Printf.printf "SKIP  %s %s\n      %s\n" service id reason)
    skipped;
  List.iter
    (fun (case, outcome) ->
      let line =
        match outcome with
        | Smoke.Pass -> "PASS  " ^ describe case
        | Fail reason -> "FAIL  " ^ describe case ^ "\n      " ^ reason
      in
      print_endline (mask_account_ids line))
    results;
  let failures = List.length (List.filter (fun (_, o) -> o <> Smoke.Pass) results) in
  Printf.printf "\n%d/%d smoke tests passed, %d skipped\n%!"
    (List.length results - failures)
    (List.length results) (List.length skipped);
  exit (if failures = 0 then 0 else 1)

let guard f = try f () with exn -> Smoke.Fail ("exception: " ^ Printexc.to_string exn)

let run_eio ~select ~skipped ~default_region =
  Eio_main.run @@ fun env ->
  Eio.Switch.run @@ fun sw ->
  let context = Smaws_eio.context ~sw env in
  let resolveAuth = Direct.default_credentials context in
  let module Backend = struct
    type 'a io = 'a

    let map f x = f x

    let call config operation input =
      Direct.call (Context.with_config context config) operation input
  end in
  let module Cases = Smoke_cases.Make (Backend) in
  select Cases.cases
  |> List.map (fun (case : _ Smoke.case) ->
      (case, guard (fun () -> case.run (config_for ~resolveAuth ~default_region case))))
  |> report ~skipped

let run_lwt ~select ~skipped ~default_region =
  let credentials = Smaws_lwt.Run.default () in
  let resolveAuth () = raise (Auth.AuthError "smaws-lwt uses its own credential provider") in
  let module Backend = struct
    type 'a io = 'a Lwt.t

    let map = Lwt.map

    let call config operation input =
      Smaws_lwt.call (Smaws_lwt.make ~config ~credentials ()) operation input
  end in
  let module Cases = Smoke_cases.Make (Backend) in
  Lwt_main.run
    (Lwt_list.map_s
       (fun (case : _ Smoke.case) ->
         Lwt.map
           (fun outcome -> (case, outcome))
           (Lwt.catch
              (fun () -> case.run (config_for ~resolveAuth ~default_region case))
              (fun exn -> Lwt.return (Smoke.Fail ("exception: " ^ Printexc.to_string exn)))))
       (select Cases.cases))
  |> report ~skipped

(* Listing needs no backend: instantiate with one that is never called. *)
let list_cases ~select =
  let module Backend = struct
    type 'a io = unit

    let map _ () = ()
    let call _ _ _ = ()
  end in
  let module Cases = Smoke_cases.Make (Backend) in
  let cases = select Cases.cases in
  List.iter (fun case -> print_endline (describe case)) cases;
  Printf.printf "\n%d smoke tests\n" (List.length cases)

let () =
  let backend = ref "eio" and services = ref [] and list = ref false and region = ref "us-east-1" in
  Arg.parse
    [
      ( "--backend",
        Arg.Symbol ([ "eio"; "lwt" ], ( := ) backend),
        " Backend to run with (default eio)" );
      ( "--service",
        Arg.String (fun s -> services := String.lowercase_ascii s :: !services),
        "NAME Only this service (repeatable), e.g. DynamoDB" );
      ("--list", Arg.Set list, " List the cases without running them");
      ( "--region",
        Arg.Set_string region,
        "REGION Region for cases that name none (default us-east-1)" );
    ]
    (fun _ -> ())
    "run_smoke.exe [--backend eio|lwt] [--service NAME]... [--list]";
  let select cases =
    match !services with
    | [] -> cases
    | names ->
        List.filter
          (fun (case : _ Smoke.case) -> List.mem (String.lowercase_ascii case.service) names)
          cases
  in
  let skipped =
    List.filter
      (fun (service, _, _) -> !services = [] || List.mem (String.lowercase_ascii service) !services)
      Smoke_cases.skipped
  in
  if !list then list_cases ~select
  else if !backend = "lwt" then run_lwt ~select ~skipped ~default_region:!region
  else run_eio ~select ~skipped ~default_region:!region
