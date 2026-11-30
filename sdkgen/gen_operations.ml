open Smithy_ast
open Exceptions

(* The paginator items of each paginated operation, by operation module name. *)
let paginators ~(service : Shape.serviceShapeDetails) ~operation_shapes ~shape_resolver =
  Base.List.filter_map operation_shapes ~f:(fun (operation_name, operation_shape, _) ->
      Codegen.Paginators.info ~shape_resolver ~service_traits:service.traits ~operation_name
        operation_shape
      |> Option.map (fun info -> (Codegen.SafeNames.safeConstructorName operation_name, info)))

let module_name = function Some name -> name | None -> ""

(* Append [extra name] to the structure of each operation module [name]. *)
let extend_modules ~extra (structure : Ppxlib.structure) =
  List.map
    (fun (item : Ppxlib.structure_item) ->
      match item.pstr_desc with
      | Pstr_module
          ({ pmb_name; pmb_expr = { pmod_desc = Pmod_structure items; _ } as expr; _ } as binding)
        -> (
          match extra (module_name pmb_name.txt) with
          | [] -> item
          | more ->
              {
                item with
                pstr_desc =
                  Pstr_module
                    {
                      binding with
                      pmb_expr = { expr with pmod_desc = Pmod_structure (items @ more) };
                    };
              })
      | _ -> item)
    structure

