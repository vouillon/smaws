(** Retry behaviour of the AWS SDKs ("standard" and "adaptive" modes): which failures are retried,
    how long to wait, the retry quota that stops retry storms, and the adaptive mode's client-side
    rate limiter. Pure state machines over an injected clock and random source; {!Runner} drives
    them. *)

type mode = Standard | Adaptive

let string_of_mode = function Standard -> "standard" | Adaptive -> "adaptive"

type kind =
  | Not_retryable
  | Transient of { timeout : bool }  (** 5xx, connection failures and timeouts *)
  | Throttling

(* Error codes the AWS SDKs treat as throttling or transient, whatever the service. *)
let throttling_codes =
  [
    "Throttling";
    "ThrottlingException";
    "ThrottledException";
    "RequestThrottledException";
    "TooManyRequestsException";
    "ProvisionedThroughputExceededException";
    "TransactionInProgressException";
    "RequestLimitExceeded";
    "BandwidthLimitExceeded";
    "LimitExceededException";
    "RequestThrottled";
    "SlowDown";
    "PriorRequestNotComplete";
    "EC2ThrottledException";
  ]

let transient_codes = [ "RequestTimeout"; "RequestTimeoutException" ]
let transient_statuses = [ 500; 502; 503; 504 ]

(** Classify a failed attempt. [modelled] lists the operation's errors marked [@retryable] (code,
    throttling). *)
let classify ?(modelled = []) ~status ~error_code () =
  let code = Option.value error_code ~default:"" in
  match List.assoc_opt code modelled with
  | Some true -> Throttling
  | Some false -> Transient { timeout = false }
  | None ->
      if status = Some 429 || List.mem code throttling_codes then Throttling
      else if
        List.mem code transient_codes
        || Option.fold status ~none:false ~some:(fun s -> List.mem s transient_statuses)
      then Transient { timeout = false }
      else Not_retryable

(** A failure to get any response: connection errors and timeouts are transient. *)
let classify_transport ~timeout = Transient { timeout }

