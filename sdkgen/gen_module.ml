open Base
module Ast = Smithy_ast

let print_serialisation_modules ~service_details ~(protocol : SmithyHelpers.protocol) output_fmt =
  match protocol with
  | Query ->
      Fmt.pf output_fmt "module Query_serializers = Query_serializers\n";
      Fmt.pf output_fmt "module Query_deserializers = Query_deserializers\n"
  | Ec2Query ->
      Fmt.pf output_fmt "module Ec2_query_serializers = Ec2_query_serializers\n";
      Fmt.pf output_fmt "module Query_deserializers = Query_deserializers\n"
  | Json ->
      (* Non-service namespaces (e.g. shared) always get the query (de)serialisers generated *)
      (match service_details with
      | None ->
          Fmt.pf output_fmt "module Query_serializers = Query_serializers\n";
          Fmt.pf output_fmt "module Ec2_query_serializers = Ec2_query_serializers\n";
          Fmt.pf output_fmt "module Query_deserializers = Query_deserializers\n"
      | Some _ -> ());
      Fmt.pf output_fmt "module Json_serializers = Json_serializers\n";
      Fmt.pf output_fmt "module Json_deserializers = Json_deserializers\n"

let generate ~service_details ~(protocol : SmithyHelpers.protocol) output_fmt =
  Fmt.pf output_fmt "module Types = Types@\n";
  Fmt.pf output_fmt "include Builders@\n";
  service_details
  |> Option.iter ~f:(fun _ ->
      Fmt.pf output_fmt "module Service_metadata = Service_metadata@\n";
      Fmt.pf output_fmt "include Operations@\n");
  print_serialisation_modules ~service_details ~protocol output_fmt

let generate_mli
    ~(service_details : (string * Ast.Shape.serviceShapeDetails * Ast.Trait.serviceDetails) option)
    ~namespace_resolver ~operation_shapes ~structure_shapes ~alias_context ~shape_resolver
    ~(protocol : SmithyHelpers.protocol) output_fmt =
  service_details
  |> Option.iter ~f:(fun (name, service, _) ->
      Gen_doc.module_doc ~name ~service ~operation_shapes ~structure_shapes output_fmt);
  Fmt.pf output_fmt "open Types@\n@\n";
  Fmt.pf output_fmt "(** {1:types Types} *)@\n@\n";
  Fmt.pf output_fmt "module Types = Types@\n";
  Fmt.pf output_fmt "@\n";
  (* Gen_types.generate_mli ~namespace_resolver ~structure_shapes ~alias_context ~no_open:true *)
  (*   output_fmt; *)
  Fmt.pf output_fmt "(** {1:builders Builders} *)@\n@\n";
  Gen_builders.generate_mli ~namespace_resolver ~operation_shapes ~structure_shapes ~alias_context
    ~no_open:true output_fmt;
  Fmt.pf output_fmt "@\n";
  service_details
  |> Option.iter ~f:(fun (name, service, _) ->
      Fmt.pf output_fmt "(** {1:operations Operations} *)@\n@\n";
      Gen_operations.generate_mli ~name ~service ~namespace_resolver ~operation_shapes
        ~structure_shapes ~alias_context ~shape_resolver ~no_open:true output_fmt);
  service_details
  |> Option.iter ~f:(fun _ ->
      Fmt.pf output_fmt "(** {1:service Service metadata and endpoint resolution} *)@\n@\n";
      Fmt.pf output_fmt "module Service_metadata = Service_metadata@\n@\n");
  Fmt.pf output_fmt "(** {1:serialization Serialization and Deserialization} *)@\n@\n";
  print_serialisation_modules ~service_details ~protocol output_fmt
