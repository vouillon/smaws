(** The direct-style {!Runner} instance, over {!Context}'s HTTP client: what the generated [request]
    functions use today. With Eio, direct style is the native one; this module moves to the Eio
    backend when the packages are split. *)

module Identity = Direct_run.Identity
module Run = Direct_run.Run

type transport = Direct_run.transport

let transport context =
  Direct_run.Client (Context.http_type context, Context.http context, Context.sleep context)

let call context operation input =
  let resolve = Context.credentials context in
  Run.call ~retry:(Context.retry context) (transport context) ~config:(Context.config context)
    ~credentials:(fun () -> try Ok (resolve ()) with Auth.AuthError message -> Error message)
    ~now:Unix.gettimeofday operation input

let without_metadata result =
  result |> Result.map (fun (response : _ Response.t) -> response.response) |> Result.map_error fst

(** {!call} without the response metadata: what the generated [request] functions return. *)
let request context operation input = without_metadata (call context operation input)

let credentials_of context =
  let resolve = Context.credentials context in
  fun () -> try Ok (resolve ()) with Auth.AuthError message -> Error message

(** The pages of a paginated operation (an operation module's [paginator]), fetched as the sequence
    is read; a failed page is the last element. See {!Paginator}. *)
let pages_with_metadata context paginator input =
  Seq.of_dispenser
    (Run.pages ~retry:(Context.retry context) (transport context) ~config:(Context.config context)
       ~credentials:(credentials_of context) ~now:Unix.gettimeofday paginator input)

(** Wait with a waiter (e.g. [Smaws_Client_DynamoDB.Waiters.table_exists]) for at most [max_wait]
    seconds. See {!Waiter} and {!Runner.Make.wait}. *)
let wait context ~max_wait waiter input =
  Run.wait ~retry:(Context.retry context) (transport context) ~config:(Context.config context)
    ~credentials:(credentials_of context) ~now:Unix.gettimeofday ~max_wait waiter input

(** {!pages_with_metadata} without the response metadata. *)
let pages context paginator input =
  Seq.map without_metadata (pages_with_metadata context paginator input)

(** The default credential chain (environment, web identity, the [AWS_PROFILE] profile with
    assume-role, SSO or credential_process, container endpoint, EC2 instance metadata), cached and
    renewed before expiry, over [context]'s HTTP client ([metadata] for the container and instance
    metadata endpoints, which want a short timeout). It raises {!Auth.AuthError} when no source
    yields credentials. [mfa_token] supplies MFA codes for assume-role profiles. Contexts use it by
    default. *)
let default_credentials ?getenv ?mfa_token ?metadata context : unit -> Auth.t =
  Direct_run.default_credentials ?getenv ?mfa_token ?metadata ~config:(Context.config context)
    (transport context)

(** [context] with the credentials of {!default_credentials}: for its [getenv] and [mfa_token]. *)
let use_default_credentials ?getenv ?mfa_token context =
  Context.with_credentials context (default_credentials ?getenv ?mfa_token context)
