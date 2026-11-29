open Base
open Smithy_ast

(** The operation's errors marked [@retryable] in the model, as (error code, throttling). With
    [query_codes], an error's [awsQueryError] code is used when it has one, as awsQuery responses
    report it in [<Code>]. *)
let of_operation ?(query_codes = false) ~shape_resolver (operation : Shape.operationShapeDetails) =
  Option.value operation.errors ~default:[]
  |> List.filter_map ~f:(fun error ->
      match Shape_resolver.find_shape_by_name ~name:error shape_resolver with
      | Some (Shape.StructureShape { traits; _ }) ->
          let traits = Option.value traits ~default:[] in
          List.find_map traits ~f:(function
            | Trait.RetryableTrait throttling -> Some throttling
            | _ -> None)
          |> Option.map ~f:(fun throttling ->
              let code =
                if query_codes then
                  List.find_map traits ~f:(function
                    | Trait.AwsProtocolAwsQueryErrorTrait { code; _ } -> Some code
                    | _ -> None)
                  |> Option.value ~default:(Util.symbolName error)
                else Util.symbolName error
              in
              (code, throttling))
      | _ -> None)

(** [operation_expr], wrapped in [Operation.with_retryable_errors] when the list isn't empty. *)
let wrap ~loc errors operation_expr =
  match errors with
  | [] -> operation_expr
  | errors ->
      let open Ppxlib in
      let module B = Ast_builder.Make (struct
        let loc = loc
      end) in
      let list =
        B.elist
          (List.map errors ~f:(fun (code, throttling) ->
               B.pexp_tuple [ B.estring code; (if throttling then [%expr true] else [%expr false]) ]))
      in
      [%expr Smaws_Lib.Operation.with_retryable_errors [%e list] [%e operation_expr]]
