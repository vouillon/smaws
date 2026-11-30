(** Waiters, from the [smithy.waiters#waitable] trait: poll an operation until its result says that
    a resource reached the expected state (or never will). Generated per service (the [Waiters]
    module of an SDK); {!Runner} runs them.

    As the {{:https://smithy.io/2.0/additional-specs/waiters.html} Smithy specification} requires:
    - every poll's result goes through the acceptors in order, and the first that matches decides
      ({!constructor-Success}, {!constructor-Failure} or {!constructor-Retry});
    - an error that no acceptor matches ends the wait;
    - otherwise the operation is polled again, after an exponential backoff with jitter between the
      waiter's minimum and maximum delays;
    - the caller sets the maximum time to wait; the last poll is made when that time is reached. *)

(** Conversions to {!Jmespath.value}, used by the generated converters *)
module Convert = struct
  open Jmespath

  let of_option f = function None -> Null | Some v -> f v
  let object_ fields = Object (List.filter_map Fun.id fields)
  let required name value = Some (name, value)
  let optional name f = function None -> None | Some v -> Some (name, f v)
  let of_int i = Number (Float.of_int i)
  let of_int64 i = Number (Int64.to_float i)
  let of_big_int z = Number (Z.to_float z)
  let of_big_decimal d = Number (float_of_string (CoreTypes.BigDecimal.to_string d))
  let of_timestamp t = Number (Ptime.to_float_s t)
  let of_blob b = String (Base64.encode_string (Bytes.to_string b))
  let of_nullable f = function CoreTypes.Nullable.Null -> Null | Value v -> f v

  let rec of_document : Yojson.Basic.t -> value = function
    | `Null -> Null
    | `Bool b -> Bool b
    | `Int i -> of_int i
    | `Float f -> Number f
    | `String s -> String s
    | `List l -> List (List.map of_document l)
    | `Assoc fields -> Object (List.map (fun (k, v) -> (k, of_document v)) fields)

  (** A map key, converted like any value (enum keys give strings) *)
  let key = function String s -> s | Number n -> Printf.sprintf "%g" n | _ -> ""
end

type state = Success | Failure | Retry

type comparator =
  | String_equals  (** the result is the expected string *)
  | Boolean_equals  (** the result is the expected boolean (["true"] or ["false"]) *)
  | All_string_equals  (** the result is a non-empty list of strings, all expected *)
  | Any_string_equals  (** the result is a list, one of its elements the expected string *)

type matcher =
  | Output of { path : string; expected : string; comparator : comparator }
      (** A JMESPath expression on a successful output *)
  | Succeeded of bool  (** [true]: any successful output; [false]: any error *)
  | Error_type of string  (** An error with this code (the name part of a shape id) *)

type acceptor = { state : state; matcher : matcher }

type ('input, 'output, 'error) t = {
  name : string;
  operation : ('input, 'output, 'error) Operation.t;
  to_jmespath : 'output -> Jmespath.value;  (** The output as JMESPath sees it *)
  acceptors : acceptor list;
  min_delay : float;  (** seconds *)
  max_delay : float;  (** seconds *)
}

type ('output, 'error) failure =
  | Failure_state of ('output Response.t, 'error * Response.metadata) result
      (** A failure acceptor matched this result: the resource won't reach the state *)
  | Operation_failed of 'error * Response.metadata  (** An error no acceptor matched *)
  | Max_wait_exceeded of ('output Response.t, 'error * Response.metadata) result
      (** Still not in the state when the time ran out (the last result) *)

let name_part id =
  let after c s =
    match String.rindex_opt s c with
    | Some i -> String.sub s (i + 1) (String.length s - i - 1)
    | None -> s
  in
  (* "ns#Name", or ["Name:http://..."] as some protocols send it *)
  let id = after '#' id in
  match String.index_opt id ':' with Some i -> String.sub id 0 i | None -> id

module String_map = Map.Make (String)

(* Parsed once per expression and kept in an atomic immutable map (OCaml 5 domain-safe). *)
let parsed : Jmespath.t String_map.t Atomic.t = Atomic.make String_map.empty

let rec cache_parsed path expr =
  let prev = Atomic.get parsed in
  if not (String_map.mem path prev) then
    if not (Atomic.compare_and_set parsed prev (String_map.add path expr prev)) then
      cache_parsed path expr

let search path data =
  let expression =
    match String_map.find_opt path (Atomic.get parsed) with
    | Some e -> e
    | None ->
        let e =
          try Jmespath.parse path with Jmespath.Error message -> invalid_arg ("Waiter: " ^ message)
        in
        cache_parsed path e;
        e
  in
  Jmespath.search expression data

let compare comparator ~expected (value : Jmespath.value) =
  match (comparator, value) with
  | String_equals, String s -> String.equal s expected
  | Boolean_equals, Bool b -> String.equal (string_of_bool b) expected
  | All_string_equals, List (_ :: _ as l) ->
      List.for_all (function Jmespath.String s -> String.equal s expected | _ -> false) l
  | Any_string_equals, List l ->
      List.exists (function Jmespath.String s -> String.equal s expected | _ -> false) l
  | _ -> false

let matches waiter (result : (_ Response.t, _ * Response.metadata) result) = function
  | Output { path; expected; comparator } -> (
      match result with
      | Ok response -> (
          try compare comparator ~expected (search path (waiter.to_jmespath response.response))
          with Jmespath.Error _ -> false)
      | Error _ -> false)
  | Succeeded expected -> Result.is_ok result = expected
  | Error_type id -> (
      match result with
      | Error (_, (metadata : Response.metadata)) ->
          Option.fold metadata.error_code ~none:false ~some:(fun code ->
              String.equal (name_part code) (name_part id))
      | Ok _ -> false)

(** The state the first matching acceptor gives [result], if any *)
let state waiter result =
  List.find_map
    (fun acceptor -> if matches waiter result acceptor.matcher then Some acceptor.state else None)
    waiter.acceptors

(** The delay before poll [attempt] + 1 ([attempt] >= 1), [random] being uniform in \[0, 1\]: the
    specification's exponential backoff, up to the time [remaining]. *)
let delay waiter ~random ~attempt ~remaining =
  let min_delay = Float.max 0. waiter.min_delay in
  let max_delay = Float.max min_delay waiter.max_delay in
  let delay =
    if min_delay <= 0. || max_delay <= min_delay then max_delay
    else (
      let ceiling = Float.to_int ((Float.log (max_delay /. min_delay) /. Float.log 2.) +. 1.) in
      if attempt > ceiling then max_delay
      else min_delay *. Float.pow 2. (Float.of_int (attempt - 1)))
  in
  let delay = min_delay +. (random () *. (delay -. min_delay)) in
  (* Rather than stopping short of the deadline, wait for it and poll a last time. *)
  if remaining -. delay <= min_delay then remaining else delay
