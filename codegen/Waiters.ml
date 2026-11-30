(** Waiters, from the [smithy.waiters#waitable] trait: a [Waiters] module per service with a value
    per waiter ([Smaws_Lib.Waiter.t]) and a direct-style [wait_until_...] function, plus the
    converters from the outputs they inspect to JMESPath values. Every path expression is parsed
    here, so that one the runtime can't evaluate fails the generation. *)

open Base
open Ppx_util
module Ast = Smithy_ast

let loc = Location.none
let fail fmt = Printf.ksprintf (fun message -> failwith ("waitable: " ^ message)) fmt

type waiter = {
  operation_name : string;
  operation : Ast.Shape.operationShapeDetails;
  waiter : Ast.Trait.waiter;
}

let waiters operation_shapes =
  List.concat_map operation_shapes
    ~f:(fun (operation_name, (operation : Ast.Shape.operationShapeDetails), _) ->
      Option.value operation.traits ~default:[]
      |> List.concat_map ~f:(function Ast.Trait.WaitableTrait ws -> ws | _ -> [])
      |> List.map ~f:(fun waiter -> { operation_name; operation; waiter }))

let value_name (w : waiter) = SafeNames.snakeCase w.waiter.waiterName
let wait_name w = "wait_until_" ^ value_name w

let uses_output (w : waiter) =
  List.exists w.waiter.acceptors ~f:(fun a ->
      match a.matcher with MatchOutput _ -> true | _ -> false)

let converter_name name = "jmespath_of_" ^ SafeNames.safeTypeName name

let jmespath name =
  B.pexp_construct (Location.mknoloc (make_lident ~names:[ "Smaws_Lib"; "Jmespath"; name ]))

let convert name =
  B.pexp_ident (Location.mknoloc (make_lident ~names:[ "Smaws_Lib"; "Waiter"; "Convert"; name ]))

let apply f args = B.pexp_apply f (List.map args ~f:(fun a -> (Ppxlib.Nolabel, a)))

let rec list_expr = function
  | [] -> B.pexp_construct (lident_noloc "[]") None
  | x :: rest -> B.pexp_construct (lident_noloc "::") (Some (B.pexp_tuple [ x; list_expr rest ]))

(* Shapes that get a converter function (the others are converted inline). *)
let is_named (descriptor : Ast.Shape.shapeDescriptor) =
  match descriptor with
  | StructureShape { members = _ :: _; _ }
  | UnionShape _ | ListShape _ | SetShape _ | MapShape _ | EnumShape _ ->
      true
  | _ -> false

let descriptor ~shape_resolver name =
  match Shape_resolver.find_shape_by_name ~name shape_resolver with
  | Some d -> d
  | None -> fail "unknown shape %s" name

(* The converters needed for [roots], in a stable order. *)
let closure ~shape_resolver roots =
  let seen = Hash_set.create (module String) in
  let order = ref [] in
  let rec visit name =
    let d = descriptor ~shape_resolver name in
    if is_named d && not (Hash_set.mem seen name) then (
      Hash_set.add seen name;
      order := name :: !order;
      match d with
      | StructureShape { members; _ } | UnionShape { members; _ } ->
          List.iter members ~f:(fun (m : Ast.Shape.member) -> visit m.target)
      | ListShape { target; _ } | SetShape { target; _ } -> visit target
      | MapShape { mapKey; mapValue; _ } ->
          visit mapKey.target;
          visit mapValue.target
      | _ -> ())
  in
  List.iter roots ~f:visit;
  List.rev !order

(* [expr] (of shape [name]) as a JMESPath value. *)
let value ~shape_resolver name expr =
  match descriptor ~shape_resolver name with
  | d when is_named d -> apply (exp_ident (converter_name name)) [ expr ]
  | StringShape _ -> jmespath "String" (Some expr)
  | BooleanShape _ -> jmespath "Bool" (Some expr)
  | ByteShape _ | ShortShape _ | IntegerShape _ -> apply (convert "of_int") [ expr ]
  | LongShape _ -> apply (convert "of_int64") [ expr ]
  | FloatShape _ | DoubleShape _ -> jmespath "Number" (Some expr)
  | BigIntegerShape _ -> apply (convert "of_big_int") [ expr ]
  | BigDecimalShape _ -> apply (convert "of_big_decimal") [ expr ]
  | TimestampShape _ -> apply (convert "of_timestamp") [ expr ]
  | BlobShape _ -> apply (convert "of_blob") [ expr ]
  | DocumentShape -> apply (convert "of_document") [ expr ]
  | UnitShape | StructureShape { members = []; _ } -> jmespath "Object" (Some (list_expr []))
  | _ -> jmespath "Null" None

let value_fun ~shape_resolver name = [%expr fun v -> [%e value ~shape_resolver name [%expr v]]]

let nullable ~shape_resolver ~sparse name expr =
  if sparse then apply (convert "of_nullable") [ value_fun ~shape_resolver name; expr ]
  else value ~shape_resolver name expr

let converter ~shape_resolver ~alias_context ~namespace_resolver name =
  let type_ = Types.resolve alias_context ~name ~namespace_resolver () in
  let body =
    match descriptor ~shape_resolver name with
    | StructureShape { members; _ } ->
        apply (convert "object_")
          [
            list_expr
              (List.map members ~f:(fun (m : Ast.Shape.member) ->
                   let field =
                     B.pexp_field [%expr x] (lident_noloc (SafeNames.safeMemberName m.name))
                   in
                   if Ast.Trait.hasTrait m.traits Ast.Trait.isRequiredTrait then
                     apply (convert "required")
                       [ B.estring m.name; value ~shape_resolver m.target field ]
                   else
                     apply (convert "optional")
                       [ B.estring m.name; value_fun ~shape_resolver m.target; field ]));
          ]
    | UnionShape { members; _ } ->
        B.pexp_match [%expr x]
          (List.map members ~f:(fun (m : Ast.Shape.member) ->
               B.case
                 ~lhs:
                   (B.ppat_construct
                      (lident_noloc (SafeNames.safeConstructorName m.name))
                      (Some [%pat? v]))
                 ~guard:None
                 ~rhs:
                   (jmespath "Object"
                      (Some
                         (list_expr
                            [
                              B.pexp_tuple
                                [ B.estring m.name; value ~shape_resolver m.target [%expr v] ];
                            ]))))
          @ [
              B.case ~lhs:(Types.unknown_pattern ()) ~guard:None
                ~rhs:(jmespath "Object" (Some (list_expr [])));
            ])
    | ListShape { target; traits; _ } ->
        let sparse = Ast.Trait.hasTrait traits Ast.Trait.isSparseTrait in
        jmespath "List"
          (Some [%expr List.map (fun v -> [%e nullable ~shape_resolver ~sparse target [%expr v]]) x])
    | SetShape { target; _ } ->
        jmespath "List"
          (Some [%expr List.map (fun v -> [%e value ~shape_resolver target [%expr v]]) x])
    | MapShape { mapKey; mapValue; traits } ->
        let sparse = Ast.Trait.hasTrait traits Ast.Trait.isSparseTrait in
        jmespath "Object"
          (Some
             [%expr
               List.map
                 (fun (k, v) ->
                   ( [%e apply (convert "key") [ value ~shape_resolver mapKey.target [%expr k] ]],
                     [%e nullable ~shape_resolver ~sparse mapValue.target [%expr v]] ))
                 x])
    | EnumShape enum ->
        let int = Types.is_int_enum enum in
        let cases =
          List.map enum.members ~f:(fun (m : Ast.Shape.member) ->
              let v =
                match Types.enum_value m with
                | Some (`String s) -> B.estring s
                | Some (`Int i) -> exp_int i
                | None -> B.estring m.name
              in
              B.case
                ~lhs:(B.ppat_construct (lident_noloc (SafeNames.safeConstructorName m.name)) None)
                ~guard:None ~rhs:v)
          @ [ B.case ~lhs:(Types.unknown_pattern ~var:"v" ()) ~guard:None ~rhs:[%expr v] ]
        in
        let v = B.pexp_match [%expr x] cases in
        if int then apply (convert "of_int") [ v ] else jmespath "String" (Some v)
    | _ -> fail "no converter for %s" name
  in
  B.value_binding
    ~pat:(B.ppat_var (Location.mknoloc (converter_name name)))
    ~expr:[%expr fun (x : [%t type_]) -> [%e body]]

let comparator : Ast.Trait.waiterComparator -> string = function
  | StringEquals -> "String_equals"
  | BooleanEquals -> "Boolean_equals"
  | AllStringEquals -> "All_string_equals"
  | AnyStringEquals -> "Any_string_equals"

let waiter_lib name = make_lident ~names:[ "Smaws_Lib"; "Waiter"; name ]
let waiter_construct ?arg name = B.pexp_construct (Location.mknoloc (waiter_lib name)) arg

let acceptor (w : waiter) (a : Ast.Trait.waiterAcceptor) =
  let state =
    waiter_construct
      (match a.state with
      | WaiterSuccess -> "Success"
      | WaiterFailure -> "Failure"
      | WaiterRetry -> "Retry")
  in
  let matcher =
    match a.matcher with
    | MatchOutput { path; expected; comparator = c } ->
        (match Jmespath.validate path with
        | Ok _ -> ()
        | Error message -> fail "%s: %s" w.waiter.waiterName message);
        waiter_construct "Output"
          ~arg:
            (B.pexp_record
               [
                 (lident_noloc "path", B.estring path);
                 (lident_noloc "expected", B.estring expected);
                 (lident_noloc "comparator", waiter_construct (comparator c));
               ]
               None)
    | MatchInputOutput _ -> fail "%s: inputOutput matchers are not supported" w.waiter.waiterName
    | MatchSuccess b ->
        waiter_construct "Succeeded" ~arg:(B.pexp_construct (lident_noloc (Bool.to_string b)) None)
    | MatchErrorType e -> waiter_construct "Error_type" ~arg:(B.estring e)
  in
  B.pexp_record
    [ (Location.mknoloc (waiter_lib "state"), state); (lident_noloc "matcher", matcher) ]
    None

let waiter_value ~shape_resolver (w : waiter) =
  let operation =
    B.pexp_ident
      (Location.mknoloc
         (make_lident ~names:[ SafeNames.safeConstructorName w.operation_name; "operation" ]))
  in
  let to_jmespath =
    match w.operation.output with
    | Some output when uses_output w ->
        if is_named (descriptor ~shape_resolver output) then exp_ident (converter_name output)
        else
          [%expr
            fun v ->
              let _ = v in
              [%e value ~shape_resolver output [%expr v]]]
    | _ -> [%expr fun _ -> Smaws_Lib.Jmespath.Null]
  in
  let delay seconds = B.pexp_constant (Pconst_float (Int.to_string seconds ^ ".", None)) in
  let record =
    B.pexp_record
      [
        (Location.mknoloc (waiter_lib "name"), B.estring w.waiter.waiterName);
        (lident_noloc "operation", operation);
        (lident_noloc "to_jmespath", to_jmespath);
        (lident_noloc "acceptors", list_expr (List.map w.waiter.acceptors ~f:(acceptor w)));
        (lident_noloc "min_delay", delay w.waiter.minDelay);
        (lident_noloc "max_delay", delay w.waiter.maxDelay);
      ]
      None
  in
  [
    B.pstr_value Nonrecursive
      [ B.value_binding ~pat:(B.ppat_var (Location.mknoloc (value_name w))) ~expr:record ];
    B.pstr_value Nonrecursive
      [
        B.value_binding
          ~pat:(B.ppat_var (Location.mknoloc (wait_name w)))
          ~expr:
            [%expr
              fun context ~max_wait input ->
                Smaws_Lib.Direct.wait context ~max_wait [%e exp_ident (value_name w)] input];
      ];
  ]

(** The [Waiters] module, if the service has waiters *)
let structure ~shape_resolver ~alias_context ~namespace_resolver operation_shapes =
  match waiters operation_shapes with
  | [] -> []
  | waiters ->
      let roots =
        List.filter_map waiters ~f:(fun w -> if uses_output w then w.operation.output else None)
      in
      let converters =
        match closure ~shape_resolver roots with
        | [] -> []
        | names ->
            [
              B.pstr_value Recursive
                (List.map names ~f:(converter ~shape_resolver ~alias_context ~namespace_resolver));
            ]
      in
      [
        B.pstr_module
          (B.module_binding
             ~name:(Location.mknoloc (Some "Waiters"))
             ~expr:
               (B.pmod_structure
                  (converters @ List.concat_map waiters ~f:(waiter_value ~shape_resolver))));
      ]

let doc_of (w : waiter) =
  let model =
    Option.value_map w.waiter.waiterDocumentation ~default:"" ~f:(fun d ->
        Docs.convert_docs (Some [ Ast.Trait.DocumentationTrait d ]) ^ "\n\n")
  in
  Printf.sprintf
    "%sThe [%s] waiter: polls {!module-%s}, waiting between %d s and %d s in between%s." model
    w.waiter.waiterName
    (SafeNames.safeConstructorName w.operation_name)
    w.waiter.minDelay w.waiter.maxDelay
    (if w.waiter.deprecated then "; deprecated" else "")

(** Its signature; [error_type] gives the error type of an operation (by module name). *)
let signature ~alias_context ~namespace_resolver ~error_type operation_shapes =
  match waiters operation_shapes with
  | [] -> []
  | waiters ->
      let type_of = function
        | Some name -> Types.resolve alias_context ~name ~namespace_resolver ()
        | None -> [%type: unit]
      in
      let items =
        List.concat_map waiters ~f:(fun w ->
            let input = type_of w.operation.input and output = type_of w.operation.output in
            let error = error_type (SafeNames.safeConstructorName w.operation_name) in
            let value =
              B.psig_value
                (B.value_description
                   ~name:(Location.mknoloc (value_name w))
                   ~type_:[%type: ([%t input], [%t output], [%t error]) Smaws_Lib.Waiter.t] ~prim:[])
            in
            let wait =
              B.psig_value
                (B.value_description
                   ~name:(Location.mknoloc (wait_name w))
                   ~type_:
                     [%type:
                       'http_type Smaws_Lib.Context.t ->
                       max_wait:float ->
                       [%t input] ->
                       ( ( [%t output] Smaws_Lib.Response.t,
                           ([%t error] as 'error) * Smaws_Lib.Response.metadata )
                         result,
                         ([%t output], 'error) Smaws_Lib.Waiter.failure )
                       result]
                   ~prim:[])
            in
            [ value; Docs.attach_doc_to_signature_item ~loc ~doc_string:(doc_of w) wait ])
      in
      [
        Docs.attach_doc_to_signature_item ~loc
          ~doc_string:
            "Waiters: poll an operation until a resource reaches a state (see [Smaws_Lib.Waiter]). \
             [max_wait] is in seconds."
          (B.psig_module
             (B.module_declaration
                ~name:(Location.mknoloc (Some "Waiters"))
                ~type_:(B.pmty_signature items)));
      ]
