module Client = Http_eio_client.Make (Http_eio_connection.M)

(* Off AWS compute, the container and instance metadata endpoints are only probed. *)
let metadata_timeout = 1.

let context ?config ?credentials ?timeout ~sw env =
  let module Http = struct
    include Client

    let make () = Client.make_eio_client ?timeout ~sw env
  end in
  let clock = Eio.Stdenv.mono_clock env in
  let sleep seconds = Eio.Time.Mono.sleep clock seconds in
  let http_type = (module Http : Smaws_Lib.Http.Client with type t = Client.t) in
  let context = Smaws_Lib.Context.make ~http_type ?config ~sleep ?credentials () in
  match credentials with
  | Some _ -> context
  | None ->
      let metadata =
        Smaws_Lib.Direct_run.Client
          (http_type, Client.make_eio_client ~timeout:metadata_timeout ~sw env, sleep)
      in
      let resolve = Smaws_Lib.Direct.default_credentials ~metadata context in
      (* Serialise credential checks/refreshes across fibers so concurrent callers share a single
         refresh rather than hitting STS/IMDS/SSO in parallel. *)
      let mutex = Eio.Mutex.create () in
      let credentials () = Eio.Mutex.use_rw ~protect:true mutex resolve in
      Smaws_Lib.Context.with_credentials context credentials

module Profile = Profile

let load_ini = Ini.load_ini
