module Client = Http_eio_client.Make (Http_eio_connection.M)

let context ?config ~sw env =
  let module Http = struct
    include Client

    let make () = Client.make_eio_client ~sw env
  end in
  Smaws_Lib.Context.make
    ~http_type:(module Http : Smaws_Lib.Http.Client with type t = Client.t)
    ?config ()

module Profile = Profile

let load_ini = Ini.load_ini
