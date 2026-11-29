open Base
open Smithy_ast
module B = Codegen.Ppx_util.B

let loc = Location.none
let str s = B.estring s
let opt_str = function Some s -> [%expr Some [%e str s]] | None -> [%expr None]
let bool b = if b then [%expr true] else [%expr false]
let ident names = B.pexp_ident (Location.mknoloc (Codegen.Ppx_util.make_lident ~names))

(* The check of a call's result against the case's expectation. An expected error is matched by
   its variant when the operation models it, otherwise by name in the error's description. *)
let check ~op_module ~(operation_shape : Shape.operationShapeDetails)
    (expect : Trait.smokeTestExpectation) =
  let error_to_string = ident [ op_module; "error_to_string" ] in
  match expect with
  | SmokeSuccess ->
      [%expr
        function
        | Ok _ -> Smoke.Pass
        | Error (error, _) -> Smoke.Fail ("expected success, got " ^ [%e error_to_string] error)]
  | SmokeFailure None ->
      [%expr function Error _ -> Smoke.Pass | Ok _ -> Smoke.Fail "expected an error, got success"]
  | SmokeFailure (Some error_id) ->
      let name = Codegen.Util.symbolName error_id in
      let expected = str ("expected " ^ name ^ ", got ") in
      let modelled =
        List.mem (Option.value operation_shape.errors ~default:[]) error_id ~equal:String.equal
      in
      if modelled then (
        let variant =
          B.ppat_variant (Codegen.SafeNames.safeConstructorName error_id) (Some B.ppat_any)
        in
        [%expr
          function
          | Error ([%p variant], _) -> Smoke.Pass
          | Error (error, _) -> Smoke.Fail ([%e expected] ^ [%e error_to_string] error)
          | Ok _ -> Smoke.Fail ([%e expected] ^ "success")])
      else
        [%expr
          function
          | Error (error, _) ->
              let description = [%e error_to_string] error in
              if Smoke.mentions description [%e str name] then Smoke.Pass
              else Smoke.Fail ([%e expected] ^ description)
          | Ok _ -> Smoke.Fail ([%e expected] ^ "success")]

(** The smoke test cases of one service, as expressions of [Smoke.case] records, and the cases that
    can't be expressed with the typed API, with the reason (e.g. [null] for a required member). *)
let cases ~service_name ~shape_resolver ~operation_shapes =
  operation_shapes
  |> List.concat_map ~f:(fun (operation_name, (operation_shape : Shape.operationShapeDetails), _) ->
      Option.value operation_shape.traits ~default:[]
      |> List.concat_map ~f:(function Trait.TestSmokeTests cases -> cases | _ -> [])
      |> List.map ~f:(fun (case : Trait.smokeTest) ->
          match
            let op_module = Codegen.SafeNames.safeConstructorName operation_name in
            let input =
              match operation_shape.input with
              | None -> [%expr ()]
              | Some input_name -> (
                  let expr =
                    Gen_protocol_tests.make_input_expr ~shape_resolver operation_shape.input
                      (Some case.smokeParams)
                  in
                  match
                    Codegen.Shape_resolver.find_shape_by_name ~name:input_name shape_resolver
                  with
                  | Some (Shape.StructureShape _) ->
                      B.pexp_constraint expr
                        (B.ptyp_constr
                           (Location.mknoloc
                              (Codegen.Ppx_util.make_lident
                                 ~names:[ "Types"; Codegen.SafeNames.safeTypeName input_name ]))
                           [])
                  | _ -> expr)
            in
            let operation = ident [ op_module; "operation" ] in
            [%expr
              {
                Smoke.service = [%e str service_name];
                id = [%e str case.smokeId];
                operation = [%e str (Codegen.Util.symbolName operation_name)];
                region = [%e opt_str case.smokeRegion];
                use_dualstack = [%e bool case.smokeUseDualstack];
                use_fips = [%e bool case.smokeUseFips];
                uri = [%e opt_str case.smokeUri];
                expectation =
                  [%e
                    match case.smokeExpect with
                    | SmokeSuccess -> [%expr Smoke.Success]
                    | SmokeFailure error ->
                        [%expr
                          Smoke.Failure [%e opt_str (Option.map error ~f:Codegen.Util.symbolName)]]];
                run =
                  (fun config ->
                    B.map
                      [%e check ~op_module ~operation_shape case.smokeExpect]
                      (B.call config [%e operation] [%e input]));
              }]
          with
          | case_expr -> Either.First case_expr
          | exception Failure reason -> Either.Second (case.smokeId, reason)))
  |> List.partition_map ~f:Fn.id
