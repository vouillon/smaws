open Smithy_ast

let member value name =
  { Shape.name; target = "smithy.api#Unit"; traits = Some [ Trait.EnumValueTrait value ] }

let declaration members =
  let ctx = Base.Hashtbl.create (module Base.String) in
  let namespace_resolver =
    Codegen.Namespace_resolver.Namespace_resolver.create ~current_namespace:"test"
      ~namespace_module_mapping:(Base.Map.Poly.of_alist_exn [ ("test", "Test") ])
  in
  Codegen.Types.make_complex_type_declaration ctx ~name:"test#Mode"
    ~descriptor:(EnumShape { members; traits = None })
    ~namespace_resolver ()
  |> Fmt.str "%a" Ppxlib.Pprintast.type_declaration
  |> Str.global_replace (Str.regexp "\\[@[^]]*\\]") ""
  |> Str.global_replace (Str.regexp "[ \n]+") " "
  |> String.trim

let test_suite =
  [
    ( "enums end with Unknown_value",
      `Quick,
      fun () ->
        Alcotest.(check string)
          "enum" "| FAST | Unknown_value of string"
          (declaration [ member (`String "fast") "FAST" ]);
        Alcotest.(check string)
          "intEnum" "| ONE | Unknown_value of int"
          (declaration [ member (`Int 1) "ONE" ]) );
    ( "a member named like the unknown constructor is rejected",
      `Quick,
      fun () ->
        match declaration [ member (`String "x") "unknown_value" ] with
        | exception Failure _ -> ()
        | _ -> Alcotest.fail "expected generation to fail" );
  ]
