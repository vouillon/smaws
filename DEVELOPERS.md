# Developers Guide

This is a guide for those working on this repository - see 
the README and reference documentation for how to use consume
its libraries and SDKs in your own code.

## Base Libraries

The generated SDKs (`smaws-clients`) and core runtime (`smaws-lib`) perform no I/O themselves.
Concurrency-specific HTTP backends live in separate packages:

- `smaws-eio` uses [eio](https://github.com/ocaml-multicore/eio) and [httpun](https://github.com/anmonteiro/httpun) with TLS (`eio-ssl`) and connection pooling.
- `smaws-lwt` uses [lwt](https://github.com/ocsigen/lwt) and `cohttp-lwt-unix`.

Jane Street [Base](https://opensource.janestreet.com/base/) is used in the parsers and code generators, while
`smaws_lib` uses only the OCaml standard library and minimal external dependencies.

## Repository layout

```
api-models-aws/          # git submodule containing the Smithy definitions for AWS services
bin/                     # SDK generator binaries
codegen/                 # code generation primitives
codegen_test/            # codegen unit tests
endpoint_tests/          # endpoint rule-set tests for all generated SDKs
model_tests/             # Smithy protocol conformance tests
sdks/                    # generated service SDK libraries
sdks_examples/           # SDK usage examples
sdkgen/                  # SDK generator orchestrator
smithy_ast/              # AST for Smithy
smaws_eio/               # Eio HTTP/TLS backend (smaws-eio)
smaws_lib/               # shared transport-agnostic runtime library (smaws-lib)
smaws_lib_test/          # runtime library unit tests
smaws_lwt/               # Lwt backend (smaws-lwt)
smaws_parse/             # parsing utilities (HTML, JSON, Smithy)
smoke_tests/             # opt-in live smoke tests generated from smithy.test#smokeTests
```

## How it works

1. Smithy Definitions are leveraged from the AWS JS SDK. For each AWS
   service, they specify things like which protocol it uses, service endpoints,
   action names, etc.
2. Given the Smithy definition for a service, `/bin/AwsGenerator.exe` can
   generate:
      - type definitions (`types`)
      - serialisers (`serialisers`)
      - deserialisers (`deserialisers`)
      - operations (`operations`)
      - structure type construction helpers (`builders`)
      - module type definition (`module`)
3. The generated files are wrapped up as a OCaml Library, built with dune

### Generation Pipeline

![Generation pipeline for SDKs](doc/pipeline.png)

### Smithy Definitions

```
service
  - operation 1
      - request type
      - response type
  - operation 2
      - request type
      - response type
  - type 1
  - type 2
  - type 3
```
Smithy Definitions are a JSON file with various types in them. The
*root* type is the `service` type, which specifies the protocol for the
service and its available operations.

Each operation specifies a name, a request type, response type and
possible exception types it may generate.

Also in the Smithy definition is the various simple (boolean, strings, integers, etc.)and complex
types (structures, maps, lists, unions) that are referenced by the operations,
including the request and response types (which are always structure types).

Much of the protocol specification occurs in **traits**, which are tags that
are attached to a type, service or operation definition. The available traits
depends on the underlying protocol used by the service.

## Service Protocols

AWS defines a handful service protocols which may be used to implement
client-server communications with one of their services over HTTP:

* AWS JSON 1.0
* AWS JSON 1.1
* AWS restXml
* AWS query
* AWS restJson 1
* AWS EC2 query

`AwsJson 1.0`, `AwsJson 1.1`, `AwsQuery` and `EC2 Query` are implemented and generate 169 services
passing the Smithy protocol conformance suites. `restJson 1` (~252 services) and `restXml` (S3,
CloudFront, Route 53, S3 Control) are next on the [roadmap](ROADMAP.md). See [AGENTS.md](AGENTS.md)
for build, test and SDK generation commands.




