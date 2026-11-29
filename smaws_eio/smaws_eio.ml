module Client = Http_eio_client.Make (Http_eio_connection.M)

let context ?config ?timeout ~sw env =
  let module Http = struct
    include Client

    let make () = Client.make_eio_client ?timeout ~sw env
  end in
  let clock = Eio.Stdenv.mono_clock env in
  Smaws_Lib.Context.make
    ~http_type:(module Http : Smaws_Lib.Http.Client with type t = Client.t)
    ?config
    ~sleep:(fun seconds -> Eio.Time.Mono.sleep clock seconds)
    ()

module Profile = Profile

let load_ini = Ini.load_ini
