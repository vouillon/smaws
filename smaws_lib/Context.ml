type 'http_type t = {
  config : Config.t;
  http_type : (module Http.Client with type t = 'http_type);
  http : 'http_type; (* Backward compatibility *)
  sleep : float -> unit;
  retry : Retry.t;
}

let retry_state (config : Config.t) =
  Retry.create ~mode:config.retry_mode ~max_attempts:config.max_attempts ()

let make (type http_t) ~http_type ?(config = Config.defaultConfig ()) ?(sleep = Unix.sleepf) () =
  let module Http = (val http_type : Http.Client with type t = http_t) in
  let http = Http.make () in
  { config; http_type; http; sleep; retry = retry_state config }

let config t = t.config
let http t = t.http
let http_type t = t.http_type
let sleep t = t.sleep
let retry t = t.retry

(* The retry state (quota, adaptive rate) belongs to the client: kept unless the settings change. *)
let with_config t (config : Config.t) =
  let retry =
    if config.retry_mode = t.retry.mode && config.max_attempts = t.retry.max_attempts then t.retry
    else retry_state config
  in
  { t with config; retry }
