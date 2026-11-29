# AGENTS.md

Agent and developer reference for the smaws repository.
For general project background see `README.md` and `DEVELOPERS.md`.

---

## Purpose

Generates OCaml AWS SDK bindings from Smithy JSON model definitions.
Pipeline: Smithy JSON → parse → typed AST → code generation → OCaml source files (promoted into `sdks/`).

---

## Repository map

| Directory | Purpose | Key files |
|-----------|---------|-----------|
| `api-models-aws/` | Smithy model inputs (git submodule, read-only) | `models/<svc>/service/<ver>/<svc>-<ver>.json` |
| `smithy_ast/` | Typed Smithy AST | `Shape.ml` (shape types), `Trait.ml` (trait types), `Endpoint_rules.ml` (endpoint rule set and tests), `Dependencies.ml` (topological sort), `Organize.ml` (partition ops/structures) |
| `smaws_parse/` | Parsing layer | `Smithy.ml` (JSON→AST), `Endpoint_rules_parse.ml` (`smithy.rules#*` traits), `Json.ml`, `Html.ml` |
| `codegen/` | Low-level code generation primitives | `Types.ml`, `Builders.ml`, `Modules.ml`, `Shape_resolver.ml`, `Namespace_resolver.ml`, `SafeNames.ml`, `Endpoint_resolver.ml` (rule set → resolver), `Endpoint_params.ml` (operation context params), `Paginators.ml` (`paginated` → `paginator`/`pages`/`items` in operation modules), `Waiters.ml` (`waitable` → `Waiters` module and JMESPath converters); `Jmespath.ml` is copied from `smaws_lib/` (see `codegen/dune`) to check waiter expressions, so keep it free of `smaws_lib` dependencies |
| `sdkgen/` | Orchestrates generation for one service | `sdkgen.ml` (context type `t`, entry points), `gen_types.ml`, `gen_operations.ml`, `gen_builders.ml`, `gen_serialisers.ml`, `gen_deserialisers.ml`, `gen_module.ml` |
| `bin/` | Generator executable | `AwsGenerator.ml` → `AwsGenerator.exe` |
| `smaws_lib/` | Runtime support library used by all SDKs | `Protocols.ml`, `Sign.ml`, `Auth.ml`, `Config.ml`, `CoreTypes.ml`, `Service.ml` (endpoint selection), `Endpoints.ml` (rule functions), `partitions.json` (vendored), `Operation.ml` (operations as pure serialise/prepare/parse), `Runner.ml` (runner over an I/O signature; credential providers), `Direct.ml` (direct-style instance), `Direct_run.ml` (its runner and default credentials, used by `Context`), `Credentials.ml` (environment and shared-file sources), `Retry.ml`, `Paginator.ml`, `Waiter.ml` (acceptors, backoff, `Convert`), `Jmespath.ml` (parser and evaluator; Yojson only) |
| `smaws_lib/http/` | HTTP types and the direct-style `Http.Client` module type (no I/O) | `http.ml`, `http_types.ml` |
| `smaws_eio/` | Eio backend (package `smaws-eio`): httpun-eio client with TLS and connection pool, `Smaws_eio.context`, Eio profile loader | `smaws_eio.ml`, `http_eio_client.ml`, `http_eio_connection.ml`, `connection_pool.ml` |
| `smaws_lwt/` | Lwt backend (package `smaws-lwt`, prototype): cohttp-lwt-unix transport, `Smaws_lwt.make` / `call` / `request` / `pages` / `wait` | `smaws_lwt.ml` |
| `smaws_lib/protocols_impl/` | Protocol wire implementations | `AwsJson.ml`, `AwsQuery.ml`, `Ec2Query.ml` |
| `sdks/` | Generated SDK libraries (one dir per service) | `Smaws_Clients.ml` (aggregates all), `<svc>/types.ml`, `operations.ml`, `builders.ml`, `serializers.ml`, `deserializers.ml` |
| `codegen_test/` | Codegen unit tests | `SafeNames_test.ml`, `docs_test.ml`, `parselib_tests.ml` |
| `smaws_lib_test/` | Runtime library tests | `request_test_example.ml`, `endpoints_test.ml`, `endpoint_wiring_test.ml`, `endpoint_operation_test.ml`, `sign_test.ml`, `sigv4a_test.ml` (vectors in `sigv4a_vectors/`), `paginator_test.ml`, `waiter_test.ml`, `jmespath_test.ml`; `fixtures/` (test-only deserializers of every DynamoDB and EventBridge shape, generated with `AwsGenerator.exe -all-shapes`: SDKs only get serializers for input shapes and deserializers for output and error shapes); test contexts always pass `~credentials` (e.g. `Smaws_Test_Support_Lib.Config.credentials`) so the default chain never reads the developer's own |
| `model_tests/` | Protocol conformance tests | `gen.ml`, `protocols/` |
| `endpoint_tests/` | Runs every SDK model's `smithy.rules#endpointTests` | `endpoint_tests.ml`, `gen_registry.ml` |
| `smoke_tests/` | Live smoke tests generated from `smithy.test#smokeTests` (opt-in, real AWS) | `run_smoke.ml`, `gen/gen_smoke.ml`, `support/smoke.ml` |
| `refactorings/` | In-progress design documents | `*.md` (read before touching named subsystems) |

