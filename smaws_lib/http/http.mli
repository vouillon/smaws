type http_failure =
  | NameLookupFailure
      (** DNS resolution failure - an IP address could not be resolved for the specified host **)
  | NoSupportedProtocol  (** The server has no supported HTTP protocol support (HTTP 1.1 or 2.0) *)
  | InvalidUri of Uri.t  (** The specified URI was invalid for a HTTP request *)
  | MalformedResponse of string
  | InvalidResponseBodyLength
  | ProtocolError of string
  | Timeout  (** No response within the transport's time limit *)
  | HttpException of exn

exception Body_failure of http_failure
(** Raised by [Body.to_string] when reading the response body fails (e.g. mid-body reset or
    timeout); {!Smaws_Lib.Direct_run} turns it into an [Error] result. *)

val pp_http_failure : Format.formatter -> http_failure -> unit
val equal_http_failure : http_failure -> http_failure -> bool

type headers = (string * string) list
type body_encoding = Deflate

type input_body =
  [ `None
  | `String of string
  | `Compressed of string * body_encoding
  | `Form of (string * string list) list ]

val pp_input_body : Format.formatter -> input_body -> unit
val equal_input_body : input_body -> input_body -> bool
val pp_body_encoding : Format.formatter -> body_encoding -> unit
val equal_body_encoding : body_encoding -> body_encoding -> bool

type method_ =
  [ `GET | `POST | `CONNECT | `DELETE | `HEAD | `OPTIONS | `Other of string | `PUT | `TRACE ]

val pp_method_ : Format.formatter -> method_ -> unit
val equal_method_ : method_ -> method_ -> bool
val string_of_method : method_ -> string

module type Client_intf = sig
  type t

  module Response : sig
    type t

    val status : t -> int
    val headers : t -> headers
  end

  module Body : sig
    type t

    val to_string : t -> string option
    val drain : t -> unit
  end

  val request :
    method_:method_ ->
    uri:Uri.t ->
    ?headers:headers ->
    ?body:input_body ->
    t ->
    (Response.t * Body.t, http_failure) result
end

module type Client = sig
  include Client_intf

  val make : unit -> t
end
