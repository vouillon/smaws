exception InvalidFormat of string

let is_comment_char = function '#' | ';' -> true | _ -> false

(* Parse a [[section]] header line, allowing a trailing # or ; comment. *)
let parse_section trimmed =
  match String.index_opt trimmed ']' with
  | None -> None
  | Some close ->
      let rest = String.trim (String.sub trimmed (close + 1) (String.length trimmed - close - 1)) in
      if rest <> "" && not (is_comment_char rest.[0]) then None
      else (
        let name = String.trim (String.sub trimmed 1 (close - 1)) in
        if name = "" then None else Some name)

(** Parse INI lines into sections, each a list of key/value pairs in file order. *)
let parse_lines (lines : string Seq.t) =
  let sections : (string * (string * string) list) list ref = ref [] in
  let section : string option ref = ref None in
  let values : (string * string) list ref = ref [] in
  let in_subsection = ref false in
  let push_section () =
    match !section with
    | Some name ->
        sections := (name, List.rev !values) :: !sections;
        section := None;
        values := [];
        in_subsection := false
    | None -> ()
  in
  Seq.iteri
    (fun line_no line ->
      let indented = String.length line > 0 && (line.[0] = ' ' || line.[0] = '\t') in
      let trimmed = String.trim line in
      if trimmed = "" || is_comment_char trimmed.[0] then ()
      else if trimmed.[0] = '[' then (
        match parse_section trimmed with
        | Some name ->
            push_section ();
            section := Some name
        | None -> raise (InvalidFormat (Fmt.str "could not parse line %d" line_no)))
      else if indented && !in_subsection then ()
      else (
        match String.index_opt trimmed '=' with
        | Some eq ->
            if Option.is_none !section then
              raise (InvalidFormat (Fmt.str "value without section on line %d" line_no));
            let key = String.trim (String.sub trimmed 0 eq) in
            let value =
              String.trim (String.sub trimmed (eq + 1) (String.length trimmed - eq - 1))
            in
            if key = "" then raise (InvalidFormat (Fmt.str "could not parse line %d" line_no));
            in_subsection := value = "";
            (* Later occurrences of a key within the same section override earlier ones. *)
            values := (key, value) :: List.filter (fun (k, _) -> not (String.equal k key)) !values
        | None -> raise (InvalidFormat (Fmt.str "could not parse line %d" line_no))))
    lines;
  push_section ();
  List.rev !sections

(** Read and parse an INI file with the stdlib, without Eio. *)
let load_file path =
  In_channel.with_open_text path (fun channel ->
      parse_lines (Seq.of_dispenser (fun () -> In_channel.input_line channel)))
