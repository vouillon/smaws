module Log =
  (val Logs.src_log (Logs.Src.create "Smaws_Lib.http.ssl" ~doc:"Smaws_Lib SSL context") : Logs.LOG)

let create_ssl_context () =
  let ctx = Ssl.create_context Ssl.TLSv1_2 Ssl.Client_context in
  Ssl.honor_cipher_order ctx;
  Ssl.set_context_alpn_protos ctx [ "http/1.1" ];
  Ssl.set_min_protocol_version ctx Ssl.TLSv1_2;
  Ssl.set_max_protocol_version ctx Ssl.TLSv1_3;
  if not (Ssl.set_default_verify_paths ctx) then
    Log.warn (fun m -> m "Ssl.set_default_verify_paths returned false");
  Ssl.set_verify ctx [ Ssl.Verify_peer ] (Some Ssl.client_verify_callback);
  Ssl.set_verify_depth ctx 5;
  Ssl.set_client_verify_callback_verbose false;
  ctx

let cached_ctx : Ssl.context option Atomic.t = Atomic.make None
let ctx_mutex = Mutex.create ()

(* Reuse a single SSL_CTX across connections so we don't reload the system CA store on every TCP
   connect. Guarded by an Atomic fast path + Mutex for OCaml 5 domain safety. *)
let default_ssl_context () =
  match Atomic.get cached_ctx with
  | Some ctx -> ctx
  | None ->
      Mutex.protect ctx_mutex (fun () ->
          match Atomic.get cached_ctx with
          | Some ctx -> ctx
          | None ->
              let ctx = create_ssl_context () in
              Atomic.set cached_ctx (Some ctx);
              ctx)
