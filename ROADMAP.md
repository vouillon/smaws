# Roadmap: a comprehensive AWS SDK for OCaml

Goal: every AWS service, usable from any OCaml concurrency library, with the runtime features
production code expects. `TODO.md` predates this roadmap; this file is the current plan.

## Where we are

Coverage of the models in `api-models-aws` (425 services, 18,755 operations):

| Protocol | Services | Generated | Operations | Examples |
|----------|---------:|----------:|-----------:|----------|
| restJson1 | 252 | 0 | 9,528 | Lambda, EKS, Bedrock Runtime |
| awsJson 1.1 | 102 | 102 | 5,393 | ECS, SSM, SageMaker, Secrets Manager |
| awsJson 1.0 | 51 | 51 | 1,501 | DynamoDB, SQS |
| awsQuery | 15 | 15 | 1,114 | IAM, STS, SNS |
| restXml | 4 | 0 (upstream `restxml` branch) | 447 | S3, CloudFront, Route 53, S3 Control |
| ec2Query | 1 | 0 | 772 | EC2 |

That is 168 services and about 43% of operations. The models also use runtime features smaws
lacks:

- 3,594 paginated operations;
- waiters in 69 services;
- 61 streaming shapes;
- 33 operations with flexible checksums.

What the generated SDKs already have:

- SigV4 and SigV4a signing;
- endpoint resolution compiled from the models' rule sets (all 6,303 endpoint tests pass);
- the awsJson 1.0, awsJson 1.1 and awsQuery conformance suites;
- `@default` handling and client error correction (see AGENTS.md);
- odoc documentation with cross-references.

## Phase 0: architecture

- **Transport-agnostic runtime** (decided): generated code performs no I/O, and Eio, Lwt and
  Async (or a blocking client) plug in through small backends. Design:
  `refactorings/transport_agnostic.md`. Done first, because restJson1 more than doubles the
  generated code that would otherwise need migrating.
- Agree on the plan with the upstream maintainer, including ordering against the `restxml`
  branch.

## Phase 1: protocol coverage, to 100% of services

1. **restJson1**: 252 services and about half of all operations. It shares the HTTP-binding
   layer (labels, query, headers, payload, status code) with restXml. Acceptance: the
   `aws.protocoltests.restjson` suite.
2. **restXml**: merge the upstream branch, then the S3 specifics: virtual-host and path-style
   addressing, aws-chunked streaming signatures, checksums, S3 Express auth, multi-region access
   points (SigV4a).
3. **ec2Query**: EC2 alone, 772 operations; a close variant of awsQuery.

## Phase 2: runtime features

- **Retries and timeouts** (done, prototype branch): standard and adaptive retry modes in the
  runner (both backends), with full-jitter backoff, the retry quota, throttling and transient
  classification plus the models' `@retryable` errors, `max_attempts` / `retry_mode` from the
  environment or profile, and per-request timeouts in both backends.
- **Credentials: every standard source, with renewal.**
  - *Done (prototype branch):* the full default chain: environment, web identity, profiles
    (assume-role with source_profile chains, credential_source, external_id and MFA; SSO with
    token refresh; credential_process; static keys), container endpoint, EC2 IMDSv2. Credentials
    are cached and renewed before expiry, and concurrent refreshes are shared (promise-based
    backends). The region resolves from `AWS_REGION`, then `AWS_DEFAULT_REGION`, then the profile.
  - *Remaining:* IMDSv1 fallback, the other `~/.aws/config` settings, and live verification
    against AWS.

  Target, as the other AWS SDKs do:
  - **Default provider chain**, in the standard order:
    1. environment;
    2. web identity;
    3. shared config and credentials files;
    4. container endpoint;
    5. EC2 instance metadata.
  - **Shared files:** profiles in `~/.aws/config` as well as `~/.aws/credentials`; `role_arn` with
    `source_profile` / `credential_source`; `credential_process`; SSO (`sso_session`, cached
    tokens, token refresh); `AWS_CONFIG_FILE` / `AWS_SHARED_CREDENTIALS_FILE`.
  - **STS-based:** assume-role (MFA, session name, duration, external id) and
    `AssumeRoleWithWebIdentity` (`AWS_WEB_IDENTITY_TOKEN_FILE` + `AWS_ROLE_ARN`: EKS IRSA, other
    OIDC).
  - **Compute environments:**
    - **AWS Lambda:** the runtime injects environment credentials, which already work (session
      token included). Lambda SnapStart and other container-style setups use the container
      endpoint.
    - **ECS, Fargate and EKS Pod Identity:** the container endpoint
      (`AWS_CONTAINER_CREDENTIALS_RELATIVE_URI`, or `…_FULL_URI` with
      `AWS_CONTAINER_AUTHORIZATION_TOKEN[_FILE]`).
    - **EC2:** IMDSv2 (session token, then the role's credentials, falling back to IMDSv1 only if
      allowed).
  - **Renewal:** credentials carry an expiry. The runner caches them and refreshes them shortly
    before they expire, with jitter, with a single refresh in flight even under concurrency. If
    the source is briefly unavailable, it keeps the current credentials until they expire.
  - **Design constraint:** providers that need HTTP (container, IMDS, STS, SSO) are written once
    over the transport-agnostic runner, so every backend gets them. That is why they come after
    Phase 0.
- **Streaming:** request and response bodies that aren't fully held in memory, and event streams.
- **Paginators and waiters**, generated from the `paginated` and `waitable` traits.
- **Payload features:** flexible checksums, request compression, presigned URLs.

## Phase 3: scale and API stability (towards 1.0)

- **Packaging:** per-service packages or libraries; 425 services can't ship as one package, and
  CI must only rebuild what changed.
- **Forward compatibility:** unknown variants for enums and unions. This is API-breaking, so it
  must land before 1.0.
- **Testing:** an opt-in live suite generated from the models' `smithy.test#smokeTests` (done:
  108 cases in 70 services, runnable with Eio or Lwt via `smoke_tests/run_smoke.exe`), and every
  conformance suite green with justified skips only.