(* The same for signatures; [extra] also gets the module's [operation] type. *)
let extend_module_sigs ~extra (signature : Ppxlib.signature) =
  List.map
    (fun (item : Ppxlib.signature_item) ->
      match item.psig_desc with
      | Psig_module
          ({ pmd_name; pmd_type = { pmty_desc = Pmty_signature items; _ } as type_; _ } as
           declaration) -> (
          let operation_type =
            List.find_map
              (fun (item : Ppxlib.signature_item) ->
                match item.psig_desc with
                | Psig_value { pval_name = { txt = "operation"; _ }; pval_type; _ } ->
                    Some pval_type
                | _ -> None)
              items
          in
          match Option.map (extra (module_name pmd_name.txt)) operation_type with
          | None | Some [] -> item
          | Some more ->
              {
                item with
                psig_desc =
                  Psig_module
                    {
                      declaration with
                      pmd_type = { type_ with pmty_desc = Pmty_signature (items @ more) };
                    };
              })
      | _ -> item)
    signature

let with_paginators ~service ~operation_shapes ~shape_resolver ~alias_context ~namespace_resolver
    structure =
  let paginators = paginators ~service ~operation_shapes ~shape_resolver in
  extend_modules structure ~extra:(fun name ->
      match List.assoc_opt name paginators with
      | Some info ->
          Codegen.Paginators.structure_items ~shape_resolver ~alias_context ~namespace_resolver info
      | None -> [])

let with_paginator_sigs ~service ~operation_shapes ~shape_resolver ~alias_context
    ~namespace_resolver signature =
  let paginators = paginators ~service ~operation_shapes ~shape_resolver in
  extend_module_sigs signature ~extra:(fun name (operation_type : Ppxlib.core_type) ->
      match (List.assoc_opt name paginators, operation_type.ptyp_desc) with
      | Some info, Ptyp_constr (_, [ _; _; error_type ]) ->
          Codegen.Paginators.signature_items ~alias_context ~namespace_resolver ~error_type info
      | Some _, _ -> failwith ("paginated: unexpected operation type in " ^ name)
      | None, _ -> [])

(* The error type of each operation module, from its [val operation]. *)
let error_types (signature : Ppxlib.signature) name =
  List.find_map
    (fun (item : Ppxlib.signature_item) ->
      match item.psig_desc with
      | Psig_module
          { pmd_name = { txt = Some n; _ }; pmd_type = { pmty_desc = Pmty_signature items; _ }; _ }
        when String.equal n name ->
          List.find_map
            (fun (item : Ppxlib.signature_item) ->
              match item.psig_desc with
              | Psig_value
                  {
                    pval_name = { txt = "operation"; _ };
                    pval_type = { ptyp_desc = Ptyp_constr (_, [ _; _; error ]); _ };
                    _;
                  } ->
                  Some error
              | _ -> None)
            items
      | _ -> None)
    signature
  |> function
  | Some
      ({
         ptyp_desc =
           Ptyp_variant
             ( [
                 {
                   prf_desc =
                     Rinherit { ptyp_desc = Ptyp_constr ({ txt = Lident "errors"; _ }, []); _ };
                   _;
                 };
               ],
               Open,
               None );
         _;
       } as error) ->
      (* [[> errors]], the operation module's own type: qualified, as waiters are outside it *)
      let open Codegen.Ppx_util in
      {
        error with
        ptyp_desc =
          Ptyp_variant
            ( [
                B.rinherit
                  (B.ptyp_constr (Location.mknoloc (make_lident ~names:[ name; "errors" ])) []);
              ],
              Open,
              None );
      }
  | Some error -> error
  | None -> failwith ("waitable: no operation module " ^ name)

let with_waiters ~operation_shapes ~shape_resolver ~alias_context ~namespace_resolver structure =
  structure
  @ Codegen.Waiters.structure ~shape_resolver ~alias_context ~namespace_resolver operation_shapes

let with_waiter_sigs ~operation_shapes ~alias_context ~namespace_resolver signature =
  signature
  @ Codegen.Waiters.signature ~alias_context ~namespace_resolver ~error_type:(error_types signature)
      operation_shapes

let generate ~name ~(service : Shape.serviceShapeDetails) ~operation_shapes ~structure_shapes
    ~alias_context ~(namespace_resolver : Codegen.Namespace_resolver.Namespace_resolver.t)
    ~(shape_resolver : Codegen.Shape_resolver.t) oc =
  match SmithyHelpers.protocol_of_traits service.traits with
  | (Query | Ec2Query) as protocol -> (
      let generate, serializers =
        match protocol with
        | Ec2Query -> (Codegen.AwsProtocolQuery.Ec2_operations.generate, "Ec2_query_serializers")
        | _ -> (Codegen.AwsProtocolQuery.Operations.generate, "Query_serializers")
      in
      let opens =
        [
          Codegen.Ppx_util.stri_open [ "Types" ];
          Codegen.Ppx_util.stri_open [ "Service_metadata" ];
          Codegen.Ppx_util.stri_open [ "Query_deserializers" ];
          Codegen.Ppx_util.stri_open [ serializers ];
        ]
      in
      try
        let structure =
          generate ~name ~service ~operation_shapes ~alias_context ~namespace_resolver
            ~shape_resolver ()
          |> with_paginators ~service ~operation_shapes ~shape_resolver ~alias_context
               ~namespace_resolver
          |> with_waiters ~operation_shapes ~shape_resolver ~alias_context ~namespace_resolver
        in
        Codegen.Ppx_util.print_structure oc (opens @ structure)
      with _ as a ->
        Fmt.pf Fmt.stderr "Unable to generate operations for %s: %s" name (Printexc.to_string a);
        raise (Generate_failure (name, a)))
  | Json -> (
      let opens =
        [
          Codegen.Ppx_util.stri_open [ "Types" ]; Codegen.Ppx_util.stri_open [ "Service_metadata" ];
        ]
      in
      try
        let query_codes =
          Trait.hasTrait service.traits (function
            | Trait.AwsProtocolAwsQueryCompatibleTrait -> true
            | _ -> false)
        in
        let structure =
          Codegen.AwsProtocolJson.Operations.generate ~query_codes ~name ~operation_shapes
            ~alias_context ~namespace_resolver ~shape_resolver ()
          |> with_paginators ~service ~operation_shapes ~shape_resolver ~alias_context
               ~namespace_resolver
          |> with_waiters ~operation_shapes ~shape_resolver ~alias_context ~namespace_resolver
        in
        Codegen.Ppx_util.print_structure oc (opens @ structure)
      with _ as a ->
        Fmt.pf Fmt.stderr "Unable to generate operations for %s: %s" name (Printexc.to_string a);
        raise (Generate_failure (name, a)))

(* Operations reached through the model's resources are listed after the service's own operations,
   in one section per resource (depth first), mirroring the resource hierarchy. Services without
   resources are left as they are. *)
let group_by_resource ~(service : Shape.serviceShapeDetails) ~structure_shapes
    (sign : Ppxlib.signature) =
  let open Base in
  let resource name =
    List.find_map structure_shapes ~f:(fun (shape : Dependencies.shapeWithTarget) ->
        match shape.descriptor with
        | ResourceShape details when String.equal shape.name name -> Some details
        | _ -> None)
  in
  let rec sections name =
    resource name
    |> Option.value_map ~default:[] ~f:(fun (details : Shape.resourceShapeDetails) ->
        (name, details.operations) :: List.concat_map details.resources ~f:sections)
  in
  let sections = List.concat_map (Option.value service.resources ~default:[]) ~f:sections in
  let module_name (item : Ppxlib.signature_item) =
    match item.psig_desc with Psig_module { pmd_name = { txt; _ }; _ } -> txt | _ -> None
  in
  let section_of = Hashtbl.create (module String) in
  List.iteri sections ~f:(fun index (_, operations) ->
      List.iter operations ~f:(fun operation ->
          ignore
            (Hashtbl.add section_of
               ~key:(Codegen.SafeNames.safeConstructorName operation)
               ~data:index)));
  let in_section index item =
    Option.bind (module_name item) ~f:(Hashtbl.find section_of)
    |> Option.value_map ~default:false ~f:(Int.equal index)
  in
  let heading resource_name =
    let title =
      let name = Codegen.Util.symbolName resource_name in
      String.chop_suffix name ~suffix:"Resource" |> Option.value ~default:name
    in
    let open Codegen.Ppx_util in
    B.psig_attribute
      (B.attribute ~name:(Location.mknoloc "ocaml.text")
         ~payload:
           (PStr
              [
                (* An explicit label: a resource named like another heading (e.g. "Service")
                   would otherwise get an ambiguous one. *)
                B.pstr_eval
                  (B.estring ("{2:resource-" ^ String.lowercase title ^ " " ^ title ^ "}"))
                  [];
              ]))
  in
  if List.is_empty sections then sign
  else
    List.filter sign ~f:(fun item ->
        Option.bind (module_name item) ~f:(Hashtbl.find section_of) |> Option.is_none)
    @ List.concat_mapi sections ~f:(fun index (resource_name, _) ->
        match List.filter sign ~f:(in_section index) with
        | [] -> []
        | items -> heading resource_name :: items)

let generate_mli ~name ~(service : Shape.serviceShapeDetails) ~operation_shapes ~structure_shapes
    ~alias_context ?(no_open = false) ~shape_resolver
    ~(namespace_resolver : Codegen.Namespace_resolver.Namespace_resolver.t) oc =
  let docs =
    Codegen.Docs.make_env ~scope:In_operations
      ~operation_names:(Base.List.map operation_shapes ~f:(fun (name, _, _) -> name))
      structure_shapes
  in
  match SmithyHelpers.protocol_of_traits service.traits with
  | (Query | Ec2Query) as protocol -> (
      let generate_mli =
        match protocol with
        | Ec2Query -> Codegen.AwsProtocolQuery.Ec2_operations.generate_mli
        | _ -> Codegen.AwsProtocolQuery.Operations.generate_mli
      in
      let opens = if no_open then [] else [ Codegen.Ppx_util.sigi_open [ "Types" ] ] in
      try
        let sign =
          generate_mli ~docs ~name ~service ~operation_shapes ~alias_context ~namespace_resolver ()
          |> with_paginator_sigs ~service ~operation_shapes ~shape_resolver ~alias_context
               ~namespace_resolver
        in
        Codegen.Ppx_util.print_signature oc
          (opens
          @ (group_by_resource ~service ~structure_shapes sign
            |> with_waiter_sigs ~operation_shapes ~alias_context ~namespace_resolver))
      with _ as a ->
        Fmt.pf Fmt.stderr "Unable to generate operations for %s: %s" name (Printexc.to_string a);
        raise (Generate_failure (name, a)))
  | Json -> (
      let opens = if no_open then [] else [ Codegen.Ppx_util.sigi_open [ "Types" ] ] in
      try
        let sign =
          Codegen.AwsProtocolJson.Operations.generate_mli ~docs ~name ~operation_shapes
            ~alias_context ~namespace_resolver ()
          |> with_paginator_sigs ~service ~operation_shapes ~shape_resolver ~alias_context
               ~namespace_resolver
        in
        Codegen.Ppx_util.print_signature oc
          (opens
          @ (group_by_resource ~service ~structure_shapes sign
            |> with_waiter_sigs ~operation_shapes ~alias_context ~namespace_resolver))
      with _ as a ->
        Fmt.pf Fmt.stderr "Unable to generate operations for %s: %s" name (Printexc.to_string a);
        raise (Generate_failure (name, a)))
