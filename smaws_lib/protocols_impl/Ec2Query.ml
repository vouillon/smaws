(** The ec2Query protocol: awsQuery's form-encoded requests (with EC2's own key naming, generated in
    the serialisers) and XML responses without the [<ActionResult>] wrapper, whose errors come in a
    [<Response><Errors><Error>] envelope without a [<Type>]. *)

module Error = struct
  type t = { code : string; message : string option }
end

type error = AwsQuery.error

let error_to_string = AwsQuery.error_to_string
let pp_error = AwsQuery.pp_error

module Serialize = AwsQuery.Serialize
module Deserialize = AwsQuery.Deserialize

module Errors = struct
  let default_handler (error : Error.t) =
    `AWSServiceError
      AwsErrors.{ message = error.message; _type = { namespace = ""; name = error.code } }
end

module Response_record = Response

module Response = struct
  open Xml.Parse

  let is_request_id el = tag_equal "requestId" None el

  (* Reads the remaining children of the current element, keeping a <requestId> if one is left. *)
  let rec drain_request_id i request_id =
    match Xmlm.peek i with
    | `El_start el when Option.is_none request_id && is_request_id el ->
        drain_request_id i (Some (Read.element i "requestId" ()))
    | `El_start _ ->
        Read.skip_element i;
        drain_request_id i request_id
    | `El_end -> request_id
    | _ ->
        ignore (Xmlm.input i);
        drain_request_id i request_id

  (* The output members are the children of <ActionResponse>, next to <requestId>. EC2 sends
     <requestId> first, where it is read before the output; a later one is skipped by structure
     readers, so it is only recovered for outputs that read nothing. The root's namespace is not
     checked: EC2's documented responses use a trailing slash the model's xmlNamespace lacks. *)
  let parse_xml_ok_response ~(action : string) ~(body : string) ~resultParser =
    let body = if String.length body = 0 then Printf.sprintf "<%sResponse/>" action else body in
    run (fun () ->
        let i = source_with_encoding ~src:body ~encoding:None in
        Read.dtd i;
        Read.sequence i (action ^ "Response")
          (fun _ _ ->
            let request_id =
              match Xmlm.peek i with
              | `El_start el when is_request_id el -> Some (Read.element i "requestId" ())
              | _ -> None
            in
            let result = resultParser i in
            (result, drain_request_id i request_id))
          ())

  (* Runs [reader] positioned inside the first <Error> of the envelope, then returns its result
     with the <RequestID> sibling (in either order). *)
  let parse_error_envelope ~(body : string) reader =
    run (fun () ->
        let i = source_with_encoding ~src:body ~encoding:None in
        Read.dtd i;
        Read.sequence i "Response"
          (fun _ _ ->
            let result = ref None in
            let request_id = ref None in
            Structure.scanSequence i [ "Errors"; "RequestID" ] (fun tag _ ->
                match tag with
                | "Errors" ->
                    let r =
                      Read.sequence i "Errors"
                        (fun _ _ ->
                          let r = Read.sequence i "Error" (fun i _ -> reader i) () in
                          Read.skip_to_end i;
                          r)
                        ()
                    in
                    result := Some r
                | "RequestID" -> request_id := Some (Read.element i "RequestID" ())
                | _ -> Read.skip_element i);
            (required "Errors" !result i, !request_id))
          ())

  let parse_xml_error_response ~body =
    parse_error_envelope ~body (fun i ->
        let code = ref None and message = ref None in
        Structure.scanSequence i [ "Code"; "Message" ] (fun tag _ ->
            match tag with
            | "Code" -> code := Some (Read.element i "Code" ())
            | "Message" -> message := Some (Read.element i "Message" ())
            | _ -> Read.skip_element i);
        Error.{ code = required "Code" !code i; message = !message })

  (** Runs [structParser] inside <Error>, so generated error deserialisers can read the members of
      the error shape, which sit next to <Code> and <Message>. *)
  let parse_error_struct ~body ~structParser =
    parse_error_envelope ~body structParser |> Result.map fst
end

let header_request_id headers =
  List.find_map
    (fun (name, value) ->
      if String.lowercase_ascii name = "x-amzn-requestid" then Some value else None)
    headers

(** The operation as pure data (see {!Operation}). *)
let operation ~(endpoint_params : 'input -> Endpoints.params)
    ~(input_serializer : 'input -> (string * string list) list) ~(action : string)
    ~(service : Service.descriptor) ~(output_deserializer : Xmlm.input -> 'out)
    ~(error_deserializer : Error.t -> body:string -> 'err) =
  let serialize input = AwsQuery.form_request ~action ~service (input_serializer input) in
  let parse ({ status; headers; body } : Operation.response) =
    let request_id body_id =
      match body_id with Some _ -> body_id | None -> header_request_id headers
    in
    if status >= 200 && status < 300 then
      Response.parse_xml_ok_response ~action ~body ~resultParser:output_deserializer
      |> Result.map (fun (result, body_id) ->
          {
            Response_record.response = result;
            metadata = Response_record.make_metadata (request_id body_id);
          })
      |> Result.map_error (fun (Xml.Parse.XmlParseError msg) ->
          (`XmlParseError msg, Response_record.make_metadata (request_id None)))
    else (
      match Response.parse_xml_error_response ~body with
      | Ok (error, body_id) ->
          let metadata =
            Response_record.make_metadata ~error_code:error.code (request_id body_id)
          in
          Error (error_deserializer error ~body, metadata)
      | Error (Xml.Parse.XmlParseError msg) ->
          Error (`XmlParseError msg, Response_record.make_metadata (request_id None)))
  in
  Operation.{ service; signed = true; retryable_errors = []; endpoint_params; serialize; parse }
