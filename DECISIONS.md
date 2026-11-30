# Decisions to make

Open questions for smaws, gathered while building the `prototype/backends` branch. Each has the
options considered and, where there is one, a recommendation. "Maintainer" means the decision needs
the upstream maintainer's agreement; the others can be settled within the branch. Settled decisions
are recorded in `AGENTS.md` (defaults and error correction), `ROADMAP.md` and
`refactorings/transport_agnostic.md`.

## 1. Upstream and the prototype branch (maintainer)

**1.1 How the branch lands.** `prototype/backends` has many commits, several of them API-breaking
(see 3). Options:
- review and merge it in themed pieces (runtime and backends; credentials and retries; codegen
  features; size reductions), in that order;
- merge it as one.

Recommendation: themed pieces, each with its regeneration commit, so the generated diffs stay
reviewable.

**1.2 Order against the upstream `restxml` branch.** Merge `restxml` first and adapt it to the
transport-agnostic runner, or land this branch first and adapt `restxml`. Its
`RestXml.request_with_metadata` already has the runner's shape, so either way is cheap.

**1.3 restJson1 next?** It covers 252 services and about half of all operations (Lambda, EKS, Bedrock
Runtime...), and shares the HTTP-binding layer with restXml. Recommendation: yes, after 1.2, with the
`aws.protocoltests.restjson` suite as the acceptance test.

## 2. Public API and packages (maintainer)

**2.1 How operations are called.** Today both `GetItem.request ctx input` (direct style, Eio) and
`Smaws_lwt.request ctx GetItem.operation input` (any backend) work. Options:
- keep both (current state);
- keep only the backend form, `Smaws_eio.call ctx DynamoDB.GetItem.operation input`;
- keep both for a deprecation period, then only the backend form.

**2.2 Backend packages.** The prototype splits `smaws-lib` (no I/O), `smaws-eio` and `smaws-lwt`.
To confirm, including the rename for existing users of the Eio client in `smaws-lib`. Open: an
Async backend (same pattern as Lwt), and whether Lwt leaves "prototype" status.

**2.3 OCaml version.** The core needs no effects and could support OCaml 4.14, where many Lwt and
Async users are; every package requires 5.0 today.

## 3. Breaking changes to confirm (maintainer)

All made on the branch, each for a reason given in its commit:
- **Open enums and unions:** every enum, intEnum and union has an `Unknown_value` constructor, so
  exhaustive matches need a new case (`0aecde85`).
- **Credentials moved out of `Config`:** `Config.make` no longer takes `~resolveAuth`; contexts
  take `~credentials` and default to the full credential chain (Eio contexts used environment
  variables only); `Sign.sign_request_v4` requires `~credentials` (`8aec5484`).
- **Error types:** each service has an `Errors` module, each operation a closed `errors` type;
  signatures use `[> errors]` (`6b513670`).
- **Generated module layout:** no `types.mli`; the top-level `.mli` includes `Builders` and
  `Operations`; serializers only exist in the direction an operation uses (`8713123d`,
  `2616f2e1`). Code that called an output's serializer or an input's deserializer breaks.
- **Waiters and paginators** add `Waiters`, `paginator`, `pages` and `items` to the generated
  modules (additions only).

## 4. Packaging and distribution (maintainer, and opam-repository)

Measured on the 169 services generated today (727 MB installed, `.cmt`/`.cmti` included); restJson1
and restXml would add about 250 more.

**4.1 How the generated SDKs are split.** Options:
- one package for everything (today): installing it compiles every service;
- one package per service, as the Rust, Go and JavaScript SDKs do: about 170 packages today, 420
  later, which is too many for opam-repository's reviewed pull requests;
- **a package for each widely used or large service** (rule: widely used, or at least 10 MB
  installed: about 23 today, e.g. DynamoDB, SQS, SNS, STS, IAM, EC2, SSM, KMS, ECS, CloudWatch,
  SageMaker, Glue, RDS; later S3, Lambda, Bedrock Runtime, Route 53), **and for the rest** either:
  - a few alphabetical groups of similar size (five groups of 80–120 MB today: a–c, d–f, g–m,
    n–r, s–w; boundaries chosen again once restJson1 lands, fixed after that), or
  - no package: users generate the services they need in their own dune project.

Recommendation: per-service packages for the ~23, and on-demand generation for the rest; groups
only if users ask for installable packages of the long tail.

**4.2 Which services are "widely used".** The list above is a judgement; usage data (e.g. from the
other SDKs' download counts) would make it less arbitrary.

**4.3 Versioning and releases.** Options:
- lockstep: every package released together, rarely (as Jane Street does with ~150 packages);
- independent versions bumped only when a service's model or the generator changes (the Rust SDK's
  scheme, automated by its `publisher` tool; crates.io needs no review per release).

Recommendation: lockstep and infrequent for opam-repository. If every service is ever published,
do it from a separate opam repository with Rust-style automation.

**4.4 On-demand generation, if chosen.** Needs:
- the generator installable on its own (`smaws-gen`), without the `ocamlformat` dependency of the
  promoted SDK rules;
- the model files: a data-only package (160 MB for all models, 1.2 MB for DynamoDB) or a download
  from AWS's repository;
- a documented dune rule.

**4.5 Package names.** `smaws-client-dynamodb` (one package per service) versus today's sub-library
`smaws-clients.dynamodb`.

## 5. Further size reductions (optional)

Installed size went from 1.4 GB to 727 MB. What remains is mostly compiled code: about 230 MB native,
110 MB bytecode, 280 MB `.cmt`/`.cmti`. Going further means changing what serializers and
deserializers compile to (e.g. interpreting shape descriptions at run time instead of generating code
per shape), which trades run-time speed and directness for size. Recommendation: not before
packaging (4) is decided, since per-service packages make the total matter less.

## 6. Runtime features

**6.1 IMDSv1 fallback.** Only IMDSv2 is used. The other SDKs fall back to IMDSv1 unless disabled;
falling back is less secure. Recommendation: no fallback unless users ask.

**6.2 Remaining `~/.aws/config` settings** (endpoint URLs, `sso_session` settings beyond region and
start URL, ...): which ones, in what order.

**6.3 Concurrent credential refreshes in direct style (Eio).** Resolved: `Smaws_eio.context`
serialises default credential checks/refreshes with an `Eio.Mutex` so concurrent fibres share one
refresh (matching the promise-based Lwt backend).

**6.4 Waiters:**
- deprecated waiters are generated with a note in their docs; they could also get
  `[@@ocaml.deprecated]`;
- `inputOutput` matchers are not supported (no AWS model uses them; generation fails if one
  appears).

**6.5 Streaming, flexible checksums, request compression, presigned URLs.** Mostly needed for S3:
after restXml.

## 7. Verification (user)

Everything on the branch is tested offline only. A live run should cover:
- the credential chain (profiles, SSO, assume-role; container and instance metadata on AWS
  compute);
- retries and timeouts over real connections;
- a waiter (e.g. `CreateTable` then `wait_until_table_exists`);
- EC2 responses (the namespace on the response root element);
- the smoke tests: `dune exec smoke_tests/run_smoke.exe` (Eio and `--backend lwt`).

Also: whether the opt-in smoke tests should run in CI with dedicated credentials.

## 8. Small fixes, no decision needed

- AutoScaling's service documentation links to `{!Types.type-include_instances}`, which odoc can't
  resolve from the top-level module (the only `dune build @doc` warning).
- `dune build @doc` only prints a warning when it rebuilds the file concerned: a clean docs build is
  needed to be sure there are none.
