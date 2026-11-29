(* Every generated case run against a backend whose calls all fail with a transport error: the
   outcome is then known from the expectation alone, which checks each generated predicate without
   calling AWS. *)

open Smaws_Lib

module Failing_backend = struct
  type 'a io = 'a

  let map f x = f x

  let call _config _operation _input =
    Error (`HttpError (Http.ProtocolError "offline"), Response.make_metadata None)
end

module Cases = Smoke_cases.Make (Failing_backend)

let config =
  Config.make ~resolveRegion:(fun () -> "us-east-1") ~resolveAuth:(fun () -> assert false) ()

let () =
  let mismatches =
    List.filter_map
      (fun (case : _ Smoke.case) ->
        let outcome = case.run config in
        let expected_pass =
          match case.expectation with Failure None -> true | Success | Failure (Some _) -> false
        in
        match (outcome, expected_pass) with
        | Smoke.Pass, true | Fail _, false -> None
        | _ -> Some (case.service ^ " " ^ case.id))
      Cases.cases
  in
  Alcotest.run "Smoke tests (offline)"
    [
      ( "generated checks",
        [
          Alcotest.test_case "every case judges a transport error as its expectation says" `Quick
            (fun () -> Alcotest.(check (list string)) "mismatches" [] mismatches);
          Alcotest.test_case "cases were generated" `Quick (fun () ->
              Alcotest.(check bool) "more than 100 cases" true (List.length Cases.cases > 100));
        ] );
    ]
