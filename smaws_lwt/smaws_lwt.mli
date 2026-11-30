(** Run smaws operations with {{:https://github.com/ocsigen/lwt} Lwt}, over cohttp-lwt-unix.

    {[
      let ctx = Smaws_lwt.make ~config () in
      let open Lwt.Syntax in
      let+ result =
        Smaws_lwt.request ctx Smaws_Client_DynamoDB.GetItem.operation input
      in
      ...
    ]} *)

open Smaws_Lib

type t
(** A configuration, a transport and a credential provider *)

module Run : sig
  type provider = unit -> (Auth.t, string) result Lwt.t

  val cached :
    ?refresh_before:float -> ?retry_cooldown:float -> ?now:(unit -> float) -> provider -> provider
  (** Cache [provider]'s credentials with Lwt-safe refresh deduplication: clears the in-flight slot
      even on async rejection/cancellation and shields shared refreshes via [Lwt.protected]. *)

  val default :
    ?getenv:(string -> string option) ->
    ?mfa_token:(string -> (string, string) result Lwt.t) ->
    ?config:Config.t ->
    ?timeout:float ->
    unit ->
    provider
  (** The default credential chain (environment, web identity, the [AWS_PROFILE] profile with
      assume-role, SSO or credential_process, container endpoint, EC2 instance metadata), cached and
      renewed before expiry; concurrent refreshes are shared. Metadata endpoints get a 1 s timeout,
      STS and SSO requests [timeout] (default 30 s). [config] supplies the region for STS calls;
      [mfa_token] the code for [mfa_serial]. *)
end

val make : ?config:Config.t -> ?credentials:Run.provider -> ?timeout:float -> unit -> t
(** [credentials] defaults to {!Run.default}; [timeout] (seconds, default 30) bounds each HTTP
    request, connection included. Calls are retried per [config]'s [retry_mode] and [max_attempts];
    the retry quota and the adaptive rate limiter are shared by all calls on the returned context.
*)

val call :
  t ->
  ('input, 'output, ([> `HttpError of Http.http_failure ] as 'error)) Operation.t ->
  'input ->
  ('output Response.t, 'error * Response.metadata) result Lwt.t
(** Run an operation, e.g. [Smaws_Client_STS.GetCallerIdentity.operation] *)

val request :
  t ->
  ('input, 'output, ([> `HttpError of Http.http_failure ] as 'error)) Operation.t ->
  'input ->
  ('output, 'error) result Lwt.t
(** {!call} without the response metadata *)

val pages :
  t ->
  ('input, 'output, ([> `HttpError of Http.http_failure ] as 'error)) Paginator.t ->
  'input ->
  ('output, 'error) result Lwt_seq.t
(** The pages of a paginated operation (e.g. [Smaws_Client_DynamoDB.ListTables.paginator]), fetched
    as the sequence is read; a failed page is the last element. See {!Smaws_Lib.Paginator}. *)

val pages_with_metadata :
  t ->
  ('input, 'output, ([> `HttpError of Http.http_failure ] as 'error)) Paginator.t ->
  'input ->
  ('output Response.t, 'error * Response.metadata) result Lwt_seq.t
(** {!pages} with the response metadata *)

val wait :
  t ->
  max_wait:float ->
  ('input, 'output, ([> `HttpError of Http.http_failure ] as 'error)) Waiter.t ->
  'input ->
  (('output Response.t, 'error * Response.metadata) result, ('output, 'error) Waiter.failure) result
  Lwt.t
(** Wait with a waiter (e.g. [Smaws_Client_DynamoDB.Waiters.table_exists]) for at most [max_wait]
    seconds; [Ok] carries the last result. See {!Smaws_Lib.Waiter}. *)

val send : t -> Operation.request -> (Operation.response, Http.http_failure) result Lwt.t
(** The transport alone: send a prepared request *)