(** Retry quota: a client-wide budget, so a struggling service doesn't get retry storms. *)
module Quota = struct
  let initial = 500
  let retry_cost = 5
  let timeout_cost = 10
  let no_retry_increment = 1

  type t = { mutable available : int; mutex : Mutex.t }

  let create () = { available = initial; mutex = Mutex.create () }

  (** Take the cost of a retry; [None] when the budget is exhausted. *)
  let acquire t kind =
    let cost = match kind with Transient { timeout = true } -> timeout_cost | _ -> retry_cost in
    Mutex.protect t.mutex (fun () ->
        if t.available >= cost then (
          t.available <- t.available - cost;
          Some cost)
        else None)

  (** After a successful attempt: refund what its retry cost, or a small increment for a first
      attempt. *)
  let release t ~cost =
    let refund = Option.value cost ~default:no_retry_increment in
    Mutex.protect t.mutex (fun () -> t.available <- min initial (t.available + refund))
end

(** The client-side rate limiter of adaptive mode: a token bucket, enabled by the first throttling
    response, whose rate drops on throttling and recovers along a CUBIC curve. *)
module Rate_limiter = struct
  let smooth = 0.8
  let beta = 0.7
  let scale_constant = 0.4
  let min_fill_rate = 0.5
  let min_capacity = 1.

  type t = {
    mutable fill_rate : float;
    mutable max_capacity : float;
    mutable current_capacity : float;
    mutable last_timestamp : float option;
    mutable enabled : bool;
    mutable measured_tx_rate : float;
    mutable last_tx_rate_bucket : float;
    mutable request_count : int;
    mutable last_max_rate : float;
    mutable last_throttle_time : float;
    mutable time_window : float;
    mutex : Mutex.t;
  }

  let create ~now =
    {
      fill_rate = 0.;
      max_capacity = 0.;
      current_capacity = 0.;
      last_timestamp = None;
      enabled = false;
      measured_tx_rate = 0.;
      last_tx_rate_bucket = Float.floor (now *. 2.) /. 2.;
      request_count = 0;
      last_max_rate = 0.;
      last_throttle_time = now;
      time_window = 0.;
      mutex = Mutex.create ();
    }

  let refill t ~now =
    match t.last_timestamp with
    | None -> t.last_timestamp <- Some now
    | Some last ->
        let elapsed = Float.max 0. (now -. last) in
        t.current_capacity <-
          Float.min t.max_capacity (t.current_capacity +. (elapsed *. t.fill_rate));
        t.last_timestamp <- Some (Float.max now last)

  (** Seconds to wait before sending, and take a token. 0 until the first throttling response. *)
  let acquire t ~now =
    Mutex.protect t.mutex (fun () ->
        if not t.enabled then 0.
        else (
          refill t ~now;
          let delay =
            if t.current_capacity >= 1. then 0. else (1. -. t.current_capacity) /. t.fill_rate
          in
          t.current_capacity <- t.current_capacity -. 1.;
          delay))

  let update_measured_rate t ~now =
    let bucket = Float.floor (now *. 2.) /. 2. in
    t.request_count <- t.request_count + 1;
    if bucket > t.last_tx_rate_bucket then (
      let current_rate = Float.of_int t.request_count /. (bucket -. t.last_tx_rate_bucket) in
      t.measured_tx_rate <- (current_rate *. smooth) +. (t.measured_tx_rate *. (1. -. smooth));
      t.request_count <- 0;
      t.last_tx_rate_bucket <- bucket)

  let update_bucket_rate t ~now new_rate =
    refill t ~now;
    t.fill_rate <- Float.max new_rate min_fill_rate;
    t.max_capacity <- Float.max new_rate min_capacity;
    t.current_capacity <- Float.min t.current_capacity t.max_capacity

  (** Record a response; [throttled] when it was a throttling error. *)
  let update t ~now ~throttled =
    Mutex.protect t.mutex (fun () ->
        update_measured_rate t ~now;
        let calculated_rate =
          if throttled then (
            let rate_to_use =
              if t.enabled then Float.min t.measured_tx_rate t.fill_rate else t.measured_tx_rate
            in
            t.last_max_rate <- rate_to_use;
            t.time_window <- Float.pow (t.last_max_rate *. (1. -. beta) /. scale_constant) (1. /. 3.);
            t.last_throttle_time <- now;
            t.enabled <- true;
            rate_to_use *. beta)
          else (
            let elapsed = Float.max 0. (now -. t.last_throttle_time) in
            (scale_constant *. Float.pow (elapsed -. t.time_window) 3.) +. t.last_max_rate)
        in
        update_bucket_rate t ~now (Float.min calculated_rate (2. *. t.measured_tx_rate)))
end

type t = {
  mode : mode;
  max_attempts : int;
  max_backoff : float;
  random : unit -> float;  (** uniform in \[0, 1) *)
  quota : Quota.t;
  limiter : Rate_limiter.t option;  (** adaptive mode only *)
}

let default_random =
  let dls = Domain.DLS.new_key Random.State.make_self_init in
  fun () -> Random.State.float (Domain.DLS.get dls) 1.

(** Retry state for one client. [max_attempts] counts the first attempt (1 disables retries). *)
let create ?(random = default_random) ?(max_backoff = 20.) ?(now = Unix.gettimeofday) ~mode
    ~max_attempts () =
  {
    mode;
    max_attempts = max 1 max_attempts;
    max_backoff;
    random;
    quota = Quota.create ();
    limiter =
      (match mode with Adaptive -> Some (Rate_limiter.create ~now:(now ())) | Standard -> None);
  }

(** Delay before retry number [retry] (1 for the first retry): exponential with full jitter. *)
let backoff t ~retry =
  let cap =
    if retry <= 1 then Float.min 1. t.max_backoff
    else if retry > 62 then t.max_backoff
    else Float.min (Float.pow 2. (Float.of_int (retry - 1))) t.max_backoff
  in
  t.random () *. cap
