type 'http_type t

val make :
  http_type:(module Http.Client with type t = 'http_type) ->
  ?config:Config.t ->
  ?sleep:(float -> unit) ->
  ?credentials:(unit -> Auth.t) ->
  unit ->
  'http_type t
(** [sleep] waits between retries; the default ([Unix.sleepf]) blocks the thread, so backends pass
    their own (e.g. Eio's clock). The context keeps the client's retry state (see {!Retry}).

    [credentials] resolves the credentials of signed requests, raising {!Auth.AuthError} when it
    can't. It defaults to the standard chain ({!Direct.default_credentials}) over this context's
    HTTP client. *)

val config : 'http_type t -> Config.t
val http : 'http_type t -> 'http_type
val http_type : 'http_type t -> (module Http.Client with type t = 'http_type)
val sleep : 'http_type t -> float -> unit
val retry : 'http_type t -> Retry.t
val credentials : 'http_type t -> unit -> Auth.t

val with_credentials : 'http_type t -> (unit -> Auth.t) -> 'http_type t
(** The same client with another credential resolver *)

val with_config : 'http_type t -> Config.t -> 'http_type t
(** The same HTTP client with another configuration; the retry state is kept unless the retry
    settings differ *)
