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

- **Retries and timeouts:** standard and adaptive retry modes, throttling and transient error
  classification. These live in the transport-agnostic runner.
- **Credentials:** the full provider chain (environment, shared files, SSO, assume-role, web
  identity, ECS/EC2 instance metadata, process) and shared `~/.aws/config` settings.
- **Streaming:** request and response bodies that aren't fully held in memory, and event streams.
- **Paginators and waiters**, generated from the `paginated` and `waitable` traits.
- **Payload features:** flexible checksums, request compression, presigned URLs.

## Phase 3: scale and API stability (towards 1.0)

- **Packaging:** per-service packages or libraries; 425 services can't ship as one package, and
  CI must only rebuild what changed.
- **Forward compatibility:** unknown variants for enums and unions. This is API-breaking, so it
  must land before 1.0.
- **Testing:** an opt-in live integration suite (`sdks_examples/live_smoke_test.ml` is the
  start), and every conformance suite green with justified skips only.
