open Base
open Ppx_util
module Ast = Smithy_ast
open Ast
module Longident = Ppx_longident

module B = Ppxlib.Ast_builder.Make (struct
  let loc = Location.none
end)

let loc = Location.none

(* ============================================================ *)
(* Shared helpers *)
(* ============================================================ *)

let xml_name (traits : Trait.t list option) default =
  Option.value ~default
    (Option.bind traits ~f:(fun ts ->
         List.find_map ts ~f:(function Trait.XmlNameTrait n -> Some n | _ -> None)))

let is_flattened (traits : Trait.t list option) =
  match traits with
  | None -> false
  | Some ts -> List.exists ts ~f:(function Trait.XmlFlattenedTrait -> true | _ -> false)

(* AwsQuery default timestamp format is date-time *)
let has_timestamp_format (traits : Trait.t list option) =
  Option.exists traits
    ~f:(List.exists ~f:(function Trait.TimestampFormatTrait _ -> true | _ -> false))

let resolve_timestamp_format ?(member_traits : Trait.t list option = None)
    ?(shape_traits : Trait.t list option = None) () =
  let find_fmt traits =
    Option.bind traits ~f:(fun ts ->
        List.find_map ts ~f:(function Trait.TimestampFormatTrait x -> Some x | _ -> None))
  in
  match find_fmt member_traits with
  | Some f -> f
  | None -> (
      match find_fmt shape_traits with Some f -> f | None -> Trait.TimestampFormatDateTime)

let unit_expr = B.pexp_construct (lident_noloc "()") None

(* ============================================================ *)
(* Flavours: awsQuery and ec2Query *)
(* ============================================================ *)

(** What sets ec2Query apart from awsQuery in generated code. Responses are read with the same
    deserialisers; requests differ in their keys and lists, and operations in their runtime module
    and error codes. *)
