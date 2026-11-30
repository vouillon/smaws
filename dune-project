(lang dune 3.15)

(using directory-targets 0.1)

(name smaws)

(generate_opam_files true)

(package
 (name smaws-gen)
 (allow_empty)
 (synopsis "Generate AWS API bindings")
 (description "Generate API bindings for AWS")
 (authors "Chris Armstrong")
 (maintainers "Chris Armstrong <oss@chrisarmstrong.dev>")
 (homepage https://github.com/chris-armstrong/smaws)
 (bug_reports https://github.com/chris-armstrong/smaws/issues)
 (source
  (github chris-armstrong/smaws))
 (license MIT)
 (depends
  (ocaml
   (>= "5.0"))
  (yojson
   (>= "2.0.0"))
  containers
  (fmt
   (>= "0.9.0"))
  base
  (base64
   (>= "3.4.0"))
  (digestif
   (>= "1.1.4"))
  (ppx_deriving
   (>= "5.0"))
  ocamlgraph
  (markup
   (>= "1.0.3"))
  (uri
   (>= "4.2.0"))
  re
  (logs
   (>= "0.7.0"))
  ppx_compare
  (ppxlib
   (>= "0.36.0"))
  (alcotest :with-test)
  (eio_main :with-dev-setup)
  (odoc :with-doc)))

(package
 (name smaws-lib)
 (allow_empty)
 (synopsis "Support library for AWS SDKs generated from Smithy definitions")
 (description
  "Support library for AWS SDKs generated from Smithy definitions")
 (authors "Chris Armstrong")
 (maintainers "Chris Armstrong <oss@chrisarmstrong.dev>")
 (homepage https://github.com/chris-armstrong/smaws)
 (bug_reports https://github.com/chris-armstrong/smaws/issues)
 (documentation https://chris-armstrong.github.io/smaws/smaws-lib)
 (source
  (github chris-armstrong/smaws))
 (license MIT)
 (depends
  (ocaml
   (>= "5.0"))
  (yojson
   (>= "2.0.0"))
  (fmt
   (>= "0.9.0"))
  (xmlm
   (>= "1.4.0"))
  (base64
   (>= "3.4.0"))
  (digestif
   (>= "1.1.4"))
  (mirage-crypto-ec
   (>= "2.4.0"))
  zarith
  uuidm
  (uri
   (>= "4.2.0"))
  (logs
   (>= "0.7.0"))
  (ptime
   (>= "1.2.0"))
  (ppx_deriving
   (>= "5.0"))
  (alcotest :with-test)
  (eio_main :with-dev-setup)
  (odoc :with-doc)))

(package
 (name smaws-clients)
 (allow_empty)
 (synopsis "Amazon Web Services SDK clients")
 (description
  "This is a generated set of AWS SDK clients. They perform no I/O themselves: run them with a backend such as smaws-eio or smaws-lwt.")
 (authors "Chris Armstrong")
 (maintainers "Chris Armstrong <oss@chrisarmstrong.dev>")
 (homepage https://github.com/chris-armstrong/smaws)
 (bug_reports https://github.com/chris-armstrong/smaws/issues)
 (documentation https://chris-armstrong.github.io/smaws/smaws-clients)
 (source
  (github chris-armstrong/smaws))
 (license MIT)
 (depends
  (ocaml
   (>= "5.0"))
  smaws-lib
  ;; ocamlformat is required to build the generated sdks in development
  ;; (the codegen action runs `ocamlformat -i` on its targets) and to run
  ;; `dune build @fmt`. Pinned to match .ocamlformat's `version`.
  (ocamlformat (and (= "0.29.0") :with-dev-setup))
  (alcotest :with-test)
  (odoc :with-doc)))

(package
 (name smaws-lwt)
 (allow_empty)
 (synopsis "Run smaws AWS SDK operations with Lwt (cohttp-lwt-unix)")
 (description
  "An Lwt backend for the smaws AWS SDK: HTTP over cohttp-lwt-unix, credential providers and the operation runner.")
 (authors "Chris Armstrong")
 (maintainers "Chris Armstrong <oss@chrisarmstrong.dev>")
 (homepage https://github.com/chris-armstrong/smaws)
 (bug_reports https://github.com/chris-armstrong/smaws/issues)
 (source
  (github chris-armstrong/smaws))
 (license MIT)
 (depends
  (ocaml
   (>= "5.0"))
  smaws-lib
  (lwt
   (>= "5.6"))
  (cohttp
   (>= "6.0"))
  (cohttp-lwt
   (>= "6.0"))
  (cohttp-lwt-unix
   (>= "6.0"))
  (uri
   (>= "4.2.0"))
  (smaws-clients :with-test)
  (alcotest :with-test)
  (odoc :with-doc)))

(package
 (name smaws-eio)
 (allow_empty)
 (synopsis "Run smaws AWS SDK operations with Eio")
 (description
  "The Eio backend for the smaws AWS SDK: an HTTP/1.1 client over httpun-eio with TLS and connection pooling.")
 (authors "Chris Armstrong")
 (maintainers "Chris Armstrong <oss@chrisarmstrong.dev>")
 (homepage https://github.com/chris-armstrong/smaws)
 (bug_reports https://github.com/chris-armstrong/smaws/issues)
 (source
  (github chris-armstrong/smaws))
 (license MIT)
 (depends
  (ocaml
   (>= "5.0"))
  smaws-lib
  eio
  (eio-ssl
   (>= "0.3.0"))
  ssl
  bigstringaf
  mtime
  (logs
   (>= "0.7.0"))
  (fmt
   (>= "0.9.0"))
  (uri
   (>= "4.2.0"))
  (httpun
   (>= "0.2.0"))
  (httpun-eio
   (>= "0.2.0"))
  (alcotest :with-test)
  (eio_main :with-test)
  (odoc :with-doc)))
