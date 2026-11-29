(* Generated paginators (DynamoDB's ListTables and Query) over a scripted transport. *)

open Smaws_Lib
module DynamoDB = Smaws_Client_DynamoDB

let replies : string list ref = ref []
let sent : Operation.request list ref = ref []

module Scripted = struct
  type t = unit

  let sleep () _ = ()

  let send () (request : Operation.request) =
    sent := request :: !sent;
    match !replies with
    | body :: rest ->
        replies := rest;
        let status = if String.starts_with ~prefix:"{\"__type\"" body then 400 else 200 in
        Ok { Operation.status; headers = []; body }
    | [] -> Alcotest.fail "more requests than replies"
end

module Run = Runner.Make (Direct.Identity) (Scripted)

let config = Config.make ~resolveRegion:(fun () -> "eu-west-1") ~max_attempts:1 ()
let credentials () = Ok (Auth.make ~access_key_id:"AKID" ~secret_access_key:"secret" ())

(* All the pages, read eagerly. *)
let pages ?(input = DynamoDB.make_list_tables_input ()) script =
  replies := script;
  sent := [];
  let next =
    Run.pages () ~config ~credentials
      ~now:(fun () -> 1_700_000_000.)
      DynamoDB.ListTables.paginator input
  in
  let rec all acc = match next () with None -> List.rev acc | Some page -> all (page :: acc) in
  all []

let start_names () =
  List.rev_map
    (fun (request : Operation.request) ->
      match Yojson.Safe.from_string (Operation.payload request.body) with
      | `Assoc fields -> (
          match List.assoc_opt "ExclusiveStartTableName" fields with
          | Some (`String s) -> Some s
          | _ -> None)
      | _ -> None)
    !sent

let tables names last =
  Printf.sprintf {|{"TableNames":[%s]%s}|}
    (String.concat "," (List.map (Printf.sprintf "%S") names))
    (match last with Some t -> Printf.sprintf {|,"LastEvaluatedTableName":%S|} t | None -> "")

let items results =
  List.concat_map
    (function
      | Ok (r : _ Response.t) -> DynamoDB.ListTables.items r.response | Error _ -> [ "<error>" ])
    results

let three_pages () =
  let results =
    pages [ tables [ "a"; "b" ] (Some "b"); tables [ "c" ] (Some "c"); tables [ "d" ] None ]
  in
  Alcotest.(check (list string)) "all items" [ "a"; "b"; "c"; "d" ] (items results);
  Alcotest.(check (list (option string)))
    "tokens sent" [ None; Some "b"; Some "c" ] (start_names ())

let empty_token () =
  let results = pages [ tables [ "a" ] (Some ""); tables [ "never" ] None ] in
  Alcotest.(check (list string)) "stops on an empty token" [ "a" ] (items results)

let repeated_token () =
  let results =
    pages [ tables [ "a" ] (Some "x"); tables [] (Some "x"); tables [ "never" ] None ]
  in
  Alcotest.(check int) "stops when the token comes back" 2 (List.length results)

let starting_token () =
  ignore
    (pages
       ~input:(DynamoDB.make_list_tables_input ~exclusive_start_table_name:"m" ())
       [ tables [ "n" ] None ]);
  Alcotest.(check (list (option string))) "first request" [ Some "m" ] (start_names ())

let error_ends () =
  let results =
    pages
      [ tables [ "a" ] (Some "a"); {|{"__type":"InternalServerError"}|}; tables [ "never" ] None ]
  in
  Alcotest.(check (list string)) "a failed page is the last" [ "a"; "<error>" ] (items results)

(* A map token (DynamoDB Query's LastEvaluatedKey) is passed back as ExclusiveStartKey. *)
let map_token () =
  replies :=
    [
      {|{"Items":[],"Count":0,"ScannedCount":0,"LastEvaluatedKey":{"id":{"S":"k"}}}|};
      {|{"Items":[],"Count":0,"ScannedCount":0}|};
    ];
  sent := [];
  let next =
    Run.pages () ~config ~credentials
      ~now:(fun () -> 1_700_000_000.)
      DynamoDB.Query.paginator
      (DynamoDB.make_query_input ~table_name:"t" ())
  in
  let rec count n = match next () with None -> n | Some _ -> count (n + 1) in
  Alcotest.(check int) "two pages" 2 (count 0);
  let body = Operation.payload (List.hd !sent).body in
  Alcotest.(check bool)
    "exclusive start key" true
    (Yojson.Safe.Util.member "ExclusiveStartKey" (Yojson.Safe.from_string body)
    = `Assoc [ ("id", `Assoc [ ("S", `String "k") ]) ])

let () =
  Alcotest.run "Paginators"
    [
      ( "ListTables",
        [
          Alcotest.test_case "three pages" `Quick three_pages;
          Alcotest.test_case "empty token" `Quick empty_token;
          Alcotest.test_case "repeated token" `Quick repeated_token;
          Alcotest.test_case "starting token" `Quick starting_token;
          Alcotest.test_case "error" `Quick error_ends;
        ] );
      ("Query", [ Alcotest.test_case "map token" `Quick map_token ]);
    ]