module type Flavour = sig
  val protocol_module : string list
  (** The runtime module, under [Smaws_Lib.Protocols] *)

  val serializers_module : string
  (** The generated module holding a namespace's serialisers *)

  val query_key : Shape.member -> string
  (** The request key of a structure or union member *)

  val flattened_lists : bool
  (** Lists are always serialised as [Key.N], without a [member] segment, and empty ones are omitted
  *)

  val query_error_codes : bool
  (** Error codes come from [@awsQueryError] when present, else from the error's shape name *)

  val xml_namespace_arg : string -> (Ppxlib.arg_label * Ppxlib.expression) list
  (** Extra arguments of the runtime's [operation], given the service's XML namespace *)
end

module Aws_query : Flavour = struct
  let protocol_module = [ "Smaws_Lib"; "Protocols"; "AwsQuery" ]
  let serializers_module = "Query_serializers"
  let query_key (mem : Shape.member) = xml_name mem.traits mem.name
  let flattened_lists = false
  let query_error_codes = true
  let xml_namespace_arg ns = [ (Ppxlib.Labelled "xmlNamespace", const_str ns) ]
end

module Ec2_query : Flavour = struct
  let protocol_module = [ "Smaws_Lib"; "Protocols"; "Ec2Query" ]
  let serializers_module = "Ec2_query_serializers"

  let query_key (mem : Shape.member) =
    Option.bind mem.traits
      ~f:
        (List.find_map ~f:(function
          | Trait.AwsProtocolEc2QueryNameTrait name -> Some name
          | _ -> None))
    |> Option.value_or_thunk ~default:(fun () -> String.capitalize (xml_name mem.traits mem.name))

  let flattened_lists = true
  let query_error_codes = false
  let xml_namespace_arg _ = []
end

(* ============================================================ *)
(* Serialiser *)
(* ============================================================ *)

module Make_serialiser (F : Flavour) = struct
  let serialiser_func_str name = (name |> SafeNames.safeFunctionName) ^ "_to_query"
  let serialize_mod = F.protocol_module @ [ "Serialize" ]

  let serialize_call func args =
    B.pexp_apply
      (B.pexp_ident (Location.mknoloc (make_lident ~names:(serialize_mod @ [ func ]))))
      args

  (* fun path v -> Serialize.<helper> path v *)
  let primitive_field_lambda helper =
    exp_fun_untyped "path"
      (exp_fun_untyped "v"
         (serialize_call helper [ (Nolabel, exp_ident "path"); (Nolabel, exp_ident "v") ]))

  (* Build: List.append <path_expr> ["key"] *)
  let path_append path_expr key =
    B.pexp_apply
      (B.pexp_ident (Location.mknoloc (make_lident ~names:[ "List"; "append" ])))
      [ (Nolabel, path_expr); (Nolabel, B.elist [ const_str key ]) ]

  let path_ident = exp_ident "path"

  (* For a primitive smithy type, return the Serialize helper name or None *)
  let primitive_serialize_helper ?(member_traits : Trait.t list option = None)
      ?(shape_traits : Trait.t list option = None) target_name =
    match target_name with
    | "smithy.api#String" -> Some "string_field"
    | "smithy.api#Integer" | "smithy.api#Byte" | "smithy.api#Short" -> Some "int_field"
    | "smithy.api#Long" -> Some "long_field"
    | "smithy.api#BigInteger" -> Some "big_int_field"
    | "smithy.api#BigDecimal" -> Some "big_decimal_field"
    | "smithy.api#Boolean" -> Some "bool_field"
    | "smithy.api#Float" | "smithy.api#Double" -> Some "float_field"
    | "smithy.api#Blob" -> Some "blob_field"
    | "smithy.api#Timestamp" ->
        let fmt = resolve_timestamp_format ~member_traits ~shape_traits () in
        Some
          (match fmt with
          | Trait.TimestampFormatDateTime -> "timestamp_iso_field"
          | Trait.TimestampFormatEpochSeconds -> "timestamp_epoch_field"
          | Trait.TimestampFormatHttpDate -> "timestamp_httpdate_field")
    | _ -> None

  (* Generate the function name (as Longident) for a target shape's serializer *)
  let func_longident ~namespace_resolver target_name =
    let symbol_transformer ~local x =
      if local then [ serialiser_func_str x ] else [ F.serializers_module; serialiser_func_str x ]
    in
    Namespace_resolver.Namespace_resolver.resolve_reference ~symbol_transformer namespace_resolver
      target_name
    |> Longident.unflatten |> Option.value_exn

  (* Generate an element serializer expression: fun path v -> serialize v at path *)
  let item_serializer_expr ~namespace_resolver ?(member_traits = None) ?(shape_traits = None)
      target_name =
    if String.equal target_name "smithy.api#Unit" then
      exp_fun_untyped "_p" (exp_fun_untyped "_v" (B.elist []))
    else (
      match primitive_serialize_helper ~member_traits ~shape_traits target_name with
      | Some helper ->
          (* fun p v -> Serialize.helper p v *)
          B.pexp_fun Nolabel None
            (B.ppat_var (Location.mknoloc "p"))
            (B.pexp_fun Nolabel None
               (B.ppat_var (Location.mknoloc "v"))
               (serialize_call helper [ (Nolabel, exp_ident "p"); (Nolabel, exp_ident "v") ]))
      | None ->
          (* Reference to the complex type's _to_query function *)
          B.pexp_ident (Location.mknoloc (func_longident ~namespace_resolver target_name)))

  (* Generate value expression for a member at a given path.
     Returns: expr that produces (string * string list) list *)
  let member_value_expr ~namespace_resolver ~shape_resolver ~member_traits ~shape_traits ~path_expr
      value_expr target_name =
    match
      primitive_serialize_helper ~member_traits:(Some member_traits)
        ~shape_traits:(Some shape_traits) target_name
    with
    | Some helper -> serialize_call helper [ (Nolabel, path_expr); (Nolabel, value_expr) ]
    | None -> (
        (* Look up the shape to handle flattened lists/maps, Unit, and member @timestampFormat *)
        let shape = Shape_resolver.find_shape_by_name ~name:target_name shape_resolver in
        match shape with
        | Some Shape.UnitShape -> B.elist []
        | Some (Shape.TimestampShape { traits }) when has_timestamp_format (Some member_traits) ->
            let fmt =
              resolve_timestamp_format ~member_traits:(Some member_traits) ~shape_traits:traits ()
            in
            let helper =
              match fmt with
              | Trait.TimestampFormatDateTime -> "timestamp_iso_field"
              | Trait.TimestampFormatEpochSeconds -> "timestamp_epoch_field"
              | Trait.TimestampFormatHttpDate -> "timestamp_httpdate_field"
            in
            serialize_call helper [ (Nolabel, path_expr); (Nolabel, value_expr) ]
        | Some (Shape.ListShape ls) when is_flattened (Some member_traits) ->
            (* flattened list: call flattened_list_to_query with element serializer *)
            let member_tag = xml_name ls.memberTraits "member" in
            ignore member_tag;
            (* flattened lists don't use member_tag *)
            let elem_f = item_serializer_expr ~namespace_resolver ls.target in
            serialize_call "flattened_list_to_query"
              [ (Nolabel, elem_f); (Nolabel, path_expr); (Nolabel, value_expr) ]
        | Some (Shape.SetShape ss) when is_flattened (Some member_traits) ->
            let elem_f = item_serializer_expr ~namespace_resolver ss.target in
            serialize_call "flattened_list_to_query"
              [ (Nolabel, elem_f); (Nolabel, path_expr); (Nolabel, value_expr) ]
        | Some (Shape.MapShape ms) when is_flattened (Some member_traits) ->
            let key_tag = xml_name ms.mapKey.traits "key" in
            let val_tag = xml_name ms.mapValue.traits "value" in
            let key_f = item_serializer_expr ~namespace_resolver ms.mapKey.target in
            let val_f = item_serializer_expr ~namespace_resolver ms.mapValue.target in
            serialize_call "flattened_map_to_query"
              [
                (Nolabel, const_str key_tag);
                (Nolabel, const_str val_tag);
                (Nolabel, key_f);
                (Nolabel, val_f);
                (Nolabel, path_expr);
                (Nolabel, value_expr);
              ]
        | _ ->
            (* Normal complex type: call its _to_query function *)
            B.pexp_apply
              (B.pexp_ident (Location.mknoloc (func_longident ~namespace_resolver target_name)))
              [ (Nolabel, path_expr); (Nolabel, value_expr) ])

  (* Generate expression for a structure member *)
  let generate_member_expr ~namespace_resolver ~shape_resolver (mem : Shape.member) =
    let open Trait in
    let is_required = hasTrait mem.traits isRequiredTrait in
    let is_idempotency_token = hasTrait mem.traits isIdempotencyTokenTrait in
    let xml_key = F.query_key mem in
    let path_expr = path_append path_ident xml_key in
    let field_access =
      B.pexp_field (exp_ident "x") (lident_noloc (SafeNames.safeMemberName mem.name))
    in
    let member_traits = Option.value ~default:[] mem.traits in
    let shape_traits = [] in
    if is_required then
      member_value_expr ~namespace_resolver ~shape_resolver ~member_traits ~shape_traits ~path_expr
        field_access mem.target
    else begin
      let inner_expr v_expr =
        member_value_expr ~namespace_resolver ~shape_resolver ~member_traits ~shape_traits
          ~path_expr v_expr mem.target
      in
      let none_rhs =
        if is_idempotency_token then
          inner_expr
            (B.pexp_apply
               (B.pexp_ident
                  (Location.mknoloc (make_lident ~names:[ "Smaws_Lib"; "Uuid"; "generate" ])))
               [ (Nolabel, unit_expr) ])
        else B.elist []
      in
      B.pexp_match field_access
        [
          B.case ~lhs:(B.ppat_construct (lident_noloc "None") None) ~guard:None ~rhs:none_rhs;
          B.case
            ~lhs:(B.ppat_construct (lident_noloc "Some") (Some (B.ppat_var (Location.mknoloc "v"))))
            ~guard:None
            ~rhs:(inner_expr (exp_ident "v"));
        ]
    end

  let enum_func_body name (s : Shape.enumShapeDetails) =
    let cases =
      List.map s.members ~f:(fun (m : Shape.member) ->
          let constructor_name = SafeNames.safeConstructorName m.name in
          B.case
            ~lhs:(B.ppat_construct (lident_noloc constructor_name) None)
            ~guard:None
            ~rhs:
              (match Option.value_exn (Types.enum_value m) with
              | `String sv -> const_str sv
              | `Int iv -> B.pexp_apply (exp_ident "string_of_int") [ (Nolabel, exp_int iv) ]))
    in
    let unknown_case =
      B.case
        ~lhs:(Types.unknown_pattern ~var:"v" ())
        ~guard:None
        ~rhs:
          (if Types.is_int_enum s then
             B.pexp_apply (exp_ident "string_of_int") [ (Nolabel, exp_ident "v") ]
           else exp_ident "v")
    in
    let match_exp = B.pexp_match (exp_ident "x") (cases @ [ unknown_case ]) in
    let type_name = SafeNames.safeTypeName name in
    exp_fun_untyped "path"
      (B.pexp_fun Nolabel None
         (B.ppat_constraint
            (B.ppat_var (Location.mknoloc "x"))
            (B.ptyp_constr (lident_noloc type_name) []))
         (serialize_call "string_field" [ (Nolabel, path_ident); (Nolabel, match_exp) ]))

  let items_func_body ~member_tag ~namespace_resolver target =
    let elem_f = item_serializer_expr ~namespace_resolver target in
    let call =
      if F.flattened_lists then
        serialize_call "flattened_list_to_query"
          [ (Nolabel, elem_f); (Nolabel, path_ident); (Nolabel, exp_ident "xs") ]
      else
        serialize_call "list_to_query"
          [
            (Nolabel, const_str member_tag);
            (Nolabel, elem_f);
            (Nolabel, path_ident);
            (Nolabel, exp_ident "xs");
          ]
    in
    exp_fun_untyped "path" (exp_fun_untyped "xs" call)

  let list_func_body (x : Shape.listShapeDetails) ~namespace_resolver () =
    items_func_body ~member_tag:(xml_name x.memberTraits "member") ~namespace_resolver x.target

  let set_func_body (x : Shape.setShapeDetails) ~namespace_resolver () =
    items_func_body ~member_tag:"member" ~namespace_resolver x.target

  let map_func_body (x : Shape.mapShapeDetails) ~namespace_resolver () =
    let key_tag = xml_name x.mapKey.traits "key" in
    let val_tag = xml_name x.mapValue.traits "value" in
    let key_f = item_serializer_expr ~namespace_resolver x.mapKey.target in
    let val_f = item_serializer_expr ~namespace_resolver x.mapValue.target in
    exp_fun_untyped "path"
      (exp_fun_untyped "pairs"
         (serialize_call "map_to_query"
            [
              (Nolabel, const_str key_tag);
              (Nolabel, const_str val_tag);
              (Nolabel, key_f);
              (Nolabel, val_f);
              (Nolabel, path_ident);
              (Nolabel, exp_ident "pairs");
            ]))

  let structure_func_body name (descriptor : Shape.structureShapeDetails) ~namespace_resolver
      ~shape_resolver () =
    let type_name = SafeNames.safeTypeName name in
    let is_exception_type = Trait.hasTrait descriptor.traits Trait.isErrorTrait in
    let effective_type_name =
      if is_exception_type then SafeNames.safeTypeName name else type_name
    in
    let member_exprs =
      List.map descriptor.members ~f:(generate_member_expr ~namespace_resolver ~shape_resolver)
    in
    let body = B.pexp_apply (exp_ident "List.concat") [ (Nolabel, B.elist member_exprs) ] in
    exp_fun_untyped "path"
      (B.pexp_fun Nolabel None
         (B.ppat_constraint
            (B.ppat_var (Location.mknoloc "x"))
            (B.ptyp_constr (lident_noloc effective_type_name) []))
         body)

  (* A union serializes identically to a structure, except only one member is ever
     set: match on the variant constructor and serialize that single member at
     "path @ [xmlName]", exactly as a structure would for a Some-valued field. *)
  let union_func_body name (descriptor : Shape.structureShapeDetails) ~namespace_resolver
      ~shape_resolver () =
    let type_name = SafeNames.safeTypeName name in
    let cases =
      descriptor.members
      |> List.map ~f:(fun (mem : Shape.member) ->
          let constructor = lident_noloc (SafeNames.safeConstructorName mem.name) in
          let pattern = B.ppat_construct constructor (Some (B.ppat_var (Location.mknoloc "v"))) in
          let xml_key = F.query_key mem in
          let path_expr = path_append path_ident xml_key in
          let member_traits = Option.value ~default:[] mem.traits in
          let rhs =
            member_value_expr ~namespace_resolver ~shape_resolver ~member_traits ~shape_traits:[]
              ~path_expr (exp_ident "v") mem.target
          in
          B.case ~lhs:pattern ~guard:None ~rhs)
    in
    let unknown_case =
      B.case ~lhs:(Types.unknown_pattern ()) ~guard:None
        ~rhs:(Types.unknown_union_member_error name)
    in
    let match_exp = B.pexp_match (exp_ident "x") (cases @ [ unknown_case ]) in
    exp_fun_untyped "path"
      (B.pexp_fun Nolabel None
         (B.ppat_constraint
            (B.ppat_var (Location.mknoloc "x"))
            (B.ptyp_constr (lident_noloc type_name) []))
         match_exp)

  let generate_func_body (shapeWithTarget : Dependencies.shapeWithTarget)
      ~(namespace_resolver : Namespace_resolver.Namespace_resolver.t)
      ~(shape_resolver : Shape_resolver.t) () =
    match shapeWithTarget.descriptor with
    | StructureShape { members = []; _ } ->
        Some (exp_fun_untyped "path" (exp_fun_untyped "_x" (B.elist [])))
    | StructureShape x ->
        Some (structure_func_body shapeWithTarget.name x ~namespace_resolver ~shape_resolver ())
    | ListShape x -> Some (list_func_body x ~namespace_resolver ())
    | SetShape x -> Some (set_func_body x ~namespace_resolver ())
    | MapShape x -> Some (map_func_body x ~namespace_resolver ())
    | EnumShape s -> Some (enum_func_body shapeWithTarget.name s)
    | UnionShape x ->
        Some (union_func_body shapeWithTarget.name x ~namespace_resolver ~shape_resolver ())
    | TimestampShape { traits } ->
        let fmt =
          resolve_timestamp_format ~shape_traits:(Some (Option.value ~default:[] traits)) ()
        in
        let helper =
          match fmt with
          | Trait.TimestampFormatDateTime -> "timestamp_iso_field"
          | Trait.TimestampFormatEpochSeconds -> "timestamp_epoch_field"
          | Trait.TimestampFormatHttpDate -> "timestamp_httpdate_field"
        in
        Some
          (exp_fun_untyped "path"
             (exp_fun_untyped "v"
                (serialize_call helper [ (Nolabel, exp_ident "path"); (Nolabel, exp_ident "v") ])))
    | StringShape { traits } ->
        (* String aliases that carry @timestampFormat need a dedicated serializer *)
        let has_timestamp_fmt =
          Option.value ~default:[] traits
          |> List.exists ~f:(function Trait.TimestampFormatTrait _ -> true | _ -> false)
        in
        if has_timestamp_fmt then (
          let fmt =
            resolve_timestamp_format ~shape_traits:(Some (Option.value ~default:[] traits)) ()
          in
          let helper =
            match fmt with
            | Trait.TimestampFormatDateTime -> "timestamp_iso_field"
            | Trait.TimestampFormatEpochSeconds -> "timestamp_epoch_field"
            | Trait.TimestampFormatHttpDate -> "timestamp_httpdate_field"
          in
          Some
            (exp_fun_untyped "path"
               (exp_fun_untyped "v"
                  (serialize_call helper [ (Nolabel, exp_ident "path"); (Nolabel, exp_ident "v") ]))))
        else Some (primitive_field_lambda "string_field")
    | IntegerShape _ | ShortShape _ | ByteShape _ -> Some (primitive_field_lambda "int_field")
    | LongShape _ -> Some (primitive_field_lambda "long_field")
    | BigIntegerShape _ -> Some (primitive_field_lambda "big_int_field")
    | BigDecimalShape _ -> Some (primitive_field_lambda "big_decimal_field")
    | BooleanShape _ -> Some (primitive_field_lambda "bool_field")
    | FloatShape _ | DoubleShape _ -> Some (primitive_field_lambda "float_field")
    | BlobShape _ -> Some (primitive_field_lambda "blob_field")
    | UnitShape -> Some (exp_fun_untyped "path" (exp_fun_untyped "_x" (B.elist [])))
    | _ -> None

  let generate ~(structure_shapes : Ast.Dependencies.shapeWithTarget list)
      ~(namespace_resolver : Namespace_resolver.Namespace_resolver.t)
      ~(shape_resolver : Shape_resolver.t) () =
    structure_shapes
    |> List.filter_map ~f:(fun (shapeWithTarget : Dependencies.shapeWithTarget) ->
        let serialiser_name = serialiser_func_str shapeWithTarget.name in
        let func_body = generate_func_body shapeWithTarget ~namespace_resolver ~shape_resolver () in
        let shape =
          Option.value_map func_body ~default:[] ~f:(fun func_body ->
              [
                B.value_binding ~pat:(B.ppat_var (Location.mknoloc serialiser_name)) ~expr:func_body;
              ])
        in
        let all_shapes =
          match shapeWithTarget.recursWith with
          | Some recursWith ->
              let recurs =
                List.filter_map recursWith ~f:(fun (swt : Dependencies.shapeWithTarget) ->
                    let sname = serialiser_func_str swt.name in
                    let fb = generate_func_body swt ~namespace_resolver ~shape_resolver () in
                    Option.map fb ~f:(fun body ->
                        B.value_binding ~pat:(B.ppat_var (Location.mknoloc sname)) ~expr:body))
              in
              shape @ recurs
          | None -> shape
        in
        if List.is_empty all_shapes then None
        else
          Some
            (B.pstr_value
               (if
                  List.length all_shapes > 1
                  || shapeWithTarget |> Dependencies.is_recursive_shape_with_target
                then Recursive
                else Nonrecursive)
               all_shapes))
end

module Serialiser = Make_serialiser (Aws_query)
module Ec2_serialiser = Make_serialiser (Ec2_query)

(* ============================================================ *)
(* Deserialiser *)
(* ============================================================ *)

module Deserialiser = struct
  let deserialiser_func_str name = (name |> SafeNames.safeFunctionName) ^ "_of_xml"
  let xml_read_mod = [ "Smaws_Lib"; "Xml"; "Parse"; "Read" ]
  let xml_struct_mod = [ "Smaws_Lib"; "Xml"; "Parse"; "Structure" ]

  let xml_call module_path func args =
    B.pexp_apply
      (B.pexp_ident (Location.mknoloc (make_lident ~names:(module_path @ [ func ]))))
      args

  (* Read.element i "tag" () *)
  let read_element tag =
    xml_call xml_read_mod "element"
      [ (Nolabel, exp_ident "i"); (Nolabel, const_str tag); (Nolabel, unit_expr) ]

  (* Read.elements i "tag" () *)
  let read_elements tag =
    xml_call xml_read_mod "elements"
      [ (Nolabel, exp_ident "i"); (Nolabel, const_str tag); (Nolabel, unit_expr) ]

  (* Read.sequence i "tag" (fun i _ -> body) () *)
  let read_sequence tag body =
    xml_call xml_read_mod "sequence"
      [
        (Nolabel, exp_ident "i");
        (Nolabel, const_str tag);
        ( Nolabel,
          B.pexp_fun Nolabel None
            (B.ppat_var (Location.mknoloc "i"))
            (B.pexp_fun Nolabel None B.ppat_any body) );
        (Nolabel, unit_expr);
      ]

  (* Read.sequences i "tag" (fun i _ -> body) () *)
  let read_sequences tag body =
    xml_call xml_read_mod "sequences"
      [
        (Nolabel, exp_ident "i");
        (Nolabel, const_str tag);
        ( Nolabel,
          B.pexp_fun Nolabel None
            (B.ppat_var (Location.mknoloc "i"))
            (B.pexp_fun Nolabel None B.ppat_any body) );
        (Nolabel, unit_expr);
      ]

  (* Read.optionalElement i "tag" () *)
  let read_optional_element tag =
    xml_call xml_read_mod "optionalElement"
      [ (Nolabel, exp_ident "i"); (Nolabel, const_str tag); (Nolabel, unit_expr) ]

  (* skip_element i *)
  let skip_element_expr = xml_call xml_read_mod "skip_element" [ (Nolabel, exp_ident "i") ]

  (* Get the _of_xml function name for a target shape *)
  let func_longident ~namespace_resolver target_name =
    let symbol_transformer ~local x =
      if local then [ deserialiser_func_str x ]
      else [ "Query_deserializers"; deserialiser_func_str x ]
    in
    Namespace_resolver.Namespace_resolver.resolve_reference ~symbol_transformer namespace_resolver
      target_name
    |> Longident.unflatten |> Option.value_exn

  (* Parse a primitive from a raw string expression *)
  let parse_primitive_from_string target_name str_expr =
    match target_name with
    | "smithy.api#String" -> Some str_expr
    | "smithy.api#Integer" | "smithy.api#Byte" | "smithy.api#Short" ->
        Some (B.pexp_apply (exp_ident "int_of_string") [ (Nolabel, str_expr) ])
    | "smithy.api#Long" ->
        Some
          (B.pexp_apply
             (B.pexp_ident
                (Location.mknoloc
                   (make_lident ~names:[ "Smaws_Lib"; "CoreTypes"; "Int64"; "of_string" ])))
             [ (Nolabel, str_expr) ])
    | "smithy.api#BigInteger" ->
        Some
          (B.pexp_apply
             (B.pexp_ident
                (Location.mknoloc
                   (make_lident ~names:[ "Smaws_Lib"; "CoreTypes"; "BigInt"; "of_string" ])))
             [ (Nolabel, str_expr) ])
    | "smithy.api#BigDecimal" ->
        Some
          (B.pexp_apply
             (B.pexp_ident
                (Location.mknoloc
                   (make_lident ~names:[ "Smaws_Lib"; "CoreTypes"; "BigDecimal"; "of_string" ])))
             [ (Nolabel, str_expr) ])
    | "smithy.api#Boolean" ->
        Some (B.pexp_apply (exp_ident "bool_of_string") [ (Nolabel, str_expr) ])
    | "smithy.api#Float" | "smithy.api#Double" ->
        Some (B.pexp_apply (exp_ident "float_of_string") [ (Nolabel, str_expr) ])
    | "smithy.api#Blob" ->
        Some
          (B.pexp_apply (exp_ident "Bytes.of_string")
             [
               ( Nolabel,
                 B.pexp_apply
                   (B.pexp_ident (Location.mknoloc (make_lident ~names:[ "Base64"; "decode_exn" ])))
                   [ (Nolabel, str_expr) ] );
             ])
    | "smithy.api#Timestamp" ->
        (* Parse ISO 8601 timestamp *)
        Some
          ( B.pexp_apply
              (B.pexp_ident (Location.mknoloc (make_lident ~names:[ "Ptime"; "of_rfc3339" ])))
              [ (Nolabel, str_expr) ]
          |> fun e ->
            B.pexp_apply (exp_ident "Result.get_ok") [ (Nolabel, e) ] |> fun e ->
            B.pexp_let Nonrecursive
              [
                B.value_binding
                  ~pat:(B.ppat_tuple [ B.ppat_var (Location.mknoloc "ts"); B.ppat_any; B.ppat_any ])
                  ~expr:e;
              ]
              (exp_ident "ts") )
    | _ -> None

  (* Body for one map entry: scans for <key_tag> and <val_tag> in any order, returning (k, v).
     Primitive sides read their wrapper via Read.element; complex sides read it via
     Read.sequence so the wrapper is consumed before the struct/enum reader runs. *)
  let map_entry_body ~namespace_resolver (ms : Shape.mapShapeDetails) =
    let key_tag = xml_name ms.mapKey.traits "key" in
    let val_tag = xml_name ms.mapValue.traits "value" in
    let key_expr =
      match parse_primitive_from_string ms.mapKey.target (read_element key_tag) with
      | Some e -> e
      | None ->
          let kf =
            B.pexp_ident (Location.mknoloc (func_longident ~namespace_resolver ms.mapKey.target))
          in
          read_sequence key_tag (B.pexp_apply kf [ (Nolabel, exp_ident "i") ])
    in
    let val_expr =
      match parse_primitive_from_string ms.mapValue.target (read_element val_tag) with
      | Some e -> e
      | None ->
          let vf =
            B.pexp_ident (Location.mknoloc (func_longident ~namespace_resolver ms.mapValue.target))
          in
          read_sequence val_tag (B.pexp_apply vf [ (Nolabel, exp_ident "i") ])
    in
    [%expr
      let r_k = ref None and r_v = ref None in
      Smaws_Lib.Xml.Parse.Structure.scanSequence i
        [ [%e const_str key_tag]; [%e const_str val_tag] ]
        (fun tag _ ->
          if String.equal tag [%e const_str key_tag] then r_k := Some [%e key_expr]
          else if String.equal tag [%e const_str val_tag] then r_v := Some [%e val_expr]
          else Smaws_Lib.Xml.Parse.Read.skip_element i);
      ( Smaws_Lib.Xml.Parse.required [%e const_str key_tag] !r_k i,
        Smaws_Lib.Xml.Parse.required [%e const_str val_tag] !r_v i )]

  (* Body that reads a list's items, where [item_tag] is the per-item element name:
     primitives become a (possibly mapped) list of parsed values; complex items are read
     via their _of_xml function through Read.sequences. Shared by flattened lists, wrapped
     lists, and the top-level list deserialiser. *)
  let list_items_body ~namespace_resolver target item_tag =
    match parse_primitive_from_string target (read_element item_tag) with
    | Some _ -> (
        let elements = read_elements item_tag in
        match target with
        | "smithy.api#String" -> elements
        | _ ->
            B.pexp_apply
              (B.pexp_ident (Location.mknoloc (make_lident ~names:[ "List"; "map" ])))
              [
                ( Nolabel,
                  B.pexp_fun Nolabel None
                    (B.ppat_var (Location.mknoloc "s"))
                    (Option.value_exn (parse_primitive_from_string target (exp_ident "s"))) );
                (Nolabel, elements);
              ])
    | None ->
        let item_func =
          B.pexp_ident (Location.mknoloc (func_longident ~namespace_resolver target))
        in
        read_sequences item_tag (B.pexp_apply item_func [ (Nolabel, exp_ident "i") ])

  (* Reader expression for a member inside scanSequence.
     Returns (tag_name, expr) where expr reads+assigns to the ref.
     For primitives: reads the element text.
     For complex types: reads a sequence. *)
  let member_reader_expr ~namespace_resolver ~shape_resolver ~member_traits xml_tag target_name
      ref_name =
    let assign v_expr =
      B.pexp_apply
        (B.pexp_ident (Location.mknoloc (Longident.Lident ":=")))
        [
          ( Nolabel,
            B.pexp_apply (exp_ident "( ! )") [ (Nolabel, exp_ident ref_name) ] |> fun _ ->
            B.pexp_ident (Location.mknoloc (Longident.Lident ref_name)) );
          (Nolabel, B.pexp_construct (lident_noloc "Some") (Some v_expr));
        ]
    in
    let raw_str_expr = read_element xml_tag in
    let shape = Shape_resolver.find_shape_by_name ~name:target_name shape_resolver in
    let override_timestamp =
      String.equal target_name "smithy.api#Timestamp"
      || has_timestamp_format member_traits
         && match shape with Some (Shape.TimestampShape _) -> true | _ -> false
    in
    if override_timestamp then (
      let fmt = resolve_timestamp_format ~member_traits ~shape_traits:None () in
      let helper =
        match fmt with
        | Trait.TimestampFormatDateTime -> "timestamp_iso_of_string"
        | Trait.TimestampFormatEpochSeconds -> "timestamp_epoch_of_string"
        | Trait.TimestampFormatHttpDate -> "timestamp_httpdate_of_string"
      in
      let deser_mod = [ "Smaws_Lib"; "Protocols"; "AwsQuery"; "Deserialize" ] in
      assign
        (B.pexp_apply
           (B.pexp_ident (Location.mknoloc (make_lident ~names:(deser_mod @ [ helper ]))))
           [ (Nolabel, raw_str_expr) ]))
    else (
      match parse_primitive_from_string target_name raw_str_expr with
      | Some parsed_expr -> assign parsed_expr
      | None -> (
          (* Complex type - look up to determine if list/map/struct *)
          match shape with
          | Some (Shape.ListShape ls) when is_flattened member_traits ->
              (* Flattened list: repeated <xml_tag> elements, each holding a member value
                 directly (no member wrapper, no container). *)
              assign (list_items_body ~namespace_resolver ls.target xml_tag)
          | Some (Shape.ListShape ls) ->
              let member_tag = xml_name ls.memberTraits "member" in
              assign
                (read_sequence xml_tag (list_items_body ~namespace_resolver ls.target member_tag))
          | Some (Shape.SetShape ss) when is_flattened member_traits ->
              assign (list_items_body ~namespace_resolver ss.target xml_tag)
          | Some (Shape.SetShape ss) ->
              assign
                (read_sequence xml_tag (list_items_body ~namespace_resolver ss.target "member"))
          | Some (Shape.MapShape ms) when is_flattened member_traits ->
              (* Flattened map: repeated <xml_tag> elements, each an entry with <key>/<value>
                 directly (no <entry> wrapper, no container). *)
              assign (read_sequences xml_tag (map_entry_body ~namespace_resolver ms))
          | Some (Shape.MapShape ms) ->
              assign
                (read_sequence xml_tag
                   (read_sequences "entry" (map_entry_body ~namespace_resolver ms)))
          | _ ->
              (* Generic structure/enum *)
              let item_func =
                B.pexp_ident (Location.mknoloc (func_longident ~namespace_resolver target_name))
              in
              assign (read_sequence xml_tag (B.pexp_apply item_func [ (Nolabel, exp_ident "i") ]))))

  (* Each member gets a "r_<name>" ref, populated while scanning and read back once
     when building the record. *)
  let member_ref_name (mem : Shape.member) = "r_" ^ SafeNames.safeMemberName mem.name

  (* let r_foo = ref None and ... *)
  let structure_ref_bindings (members : Shape.member list) =
    List.map members ~f:(fun mem ->
        B.value_binding
          ~pat:(B.ppat_var (Location.mknoloc (member_ref_name mem)))
          ~expr:
            (B.pexp_apply (exp_ident "ref")
               [ (Nolabel, B.pexp_construct (lident_noloc "None") None) ]))

  (* scanSequence match case per member: reads the member's value and stores it in its ref. *)
  let structure_scan_cases ~namespace_resolver ~shape_resolver (members : Shape.member list) =
    List.map members ~f:(fun (mem : Shape.member) ->
        let xml_tag = xml_name mem.traits mem.name in
        let reader =
          member_reader_expr ~namespace_resolver ~shape_resolver ~member_traits:mem.traits xml_tag
            mem.target (member_ref_name mem)
        in
        B.case ~lhs:(pat_const_str xml_tag) ~guard:None ~rhs:reader)

  (* i |> Xml.Parse.Structure.scanSequence [tags] (fun i tag -> match tag with ... | _ -> skip).
     [on_unknown] runs before an unknown element is skipped, with its tag bound to [tag]. *)
  let structure_scan_call ?on_unknown ~namespace_resolver ~shape_resolver
      (members : Shape.member list) =
    let xml_tags = List.map members ~f:(fun (mem : Shape.member) -> xml_name mem.traits mem.name) in
    let cases = structure_scan_cases ~namespace_resolver ~shape_resolver members in
    let skip =
      Option.value_map on_unknown ~default:skip_element_expr ~f:(fun on_unknown ->
          B.pexp_sequence on_unknown skip_element_expr)
    in
    let wildcard_case = B.case ~lhs:B.ppat_any ~guard:None ~rhs:skip in
    xml_call xml_struct_mod "scanSequence"
      [
        (Nolabel, exp_ident "i");
        (Nolabel, B.elist (List.map xml_tags ~f:const_str));
        ( Nolabel,
          B.pexp_fun Nolabel None
            (B.ppat_var (Location.mknoloc "tag"))
            (B.pexp_fun Nolabel None B.ppat_any
               (B.pexp_match (exp_ident "tag") (cases @ [ wildcard_case ]))) );
      ]

  (* (field_name, !r_field) record fields. A missing element takes the member's default or, if
     required, its error-correction value (see [Defaults.absent_value]); a required member with
     neither goes through Xml.Parse.required so it raises rather than silently producing None. *)
  let structure_record_fields ~namespace_resolver ~shape_resolver
      (structure : Shape.structureShapeDetails) =
    List.map structure.members ~f:(fun (mem : Shape.member) ->
        let is_required = Trait.hasTrait mem.traits Trait.isRequiredTrait in
        let field_key = lident_noloc (SafeNames.safeMemberName mem.name) in
        let deref =
          B.pexp_apply (exp_ident "( ! )") [ (Nolabel, exp_ident (member_ref_name mem)) ]
        in
        let field_val =
          match
            (is_required, Defaults.absent_value ~shape_resolver ~namespace_resolver ~structure mem)
          with
          | true, None ->
              xml_call [ "Smaws_Lib"; "Xml"; "Parse" ] "required"
                [
                  (Nolabel, const_str (xml_name mem.traits mem.name));
                  (Nolabel, deref);
                  (Nolabel, exp_ident "i");
                ]
          | false, None -> deref
          | true, Some default -> [%expr Stdlib.Option.value [%e deref] ~default:[%e default]]
          | false, Some default ->
              [%expr Some (Stdlib.Option.value [%e deref] ~default:[%e default])]
        in
        (field_key, field_val))

  let structure_func_body name (descriptor : Shape.structureShapeDetails) ~namespace_resolver
      ~shape_resolver () =
    let type_name_str = SafeNames.safeTypeName name in
    let type_name = B.ptyp_constr (lident_noloc type_name_str) [] in
    let members = descriptor.members in
    if List.is_empty members then exp_fun_untyped "i" [%expr ((() : unit) : [%t type_name])]
    else begin
      let ref_bindings = structure_ref_bindings members in
      let scan_call = structure_scan_call ~namespace_resolver ~shape_resolver members in
      let record_expr =
        B.pexp_record (structure_record_fields ~namespace_resolver ~shape_resolver descriptor) None
      in
      let typed_record = B.pexp_constraint record_expr type_name in
      let body =
        List.fold_right ref_bindings ~init:(B.pexp_sequence scan_call typed_record)
          ~f:(fun binding acc -> B.pexp_let Nonrecursive [ binding ] acc)
      in
      exp_fun_untyped "i" body
    end

  (* A union deserializes like a structure (scan for each known member tag, skip
     the rest), but exactly one member's ref ends up set. Build the variant by
     checking each ref in member order and wrapping the first that is [Some]; with
     none set, the first unknown tag seen is an unknown member. Its ref's name can't
     clash with the members' "r_<name>" refs. *)
  let union_func_body name (descriptor : Shape.structureShapeDetails) ~namespace_resolver
      ~shape_resolver () =
    let type_name_str = SafeNames.safeTypeName name in
    let type_name = B.ptyp_constr (lident_noloc type_name_str) [] in
    let members = descriptor.members in
    let ref_bindings =
      B.value_binding ~pat:(B.ppat_var (Location.mknoloc "unknown__")) ~expr:[%expr ref None]
      :: structure_ref_bindings members
    in
    let scan_call =
      structure_scan_call
        ~on_unknown:[%expr if !unknown__ = None then unknown__ := Some tag]
        ~namespace_resolver ~shape_resolver members
    in
    let select_expr =
      List.fold_right members
        ~init:
          [%expr
            match !unknown__ with
            | Some tag -> [%e Types.unknown_expr [%expr tag]]
            | None -> failwith "no union member present in xml response"]
        ~f:(fun mem acc ->
          let constructor = SafeNames.safeConstructorName mem.name in
          let deref =
            B.pexp_apply (exp_ident "( ! )") [ (Nolabel, exp_ident (member_ref_name mem)) ]
          in
          B.pexp_match deref
            [
              B.case
                ~lhs:
                  (B.ppat_construct (lident_noloc "Some")
                     (Some (B.ppat_var (Location.mknoloc "v"))))
                ~guard:None
                ~rhs:(B.pexp_construct (lident_noloc constructor) (Some (exp_ident "v")));
              B.case ~lhs:(B.ppat_construct (lident_noloc "None") None) ~guard:None ~rhs:acc;
            ])
    in
    let typed_select = B.pexp_constraint select_expr type_name in
    let body =
      List.fold_right ref_bindings ~init:(B.pexp_sequence scan_call typed_select)
        ~f:(fun binding acc -> B.pexp_let Nonrecursive [ binding ] acc)
    in
    exp_fun_untyped "i" body

  let list_func_body (x : Shape.listShapeDetails) ~namespace_resolver ~shape_resolver () =
    let member_tag = xml_name x.memberTraits "member" in
    exp_fun_untyped "i" (list_items_body ~namespace_resolver x.target member_tag)

  let set_func_body (x : Shape.setShapeDetails) ~namespace_resolver ~shape_resolver:_ () =
    exp_fun_untyped "i" (list_items_body ~namespace_resolver x.target "member")

  let map_func_body (x : Shape.mapShapeDetails) ~namespace_resolver () =
    exp_fun_untyped "i" (read_sequences "entry" (map_entry_body ~namespace_resolver x))

  let enum_func_body name (s : Shape.enumShapeDetails) ~namespace_resolver () =
    let type_name_str = SafeNames.safeTypeName name in
    let type_name = B.ptyp_constr (lident_noloc type_name_str) [] in
    let cases =
      List.map s.members ~f:(fun (m : Shape.member) ->
          let pattern =
            match Option.value_exn (Types.enum_value m) with
            | `String sv -> pat_const_str sv
            | `Int iv -> pat_const_str (Int.to_string iv)
          in
          B.case ~lhs:pattern ~guard:None
            ~rhs:(B.pexp_construct (lident_noloc (SafeNames.safeConstructorName m.name)) None))
    in
    let unknown_case =
      B.case ~lhs:B.ppat_any ~guard:None
        ~rhs:
          (Types.unknown_expr
             (if Types.is_int_enum s then [%expr int_of_string s] else exp_ident "s"))
    in
    (* Read data directly from the current position (caller already opened the element) *)
    let match_exp = B.pexp_match (exp_ident "s") (cases @ [ unknown_case ]) in
    exp_fun_untyped "i"
      (B.pexp_let Nonrecursive
         [
           B.value_binding
             ~pat:(B.ppat_var (Location.mknoloc "s"))
             ~expr:(xml_call xml_read_mod "data" [ (Nolabel, exp_ident "i") ]);
         ]
         (B.pexp_constraint match_exp type_name))

  let deser_mod = [ "Smaws_Lib"; "Protocols"; "AwsQuery"; "Deserialize" ]

  (* fun i -> Read.data i *)
  let read_data_lambda () =
    exp_fun_untyped "i" (xml_call xml_read_mod "data" [ (Nolabel, exp_ident "i") ])

  (* fun i -> Deserialize.<helper> (Read.data i) *)
  let primitive_of_xml_lambda helper =
    let s_expr = xml_call xml_read_mod "data" [ (Nolabel, exp_ident "i") ] in
    exp_fun_untyped "i"
      (B.pexp_apply
         (B.pexp_ident (Location.mknoloc (make_lident ~names:(deser_mod @ [ helper ]))))
         [ (Nolabel, s_expr) ])

  let generate_func_body (shapeWithTarget : Dependencies.shapeWithTarget)
      ~(namespace_resolver : Namespace_resolver.Namespace_resolver.t)
      ~(shape_resolver : Shape_resolver.t) () =
    match shapeWithTarget.descriptor with
    | StructureShape { members = []; _ } -> Some (exp_fun_untyped "i" unit_expr)
    | StructureShape x ->
        Some (structure_func_body shapeWithTarget.name x ~namespace_resolver ~shape_resolver ())
    | ListShape x -> Some (list_func_body x ~namespace_resolver ~shape_resolver ())
    | SetShape x -> Some (set_func_body x ~namespace_resolver ~shape_resolver ())
    | MapShape x -> Some (map_func_body x ~namespace_resolver ())
    | EnumShape s -> Some (enum_func_body shapeWithTarget.name s ~namespace_resolver ())
    | TimestampShape { traits } ->
        let fmt =
          resolve_timestamp_format ~shape_traits:(Some (Option.value ~default:[] traits)) ()
        in
        let helper =
          match fmt with
          | Trait.TimestampFormatDateTime -> "timestamp_iso_of_string"
          | Trait.TimestampFormatEpochSeconds -> "timestamp_epoch_of_string"
          | Trait.TimestampFormatHttpDate -> "timestamp_httpdate_of_string"
        in
        let deser_mod = [ "Smaws_Lib"; "Protocols"; "AwsQuery"; "Deserialize" ] in
        let s_expr = xml_call xml_read_mod "data" [ (Nolabel, exp_ident "i") ] in
        Some
          (exp_fun_untyped "i"
             (B.pexp_apply
                (B.pexp_ident (Location.mknoloc (make_lident ~names:(deser_mod @ [ helper ]))))
                [ (Nolabel, s_expr) ]))
    | StringShape { traits } ->
        let has_timestamp_fmt =
          Option.value ~default:[] traits
          |> List.exists ~f:(function Trait.TimestampFormatTrait _ -> true | _ -> false)
        in
        if has_timestamp_fmt then (
          let fmt =
            resolve_timestamp_format ~shape_traits:(Some (Option.value ~default:[] traits)) ()
          in
          let helper =
            match fmt with
            | Trait.TimestampFormatDateTime -> "timestamp_iso_of_string"
            | Trait.TimestampFormatEpochSeconds -> "timestamp_epoch_of_string"
            | Trait.TimestampFormatHttpDate -> "timestamp_httpdate_of_string"
          in
          let deser_mod = [ "Smaws_Lib"; "Protocols"; "AwsQuery"; "Deserialize" ] in
          let s_expr = xml_call xml_read_mod "data" [ (Nolabel, exp_ident "i") ] in
          Some
            (exp_fun_untyped "i"
               (B.pexp_apply
                  (B.pexp_ident (Location.mknoloc (make_lident ~names:(deser_mod @ [ helper ]))))
                  [ (Nolabel, s_expr) ])))
        else Some (read_data_lambda ())
    | LongShape _ -> Some (primitive_of_xml_lambda "long_of_string")
    | IntegerShape _ | ShortShape _ | ByteShape _ -> Some (primitive_of_xml_lambda "int_of_string")
    | BigIntegerShape _ -> Some (primitive_of_xml_lambda "big_int_of_string")
    | BigDecimalShape _ -> Some (primitive_of_xml_lambda "big_decimal_of_string")
    | BooleanShape _ -> Some (primitive_of_xml_lambda "bool_of_string")
    | FloatShape _ | DoubleShape _ -> Some (primitive_of_xml_lambda "float_of_string")
    | BlobShape _ -> Some (primitive_of_xml_lambda "blob_of_string")
    | UnitShape -> Some (exp_fun_untyped "i" unit_expr)
    | UnionShape x ->
        Some (union_func_body shapeWithTarget.name x ~namespace_resolver ~shape_resolver ())
    | _ -> None

  let generate ~(structure_shapes : Ast.Dependencies.shapeWithTarget list)
      ~(namespace_resolver : Namespace_resolver.Namespace_resolver.t)
      ~(shape_resolver : Shape_resolver.t) () =
    structure_shapes
    |> List.filter_map ~f:(fun (shapeWithTarget : Dependencies.shapeWithTarget) ->
        let func_name = deserialiser_func_str shapeWithTarget.name in
        let func_body = generate_func_body shapeWithTarget ~namespace_resolver ~shape_resolver () in
        let shape =
          Option.value_map func_body ~default:[] ~f:(fun body ->
              [ B.value_binding ~pat:(B.ppat_var (Location.mknoloc func_name)) ~expr:body ])
        in
        let all_shapes =
          match shapeWithTarget.recursWith with
          | Some recursWith ->
              let recurs =
                List.filter_map recursWith ~f:(fun (swt : Dependencies.shapeWithTarget) ->
                    let sname = deserialiser_func_str swt.name in
                    let fb = generate_func_body swt ~namespace_resolver ~shape_resolver () in
                    Option.map fb ~f:(fun body ->
                        B.value_binding ~pat:(B.ppat_var (Location.mknoloc sname)) ~expr:body))
              in
              shape @ recurs
          | None -> shape
        in
        if List.is_empty all_shapes then None
        else
          Some
            (B.pstr_value
               (if
                  List.length all_shapes > 1
                  || shapeWithTarget |> Dependencies.is_recursive_shape_with_target
                then Recursive
                else Nonrecursive)
               all_shapes))
end

(* ============================================================ *)
(* Operations *)
(* ============================================================ *)

module Make_operations (F : Flavour) = struct
  module Serialiser = Make_serialiser (F)

  let protocol_ident names =
    B.pexp_ident (Location.mknoloc (make_lident ~names:(F.protocol_module @ names)))

  let protocol_type names =
    B.ptyp_constr (Location.mknoloc (make_lident ~names:(F.protocol_module @ names))) []

  let generate_error_to_string ~(operation_shape : Ast.Shape.operationShapeDetails)
      ~(namespace_resolver : Namespace_resolver.Namespace_resolver.t) () =
    let errors = operation_shape.errors |> Option.value ~default:[] in
    let handler_body =
      let default_handler = protocol_ident [ "error_to_string" ] in
      match errors with
      | [] -> default_handler
      | errors ->
          let error_cases =
            errors
            |> List.map ~f:(fun error ->
                let name = SafeNames.safeConstructorName error in
                B.case
                  ~lhs:(B.ppat_variant name (Some B.ppat_any))
                  ~guard:None ~rhs:(const_str error))
          in
          let default_case =
            B.case
              ~lhs:
                (B.ppat_alias
                   (B.ppat_type
                      (Location.mknoloc (make_lident ~names:(F.protocol_module @ [ "error" ]))))
                   (Location.mknoloc "e"))
              ~guard:None
              ~rhs:(B.pexp_apply default_handler [ (Nolabel, exp_ident "e") ])
          in
          B.pexp_function_cases (error_cases @ [ default_case ])
    in
    B.pstr_value Nonrecursive
      [ B.value_binding ~pat:(B.ppat_var (Location.mknoloc "error_to_string")) ~expr:handler_body ]

  (* The wire <Code> of an error: @awsQueryError.code, else the shape name. *)
  let wire_code_of_error ~shape_resolver error =
    let trait_code =
      (if F.query_error_codes then Shape_resolver.find_shape_by_name ~name:error shape_resolver
       else None)
      |> Option.bind ~f:(function
        | Shape.StructureShape { traits; _ } ->
            Option.bind traits ~f:(fun ts ->
                List.find_map ts ~f:(function
                  | Trait.AwsProtocolAwsQueryErrorTrait d -> Some d.code
                  | _ -> None))
        | _ -> None)
    in
    Option.value trait_code ~default:(Util.symbolName error)

  (* The service's errors whose wire code an earlier error already has (e.g. CloudWatch's
     DashboardNotFoundError and ResourceNotFound): the shared parser can't produce them, so the
     operations that declare them parse that code themselves. *)
  let shadowed_errors ~shape_resolver errors =
    let seen = Hash_set.create (module String) in
    List.filter errors ~f:(fun error ->
        let code = wire_code_of_error ~shape_resolver error in
        if Hash_set.mem seen code then true
        else (
          Hash_set.add seen code;
          false))

  let generate_error_handler ?default ~(operation_shape : Ast.Shape.operationShapeDetails)
      ~(namespace_resolver : Namespace_resolver.Namespace_resolver.t)
      ~(shape_resolver : Shape_resolver.t) () =
    (* For each declared error, match the wire <Code> (overridden by
       @awsQueryError.code, else the shape name) and construct the typed variant
       by deserialising the error-shape members that <Error> carries alongside
       Type/Code/Message. Unknown codes fall back to [default], by default the generic
       `AWSServiceError. *)
    let errors = operation_shape.errors |> Option.value ~default:[] in
    let default_handler = protocol_ident [ "Errors"; "default_handler" ] in
    let parse_error_struct = protocol_ident [ "Response"; "parse_error_struct" ] in
    let wire_code_of_error = wire_code_of_error ~shape_resolver in
    let body =
      if List.is_empty errors then
        [%expr
          fun (error : [%t protocol_type [ "Error"; "t" ]]) ~body:_ -> [%e default_handler] error]
      else begin
        let cases =
          errors
          |> List.map ~f:(fun error ->
              let wire_code = wire_code_of_error error in
              let variant = SafeNames.safeConstructorName error in
              let deser_func = Deserialiser.func_longident ~namespace_resolver error in
              let parse_call =
                B.pexp_apply parse_error_struct
                  [
                    (Labelled "body", exp_ident "body");
                    (Labelled "structParser", B.pexp_ident (Location.mknoloc deser_func));
                  ]
              in
              (* parse_error_struct returns (struct, Xml.Parse.error) result;
                    unwrap into the typed variant on Ok, or `XmlParseError on
                    parse failure. *)
              let rhs =
                B.pexp_match parse_call
                  [
                    B.case
                      ~lhs:
                        (B.ppat_construct (lident_noloc "Ok")
                           (Some (B.ppat_var (Location.mknoloc "s"))))
                      ~guard:None
                      ~rhs:(B.pexp_variant variant (Some (exp_ident "s")));
                    B.case
                      ~lhs:
                        (B.ppat_construct (lident_noloc "Error")
                           (Some
                              (B.ppat_construct
                                 (Location.mknoloc
                                    (make_lident
                                       ~names:[ "Smaws_Lib"; "Xml"; "Parse"; "XmlParseError" ]))
                                 (Some (B.ppat_var (Location.mknoloc "msg"))))))
                      ~guard:None
                      ~rhs:(B.pexp_variant "XmlParseError" (Some (exp_ident "msg")));
                  ]
              in
              B.case ~lhs:(pat_const_str wire_code) ~guard:None ~rhs)
        in
        let default_case =
          B.case ~lhs:B.ppat_any ~guard:None
            ~rhs:
              (match default with
              | Some default -> default
              | None -> B.pexp_apply default_handler [ (Nolabel, exp_ident "error") ])
        in
        let match_body =
          B.pexp_match
            (B.pexp_field (exp_ident "error")
               (Location.mknoloc (make_lident ~names:(F.protocol_module @ [ "Error"; "code" ]))))
            (cases @ [ default_case ])
        in
        [%expr fun (error : [%t protocol_type [ "Error"; "t" ]]) ~body -> [%e match_body]]
      end
    in
    B.pstr_value Nonrecursive
      [ B.value_binding ~pat:(B.ppat_var (Location.mknoloc "error_deserializer")) ~expr:body ]

  let generate_request_handler ~name ~operation_name
      ~(operation_shape : Ast.Shape.operationShapeDetails) ~alias_context ~xml_namespace
      ~(namespace_resolver : Namespace_resolver.Namespace_resolver.t) ~shape_resolver () =
    let action_name = Util.symbolName operation_name in
    let endpoint_params =
      Endpoint_params.generate ~shape_resolver ~namespace_resolver ~operation_shape
    in
    let input_serializer =
      operation_shape.input
      |> Option.value_map ~default:[%expr []] ~f:(fun input_name ->
          let sym_transformer ~local x =
            if local then [ Serialiser.serialiser_func_str x ]
            else [ F.serializers_module; Serialiser.serialiser_func_str x ]
          in
          let func_ident =
            Namespace_resolver.Namespace_resolver.resolve_reference
              ~symbol_transformer:sym_transformer namespace_resolver input_name
            |> Longident.unflatten |> Option.value_exn
          in
          B.pexp_apply
            (B.pexp_ident (Location.mknoloc func_ident))
            [ (Nolabel, B.elist []); (Nolabel, exp_ident "request") ])
    in
    let output_deserializer =
      operation_shape.output
      |> Option.value_map
           ~default:
             (B.pexp_ident
                (Location.mknoloc (make_lident ~names:[ "Query_deserializers"; "unit_of_xml" ])))
           ~f:(fun output_name ->
             let sym_transformer ~local x =
               if local then [ Deserialiser.deserialiser_func_str x ]
               else [ "Query_deserializers"; Deserialiser.deserialiser_func_str x ]
             in
             let func_ident =
               Namespace_resolver.Namespace_resolver.resolve_reference
                 ~symbol_transformer:sym_transformer namespace_resolver output_name
               |> Longident.unflatten |> Option.value_exn
             in
             B.pexp_ident (Location.mknoloc func_ident))
    in
    let input_type =
      Option.value_map operation_shape.input ~default:[%type: unit] ~f:(fun input ->
          Types.resolve alias_context ~name:input ~namespace_resolver ())
    in
    [
      [%stri
        let operation =
          [%e
            Retryable_errors.wrap ~loc
              (Retryable_errors.of_operation ~query_codes:F.query_error_codes ~shape_resolver
                 operation_shape)
              (B.pexp_apply (protocol_ident [ "operation" ])
                 ([
                    ( Ppxlib.Labelled "endpoint_params",
                      Ppx_util.request_fun ~input_type endpoint_params );
                    ( Ppxlib.Labelled "input_serializer",
                      Ppx_util.request_fun ~input_type input_serializer );
                    (Ppxlib.Labelled "action", const_str action_name);
                  ]
                 @ F.xml_namespace_arg xml_namespace
                 @ [
                     (Ppxlib.Labelled "service", exp_ident "service");
                     (Ppxlib.Labelled "output_deserializer", output_deserializer);
                     (Ppxlib.Labelled "error_deserializer", exp_ident "error_deserializer");
                   ]))]];
      [%stri
        let request context (request : [%t input_type]) =
          Smaws_Lib.Direct.request context operation request];
      [%stri
        let request_with_metadata context (request : [%t input_type]) =
          Smaws_Lib.Direct.call context operation request];
    ]

  let generate_error_constructor_list alias_ctx errors ~namespace_resolver () =
    let smaws_lib_constructor = [ B.rinherit (protocol_type [ "error" ]) ] in
    smaws_lib_constructor
    @ (errors |> Option.value ~default:[]
      |> List.map ~f:(fun error ->
          let name = SafeNames.safeConstructorName error in
          B.rtag (lstr_noloc name) false
            [ Types.resolve alias_ctx ~name:error ~namespace_resolver () ]))

  let generate_error_type alias_ctx errors ~namespace_resolver () =
    generate_error_constructor_list alias_ctx errors ~namespace_resolver () |> fun cs ->
    B.ptyp_variant cs Open None

  let generate_error_to_string_type alias_ctx errors ~namespace_resolver () =
    generate_error_constructor_list alias_ctx errors ~namespace_resolver () |> fun cs ->
    B.ptyp_variant cs Closed None

  let generate_operation_module ~operation_shapes ~shadowed ~name ~operation_name ~operation_shape
      ~dependencies ~alias_context ~xml_namespace
      ~(namespace_resolver : Namespace_resolver.Namespace_resolver.t)
      ~(shape_resolver : Shape_resolver.t) () =
    let module_name = SafeNames.safeConstructorName operation_name in
    let request_handlers =
      generate_request_handler ~name ~operation_name ~operation_shape ~alias_context ~xml_namespace
        ~namespace_resolver ~shape_resolver ()
    in
    let shadowed =
      Option.value operation_shape.errors ~default:[]
      |> List.filter ~f:(List.mem shadowed ~equal:String.equal)
    in
    let generic =
      B.pexp_apply (protocol_ident [ "Errors"; "default_handler" ]) [ (Nolabel, exp_ident "error") ]
    in
    let params body =
      [%expr fun (error : [%t protocol_type [ "Error"; "t" ]]) ~body -> [%e body]]
    in
    let error_items =
      Service_errors.operation_items
        ~closed_type:
          (generate_error_to_string_type alias_context operation_shape.errors ~namespace_resolver ())
        ~operation_shapes ~operation:operation_shape ~params
        ~shared:[%expr Errors.error_deserializer error ~body]
        ~generic
    in
    (* Errors whose wire code an earlier one has: parsed here, before the shared parser. *)
    let error_items =
      match shadowed with
      | [] -> error_items
      | errors ->
          List.drop_last_exn error_items
          @ [
              generate_error_handler
                ~default:
                  [%expr
                    match (Errors.error_deserializer error ~body : Errors.t) with
                    | #errors as e -> (e :> [> errors ])
                    | _ -> [%e generic]]
                ~operation_shape:{ operation_shape with errors = Some errors }
                ~namespace_resolver ~shape_resolver ();
            ]
    in
    let module_items = error_items @ request_handlers in
    let module_expr = B.pmod_structure module_items in
    B.pstr_module (B.module_binding ~name:(Location.mknoloc (Some module_name)) ~expr:module_expr)

  let generate_operation_module_sig ?docs ~name ~operation_name ~operation_shape ~dependencies
      ~alias_context ~(namespace_resolver : Namespace_resolver.Namespace_resolver.t) () =
    let open Ast.Shape in
    let module_name = SafeNames.safeConstructorName operation_name in
    let input_type =
      operation_shape.input
      |> Option.value_map
           ~f:(fun input -> Types.resolve alias_context ~name:input ~namespace_resolver ())
           ~default:(B.ptyp_constr (lident_noloc "unit") [])
    in
    let output_type =
      operation_shape.output
      |> Option.value_map
           ~f:(fun output -> Types.resolve alias_context ~name:output ~namespace_resolver ())
           ~default:(B.ptyp_constr (lident_noloc "unit") [])
    in
    let exception_type = Service_errors.open_type in
    let doc_string =
      Docs.convert_docs ?env:docs
        ~members_of:(List.filter_opt [ operation_shape.input; operation_shape.output ])
        operation_shape.traits
    in
    B.psig_module
      (B.module_declaration
         ~name:(Location.mknoloc (Some module_name))
         ~type_:
           (B.pmty_signature
              (Service_errors.operation_sig
                 ~closed_type:
                   (generate_error_to_string_type alias_context operation_shape.errors
                      ~namespace_resolver ())
              @ [%sig:
                  val error_to_string : errors -> string

                  val operation :
                    ([%t input_type], [%t output_type], [%t exception_type]) Smaws_Lib.Operation.t
                  (** The operation as data, runnable by any [Smaws_Lib.Runner] backend *)

                  val request :
                    'http_type Smaws_Lib.Context.t ->
                    [%t input_type] ->
                    ([%t output_type], [%t exception_type]) result

                  val request_with_metadata :
                    'http_type Smaws_Lib.Context.t ->
                    [%t input_type] ->
                    ( [%t output_type] Smaws_Lib.Response.t,
                      [%t exception_type] * Smaws_Lib.Response.metadata )
                    result])))
    |> Docs.attach_doc_to_signature_item ~loc ~doc_string

  let extract_xml_namespace (service : Shape.serviceShapeDetails) =
    Option.value ~default:""
      (Option.bind service.traits ~f:(fun ts ->
           List.find_map ts ~f:(function Trait.ApiXmlNamespaceTrait ns -> Some ns | _ -> None)))

  let generate ~name ~(service : Shape.serviceShapeDetails) ~operation_shapes ~alias_context
      ~(namespace_resolver : Namespace_resolver.Namespace_resolver.t)
      ~(shape_resolver : Shape_resolver.t) () =
    let xml_namespace = extract_xml_namespace service in
    let all = Service_errors.pseudo_operation operation_shapes in
    let shadowed = shadowed_errors ~shape_resolver (Option.value all.errors ~default:[]) in
    let parsed =
      List.filter (Option.value all.errors ~default:[]) ~f:(fun e ->
          not (List.mem shadowed e ~equal:String.equal))
    in
    Service_errors.structure
      ~closed_type:(generate_error_to_string_type alias_context all.errors ~namespace_resolver ())
      ~error_to_string:(generate_error_to_string ~operation_shape:all ~namespace_resolver ())
      ~error_deserializer:
        (generate_error_handler ~operation_shape:{ all with errors = Some parsed }
           ~namespace_resolver ~shape_resolver ())
    :: (operation_shapes
       |> List.map ~f:(fun (operation_name, operation_shape, dependencies) ->
           generate_operation_module ~operation_shapes ~shadowed ~name ~operation_name
             ~operation_shape ~dependencies ~alias_context ~xml_namespace ~namespace_resolver
             ~shape_resolver ()))

  let generate_mli ?docs ~name ~(service : Shape.serviceShapeDetails) ~operation_shapes
      ~alias_context ~(namespace_resolver : Namespace_resolver.Namespace_resolver.t) () =
    let all = Service_errors.pseudo_operation operation_shapes in
    Service_errors.signature
      ~closed_type:(generate_error_to_string_type alias_context all.errors ~namespace_resolver ())
    :: (operation_shapes
       |> List.map ~f:(fun (operation_name, operation_shape, dependencies) ->
           generate_operation_module_sig ?docs ~name ~operation_name ~operation_shape ~dependencies
             ~alias_context ~namespace_resolver ()))
end

module Operations = Make_operations (Aws_query)
module Ec2_operations = Make_operations (Ec2_query)
