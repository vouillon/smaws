# Transport-agnostic runtime

Status: in progress.

- **Step 1 (done):** awsJson and awsQuery requests run through `Operation` / `Runner.Make`, and
  `Direct` is the direct-style instance.
- **Steps 2–3, partly done:**
  - the runner receives credentials from a provider and the clock as a function;
  - credential providers (default chain, container, IMDS, caching) are written over the runner;
  - shared files are read with the stdlib.

  Still to do: the RNG injection for `Uuid`, and removing the Eio-based `Auth.Profile` from the
  core.
- **Step 4 (done):** every generated operation module exposes
  `operation : (input, output, [> errors]) Smaws_Lib.Operation.t`. `request` and
  `request_with_metadata` are thin `Smaws_Lib.Direct` wrappers with unchanged signatures. A test
  runs `Smaws_Client_DynamoDB.GetItem.operation` on a non-identity backend. The protocol tests
  still go through `request` with the mock HTTP client; testing the serialise and parse stages
  directly is a possible follow-up.

## Goal

Generated SDK code performs no I/O and depends on no concurrency library. Eio, Lwt, Async or a
blocking client run operations through a small backend. The same generated SDKs serve every
OCaml user.

Non-goals: changing the wire behaviour, or rewriting the existing Eio HTTP stack (it becomes the
Eio backend).

## Where Eio is coupled today

1. **`Http.Client`** (`smaws_lib/http/http_client_intf.ml`) is direct-style:
   `request : … -> t -> (Response.t * Body.t, http_failure) result`. Eio can implement this
   because effects make blocking calls cheap; Lwt and Async cannot, since they return promises.
2. **`Context`** carries a first-class `Http.Client` module, and `Context.make_with_eio_http`
   builds the Eio one.
3. **Credentials.** `Config.resolveAuth : unit -> Auth.t` is a synchronous closure, called from
   `Service.request_endpoint` on every request. Providers that need HTTP (SSO, instance metadata,
   assume-role) can't be synchronous outside Eio.
4. **Shared files.** `Auth_from_profile` and `Ini` read `~/.aws/*` through `Eio.Path`.
5. **The HTTP stack:** `httpun-eio`, `eio-ssl`, `Connection_pool`, `Http_eio_*`.
6. **Ambient effects:** `Sign` reads `Unix.time`, and `Uuid` (idempotency tokens) uses a
   self-seeded `Random` state.

Everything between those points is already pure: serialisers and deserialisers, endpoint
resolution, signing given credentials and a time, and error parsing.

## Design

### Three pure stages per operation, plus a send

```
input --(1) serialise--> unsigned request --(2) resolve endpoint + sign--> request
      --send (backend I/O)--> response --(3) parse--> (output | error) * metadata
```

- **(1) Serialise** runs once per call. It fills idempotency tokens, so a retried request reuses
  the same token.
- **(2) Resolve and sign** runs once per attempt. It needs the current time and the credentials,
  and a retry must re-sign.
- **(3) Parse** is pure over status, headers and body.

The runner owns everything that needs I/O: credentials, the clock, sending, and later retries and
pagination.

### Core types (`smaws-lib`, no I/O)

```ocaml
(* Sized for REST protocols as well as RPC ones. *)
type unsigned_request = {
  method_ : Http.method_;
  path : string;                         (* labels substituted, e.g. /2015-03-31/functions/f *)
  query : (string * string list) list;
  headers : (string * string) list;
  host_prefix : string option;           (* @endpoint hostPrefix, labels substituted *)
  body : Body.t;
}

type request = { method_ : Http.method_; uri : Uri.t; headers : (string * string) list;
                 body : Body.t }
type response = { status : int; headers : (string * string) list; body : string }

type ('input, 'output, 'error) operation = {
  service : Service.descriptor;
  name : string;                         (* e.g. "DynamoDB_20120810.GetItem" *)
  endpoint_params : 'input -> Endpoints.params;
  serialize : 'input -> unsigned_request;
  parse : response -> ('output, 'error) result * Response.metadata;
}

(* Stage (2), pure: the runner supplies the time and the resolved credentials. *)
val prepare :
  config:Config.t -> credentials:Auth.t -> now:float ->
  ('i, _, _) operation -> 'i -> unsigned_request -> (request, endpoint_error) result
```

Each generated operation module exposes `operation : (input, output, error) Operation.t`, built
from the serialisers and deserialisers it already generates.

### The runner (written once, over an I/O signature)

```ocaml
module type IO = sig
  type 'a t
  val return : 'a -> 'a t
  val bind : 'a t -> ('a -> 'b t) -> 'b t
end

module type Transport = sig
  type 'a io
  type t
  val send : t -> request -> (response, Http.http_failure) result io
end

module Runner.Make (IO : IO) (T : Transport with type 'a io := 'a IO.t) : sig
  type credentials = unit -> (Auth.t, Auth.error) result IO.t   (* the provider chain *)
  val call :
    T.t -> config:Config.t -> credentials:credentials -> now:(unit -> float) ->
    ('i, 'o, 'e) Operation.t -> 'i ->
    (('o, [> 'e | transport_error ]) result * Response.metadata) IO.t
end
```

