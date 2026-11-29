# smaws

This is an experimental project to generate OCaml bindings for the AWS SDK using
Smithy definitions.

This is a work in progress. Only some services are defined as SDKs,
and the protocol generators may only be able to work on some services
(and their implementations may incomplete or untested).

## Usage
### Installation


You can install directly from opam using:

`opam install smaws-clients`

You can also pin this repository with: `opam pin https://github.com/chris-armstrong/smaws.git` to use the most recent unreleased version.

### Before you start 

* Generated SDK clients in `smaws-clients` perform no I/O themselves: pair them with a backend package such as `smaws-eio` (Eio) or `smaws-lwt` (Lwt).
* You import the client you want from `Smaws_Clients.<ClientName>` (e.g. `Smaws_Clients.DynamoDB`) or directly as `smaws-clients.<service>` (e.g. `Smaws_Client_DynamoDB`).
* Not every AWS service is generated yet — check the `/sdks` directory (169 services currently) and [ROADMAP.md](ROADMAP.md).
* Authentication uses the standard AWS default credential chain (environment variables, web identity / IRSA, `~/.aws/credentials` & `~/.aws/config` profiles including assume-role, SSO and `credential_process`, container endpoint, and EC2 IMDSv2) with caching and automatic renewal.

### Documentation
Please see the [documentation](https://chris-armstrong.github.io/smaws/smaws-clients) for detailed installation and usage instructions.

### Examples

You can find examples in the [examples directory](https://github.com/chris-armstrong/smaws/tree/main/sdks_examples).

## Developing

See the [Developers Guide](DEVELOPERS.md) and [AGENTS.md](AGENTS.md) for contributing to this project.

## Status
### Protocols

Internally, AWS uses a number of serialisation protocols, which differ between services:

| Protocol        | SDK Generation     | Generated Services | Examples                                  |
| ---             | ---                | ---:               | ---                                       |
| AwsJson 1.0     | :white_check_mark: | 51                 | DynamoDB, SQS (`awsQueryCompatible`)      |
| AwsJson 1.1     | :white_check_mark: | 102                | ECS, SSM, SageMaker, Secrets Manager, KMS |
| AwsQuery        | :white_check_mark: | 15                 | IAM, STS, SNS, CloudFormation, RDS        |
| EC2 Query       | :white_check_mark: | 1                  | EC2 (772 operations)                      |
| restJson 1      | :x:                | 0 (252 planned)    | Lambda, EKS, Bedrock Runtime              |
| restXml         | :x:                | 0 (4 planned)      | S3, CloudFront, Route 53                  |

### Services
169 services (about 47% of AWS operations) are generated across `AwsJson 1.0/1.1`, `AwsQuery` and `EC2 Query`, with endpoint resolution compiled from the models' rule sets (6,303 endpoint tests passing), `@default` handling and client error correction, open `Unknown_value` enums and unions, retries/timeouts, paginators, and waiters.

The `AwsQuery`, `EC2 Query`, `AwsJson 1.0` (including `awsQueryCompatible`) and `AwsJson 1.1` protocols are checked against the Smithy conformance suites (`aws.protocoltests.query`, `aws.protocoltests.ec2`, `aws.protocoltests.json10`, `aws.protocoltests.json`): request serialisation, response deserialisation and typed error responses. Only gzip request compression and two tests expecting unset optional members to send `@default` values (omitted by design) are skipped.

See [sdks/Smaws_Clients.ml](sdks/Smaws_Clients.ml) for the full list of generated services, and [ROADMAP.md](ROADMAP.md) for the path to 100% protocol coverage.

## Licence

Copyright (C) Christopher Armstrong 2024

MIT Licence, see [LICENCE.md](LICENCE.md)
