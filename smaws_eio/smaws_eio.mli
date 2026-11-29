(** The Eio backend of smaws: an HTTP/1.1 client over httpun-eio with TLS (eio-ssl) and a connection
    pool, and a {!Smaws_Lib.Context} built on it. Generated operations run on such a context in
    direct style:

    {[
    Eio_main.run @@ fun env ->
    Eio.Switch.run @@ fun sw ->
    let ctx = Smaws_eio.context ~sw env |> Smaws_Lib.Direct.use_default_credentials in
    Smaws_Client_STS.GetCallerIdentity.request ctx ()
    ]} *)

open Smaws_Lib

module Client : sig
  include Http.Client_intf

  val make_eio_client :
    ?timeout:float ->
    sw:Eio.Switch.t ->
    < mono_clock : [> `Clock of Mtime.t ] Eio.Resource.t
    ; net : [> `Network | `Platform of [> `Generic | `Unix ] ] Eio.Resource.t
    ; .. > ->
    t
end

val context :
  ?config:Config.t ->
  ?timeout:float ->
  sw:Eio.Switch.t ->
  < mono_clock : [> `Clock of Mtime.t ] Eio.Resource.t
  ; net : [> `Network | `Platform of [> `Generic | `Unix ] ] Eio.Resource.t
  ; .. > ->
  Client.t Context.t
(** A context whose HTTP client lives on [sw] (formerly [Context.make_with_eio_http]). [timeout]
    (seconds, default 30) bounds each HTTP exchange; retries wait on Eio's monotonic clock. Pooled
    connections don't keep [sw] open: it finishes once its other fibers are done, closing them. *)

module Profile = Profile
(** Static credentials of a profile in the shared files, read through Eio (formerly [Auth.Profile]);
    {!Smaws_Lib.Credentials.shared_files} is the Eio-free equivalent *)

val load_ini : _ Eio.Path.t -> (string * (string * string) list) list
(** Parse an INI file read through Eio (formerly [Ini.load_ini]) *)
