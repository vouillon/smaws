(* The JMESPath interpreter: the specification's main forms, and expressions from the AWS models. *)

open Smaws_Lib

let value =
  Alcotest.testable
    (fun fmt v -> Fmt.string fmt (Yojson.Safe.to_string (Jmespath.to_json v)))
    Jmespath.equal

let json s =
  let rec go : Yojson.Safe.t -> Jmespath.value = function
    | `Null -> Null
    | `Bool b -> Bool b
    | `Int i -> Number (Float.of_int i)
    | `Float f -> Number f
    | `String s -> String s
    | `List l -> List (List.map go l)
    | `Assoc o -> Object (List.map (fun (k, v) -> (k, go v)) o)
    | _ -> assert false
  in
  go (Yojson.Safe.from_string s)

let check ?(data = "{}") expression expected =
  Alcotest.check value expression (json expected)
    (Jmespath.search (Jmespath.parse expression) (json data))

let basics () =
  let data = {|{"a":{"b":{"c":"v"}},"list":[0,1,2,3,4],"o":{"x":1,"y":2}}|} in
  check ~data "a.b.c" {|"v"|};
  check ~data "a.missing.c" "null";
  check ~data "\"a\".b" {|{"c":"v"}|};
  check ~data "list[1]" "1";
  check ~data "list[-1]" "4";
  check ~data "list[10]" "null";
  check ~data "list[1:3]" "[1,2]";
  check ~data "list[::2]" "[0,2,4]";
  check ~data "list[::-1]" "[4,3,2,1,0]";
  check ~data "list[-2:]" "[3,4]";
  check ~data "[a.b.c, o.x]" {|["v",1]|};
  check ~data "{c: a.b.c, x: o.x}" {|{"c":"v","x":1}|};
  check ~data "o.*" "[1,2]";
  check ~data "@.o.x" "1";
  check ~data "a | b" {|{"c":"v"}|};
  check ~data "a | c" "null";
  check ~data "a.b | c" {|"v"|};
  check ~data "`[1, 2]`" "[1,2]";
  check ~data {|'it\'s'|} {|"it's"|}

let projections () =
  let data =
    {|{"r":[{"i":[{"s":{"n":"running"}},{"s":{"n":"stopped"}}]},{"i":[{"s":{"n":"running"}}]},{"x":1}]}|}
  in
  check ~data "r[].i[].s.n" {|["running","stopped","running"]|};
  check ~data "r[*].i[0].s.n" {|["running","running"]|};
  check ~data "r[].i" {|[[{"s":{"n":"running"}},{"s":{"n":"stopped"}}],[{"s":{"n":"running"}}]]|};
  check ~data "length(r[].i[])" "3";
  check ~data "r[?x == `1`].x" "[1]";
  check ~data "r[?i].x" "[]";
  check ~data "r[0].i[?s.n == 'stopped'] | length(@)" "1";
  check ~data "a[]" "null"

let operators () =
  let data = {|{"s":"ACTIVE","n":2,"t":true,"e":"","l":[],"z":0}|} in
  check ~data "s == 'ACTIVE'" "true";
  check ~data "s != 'DELETING'" "true";
  check ~data "n > `1`" "true";
  check ~data "n >= `3`" "false";
  check ~data "s < `1`" "null";
  check ~data "!t" "false";
  check ~data "!e" "true";
  check ~data "!z" "false";
  check ~data "e || s" {|"ACTIVE"|};
  check ~data "l && s" "[]";
  check ~data "t && s" {|"ACTIVE"|};
  check ~data "s != 'CANCELLING' && s != 'CANCELLED'" "true"

let functions () =
  let data =
    {|{"l":[3,1,2],"s":"héllo","o":{"a":1,"b":2},"p":[{"n":"x","v":2},{"n":"y","v":1}]}|}
  in
  check ~data "length(l)" "3";
  check ~data "length(s)" "5";
  check ~data "length(o)" "2";
  check ~data "contains(l, `2`)" "true";
  check ~data "contains(s, 'll')" "true";
  check ~data "max(l)" "3";
  check ~data "min(l)" "1";
  check ~data "sum(l)" "6";
  check ~data "sort(l)" "[1,2,3]";
  check ~data "keys(o)" {|["a","b"]|};
  check ~data "type(o)" {|"object"|};
  check ~data "max_by(p, &v).n" {|"x"|};
  check ~data "sort_by(p, &v)[0].n" {|"y"|};
  check ~data "map(&n, p)" {|["x","y"]|};
  check ~data "join(', ', ['a', 'b'])" {|"a, b"|};
  check ~data "not_null(missing, s)" {|"héllo"|};
  check ~data "starts_with(s, 'hé')" "true"

(* Expressions of AWS waiters, on outputs of the shape their services return. *)
let model_expressions () =
  check
    ~data:
      {|{"AutoScalingGroups":[{"MinSize":2,"Instances":[{"LifecycleState":"InService"},{"LifecycleState":"Pending"}]}]}|}
    "contains(AutoScalingGroups[].[length(Instances[?LifecycleState=='InService']) >= MinSize][], \
     `false`)"
    "true";
  check
    ~data:
      {|{"services":[{"deployments":[{}],"runningCount":2,"desiredCount":2},{"deployments":[{},{}],"runningCount":1,"desiredCount":2}]}|}
    "length(services[?!(length(deployments) == `1` && runningCount == desiredCount)]) == `0`"
    "false";
  check ~data:{|{"K":[{"DestinationStatus":"DISABLED"},{"DestinationStatus":"ENABLE_FAILED"}]}|}
    "length(K) > `0`  && length(K[?DestinationStatus == 'DISABLED' || DestinationStatus == \
     'ENABLE_FAILED']) ==  length(K)"
    "true";
  check ~data:{|{"VerificationAttributes":{"a.com":{"VerificationStatus":"Success"}}}|}
    "VerificationAttributes.*.VerificationStatus" {|["Success"]|}

let errors () =
  List.iter
    (fun expression ->
      match Jmespath.parse expression with
      | _ -> Alcotest.failf "expected a parse error for %S" expression
      | exception Jmespath.Error _ -> ())
    [
      "a.";
      "a[?b";
      "a = b";
      "[1";
      "a b";
      "`[1`";
      "a[99999999999999999999999999]";
      "foo(a b)";
      "foo(a,)";
      "foo(,)";
    ];
  (match Jmespath.search (Jmespath.parse "not_null()") Null with
  | _ -> Alcotest.fail "not_null() with 0 args must raise Jmespath.Error"
  | exception Jmespath.Error _ -> ());
  Alcotest.(check bool)
    "UTF-8 reverse" true
    (Jmespath.equal
       (Jmespath.search (Jmespath.parse "reverse(@)")
          (Jmespath.String "h\xc3\xa9llo \xf0\x9f\x8c\x8d"))
       (Jmespath.String "\xf0\x9f\x8c\x8d oll\xc3\xa9h"));
  match Jmespath.validate "frobnicate(a)" with
  | Ok _ -> Alcotest.fail "unknown functions must be rejected"
  | Error _ -> ()

let () =
  Alcotest.run "JMESPath"
    [
      ( "search",
        [
          Alcotest.test_case "basics" `Quick basics;
          Alcotest.test_case "projections" `Quick projections;
          Alcotest.test_case "operators" `Quick operators;
          Alcotest.test_case "functions" `Quick functions;
          Alcotest.test_case "model expressions" `Quick model_expressions;
          Alcotest.test_case "errors" `Quick errors;
        ] );
    ]
