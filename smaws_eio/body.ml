open Protocol_intf

module Log =
  (val Logs.src_log (Logs.Src.create "Smaws_Lib.http.body" ~doc:"Smaws_Lib HTTP response body")
      : Logs.LOG)

type t = {
  reader : (module BodyImpl);
  on_finish : unit -> unit;
  on_error : Http_types.http_failure -> unit;
  timeout : unit -> Eio.Time.Timeout.t;
}

let drain body =
  Log.debug (fun m -> m "BodyImpl.drain");
  let module BodyReader = (val body.reader : BodyImpl) in
  (* Closing an unread HTTP/1.1 response body leaves unread bytes on the wire; mark the connection
     invalid so the pool disposes it instead of reusing a desynchronised stream. *)
  body.on_error (Http_types.ProtocolError "response body closed before EOF");
  BodyReader.close ();
  body.on_finish ()

let to_string body =
  Log.debug (fun m -> m "BodyImpl.to_string");
  let module BodyReader = (val body.reader : BodyImpl) in
  let promise, resolver = Eio.Promise.create () in
  let buf = Buffer.create 1024 in
  let has_data = ref false in
  let rec read () =
    BodyReader.schedule_read
      ~on_read:(fun s ~off ~len ->
        Log.debug (fun m -> m "on_read offset=%d len=%d" off len);
        has_data := true;
        Buffer.add_string buf (Bigstringaf.substring s ~off ~len);
        read ())
      ~on_eof:(fun () ->
        Log.debug (fun m -> m "on_eof len=%d" (Buffer.length buf));
        ignore
          (Eio.Promise.try_resolve resolver
             (Ok (if !has_data then Some (Buffer.contents buf) else None))))
  in
  read ();
  let result =
    match
      Eio.Time.Timeout.run_exn (body.timeout ()) (fun () ->
          Eio.Fiber.first
            (fun () -> Eio.Promise.await promise)
            (fun () -> Error (Eio.Promise.await BodyReader.error)))
    with
    | result -> result
    | exception Eio.Time.Timeout -> Error Http_types.Timeout
    | exception (Eio.Cancel.Cancelled _ as cancelled) ->
        BodyReader.close ();
        body.on_error (Http_types.HttpException cancelled);
        body.on_finish ();
        raise cancelled
  in
  match result with
  | Ok data ->
      body.on_finish ();
      data
  | Error failure ->
      BodyReader.close ();
      body.on_error failure;
      body.on_finish ();
      raise (Http_types.Body_failure failure)
