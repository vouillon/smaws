(** The direct-style {!Runner} instance, over a {!Context}: what the generated [request] functions
    use today. With Eio, direct style is the native one; this module moves to the Eio backend when
    the packages are split. *)

module Identity = struct
  type 'a t = 'a

  let return x = x
  let bind x f = f x
end

type context = Context : 'http Context.t -> context

module Context_transport = struct
  type t = context

  let send (Context context) (request : Operation.request) =
    let module Http = (val Context.http_type context) in
    Http.request ~method_:request.method_ ~uri:request.uri ~headers:request.headers
      ~body:request.body (Context.http context)
    |> Result.map (fun (response, body) ->
        Operation.
          {
            status = Http.Response.status response;
            headers = Http.Response.headers response;
            body = Option.value (Http.Body.to_string body) ~default:"";
          })
end

module Run = Runner.Make (Identity) (Context_transport)

let call context operation input =
  let config = Context.config context in
  Run.call (Context context) ~config
    ~credentials:(fun () -> config.resolveAuth ())
    ~now:Unix.time operation input