---

## Build

```sh
dune build          # build everything; run after any change to verify it compiles
dune fmt            # always format after build as build changes source code style
```

All build artefacts are under `_build/default/`, mirroring the source layout.
The generator binary is at `_build/default/bin/AwsGenerator.exe`.

---

## Test

```sh
dune runtest                        # run all tests
dune runtest codegen_test           # codegen unit tests only
dune runtest smaws_lib_test         # runtime library tests only
dune runtest model_tests            # protocol conformance tests only
dune runtest endpoint_tests         # endpoint rule-set tests of all SDKs
```

Protocol conformance suites live in `model_tests/protocols/<suite>/` (`json` = awsJson 1.1,
`json10` = awsJson 1.0, `json10_query_compatible` = the awsQueryCompatible awsJson 1.0 service,
`query` = awsQuery, `ec2` = ec2Query). Each suite's sources, including `protocol_tests.ml`,
are generated by `model_tests/gen.exe` from `smithy-aws-protocol-tests_model.json` via
`sdkgen/gen_protocol_tests.ml` and promoted by dune. `gen.exe MODEL DIR NAMESPACE [SERVICE [MODULE]]`:
`SERVICE` restricts a namespace holding several services to the shapes that service reaches,
`MODULE` renames the generated library. Tests with `appliesTo: server` are filtered
out; tests that cannot pass yet are listed in `bannedTests` (not generated) or `skipped_tests`
(generated as skipped, with a reason) in that file.

**Live smoke tests** (`smoke_tests/`) come from the models' `smithy.test#smokeTests` traits:
`gen/gen_smoke.exe` (via `sdkgen/gen_smoke_tests.ml`) writes `smoke_cases.ml` into `_build`,
a functor over a backend, so the same cases run with Eio or Lwt. They call real AWS with the
default credential chain, so they are not part of `dune runtest` (only `smoke_offline_test`,
which checks every generated expectation against a failing backend, is):

```sh
dune exec smoke_tests/run_smoke.exe -- --list                  # list the cases, no AWS calls
dune exec smoke_tests/run_smoke.exe -- [--backend eio|lwt] [--service DynamoDB]...
```

Cases the typed API can't express (e.g. `null` for a required member) are reported as skipped.

---

## Lint / format

```sh
dune fmt            # formats in place; re-run until it produces no diff
```

There is no separate lint step — `dune build` catches type errors and `dune fmt` enforces style.

---

## Protocol support

