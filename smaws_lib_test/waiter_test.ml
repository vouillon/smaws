(* Waiters (DynamoDB's generated TableExists and TableNotExists, and hand-written ones) over a
   scripted transport and a fake clock. *)

open Smaws_Lib
module DynamoDB = Smaws_Client_DynamoDB

let replies : (int * string) list ref = ref []
let polls = ref 0
let clock = ref 0.
let slept : float list ref = ref []

module Scripted = struct
  type t = unit

  let sleep () seconds =
    slept := seconds :: !slept;
    clock := !clock +. seconds

  let send () (_ : Operation.request) =
    incr polls;
    match !replies with
    | [ (status, body) ] -> Ok { Operation.status; headers = []; body } (* the last one repeats *)
    | (status, body) :: rest ->
        replies := rest;
        Ok { Operation.status; headers = []; body }
    | [] -> Alcotest.fail "no reply"
end

module Run = Runner.Make (Direct.Identity) (Scripted)

let config = Config.make ~resolveRegion:(fun () -> "eu-west-1") ~max_attempts:1 ()
let credentials () = Ok (Auth.make ~access_key_id:"AKID" ~secret_access_key:"secret" ())
let status s = (200, Printf.sprintf {|{"Table":{"TableName":"t","TableStatus":%S}}|} s)

let not_found =
  (400, {|{"__type":"com.amazonaws.dynamodb.v20120810#ResourceNotFoundException","message":"no"}|})

let validation = (400, {|{"__type":"com.amazonaws.dynamodb.v20120810#ValidationException"}|})

let wait ?(random = fun () -> 1.) ?(max_wait = 600.) waiter script =
  replies := script;
  polls := 0;
  clock := 0.;
  slept := [];
  Run.wait () ~random ~config ~credentials
    ~now:(fun () -> !clock)
    ~max_wait waiter
    (DynamoDB.make_describe_table_input ~table_name:"t" ())

let outcome = function
  | Ok (Ok _) -> "success"
  | Ok (Error _) -> "success (error)"
  | Error (Waiter.Failure_state _) -> "failure"
  | Error (Operation_failed _) -> "operation failed"
  | Error (Max_wait_exceeded _) -> "timed out"

let table_exists () =
  let result =
    wait DynamoDB.Waiters.table_exists [ not_found; status "CREATING"; status "ACTIVE" ]
  in
  Alcotest.(check string) "outcome" "success" (outcome result);
  Alcotest.(check int) "polls" 3 !polls;
  (* min 20 s, max 120 s, random at its maximum: 20, then 40 *)
  Alcotest.(check (list (float 1e-9))) "backoff" [ 20.; 40. ] (List.rev !slept)

let table_not_exists () =
  let result = wait DynamoDB.Waiters.table_not_exists [ status "DELETING"; not_found ] in
  Alcotest.(check string) "an expected error is a success" "success (error)" (outcome result)

let unexpected_error () =
  let result = wait DynamoDB.Waiters.table_exists [ validation ] in
  Alcotest.(check string) "outcome" "operation failed" (outcome result);
  Alcotest.(check int) "one poll" 1 !polls

let max_wait () =
  let result = wait ~max_wait:100. DynamoDB.Waiters.table_exists [ status "CREATING" ] in
  Alcotest.(check string) "outcome" "timed out" (outcome result);
  (* 20 + 40, then the 40 s left (80 would leave less than the minimum delay): a last poll at
     the deadline *)
  Alcotest.(check (list (float 1e-9))) "delays" [ 20.; 40.; 40. ] (List.rev !slept);
  Alcotest.(check int) "polls" 4 !polls

let jitter () =
  ignore
    (wait
       ~random:(fun () -> 0.)
       DynamoDB.Waiters.table_exists
       [ status "CREATING"; status "CREATING"; status "ACTIVE" ]);
  Alcotest.(check (list (float 1e-9))) "never below the minimum" [ 20.; 20. ] (List.rev !slept)

(* A hand-written waiter on the same operation: a failure state, and the comparators. *)
let custom acceptors =
  {
    Waiter.name = "Custom";
    operation = DynamoDB.DescribeTable.operation;
    to_jmespath =
      (fun (o : DynamoDB.Types.describe_table_output) ->
        Jmespath.Object
          [
            ( "Statuses",
              Jmespath.List
                (match o.table with
                | Some { table_status = Some ACTIVE; _ } -> [ String "ACTIVE"; String "ACTIVE" ]
                | Some _ -> [ String "ACTIVE"; String "CREATING" ]
                | None -> []) );
            ("Ready", Bool (Option.is_some o.table));
          ]);
    acceptors;
    min_delay = 1.;
    max_delay = 4.;
  }

let failure_state () =
  let waiter =
    custom
      [
        {
          state = Failure;
          matcher =
            Output { path = "Statuses"; expected = "CREATING"; comparator = Any_string_equals };
        };
      ]
  in
  Alcotest.(check string) "outcome" "failure" (outcome (wait waiter [ status "CREATING" ]))

let comparators () =
  let all =
    custom
      [
        {
          state = Success;
          matcher =
            Output { path = "Statuses"; expected = "ACTIVE"; comparator = All_string_equals };
        };
      ]
  in
  Alcotest.(check string)
    "all strings" "success"
    (outcome (wait all [ status "CREATING"; status "ACTIVE" ]));
  Alcotest.(check int) "after a retry" 2 !polls;
  let boolean =
    custom
      [
        {
          state = Success;
          matcher = Output { path = "Ready"; expected = "true"; comparator = Boolean_equals };
        };
      ]
  in
  Alcotest.(check string) "boolean" "success" (outcome (wait boolean [ status "CREATING" ]));
  let success = custom [ { state = Success; matcher = Succeeded false } ] in
  Alcotest.(check string) "any error" "success (error)" (outcome (wait success [ validation ]))

let empty_list_is_not_all () =
  Alcotest.(check bool)
    "allStringEquals on []" false
    (Waiter.compare All_string_equals ~expected:"x" (Jmespath.List []))

let jmespath_eval_error_does_not_crash () =
  (* e.g. EC2's PasswordDataAvailable: length(PasswordData) > `0` when optional field is absent
     (Null). A JMESPath evaluation error must be treated as non-matching, not crash the waiter. *)
  let w =
    custom
      [
        {
          state = Success;
          matcher =
            Output
              { path = "length(Missing) > `0`"; expected = "true"; comparator = Boolean_equals };
        };
        {
          state = Success;
          matcher =
            Output { path = "Statuses"; expected = "ACTIVE"; comparator = All_string_equals };
        };
      ]
  in
  Alcotest.(check string)
    "missing field eval error treated as non-match" "success"
    (outcome (wait w [ status "CREATING"; status "ACTIVE" ]));
  Alcotest.(check int) "polled twice" 2 !polls

let optional_none_omitted_from_object () =
  let v = DynamoDB.Waiters.table_exists.to_jmespath (DynamoDB.make_describe_table_output ()) in
  Alcotest.(check bool) "empty optional struct has no keys" true (Jmespath.equal v (Object []));
  Alcotest.(check bool)
    "empty optional struct is falsy" true
    (Jmespath.equal (Jmespath.search (Jmespath.parse "!@") v) (Bool true))

let () =
  Alcotest.run "Waiters"
    [
      ( "DynamoDB",
        [
          Alcotest.test_case "table exists" `Quick table_exists;
          Alcotest.test_case "table not exists" `Quick table_not_exists;
          Alcotest.test_case "unexpected error" `Quick unexpected_error;
          Alcotest.test_case "max wait" `Quick max_wait;
          Alcotest.test_case "jitter" `Quick jitter;
          Alcotest.test_case "optional None omitted" `Quick optional_none_omitted_from_object;
        ] );
      ( "acceptors",
        [
          Alcotest.test_case "failure state" `Quick failure_state;
          Alcotest.test_case "comparators" `Quick comparators;
          Alcotest.test_case "empty list" `Quick empty_list_is_not_all;
          Alcotest.test_case "jmespath eval error" `Quick jmespath_eval_error_does_not_crash;
        ] );
    ]
