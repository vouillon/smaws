(** Runs {!Operation.t} values. Written once over an I/O signature, so each concurrency library
    (Eio, Lwt, Async, blocking code) only provides an [IO] instance and a [Transport]. This is where
    credentials, the clock and, later, retries and pagination belong. *)

module type IO = sig
  type 'a t

  val return : 'a -> 'a t
  val bind : 'a t -> ('a -> 'b t) -> 'b t
end

module type Transport = sig
  type 'a io
  type t

  val send : t -> Operation.request -> (Operation.response, Http.http_failure) result io
end

module Make (IO : IO) (T : Transport with type 'a io := 'a IO.t) = struct
  let ( let* ) = IO.bind

  let call (transport : T.t) ~(config : Config.t) ~(credentials : unit -> Auth.t IO.t)
      ~(now : unit -> float) (operation : ('input, 'output, 'error) Operation.t) (input : 'input) =
    let unsigned = operation.serialize input in
    let* credentials = credentials () in
    match Operation.prepare ~config ~credentials ~now:(now ()) operation input unsigned with
    | Error message ->
        IO.return
          (Error
             ( `HttpError (Http.HttpException (Endpoints.Endpoint_error message)),
               Response.make_metadata None ))
    | Ok request -> (
        let* response = T.send transport request in
        match response with
        | Ok response -> IO.return (operation.parse response)
        | Error failure -> IO.return (Error (`HttpError failure, Response.make_metadata None)))
end