| Protocol | Generation | Runtime impl | Covers |
|----------|-----------|--------------|--------|
| AwsJson 1.0 | Done | `smaws_lib/protocols_impl/AwsJson.ml` | All modelled services using this protocol are generated. Passes smithy `aws.protocoltests.json10` suite, except two skipped tests that expect unset members to be sent with their `@default` (smaws omits them by design). Absent response members get their `@default` and missing `@required` members are error-corrected (`codegen/Defaults.ml`). `awsQueryCompatible` (SQS): sends `x-amzn-query-mode: true`; the `x-amzn-query-error` code/fault go to `Response.metadata.error_code`/`error_type` |
| AwsJson 1.1 | Done | same | All modelled services using AwsJson 1.0/1.1 are generated (168 total). Passes smithy `aws.protocoltests.json` suite. Pending: request compression |
| AwsQuery | Done (core) | `smaws_lib/protocols_impl/AwsQuery.ml` | All modelled services using this protocol are generated (CloudFormation, IAM, SNS, …). Passes smithy `aws.protocoltests.query` suite. Pending: idempotency-token auto-fill, request compression |
| restJson 1 | Not started | — | ~224 services |
| restXml | Not started | — | S3, CloudFront |
| EC2 Query | Done (core) | `smaws_lib/protocols_impl/Ec2Query.ml` | EC2 is generated. The awsQuery generator with an ec2Query flavour (`codegen/AwsProtocolQuery.ml`, `Flavour`): request keys from `@ec2QueryName`, else the capitalised `@xmlName` or member name, lists always flattened (`Key.N`, empty ones omitted), serialisers in `ec2_query_serializers.ml`; responses use the awsQuery deserialisers (`query_deserializers.ml`) without the `<ActionResult>` wrapper, errors the `<Response><Errors><Error>` envelope (code = error shape name). Passes smithy `aws.protocoltests.ec2` suite. The request id is read from a leading `<requestId>` (where EC2 sends it), else from `x-amzn-requestid`. Pending: request compression |

---

## Endpoint resolution

Each SDK's `smithy.rules#endpointRuleSet` is compiled (`codegen/Endpoint_resolver.ml`) into
`Service_metadata.resolve_endpoint`, referenced by the service descriptor's `endpoint_resolver`.
At request time `Service.request_endpoint` resolves the credentials, then binds the built-ins
from `Config.t` (region, `use_fips`, `use_dual_stack`, custom `endpoint`,
`account_id_endpoint_mode`, `sts_use_global_endpoint`) and from the credentials (`account_id` →
`AWS::Auth::AccountId`), plus the operation's parameters (`codegen/Endpoint_params.ml`):
`staticContextParams`, `contextParam` members and `operationContextParams`, whose JMESPath subset
(identifiers, sub-expressions, `[*]`, multi-select lists, `[]`, `keys`) is compiled to code over
the input records (string enums are bound as their value, `Unknown_value s` as `s`). `Sign.sign_request` then signs with the first auth scheme of the endpoint's
`authSchemes` that smaws supports: SigV4 (`signingName`/`signingRegion`) or SigV4a
(`signingName`/`signingRegionSet`); an endpoint listing only unsupported schemes is an error.
Services without a rule set (the protocol-test models) keep the
`https://<endpointPrefix>.<region>.amazonaws.com/` template. `clientContextParams` are not bound,
and configuration settings are read from the environment only (not from `~/.aws/config`). The
partition table is `smaws_lib/partitions.json`, vendored from smithy (source commit in
`smaws_lib/dune`).

## Defaults and error correction

