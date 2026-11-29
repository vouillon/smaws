(** An operation as pure data: how to serialise its input, how to turn the serialised request into a
    signed HTTP request (given credentials and the time), and how to parse the response. Nothing
    here performs I/O; {!Runner} sends the request. See [refactorings/transport_agnostic.md]. *)

type unsigned_request = {
  method_ : Http.method_;
  path : string;  (** Appended to the endpoint's path; [""] keeps the endpoint's path *)
  query : (string * string list) list;
  headers : Http.headers;
  body : Http.input_body;
}
(** Produced once per call, so idempotency tokens filled during serialisation survive retries *)

type request = {
  method_ : Http.method_;
  uri : Uri.t;
  headers : Http.headers;
  body : Http.input_body;
}

type response = { status : int; headers : Http.headers; body : string }

type ('input, 'output, 'error) t = {
  service : Service.descriptor;
  signed : bool;  (** [false] for operations that take no credentials (e.g. STS web identity) *)
  retryable_errors : (string * bool) list;
      (** The operation's errors marked [@retryable] in the model: error code, throttling *)
  endpoint_params : 'input -> Endpoints.params;
  serialize : 'input -> unsigned_request;
  parse : response -> ('output Response.t, 'error * Response.metadata) result;
}

let payload : Http.input_body -> string = function
  | `None -> ""
  | `String body -> body
  | `Form fields -> Uri.encoded_of_query fields
  | `Compressed _ -> invalid_arg "Operation.payload: compressed bodies are not supported"

let with_path_and_query uri (request : unsigned_request) =
  let uri =
    match request.path with
    | "" -> uri
    | path ->
        let base = Uri.path uri in
        let base =
          if String.ends_with ~suffix:"/" base then String.sub base 0 (String.length base - 1)
          else base
        in
        Uri.with_path uri (base ^ path)
  in
  match request.query with [] -> uri | query -> Uri.add_query_params uri query

(** [operation] whose errors [errors] (code, throttling) are retried, as the model says *)
let with_retryable_errors errors operation = { operation with retryable_errors = errors }

(** [operation] sent without credentials (e.g. STS [AssumeRoleWithWebIdentity]) *)
let unsigned operation = { operation with signed = false }

(* Unsigned operations still resolve their endpoint, which never needs keys. *)
let anonymous = Auth.make ~access_key_id:"" ~secret_access_key:"" ()

(** Resolve the endpoint and sign: the per-attempt stage, pure given [credentials] and [now].
    [credentials] is ignored for unsigned operations. *)
let prepare ~(config : Config.t) ~(credentials : Auth.t option) ~now (operation : ('input, _, _) t)
    (input : 'input) (request : unsigned_request) =
  let credentials = Option.value credentials ~default:anonymous in
  Service.resolve_with_credentials ~credentials ~params:(operation.endpoint_params input) ~config
    ~service:operation.service ()
  |> Result.map (fun (endpoint : Service.endpoint) ->
      let uri = with_path_and_query endpoint.uri request in
      let headers = endpoint.headers @ request.headers in
      let headers =
        if operation.signed then
          Sign.sign_request ~now ~endpoint:{ endpoint with uri } ~config ~service:operation.service
            ~method_:request.method_ ~headers ~body:(payload request.body) ()
        else headers
      in
      { method_ = request.method_; uri; headers; body = request.body })