Retries, credential refresh and pagination are added to this one functor later. Generated code
is never functorised: with 425 services, a functor per SDK would cost compile time and change
every signature.

### Backends

- **`smaws-eio`:** `IO` is the identity, and `send` is the existing httpun-eio stack and
  connection pool. It keeps today's direct-style API (see migration).
- **`smaws-lwt`, `smaws-async`, possibly a blocking client:** an `IO` instance and a `send`. The
  HTTP library for each is an open question; adding dependencies needs the maintainer's
  agreement.
- **Credentials:** the environment and shared-file providers become pure functions or plain
  stdlib file reads. Providers that need HTTP are written once over the runner, so every backend
  gets them.

### Streaming bodies

Core can't name a backend's stream type, so `Body.t` is extensible:

```ocaml
type Body.t = ..
type Body.t += Empty | String of string
(* in smaws-eio *)  type Body.t += Eio_source of Eio.Flow.source_ty Eio.Resource.t
(* in smaws-lwt *)  type Body.t += Lwt_stream of string Lwt_stream.t
```

- Streaming members (61 shapes) are typed `Body.t` in generated code. Each backend's `send`
  handles its own constructor and rejects the others.
- Signing a stream uses `UNSIGNED-PAYLOAD` or aws-chunked signing, chosen by the runner.
- For streaming responses, `parse` takes the headers and the backend hands over the body stream.
  This part only needs to be decided before S3 lands.

### Testing

Protocol tests no longer need the mock HTTP client: request tests check the serialised and
prepared request directly, and response tests feed `parse` a `response`. The runner is tested
once, with a non-identity test monad, to show it doesn't secretly rely on direct style.

## Migration plan (each step keeps every suite green)

1. **Spike (no generated-code change):** split `AwsJson.request_with_metadata` and
   `AwsQuery.request_with_metadata` internally into serialise / prepare / parse plus a send over
   `Runner.Make`. The existing functions become the Eio (identity) instance. Add a runner test
   with a non-identity monad.
2. **Core types and runner** in `smaws-lib`; inject the clock and the RNG (`Sign`, `Uuid`).
3. **Credentials:** a provider chain over the runner; profile files read without Eio.
4. **Codegen:** emit `operation` values; keep `request` / `request_with_metadata` as wrappers
   during migration.
5. **Packaging:** core `smaws-lib` without Eio; `smaws-eio`; `smaws-clients` depends on core
   only.
6. **Lwt backend** (then Async), with the live smoke test ported to it.
7. **Runtime features:** retries and timeouts, then paginators and waiters, in the runner.

- **Steps 5–6 (prototype, branch `prototype/backends`):**
  - *Package split:* `smaws-lib` is Eio-free. The Eio HTTP client, `Smaws_eio.context`
    (formerly `Context.make_with_eio_http`), `Smaws_eio.Profile` (formerly `Auth.Profile`) and
    `Smaws_eio.load_ini` moved to `smaws-eio`.
  - *Direct style stays in the core:* the direct-style path (`Context`, `Direct`, the
    `Http.Client` module type) was not Eio-specific, so it stayed. The generated SDKs and their
    `request` functions did not change.
  - *Lwt backend:* `smaws-lwt` runs any `operation` over cohttp-lwt-unix with `tls-lwt`. An
    executable using smaws-lwt and an SDK links no Eio library.
  - *Choices made for the prototype (open questions 1–2):* the SDKs keep
    `request ctx input` for direct-style users, and every backend accepts `Op.operation`. The
    packages are `smaws-lib` (core), `smaws-eio` and `smaws-lwt`.

## Known remaining coupling

- **`Config.t.resolveAuth : unit -> Auth.t` is synchronous.** The runner itself takes a
  provider in its I/O monad, and only `Direct` adapts `resolveAuth` to it. A Lwt or Async backend
  must ignore that field and pass its own provider (e.g. `Run.default`). Before the backends
  ship, credentials should move out of `Config.t` into the runner call or the backend's context,
  with `resolveAuth` kept only as a direct-style convenience.
- **Concurrent refreshes:** `Runner.cached` may refresh twice if two calls race on an expiring
  credential. Deduplication needs a backend primitive (a shared promise or a mutex).
- **Connection lifetime:** with the Eio client, a program whose switch still holds pooled
  keep-alive connections doesn't return from `Eio.Switch.run` (observed in a one-off HTTPS check;
  likely predates this work).

## Open questions (for the maintainer)

1. **Public API.** Today an operation is called as `GetItem.request ctx input`. Options:
   - keep that shape in an Eio-specific layer;
   - move to `Smaws_eio.call ctx DynamoDB.GetItem.operation input`;
   - both for a deprecation period.
2. **Package split.** `smaws-lib` currently depends on httpun-eio and eio-ssl. Do they move to a
   new `smaws-eio` package, and is that rename acceptable for existing users?
3. **OCaml version.** The core needs no effects, so it could support OCaml 4.14, where many Lwt
   and Async users still are. The project currently requires 5.0.
4. **Ordering against the `restxml` branch.** Either merge it first and then migrate four
   protocols, or migrate first and adapt the branch. Its `RestXml.request_with_metadata` already
   has the shape of steps (1)–(3), so the migration cost is small either way.