Decided deliberately; read before changing `codegen/Defaults.ml` or member optionality. The
user-facing description is in `doc/smaws-clients/index.mld` ("Optional fields, defaults and
missing values").

- **Types:** generated field types follow `@required` only (required → plain field, otherwise
  `option`). `@default` does not make a member non-optional, since that would break every SDK's
  record construction.
- **Serialisers never send defaults.** `None` is omitted, even with a `@default`, because sending
  defaults the caller didn't choose can overwrite server state in update-style operations
  (several AWS models put defaults on such shapes). Consequently
  `AwsJson10ClientPopulatesDefaultValuesInInput` and
  `AwsJson10ClientPopulatesNestedDefaultValuesWhenMissing` are skipped in
  `sdkgen/gen_protocol_tests.ml`.
- **Deserialisers:**
  - An absent or null optional member with an effective default becomes `Some default`.
    `@clientOptional`, `@addedDefault` and members of `@input` structures have no effective
    default.
  - An absent `@required` member is error-corrected per the Smithy spec: its default, else a zero
    value; structures are built from `{}` when possible.
  - This matches the AWS SDK for Rust: smithy-rs `ErrorCorrection.kt`, applied to every client
    response in `ClientBuilderInstantiator.kt`; the AWS SDK there uses nullability mode
    `CLIENT_CAREFUL`.
- **Open enums and unions:** every generated enum, intEnum and union ends with
  `Unknown_value` (`of string`, `of int` for intEnums; a union's carries the member name, its
  value is skipped), as Smithy requires and smithy-rs does. Deserialisers map unrecognised values
  and members to it, serialisers send an enum's `Unknown_value` as is and raise
  `Invalid_argument` for a union's. Error correction fills a missing required enum, intEnum or
  union with `Unknown_value ""` / `Unknown_value 0` / `Unknown_value ""` (the spec's "unknown
  variant"). Helpers are in `codegen/Types.ml` (`unknown_constructor` and friends); generation
  fails if a member's constructor would be `Unknown_value`.
- **Trade-off accepted:** corrected responses look valid (zero values), and nothing records which
  members were filled.
- **Compared with the AWS SDK for Rust (smithy-rs):**
  - *Types:* there, a member with a `@default` is a plain, non-`Option` field, and `@addedDefault`
    members are no exception. `build()` fills the default whenever the member is unset, both for
    requests the user builds and for responses (`BuilderGenerator.kt`).
  - *Requests:* the user can't express "unset". Numbers and booleans equal to their default are
    not sent (`SerializerUtil.kt`, `ignoreDefaultsForNumbersAndBools`). Other types (strings,
    enums, lists…) are sent with their default value. `@required`, `@clientOptional`,
    `@addedDefault` and `@input` members, and values inside collections, are always sent.
  - *Overall:* response filling matches smaws (except `@addedDefault`, which Rust fills), and
    Rust sends more defaults than smaws on requests. In both SDKs, a filled default read from a
    response and passed back into a request is sent as an explicit value.
- **Compared with the AWS SDK for Go v2 (smithy-go):**
  - *Types:* nullability mode `CLIENT_ZERO_VALUE_V1_NO_INPUT` "for API stability"
    (`GoPointableIndex.java`). Almost every member, required ones included, is a pointer.
  - *Behaviour:* no error correction (an absent member stays `nil`), defaults are neither filled
    nor sent, and `nil` means not sent. The protocol tests for defaults and error correction are
    skipped (`ProtocolUtils.java`: "We don't populate default values if none are sent by the
    server").
  - *Relative to smaws:* Go is stricter on responses and matches smaws on requests.

## Adding a new SDK

1. Confirm the service model exists:
   `api-models-aws/models/<service-short-name>/service/<version>/<model>.json`
2. Create the SDK directory: `sdks/<service-short-name>/`
3. Generate the `dune` file (from `sdks/`):
   ```sh
   cd sdks && ./service-dune-generate.sh
   ```
   This fills in `service-dune-template` for every service directory that lacks a dune file.
4. Build to generate and promote source files:
   ```sh
   dune build sdks/<service-short-name>/
   ```
5. Register the new library in `sdks/dune` (add `Smaws_Client_<FullName>` to the `libraries` stanza).
6. Add a module alias in `sdks/Smaws_Clients.ml`:
   ```ocaml
   module ServiceName = Smaws_Client_ServiceName
   ```
7. Run `dune build` then `dune fmt` to verify.
8. Refresh the endpoint tests' model list: `dune runtest endpoint_tests` reports a diff on
   `endpoint_tests/dune.inc`; accept it with `dune promote`.

The service's protocol must be implemented before generation will produce working code — check the table above.

---

## Code guidelines

* **Simplify nesting** - avoid nested match statements in favour of Option.* and Result.* combinators with pipes or binding monadic operators (`let (let*) = ...`, `let (let+) = ...`)
- **Naming**: functions and types `snake_case`; type constructors `CamelCase`; modules `Snake_case` (filename `snake_case.ml`, referenced in code as `Snake_case`)
- **No new dependencies** without asking the developer first
- **`base`** is available in `codegen/`, `sdkgen/`, `smaws_parse/`, `smithy_ast/` and must be opened at the top of those libraries and used
* `smaws_lib` must use only the OCaml standard library and its existing dependencies (`mirage-crypto-ec` is there for SigV4a only)
- **Comments**: only when the *why* is non-obvious; never restate what the code already says


