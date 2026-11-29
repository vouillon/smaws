(** Load an INI file through an Eio path; the parser is the core's. *)
let load_ini path = Eio.Path.with_lines path Smaws_Lib.Ini.parse_lines
