(** One error parser per service, shared by its operations: an [Errors] module at the top of
    [operations.ml] whose type [t] is the protocol's errors plus every error that one of the
    service's operations declares. Each operation keeps its own closed type [errors] (the protocol's
    errors and the ones it declares) and narrows the shared parser's result to it: an error it
    doesn't declare gets the protocol's generic handling, as with a parser per operation. This keeps
    the generated (and compiled) code from repeating the same error cases in every operation without
    losing the precision of the operations' error types. *)

open Base
open Ppx_util
module Ast = Smithy_ast

let loc = Location.none
let module_name = "Errors"

(** The errors declared by the operations, each once, in order of appearance. *)
let union operation_shapes =
  let seen = Hashtbl.create (module String) in
  List.concat_map operation_shapes
    ~f:(fun (operation_name, (operation : Ast.Shape.operationShapeDetails), _) ->
      if String.equal (SafeNames.safeConstructorName operation_name) module_name then
        failwith ("operation " ^ operation_name ^ " clashes with the Errors module");
      Option.value operation.errors ~default:[])
  |> List.filter ~f:(fun error ->
      let constructor = SafeNames.safeConstructorName error in
      match Hashtbl.find seen constructor with
      | Some other when String.equal other error -> false
      | Some other ->
          failwith (Printf.sprintf "errors %s and %s have the same constructor" error other)
      | None ->
          Hashtbl.set seen ~key:constructor ~data:error;
          true)

(** An operation that declares every error of the service, for the per-operation generators. *)
let pseudo_operation operation_shapes : Ast.Shape.operationShapeDetails =
  {
    input = None;
    output = None;
    errors = Some (union operation_shapes);
    documentation = None;
    traits = None;
  }

(** [[> errors]]: an operation's error type, from its own [errors] *)
let open_type = B.ptyp_variant [ B.rinherit [%type: errors] ] Open None

(** An operation's error items: its [errors] type ([closed_type]), [error_to_string], and
    [error_deserializer], a function of [params] (the protocol's arguments) that is [generic] when
    the operation declares no error, and otherwise narrows the result of [shared] (the shared parser
    applied to [params]) to [errors], falling back to [generic]. *)
let operation_items ~operation_shapes ~(operation : Ast.Shape.operationShapeDetails) ~closed_type
    ~params ~shared ~generic =
  let declared = Option.value operation.errors ~default:[] in
  let body =
    if List.is_empty declared then generic
    else if List.for_all (union operation_shapes) ~f:(List.mem declared ~equal:String.equal) then
      (* every error of the service: nothing to narrow *) shared
    else
      [%expr
        match ([%e shared] : Errors.t) with #errors as e -> (e :> [> errors ]) | _ -> [%e generic]]
  in
  [%str
    type errors = [%t closed_type]

    let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)]
  @ [
      B.pstr_value Nonrecursive
        [
          B.value_binding
            ~pat:(B.ppat_var (Location.mknoloc "error_deserializer"))
            ~expr:(params body);
        ];
    ]

let structure ~closed_type ~error_to_string ~error_deserializer =
  B.pstr_module
    (B.module_binding
       ~name:(Location.mknoloc (Some module_name))
       ~expr:
         (B.pmod_structure
            ([%stri type t = [%t closed_type]] :: [ error_to_string; error_deserializer ])))

let signature ~closed_type =
  Docs.attach_doc_to_signature_item ~loc
    ~doc_string:
      "The errors of the service's operations: the protocol's errors and every error that an \
       operation declares. Each operation narrows it to its own [errors]."
    (B.psig_module
       (B.module_declaration
          ~name:(Location.mknoloc (Some module_name))
          ~type_:
            (B.pmty_signature
               [%sig:
                 type t = [%t closed_type]

                 val error_to_string : t -> string])))

(** The [errors] type of an operation's signature *)
let operation_sig ~closed_type =
  [%sig:
    type errors = [%t closed_type]
    (** The protocol's errors and those the operation declares *)]
