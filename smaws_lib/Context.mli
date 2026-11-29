type 'http_type t

val make :
  http_type:(module Http.Client with type t = 'http_type) ->
  ?config:Config.t ->
  ?sleep:(float -> unit) ->
  unit ->
  'http_type t
(** [sleep] waits between retries; the default ([Unix.sleepf]) blocks the thread, so backends pass
    their own (e.g. Eio's clock). The context keeps the client's retry state (see {!Retry}). *)

val config : 'http_type t -> Config.t
val http : 'http_type t -> 'http_type
val http_type : 'http_type t -> (module Http.Client with type t = 'http_type)
val sleep : 'http_type t -> float -> unit
val retry : 'http_type t -> Retry.t

val with_config : 'http_type t -> Config.t -> 'http_type t
(** The same HTTP client with another configuration; the retry state is kept unless the retry
    settings differ *)
