(** Paginators, from the [smithy.api#paginated] trait: a [paginator] value per paginated operation
    (how a page's output gives the next input, see [Smaws_Lib.Paginator]), an [items] accessor when
    the trait names the items, and [pages] over a direct-style context. *)

open Base
open Ppx_util
module Ast = Smithy_ast

let loc = Location.none

(* The operation's trait, completed with the service's defaults. *)
let trait ~(service_traits : Ast.Trait.t list option) (operation : Ast.Shape.operationShapeDetails)
    =
  let find traits =
    Option.value traits ~default:[]
    |> List.find_map ~f:(function Ast.Trait.PaginatedTrait p -> Some p | _ -> None)
  in
  match (find operation.traits, find service_traits) with
  | None, _ -> None
  | Some p, None -> Some p
  | Some p, Some defaults ->
      let ( or ) a b = Option.first_some a b in
      Some
        {
          Ast.Trait.inputToken = p.inputToken or defaults.inputToken;
          outputToken = p.outputToken or defaults.outputToken;
          items = p.items or defaults.items;
          pageSize = p.pageSize or defaults.pageSize;
        }

type step = { field : string; optional : bool; target : string }
(** A member on a path: its OCaml field, whether the field is an option, its target shape *)

let fail fmt = Printf.ksprintf (fun message -> failwith ("paginated: " ^ message)) fmt

let member ~shape_resolver ~shape name =
  match Shape_resolver.find_shape_by_name ~name:shape shape_resolver with
  | Some (Ast.Shape.StructureShape { members; _ }) -> (
      match List.find members ~f:(fun (m : Ast.Shape.member) -> String.equal m.name name) with
      | Some m ->
          {
            field = SafeNames.safeMemberName m.name;
            optional = not (Ast.Trait.hasTrait m.traits Ast.Trait.isRequiredTrait);
            target = m.target;
          }
      | None -> fail "%s has no member %s" shape name)
  | _ -> fail "%s is not a structure" shape

let path ~shape_resolver ~shape path =
  String.split path ~on:'.'
  |> List.folding_map ~init:shape ~f:(fun shape name ->
      let step = member ~shape_resolver ~shape name in
      (step.target, step))

let field expression step = B.pexp_field expression (lident_noloc step.field)

(* The value at the end of [steps] from [root], as an option: intermediate members are matched with
   their types annotated, so that the fields of the next step are found whatever their names. *)
let option_path ~type_of root steps =
  let rec go depth expression = function
    | [] -> assert false
    | [ step ] ->
        if step.optional then field expression step else [%expr Some [%e field expression step]]
    | step :: rest ->
        let name = "v" ^ Int.to_string depth in
        let pattern =
          B.ppat_constraint (B.ppat_var (Location.mknoloc name)) (type_of step.target)
        in
        let inner = go (depth + 1) (exp_ident name) rest in
        if step.optional then
          [%expr
            match [%e field expression step] with Some [%p pattern] -> [%e inner] | None -> None]
        else
          [%expr
            let [%p pattern] = [%e field expression step] in
            [%e inner]]
  in
  go 1 root steps

type t = {
  input : string;
  input_fields : int;  (** [{ input with ... }] is only valid with more than one *)
  output : string;
  input_token : step;
  output_token : step list;
  items : step list option;
}

let info ~shape_resolver ~service_traits ~operation_name
    (operation : Ast.Shape.operationShapeDetails) =
  trait ~service_traits operation
  |> Option.bind ~f:(fun (p : Ast.Trait.paginated) ->
      match (p.inputToken, p.outputToken) with
      | None, _ | _, None -> None (* only a page size: nothing to iterate on *)
      | Some input_token, Some output_token -> (
          match (operation.input, operation.output) with
          | Some input, Some output ->
              let input_token = member ~shape_resolver ~shape:input input_token in
              let output_token = path ~shape_resolver ~shape:output output_token in
              let last = List.last_exn output_token in
              let kind name = Shape_resolver.find_shape_by_name ~name shape_resolver in
              (match (kind input_token.target, kind last.target) with
              | _ when String.equal input_token.target last.target -> ()
              | Some (StringShape _), Some (StringShape _) -> ()
              | _ ->
                  fail "%s: input token %s and output token %s have different types" operation_name
                    input_token.target last.target);
              let input_fields =
                match Shape_resolver.find_shape_by_name ~name:input shape_resolver with
                | Some (StructureShape { members; _ }) -> List.length members
                | _ -> 0
              in
              Some
                {
                  input;
                  input_fields;
                  output;
                  input_token;
                  output_token;
                  items = Option.map p.items ~f:(path ~shape_resolver ~shape:output);
                }
          | _ -> fail "%s has no input or output" operation_name))

let token_is_empty ~shape_resolver (token : step) =
  match Shape_resolver.find_shape_by_name ~name:token.target shape_resolver with
  | Some (StringShape _) -> Some [%expr token = ""]
  | Some (MapShape _ | ListShape _ | SetShape _) -> Some [%expr token = []]
  | _ -> None

let structure_items ~shape_resolver ~alias_context ~namespace_resolver (info : t) =
  let type_of name = Types.resolve alias_context ~name ~namespace_resolver () in
  let input_type = type_of info.input and output_type = type_of info.output in
  let input_field = field [%expr input] info.input_token in
  let token_value = if info.input_token.optional then [%expr Some token] else [%expr token] in
  let next_input =
    B.pexp_record
      [ (lident_noloc info.input_token.field, token_value) ]
      (if info.input_fields > 1 then Some [%expr input] else None)
  in
  let stop_cases =
    let empty =
      token_is_empty ~shape_resolver info.input_token
      |> Option.to_list
      |> List.map ~f:(fun guard ->
          B.case ~lhs:[%pat? Some token] ~guard:(Some guard) ~rhs:[%expr None])
    in
    empty
    @ [
        B.case
          ~lhs:[%pat? Some token]
          ~guard:(Some [%expr [%e input_field] = [%e token_value]])
          ~rhs:[%expr None];
      ]
  in
  let next =
    B.pexp_match
      (option_path ~type_of [%expr output] info.output_token)
      ((B.case ~lhs:[%pat? None] ~guard:None ~rhs:[%expr None] :: stop_cases)
      @ [ B.case ~lhs:[%pat? Some token] ~guard:None ~rhs:[%expr Some [%e next_input]] ])
  in
  [%str
    let paginator =
      {
        Smaws_Lib.Paginator.operation;
        next = (fun (input : [%t input_type]) (output : [%t output_type]) -> [%e next]);
      }

    let pages context (input : [%t input_type]) = Smaws_Lib.Direct.pages context paginator input]
  @
  match info.items with
  | None -> []
  | Some steps ->
      [%str
        let items (output : [%t output_type]) =
          match [%e option_path ~type_of [%expr output] steps] with
          | Some items -> items
          | None -> []]

let signature_items ~alias_context ~namespace_resolver ~error_type (info : t) =
  let type_of name = Types.resolve alias_context ~name ~namespace_resolver () in
  let input_type = type_of info.input and output_type = type_of info.output in
  [%sig:
    val paginator : ([%t input_type], [%t output_type], [%t error_type]) Smaws_Lib.Paginator.t
    (** The operation's pages, for any backend's [pages] function (see [Smaws_Lib.Paginator]) *)

    val pages :
      'http_type Smaws_Lib.Context.t ->
      [%t input_type] ->
      ([%t output_type], [%t error_type]) result Seq.t
    (** The pages from [input] on, fetched as the sequence is read; a failed page is the last
        element *)]
  @
  match info.items with
  | None -> []
  | Some steps ->
      let items_type = type_of (List.last_exn steps).target in
      [%sig:
        val items : [%t output_type] -> [%t items_type]
        (** The items of a page ([[]] when it has none) *)]
