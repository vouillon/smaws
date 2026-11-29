type 'http_type t

val make :
  http_type:(module Http.Client with type t = 'http_type) ->
  ?config:Config.t ->
  unit ->
  'http_type t

val config : 'http_type t -> Config.t
val http : 'http_type t -> 'http_type
val http_type : 'http_type t -> (module Http.Client with type t = 'http_type)

val with_config : 'http_type t -> Config.t -> 'http_type t
(** The same HTTP client with another configuration *)
