module Log =
  (val Logs.src_log (Logs.Src.create "Smaws_Lib.AwsJson" ~doc:"AWS JSON Protocol") : Logs.LOG)

(* module type S = sig *)
(*   type http *)
(*   type json_type = Yojson.Basic.t *)
(**)
(*   type error = *)
(*     [ AwsErrors.t *)
(*     | `HttpError of Http.http_failure *)
(*     | `JsonParseError of Json.DeserializeHelpers.jsonParseError ] *)
(**)
(*   val request : *)
(*     shape_name:string -> *)
(*     service:Service.descriptor -> *)
(*     config:Config.t -> *)
(*     http:http -> *)
(*     input:json_type -> *)
(*     output_deserializer:(json_type -> string list -> 'res) -> *)
(*     error_deserializer: *)
(*       (json_type -> *)
(*       string list -> *)
(*       ([> `HttpError of Http.http_failure *)
(*        | `JsonParseError of Json.DeserializeHelpers.jsonParseError ] *)
(*        as *)
(*        'error)) -> *)
(*     ('res, 'error) result *)
(**)
(*   val error_deserializer : *)
(*     (json_type -> string list -> string * string -> 'a) -> json_type -> string list -> 'a *)
(**)
(*   module Errors : sig *)
(*     type 'a handler = json_type -> string list -> string * string -> 'a *)
(**)
(*     val default_deserializer : *)
(*       json_type -> string list -> string * string -> AwsErrors.aws_service_error *)
(**)
(*     val default_handler : json_type -> string list -> string * string -> [> AwsErrors.t ] *)
(*   end *)
(* end *)

type json_type = Yojson.Basic.t

let json_to_string = Yojson.Basic.to_string
let json_of_string = Yojson.Basic.from_string

let normalize_error_name s =
  let without_uri = match String.index_opt s ':' with Some i -> String.sub s 0 i | None -> s in
  match String.split_on_char '#' without_uri with _ :: name :: _ -> name | _ -> without_uri

let find_header ~name headers =
  List.find_map
    (fun (k, v) -> if String.equal (String.lowercase_ascii k) name then Some v else None)
    headers

let error_name_from_headers headers =
  Option.map normalize_error_name (find_header ~name:"x-amzn-errortype" headers)

let rec assoc_find key = function
  | [] -> None
  | (k, v) :: _ when String.equal k key -> Some v
  | _ :: rest -> assoc_find key rest

let error_name_from_body body_json =
  match body_json with
  | `Assoc fields -> (
      match assoc_find "__type" fields with
      | Some (`String s) -> Some (normalize_error_name s)
      | _ ->
          Option.map normalize_error_name
            (match assoc_find "code" fields with Some (`String s) -> Some s | _ -> None))
  | _ -> None

let error_name ~(headers : Http.headers) (body_json : json_type) =
  match error_name_from_headers headers with
  | Some _ as name -> name
  | None -> error_name_from_body body_json

let with_error_type name (body_json : json_type) : json_type =
  match name with
  | Some name -> (
      match body_json with
      | `Assoc fields -> `Assoc (("__type", `String name) :: List.remove_assoc "__type" fields)
      | _ -> `Assoc [ ("__type", `String name) ])
  | None -> body_json

(** The [Code;Fault] pair of the [x-amzn-query-error] header sent by awsQuery-compatible services.
    The error shape is still identified by [__type]; this code is the one awsQuery clients saw. *)
let query_error_from_headers headers =
  Option.bind (find_header ~name:"x-amzn-query-error" headers) (fun value ->
      let code, fault =
        match String.index_opt value ';' with
        | Some i ->
            (String.sub value 0 i, Some (String.sub value (i + 1) (String.length value - i - 1)))
        | None -> (value, None)
      in
      if String.equal code "" then None else Some (code, fault))

let error_metadata ~(service : Service.descriptor) ~headers ~error_name request_id =
  match if service.query_compatible then query_error_from_headers headers else None with
  | Some (code, error_type) -> Response.make_metadata ~error_code:code ?error_type request_id
  | None -> Response.make_metadata ?error_code:error_name request_id

module Errors = struct
  open AwsErrors

  type 'a handler = Json.DeserializeHelpers.t -> string list -> string * string -> 'a

  let default_deserializer tree path _type =
    let open Json.DeserializeHelpers in
    let obj = assoc_of_yojson tree path in
    let message = option_of_yojson (value_for_key string_of_yojson "message") obj path in
    { message; _type }

  let default_handler (tree : Json.DeserializeHelpers.t) (path : string list)
      ((namespace, name) : string * string) : [> t ] =
    `AWSServiceError (default_deserializer tree path { namespace; name })
end

type error =
  [ AwsErrors.t
  | `HttpError of Http.http_failure
  | `JsonParseError of Json.DeserializeHelpers.jsonParseError ]

let error_to_string = function
  | `HttpError e -> Fmt.str "%a" Http.pp_http_failure e
  | `JsonParseError e -> Fmt.str "%a" Json.DeserializeHelpers.pp_jsonParseError e
  | `AWSServiceError e -> Fmt.str "%a" AwsErrors.pp_aws_service_error e

let pp_error fmt e = Fmt.pf fmt "%s" (error_to_string e)

let request_id_of_headers headers =
  let find ~f headers =
    List.find_map (fun (k, v) -> if f (String.lowercase_ascii k) then Some v else None) headers
  in
  match find ~f:(String.equal "x-amzn-requestid") headers with
  | Some _ as v -> v
  | None -> find ~f:(String.equal "x-amz-request-id") headers

(** The operation as pure data (see {!Operation}); [request_with_metadata] runs it directly. *)
let operation ~(endpoint_params : 'input -> Endpoints.params)
    ~(input_serializer : 'input -> json_type) ~(shape_name : string) ~(service : Service.descriptor)
    ~(output_deserializer : json_type -> string list -> 'res)
    ~(error_deserializer : json_type -> string list -> 'error) =
  let open Json.DeserializeHelpers in
  let serialize input : Operation.unsigned_request =
    let content_type =
      match service.protocol with
      | Service.AwsJson_1_0 -> "application/x-amz-json-1.0"
      | Service.AwsJson_1_1 -> "application/x-amz-json-1.1"
      | _ -> failwith "Unsupported service protocol"
    in
    {
      method_ = `POST;
      path = "";
      query = [];
      headers =
        ([ ("Content-Type", content_type); ("X-Amz-Target", shape_name) ]
        @ if service.query_compatible then [ ("x-amzn-query-mode", "true") ] else []);
      body = `String (json_to_string (input_serializer input));
    }
  in
  let parse (response : Operation.response) =
    let request_id = request_id_of_headers response.headers in
    let body_res =
      if String.equal (String.trim response.body) "" then `Assoc []
      else (
        Log.debug (fun m -> m "Response body: %s" response.body);
        json_of_string ~fname:(Fmt.str "%s.%s" service.endpointPrefix shape_name) response.body)
    in
    if response.status >= 200 && response.status < 300 then
      (deserialize_res output_deserializer) body_res
      |> Result.map (fun result ->
          { Response.response = result; metadata = Response.make_metadata request_id })
      |> Result.map_error (fun e -> (`JsonParseError e, Response.make_metadata request_id))
    else (
      let error_name = error_name ~headers:response.headers body_res in
      let error_body = with_error_type error_name body_res in
      let metadata = error_metadata ~service ~headers:response.headers ~error_name request_id in
      match (deserialize_res error_deserializer) error_body with
      | Ok error -> Error (error, metadata)
      | Error error -> Error (`JsonParseError error, metadata))
  in
  Operation.{ service; endpoint_params; serialize; parse }

let request_with_metadata ~(endpoint_params : Endpoints.params) ~(shape_name : string)
    ~(service : Service.descriptor) ~(context : _ Context.t) ~(input : json_type)
    ~(output_deserializer : json_type -> string list -> 'res)
    ~(error_deserializer : json_type -> string list -> 'error) =
  Direct.call context
    (operation
       ~endpoint_params:(fun _ -> endpoint_params)
       ~input_serializer:Fun.id ~shape_name ~service ~output_deserializer ~error_deserializer)
    input

let request (type http_t) ~(endpoint_params : Endpoints.params) ~(shape_name : string)
    ~(service : Service.descriptor) ~(context : http_t Context.t) ~(input : json_type)
    ~(output_deserializer : json_type -> string list -> 'res)
    ~(error_deserializer : json_type -> string list -> 'error) =
  request_with_metadata ~endpoint_params ~shape_name ~service ~context ~input ~output_deserializer
    ~error_deserializer
  |> Result.map (fun { Response.response; _ } -> response)
  |> Result.map_error (fun (error, _) -> error)

let error_deserializer handler tree path =
  let _obj = Json.DeserializeHelpers.assoc_of_yojson tree path in
  let _type =
    Json.DeserializeHelpers.value_for_key Json.DeserializeHelpers.string_of_yojson "__type" _obj
      path
  in
  let typepair =
    match String.split_on_char '#' _type with
    | namespace :: name :: _ -> (namespace, name)
    | _ -> ("", _type)
  in

  handler tree path typepair
