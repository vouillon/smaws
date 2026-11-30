(** {{:https://jmespath.org/specification.html} JMESPath} expressions, as used by the waiters of the
    AWS models ([smithy.waiters#waitable]): a parser and an evaluator over {!value}, the JSON-like
    data model waiters see (generated converters map operation outputs to it, see {!Waiter}). Only
    depends on the standard library and Yojson: the code generator shares this file, to check the
    models' expressions.

    The whole expression grammar is supported (sub-expressions, index and slice expressions,
    projections, flatten, filters, multi-selects, pipes, comparisons, [!], [&&], [||], literals and
    expression references); functions are limited to the {!functions} listed below. *)

type value =
  | Null
  | Bool of bool
  | Number of float
  | String of string
  | List of value list
  | Object of (string * value) list

let of_int i = Number (Float.of_int i)

(** {1 Expressions} *)

type comparator = Eq | Ne | Lt | Le | Gt | Ge

type t =
  | Identity  (** [@], and the right-hand side of a projection that has none *)
  | Field of string
  | Subexpression of t * t
  | Index of int
  | Slice of int option * int option * int option
  | Index_expression of t * t
  | Projection of t * t  (** list projection: [[*]], [[]] *)
  | Value_projection of t * t  (** [*] on an object *)
  | Filter_projection of t * t * t  (** left, right, condition *)
  | Flatten of t
  | Multi_select_list of t list
  | Multi_select_hash of (string * t) list
  | Literal of value
  | Not of t
  | And of t * t
  | Or of t * t
  | Compare of comparator * t * t
  | Function of string * t list
  | Expression_ref of t
  | Pipe of t * t

exception Error of string

let error fmt = Printf.ksprintf (fun message -> raise (Error message)) fmt

(* ---- Lexer ---- *)

type token =
  | T_identifier of string  (** unquoted *)
  | T_quoted_identifier of string
  | T_literal of value
  | T_number of int
  | T_dot
  | T_star
  | T_flatten  (** {v [] v} *)
  | T_filter  (** {v [? v} *)
  | T_lbracket
  | T_rbracket
  | T_lbrace
  | T_rbrace
  | T_lparen
  | T_rparen
  | T_comma
  | T_colon
  | T_pipe
  | T_or
  | T_and
  | T_not
  | T_expref
  | T_current
  | T_compare of comparator
  | T_eof

let rec value_of_json : Yojson.Safe.t -> value = function
  | `Null -> Null
  | `Bool b -> Bool b
  | `Int i -> of_int i
  | `Intlit s -> Number (float_of_string s)
  | `Float f -> Number f
  | `String s -> String s
  | `List l -> List (List.map value_of_json l)
  | `Assoc fields -> Object (List.map (fun (k, v) -> (k, value_of_json v)) fields)

let tokenize s =
  let n = String.length s in
  let tokens = ref [] in
  let emit t = tokens := t :: !tokens in
  (* The raw contents of a token delimited by [delim] (escapes are left as they are), and the
     position after it. *)
  let delimited start delim =
    let rec go i =
      if i >= n then error "unterminated %c in %S" delim s
      else if s.[i] = '\\' && i + 1 < n then go (i + 2)
      else if s.[i] = delim then (String.sub s start (i - start), i + 1)
      else go (i + 1)
    in
    go start
  in
  (* [contents] with [\delim] replaced by [delim]. *)
  let unescape delim contents =
    let b = Buffer.create (String.length contents) in
    let m = String.length contents in
    let rec go j =
      if j < m then
        if contents.[j] = '\\' && j + 1 < m && contents.[j + 1] = delim then (
          Buffer.add_char b delim;
          go (j + 2))
        else (
          Buffer.add_char b contents.[j];
          go (j + 1))
    in
    go 0;
    Buffer.contents b
  in
  let is_ident_start c = (c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z') || c = '_' in
  let is_ident c = is_ident_start c || (c >= '0' && c <= '9') in
  let is_digit c = c >= '0' && c <= '9' in
  let rec go i =
    if i >= n then ()
    else (
      let next = if i + 1 < n then Some s.[i + 1] else None in
      match s.[i] with
      | ' ' | '\t' | '\n' | '\r' -> go (i + 1)
      | '.' ->
          emit T_dot;
          go (i + 1)
      | '*' ->
          emit T_star;
          go (i + 1)
      | ',' ->
          emit T_comma;
          go (i + 1)
      | ':' ->
          emit T_colon;
          go (i + 1)
      | ']' ->
          emit T_rbracket;
          go (i + 1)
      | '{' ->
          emit T_lbrace;
          go (i + 1)
      | '}' ->
          emit T_rbrace;
          go (i + 1)
      | '(' ->
          emit T_lparen;
          go (i + 1)
      | ')' ->
          emit T_rparen;
          go (i + 1)
      | '@' ->
          emit T_current;
          go (i + 1)
      | '[' -> (
          match next with
          | Some ']' ->
              emit T_flatten;
              go (i + 2)
          | Some '?' ->
              emit T_filter;
              go (i + 2)
          | _ ->
              emit T_lbracket;
              go (i + 1))
      | '|' ->
          if next = Some '|' then (
            emit T_or;
            go (i + 2))
          else (
            emit T_pipe;
            go (i + 1))
      | '&' ->
          if next = Some '&' then (
            emit T_and;
            go (i + 2))
          else (
            emit T_expref;
            go (i + 1))
      | '!' ->
          if next = Some '=' then (
            emit (T_compare Ne);
            go (i + 2))
          else (
            emit T_not;
            go (i + 1))
      | '=' ->
          if next = Some '=' then (
            emit (T_compare Eq);
            go (i + 2))
          else error "unexpected '=' in %S (use ==)" s
      | '<' ->
          if next = Some '=' then (
            emit (T_compare Le);
            go (i + 2))
          else (
            emit (T_compare Lt);
            go (i + 1))
      | '>' ->
          if next = Some '=' then (
            emit (T_compare Ge);
            go (i + 2))
          else (
            emit (T_compare Gt);
            go (i + 1))
      | '\'' ->
          (* A raw string: only \' is an escape. *)
          let contents, i = delimited (i + 1) '\'' in
          emit (T_literal (String (unescape '\'' contents)));
          go i
      | '`' ->
          let contents, i = delimited (i + 1) '`' in
          let contents = unescape '`' contents in
          let json =
            try Yojson.Safe.from_string contents
            with Yojson.Json_error message -> error "invalid literal `%s`: %s" contents message
          in
          emit (T_literal (value_of_json json));
          go i
      | '"' ->
          let contents, i = delimited (i + 1) '"' in
          let name =
            match Yojson.Safe.from_string ("\"" ^ contents ^ "\"") with
            | `String name -> name
            | _ -> contents
            | exception Yojson.Json_error message ->
                error "invalid identifier %S: %s" contents message
          in
          emit (T_quoted_identifier name);
          go i
      | c when is_digit c || (c = '-' && Option.fold next ~none:false ~some:is_digit) ->
          let j = ref (i + 1) in
          while !j < n && is_digit s.[!j] do
            incr j
          done;
          let raw = String.sub s i (!j - i) in
          (match int_of_string_opt raw with
          | Some k -> emit (T_number k)
          | None -> error "invalid integer %S in %S" raw s);
          go !j
      | c when is_ident_start c ->
          let j = ref (i + 1) in
          while !j < n && is_ident s.[!j] do
            incr j
          done;
          emit (T_identifier (String.sub s i (!j - i)));
          go !j
      | c -> error "unexpected character %C in %S" c s)
  in
  go 0;
  Array.of_list (List.rev (T_eof :: !tokens))

(* ---- Parser (top-down operator precedence, as in the reference implementation) ---- *)

let binding_power = function
  | T_pipe -> 1
  | T_or -> 2
  | T_and -> 3
  | T_compare _ -> 5
  | T_flatten -> 9
  | T_star -> 20
  | T_filter -> 21
  | T_dot -> 40
  | T_not -> 45
  | T_lbrace -> 50
  | T_lbracket -> 55
  | T_lparen -> 60
  | _ -> 0

let parse source =
  let tokens = tokenize source in
  let position = ref 0 in
  let current () = tokens.(!position) in
  let peek k = tokens.(min (!position + k) (Array.length tokens - 1)) in
  let advance () = incr position in
  let fail () = error "unexpected token at position %d in %S" !position source in
  let expect token = if current () = token then advance () else fail () in
  let rec expression bp =
    let token = current () in
    advance ();
    let left = ref (nud token) in
    while bp < binding_power (current ()) do
      let token = current () in
      advance ();
      left := led token !left
    done;
    !left
  and nud = function
    | T_literal v -> Literal v
    | T_identifier name -> Field name
    | T_quoted_identifier name ->
        if current () = T_lparen then error "quoted identifiers can't name functions in %S" source
        else Field name
    | T_star ->
        let right =
          if current () = T_rbracket then Identity else projection_rhs (binding_power T_star)
        in
        Value_projection (Identity, right)
    | T_filter -> led T_filter Identity
    | T_lbrace -> multi_select_hash ()
    | T_lparen ->
        let e = expression 0 in
        expect T_rparen;
        e
    | T_flatten ->
        let right = projection_rhs (binding_power T_flatten) in
        Projection (Flatten Identity, right)
    | T_not -> Not (expression (binding_power T_not))
    | T_lbracket -> (
        match (current (), peek 1) with
        | (T_number _ | T_colon), _ -> project_if_slice Identity (index_expression ())
        | T_star, T_rbracket ->
            advance ();
            advance ();
            Projection (Identity, projection_rhs (binding_power T_star))
        | _ -> multi_select_list ())
    | T_current -> Identity
    | T_expref -> Expression_ref (expression 0)
    | _ -> fail ()
  and led token left =
    match token with
    | T_dot ->
        if current () <> T_star then Subexpression (left, dot_rhs (binding_power T_dot))
        else (
          advance ();
          Value_projection (left, projection_rhs (binding_power T_dot)))
    | T_pipe -> Pipe (left, expression (binding_power T_pipe))
    | T_or -> Or (left, expression (binding_power T_or))
    | T_and -> And (left, expression (binding_power T_and))
    | T_compare c -> Compare (c, left, expression (binding_power token))
    | T_lparen -> (
        match left with
        | Field name ->
            let arguments =
              if current () = T_rparen then (
                advance ();
                [])
              else (
                let rec loop acc =
                  let argument = expression 0 in
                  match current () with
                  | T_comma ->
                      advance ();
                      loop (argument :: acc)
                  | T_rparen ->
                      advance ();
                      List.rev (argument :: acc)
                  | _ -> fail ()
                in
                loop [])
            in
            Function (name, arguments)
        | _ -> fail ())
    | T_filter ->
        let condition = expression 0 in
        expect T_rbracket;
        let right =
          if current () = T_flatten then Identity else projection_rhs (binding_power T_filter)
        in
        Filter_projection (left, right, condition)
    | T_flatten ->
        let right = projection_rhs (binding_power T_flatten) in
        Projection (Flatten left, right)
    | T_lbracket -> (
        match current () with
        | T_number _ | T_colon -> project_if_slice left (index_expression ())
        | _ ->
            expect T_star;
            expect T_rbracket;
            Projection (left, projection_rhs (binding_power T_star)))
    | _ -> fail ()
  and project_if_slice left right =
    let index = Index_expression (left, right) in
    match right with
    | Slice _ -> Projection (index, projection_rhs (binding_power T_star))
    | _ -> index
  and index_expression () =
    match (current (), peek 1) with
    | T_colon, _ | _, T_colon ->
        (* A slice: up to three optional numbers separated by colons. *)
        let parts = Array.make 3 None in
        let rec go i =
          match current () with
          | T_rbracket ->
              advance ();
              ()
          | T_colon when i < 2 ->
              advance ();
              go (i + 1)
          | T_number k ->
              parts.(i) <- Some k;
              advance ();
              go i
          | _ -> fail ()
        in
        go 0;
        Slice (parts.(0), parts.(1), parts.(2))
    | T_number k, _ ->
        advance ();
        expect T_rbracket;
        Index k
    | _ -> fail ()
  and projection_rhs bp =
    let token = current () in
    if binding_power token < 10 then Identity
    else (
      match token with
      | T_lbracket | T_filter -> expression bp
      | T_dot ->
          advance ();
          dot_rhs bp
      | _ -> fail ())
  and dot_rhs bp =
    match current () with
    | T_identifier _ | T_quoted_identifier _ | T_star -> expression bp
    | T_lbracket ->
        advance ();
        multi_select_list ()
    | T_lbrace ->
        advance ();
        multi_select_hash ()
    | _ -> fail ()
  and multi_select_list () =
    let rec go acc =
      let e = expression 0 in
      match current () with
      | T_comma ->
          advance ();
          go (e :: acc)
      | T_rbracket ->
          advance ();
          List.rev (e :: acc)
      | _ -> fail ()
    in
    Multi_select_list (go [])
  and multi_select_hash () =
    let rec go acc =
      let key =
        match current () with
        | T_identifier k | T_quoted_identifier k ->
            advance ();
            k
        | _ -> fail ()
      in
      expect T_colon;
      let e = expression 0 in
      match current () with
      | T_comma ->
          advance ();
          go ((key, e) :: acc)
      | T_rbrace ->
          advance ();
          List.rev ((key, e) :: acc)
      | _ -> fail ()
    in
    Multi_select_hash (go [])
  in
  let e = expression 0 in
  if current () <> T_eof then fail ();
  e

(* ---- Evaluation ---- *)

let truthy = function
  | Null | Bool false | String "" | List [] | Object [] -> false
  | Bool true | Number _ | String _ | List _ | Object _ -> true

let rec equal a b =
  match (a, b) with
  | Null, Null -> true
  | Bool a, Bool b -> a = b
  | Number a, Number b -> Float.equal a b
  | String a, String b -> String.equal a b
  | List a, List b -> List.length a = List.length b && List.for_all2 equal a b
  | Object a, Object b ->
      List.length a = List.length b
      && List.for_all
           (fun (k, v) -> match List.assoc_opt k b with Some w -> equal v w | None -> false)
           a
  | _ -> false

let type_name = function
  | Null -> "null"
  | Bool _ -> "boolean"
  | Number _ -> "number"
  | String _ -> "string"
  | List _ -> "array"
  | Object _ -> "object"

(* Slices, with Python's semantics. *)
let slice list start stop step =
  let a = Array.of_list list in
  let n = Array.length a in
  let step = Option.value step ~default:1 in
  if step = 0 then error "slice step can't be 0";
  let clamp v lo hi = max lo (min hi v) in
  let bound v ~default =
    match v with
    | None -> default
    | Some v ->
        let v = if v < 0 then v + n else v in
        if step > 0 then clamp v 0 n else clamp v (-1) (n - 1)
  in
  let start = bound start ~default:(if step > 0 then 0 else n - 1) in
  let stop = bound stop ~default:(if step > 0 then n else -1) in
  let rec go i acc =
    if (step > 0 && i >= stop) || (step < 0 && i <= stop) then List.rev acc
    else go (i + step) (a.(i) :: acc)
  in
  go start []

let rec search expression (data : value) : value =
  match expression with
  | Identity -> data
  | Field name -> (
      match data with
      | Object fields -> Option.value (List.assoc_opt name fields) ~default:Null
      | _ -> Null)
  | Subexpression (left, right) -> search right (search left data)
  | Index i -> (
      match data with
      | List l ->
          let n = List.length l in
          let i = if i < 0 then i + n else i in
          if i >= 0 && i < n then List.nth l i else Null
      | _ -> Null)
  | Slice (start, stop, step) -> (
      match data with List l -> List (slice l start stop step) | _ -> Null)
  | Index_expression (left, right) -> search right (search left data)
  | Projection (left, right) -> (
      match search left data with List l -> project right l | _ -> Null)
  | Value_projection (left, right) -> (
      match search left data with Object fields -> project right (List.map snd fields) | _ -> Null)
  | Filter_projection (left, right, condition) -> (
      match search left data with
      | List l -> project right (List.filter (fun v -> truthy (search condition v)) l)
      | _ -> Null)
  | Flatten e -> (
      match search e data with
      | List l -> List (List.concat_map (function List inner -> inner | v -> [ v ]) l)
      | _ -> Null)
  | Multi_select_list es -> (
      match data with Null -> Null | _ -> List (List.map (fun e -> search e data) es))
  | Multi_select_hash es -> (
      match data with Null -> Null | _ -> Object (List.map (fun (k, e) -> (k, search e data)) es))
  | Literal v -> v
  | Not e -> Bool (not (truthy (search e data)))
  | And (a, b) ->
      let left = search a data in
      if truthy left then search b data else left
  | Or (a, b) ->
      let left = search a data in
      if truthy left then left else search b data
  | Compare (c, a, b) -> (
      let a = search a data and b = search b data in
      match (c, a, b) with
      | Eq, _, _ -> Bool (equal a b)
      | Ne, _, _ -> Bool (not (equal a b))
      | Lt, Number x, Number y -> Bool (x < y)
      | Le, Number x, Number y -> Bool (x <= y)
      | Gt, Number x, Number y -> Bool (x > y)
      | Ge, Number x, Number y -> Bool (x >= y)
      | _ -> Null)
  | Function (name, arguments) -> call name arguments data
  | Expression_ref _ -> error "an expression reference is only allowed as a function argument"
  | Pipe (left, right) -> search right (search left data)

and project right values =
  List (List.filter_map (fun v -> match search right v with Null -> None | r -> Some r) values)

and call name arguments data =
  let args () = List.map (fun a -> search a data) arguments in
  let invalid () = error "invalid arguments to %s()" name in
  let numbers l = List.map (function Number n -> n | _ -> invalid ()) l in
  let strings l = List.map (function String s -> s | _ -> invalid ()) l in
  let by_key f =
    match arguments with
    | [ list; Expression_ref key ] -> (
        match search list data with
        | List l -> f (List.map (fun v -> (search key v, v)) l)
        | _ -> invalid ())
    | _ -> invalid ()
  in
  let compare_values a b =
    match (a, b) with
    | Number x, Number y -> Float.compare x y
    | String x, String y -> String.compare x y
    | _ -> invalid ()
  in
  let extreme pick = function
    | [] -> Null
    | first :: rest ->
        List.fold_left (fun acc v -> if pick (compare_values v acc) then v else acc) first rest
  in
  match name with
  | "sort_by" ->
      by_key (fun pairs ->
          List (List.map snd (List.stable_sort (fun (a, _) (b, _) -> compare_values a b) pairs)))
  | "max_by" ->
      by_key (fun pairs ->
          match extreme (fun c -> c > 0) (List.map fst pairs) with
          | Null -> Null
          | best -> snd (List.find (fun (k, _) -> equal k best) pairs))
  | "min_by" ->
      by_key (fun pairs ->
          match extreme (fun c -> c < 0) (List.map fst pairs) with
          | Null -> Null
          | best -> snd (List.find (fun (k, _) -> equal k best) pairs))
  | "map" -> (
      match arguments with
      | [ Expression_ref e; list ] -> (
          match search list data with List l -> List (List.map (search e) l) | _ -> invalid ())
      | _ -> invalid ())
  | _ -> (
      (* Functions without expression references: their arguments are evaluated first. *)
      match (name, args ()) with
      | "length", [ String s ] ->
          (* Code points: the bytes that don't continue a UTF-8 sequence. *)
          of_int
            (String.fold_left (fun n c -> if Char.code c land 0xC0 = 0x80 then n else n + 1) 0 s)
      | "length", [ List l ] -> of_int (List.length l)
      | "length", [ Object o ] -> of_int (List.length o)
      | "contains", [ List l; v ] -> Bool (List.exists (equal v) l)
      | "contains", [ String s; String sub ] ->
          let n = String.length sub in
          let rec at i = i + n <= String.length s && (String.sub s i n = sub || at (i + 1)) in
          Bool (at 0)
      | "starts_with", [ String s; String prefix ] -> Bool (String.starts_with ~prefix s)
      | "ends_with", [ String s; String suffix ] -> Bool (String.ends_with ~suffix s)
      | "abs", [ Number n ] -> Number (Float.abs n)
      | "ceil", [ Number n ] -> Number (Float.ceil n)
      | "floor", [ Number n ] -> Number (Float.floor n)
      | "sum", [ List l ] -> Number (List.fold_left ( +. ) 0. (numbers l))
      | "avg", [ List [] ] -> Null
      | "avg", [ List l ] ->
          Number (List.fold_left ( +. ) 0. (numbers l) /. Float.of_int (List.length l))
      | "max", [ List l ] -> extreme (fun c -> c > 0) l
      | "min", [ List l ] -> extreme (fun c -> c < 0) l
      | "keys", [ Object o ] -> List (List.map (fun (k, _) -> String k) o)
      | "values", [ Object o ] -> List (List.map snd o)
      | "type", [ v ] -> String (type_name v)
      | "not_null", (_ :: _ as values) -> (
          match List.find_opt (fun v -> v <> Null) values with Some v -> v | None -> Null)
      | "to_string", [ String s ] -> String s
      | "to_string", [ v ] -> String (Yojson.Safe.to_string (to_json v))
      | "to_number", [ Number n ] -> Number n
      | "to_number", [ String s ] -> (
          match float_of_string_opt s with Some n -> Number n | None -> Null)
      | "to_number", [ _ ] -> Null
      | "to_array", [ List l ] -> List l
      | "to_array", [ v ] -> List [ v ]
      | "join", [ String sep; List l ] -> String (String.concat sep (strings l))
      | "reverse", [ List l ] -> List (List.rev l)
      | "reverse", [ String s ] ->
          (* Reverse UTF-8 code points (preserving multi-byte sequences intact). *)
          let n = String.length s in
          let buf = Buffer.create n in
          let rec go i =
            if i > 0 then (
              let rec start j =
                if j > 0 && Char.code s.[j] land 0xC0 = 0x80 then start (j - 1) else j
              in
              let k = start (i - 1) in
              Buffer.add_substring buf s k (i - k);
              go k)
          in
          go n;
          String (Buffer.contents buf)
      | "sort", [ List l ] -> List (List.stable_sort compare_values l)
      | ( ( "length" | "contains" | "starts_with" | "ends_with" | "abs" | "ceil" | "floor" | "sum"
          | "avg" | "max" | "min" | "keys" | "values" | "type" | "not_null" | "to_string"
          | "to_number" | "to_array" | "join" | "reverse" | "sort" ),
          _ ) ->
          invalid ()
      | _ -> error "unknown function %s()" name)

and to_json : value -> Yojson.Safe.t = function
  | Null -> `Null
  | Bool b -> `Bool b
  | Number n when Float.is_integer n && Float.abs n < 1e15 -> `Int (Float.to_int n)
  | Number n -> `Float n
  | String s -> `String s
  | List l -> `List (List.map to_json l)
  | Object o -> `Assoc (List.map (fun (k, v) -> (k, to_json v)) o)

(** The functions {!search} implements *)
let functions =
  [
    "abs";
    "avg";
    "ceil";
    "contains";
    "ends_with";
    "floor";
    "join";
    "keys";
    "length";
    "map";
    "max";
    "max_by";
    "min";
    "min_by";
    "not_null";
    "reverse";
    "sort";
    "sort_by";
    "starts_with";
    "sum";
    "to_array";
    "to_number";
    "to_string";
    "type";
    "values";
  ]

(** Checks that an expression parses and only calls supported functions. *)
let validate source =
  let rec functions_of = function
    | Identity | Field _ | Index _ | Slice _ | Literal _ -> []
    | Subexpression (a, b)
    | Index_expression (a, b)
    | Projection (a, b)
    | Value_projection (a, b)
    | And (a, b)
    | Or (a, b)
    | Compare (_, a, b)
    | Pipe (a, b) ->
        functions_of a @ functions_of b
    | Filter_projection (a, b, c) -> functions_of a @ functions_of b @ functions_of c
    | Flatten a | Not a | Expression_ref a -> functions_of a
    | Multi_select_list l -> List.concat_map functions_of l
    | Multi_select_hash l -> List.concat_map (fun (_, e) -> functions_of e) l
    | Function (name, args) -> name :: List.concat_map functions_of args
  in
  match parse source with
  | exception Error message -> Result.Error message
  | expression -> (
      match List.find_opt (fun f -> not (List.mem f functions)) (functions_of expression) with
      | Some f -> Result.Error (Printf.sprintf "unsupported function %s() in %S" f source)
      | None -> Result.Ok expression)
