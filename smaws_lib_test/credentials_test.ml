open Smaws_Lib

(* A scripted transport: each request is answered by [respond] and recorded. *)
let requests : Operation.request list ref = ref []
let respond : (Operation.request -> Operation.response) ref = ref (fun _ -> assert false)

module Scripted = struct
  type t = unit

  let sleep () _ = ()

  let send () request =
    requests := request :: !requests;
    Ok (!respond request)
end

module Run = Runner.Make (Direct.Identity) (Scripted)

let ok body : Operation.response = { status = 200; headers = []; body }
let status code : Operation.response = { status = code; headers = []; body = "" }
let env bindings name = List.assoc_opt name bindings
let reset () = requests := []

let document ?(expiration = "2030-01-01T00:00:00Z") () =
  Printf.sprintf
    {|{"Code":"Success","AccessKeyId":"ASIA","SecretAccessKey":"secret","Token":"token","Expiration":"%s","AccountId":"123456789012"}|}
    expiration

let mentions message sub =
  let n = String.length sub in
  let rec loop i =
    i + n <= String.length message && (String.sub message i n = sub || loop (i + 1))
  in
  loop 0

let expect_ok = function
  | Ok (c : Auth.t) -> c
  | Error message -> Alcotest.failf "expected credentials, got %s" message

let expect_error ~contains = function
  | Ok _ -> Alcotest.fail "expected an error"
  | Error message ->
      if not (mentions message contains) then
        Alcotest.failf "error %S does not mention %S" message contains

let parses_documents () =
  let c = expect_ok (Credentials.of_json (document ())) in
  Alcotest.(check (option string)) "token" (Some "token") c.session_token;
  Alcotest.(check (option string)) "account" (Some "123456789012") c.account_id;
  Alcotest.(check (option (float 0.))) "expiration" (Some 1893456000.) c.expiration;
  let proc =
    expect_ok
      (Credentials.of_json
         {|{"Version":1,"AccessKeyId":"ASIA","SecretAccessKey":"secret","SessionToken":"proc-tok=="}|})
  in
  Alcotest.(check (option string)) "SessionToken" (Some "proc-tok==") proc.session_token;
  expect_error ~contains:"without keys" (Credentials.of_json {|{"Code":"Failure","Message":"no"}|})

let ini_parsing () =
  let lines =
    String.split_on_char '\n'
      {|# leading comment
; semicolon comment
[default] # trailing comment
aws_access_key_id = AKIAEXAMPLE
aws_secret_access_key = sec/ret+with=padding==
aws_session_token = IQoJb3JpZ2lu==
credential_process = /usr/bin/tool --profile=dev --flag=a=b # keep hash in value
s3 =
  addressing_style = path
  max_concurrent_requests = 20
region = us-east-1
region = eu-west-1
|}
    |> List.to_seq
  in
  let sections = Ini.parse_lines lines in
  let values = List.assoc "default" sections in
  Alcotest.(check (option string))
    "secret with ==" (Some "sec/ret+with=padding==")
    (List.assoc_opt "aws_secret_access_key" values);
  Alcotest.(check (option string))
    "session token with ==" (Some "IQoJb3JpZ2lu==")
    (List.assoc_opt "aws_session_token" values);
  Alcotest.(check (option string))
    "credential_process with = and #"
    (Some "/usr/bin/tool --profile=dev --flag=a=b # keep hash in value")
    (List.assoc_opt "credential_process" values);
  Alcotest.(check (option string))
    "last duplicate key wins" (Some "eu-west-1") (List.assoc_opt "region" values)

let environment () =
  let getenv = env [ ("AWS_ACCESS_KEY_ID", "AKID"); ("AWS_SECRET_ACCESS_KEY", "s") ] in
  Alcotest.(check string)
    "key" "AKID" (expect_ok (Credentials.environment ~getenv ())).access_key_id;
  expect_error ~contains:"not set" (Credentials.environment ~getenv:(env []) ())

let with_files ~credentials ~config f =
  let write contents =
    let path = Filename.temp_file "smaws" ".ini" in
    Out_channel.with_open_text path (fun oc -> output_string oc contents);
    path
  in
  let credentials = write credentials and config = write config in
  Fun.protect
    ~finally:(fun () ->
      Sys.remove credentials;
      Sys.remove config)
    (fun () ->
      f (fun extra ->
          env ([ ("AWS_SHARED_CREDENTIALS_FILE", credentials); ("AWS_CONFIG_FILE", config) ] @ extra)))

let shared_files () =
  with_files ~credentials:"[default]\naws_access_key_id = DEFAULT\naws_secret_access_key = s\n"
    ~config:
      "[profile dev]\n\
       aws_access_key_id = DEV\n\
       aws_secret_access_key = s\n\
       [profile role]\n\
       role_arn = arn:aws:iam::1:role/r\n\
       source_profile = default\n" (fun getenv ->
      let resolve extra = Credentials.shared_files ~getenv:(getenv extra) () in
      Alcotest.(check string) "default" "DEFAULT" (expect_ok (resolve [])).access_key_id;
      Alcotest.(check string)
        "AWS_PROFILE, from the config file" "DEV"
        (expect_ok (resolve [ ("AWS_PROFILE", "dev") ])).access_key_id;
      expect_error ~contains:"role_arn" (resolve [ ("AWS_PROFILE", "role") ]);
      expect_error ~contains:"not found" (resolve [ ("AWS_PROFILE", "missing") ]))

let header name (request : Operation.request) = List.assoc_opt name request.headers

let container_relative () =
  reset ();
  (respond := fun _ -> ok (document ()));
  let getenv = env [ ("AWS_CONTAINER_CREDENTIALS_RELATIVE_URI", "/v2/credentials/abc") ] in
  ignore (expect_ok (Run.container ~getenv () ()));
  let request = List.hd !requests in
  Alcotest.(check string)
    "uri" "http://169.254.170.2/v2/credentials/abc" (Uri.to_string request.uri);
  Alcotest.(check (option string)) "no token" None (header "Authorization" request)

let container_full_with_token_file () =
  reset ();
  (respond := fun _ -> ok (document ()));
  let token_file = Filename.temp_file "smaws" ".token" in
  Out_channel.with_open_text token_file (fun oc -> output_string oc "pod-token\n");
  let getenv =
    env
      [
        ("AWS_CONTAINER_CREDENTIALS_FULL_URI", "http://169.254.170.23/v1/credentials");
        ("AWS_CONTAINER_AUTHORIZATION_TOKEN_FILE", token_file);
      ]
  in
  ignore (expect_ok (Run.container ~getenv () ()));
  Sys.remove token_file;
  Alcotest.(check (option string))
    "token from file" (Some "pod-token")
    (header "Authorization" (List.hd !requests))

let container_rejects_hosts () =
  reset ();
  let getenv = env [ ("AWS_CONTAINER_CREDENTIALS_FULL_URI", "http://example.com/creds") ] in
  expect_error ~contains:"not an allowed" (Run.container ~getenv () ());
  Alcotest.(check int) "nothing sent" 0 (List.length !requests);
  List.iter
    (fun bad_rel ->
      let getenv = env [ ("AWS_CONTAINER_CREDENTIALS_RELATIVE_URI", bad_rel) ] in
      expect_error ~contains:"not a valid" (Run.container ~getenv () ()))
    [ "@attacker.com/x"; ".attacker.com/x"; "v2/credentials" ];
  Alcotest.(check int) "no SSRF sent" 0 (List.length !requests)

let container_host_check () =
  let allowed u = Credentials.allowed_container_host (Uri.of_string u) in
  List.iter
    (fun u -> Alcotest.(check bool) u true (allowed u))
    [
      "http://169.254.170.2/v2/credentials";
      "http://169.254.170.23/v1/credentials";
      "http://127.0.0.1:8080/creds";
      "http://127.1.2.3/creds";
      "http://localhost/creds";
      "http://LOCALHOST/creds";
      "HTTP://localhost/creds";
      "http://[::1]/creds";
      "http://[fd00:ec2::23]/creds";
      "https://example.com/creds";
      "HTTPS://example.com/creds";
    ];
  List.iter
    (fun u -> Alcotest.(check bool) u false (allowed u))
    [
      "http://127.evil.example/creds";
      "http://127.0.0.256/creds";
      "http://128.0.0.1/creds";
      "http://example.com/creds";
      "ftp://127.0.0.1/creds";
    ];
  expect_error ~contains:"not a valid"
    (Run.container
       ~getenv:
         (env
            [
              ( "AWS_CONTAINER_CREDENTIALS_FULL_URI",
                "http://127.9999999999999999999999999.0.1/creds" );
            ])
       () ())

let instance_metadata () =
  reset ();
  (respond :=
     fun request ->
       match (request.method_, Uri.path request.uri) with
       | `PUT, "/latest/api/token" -> ok "imds-token"
       | `GET, "/latest/meta-data/iam/security-credentials/" -> ok "my-role\n"
       | `GET, "/latest/meta-data/iam/security-credentials/my-role" -> ok (document ())
       | _ -> status 404);
  let c = expect_ok (Run.instance_metadata ~getenv:(env []) () ()) in
  Alcotest.(check string) "key" "ASIA" c.access_key_id;
  let sent = List.rev !requests in
  Alcotest.(check int) "three requests" 3 (List.length sent);
  Alcotest.(check (option string))
    "token ttl" (Some "21600")
    (header "x-aws-ec2-metadata-token-ttl-seconds" (List.nth sent 0));
  List.iter
    (fun request ->
      Alcotest.(check (option string))
        "session token" (Some "imds-token")
        (header "x-aws-ec2-metadata-token" request))
    (List.tl sent);
  expect_error ~contains:"disabled"
    (Run.instance_metadata ~getenv:(env [ ("AWS_EC2_METADATA_DISABLED", "true") ]) () ());
  expect_error ~contains:"not a valid"
    (Run.instance_metadata
       ~getenv:
         (env [ ("AWS_EC2_METADATA_SERVICE_ENDPOINT", "http://127.9999999999999999999999999.0.1") ])
       () ())

let chain_order () =
  let source name result calls =
    ( name,
      fun () ->
        incr calls;
        result )
  in
  let first = ref 0 and second = ref 0 and third = ref 0 in
  let c =
    expect_ok
      (Run.chain
         [
           source "a" (Error "no") first;
           source "b" (Credentials.of_json (document ())) second;
           source "c" (Error "unused") third;
         ]
         ())
  in
  Alcotest.(check string) "second source" "ASIA" c.access_key_id;
  Alcotest.(check (list int)) "calls" [ 1; 1; 0 ] [ !first; !second; !third ];
  expect_error ~contains:"a: no; b: nope"
    (Run.chain [ source "a" (Error "no") (ref 0); source "b" (Error "nope") (ref 0) ] ())

let renewal () =
  let clock = ref 0. and fetches = ref 0 and fail = ref false in
  let provider () =
    incr fetches;
    if !fail then Error "source down"
    else
      Ok
        (Auth.make ~expiration:1000. ~access_key_id:(string_of_int !fetches) ~secret_access_key:"s"
           ())
  in
  let cached = Run.cached ~refresh_before:300. ~now:(fun () -> !clock) provider in
  let key () = (expect_ok (cached ())).access_key_id in
  Alcotest.(check string) "first fetch" "1" (key ());
  clock := 600.;
  Alcotest.(check string) "still cached" "1" (key ());
  clock := 750.;
  Alcotest.(check string) "refreshed before expiry" "2" (key ());
  fail := true;
  clock := 800.;
  Alcotest.(check string) "kept while the source is down" "2" (key ());
  clock := 805.;
  Alcotest.(check string) "cooldown avoids hammering failing source" "2" (key ());
  Alcotest.(check int) "fetches during cooldown" 3 !fetches;
  clock := 1000.;
  expect_error ~contains:"source down" (cached ());
  Alcotest.(check int) "fetches" 4 !fetches

(* The default chain sends the container and instance metadata requests over the [metadata]
   transport (short timeouts), and everything else over the main one. *)
let used : string list ref = ref []

module Named = struct
  type t = string

  let sleep _ _ = ()

  let send name request =
    used := name :: !used;
    Scripted.send () request
end

module Run_named = Runner.Make (Direct.Identity) (Named)

let metadata_transport () =
  reset ();
  used := [];
  (respond := fun _ -> ok (document ()));
  (* No shared files, so that the developer's own are never read. *)
  let getenv =
    env
      [
        ("AWS_CONTAINER_CREDENTIALS_RELATIVE_URI", "/creds");
        ("AWS_CONFIG_FILE", "/nonexistent/config");
        ("AWS_SHARED_CREDENTIALS_FILE", "/nonexistent/credentials");
        ("HOME", "/nonexistent");
      ]
  in
  let config = Config.make ~resolveRegion:(fun () -> "eu-west-1") () in
  ignore
    (expect_ok
       (Run_named.default ~getenv ~config ~now:(fun () -> 0.) ~metadata:"metadata" "main" ()));
  Alcotest.(check (list string))
    "container endpoint over the metadata transport" [ "metadata" ] !used

let () =
  Alcotest.run "Credentials"
    [
      ( "sources",
        [
          Alcotest.test_case "documents" `Quick parses_documents;
          Alcotest.test_case "ini parsing" `Quick ini_parsing;
          Alcotest.test_case "environment (Lambda)" `Quick environment;
          Alcotest.test_case "shared files" `Quick shared_files;
          Alcotest.test_case "container, relative uri" `Quick container_relative;
          Alcotest.test_case "container, full uri and token file" `Quick
            container_full_with_token_file;
          Alcotest.test_case "container, rejected host" `Quick container_rejects_hosts;
          Alcotest.test_case "container, allowed hosts" `Quick container_host_check;
          Alcotest.test_case "instance metadata (IMDSv2)" `Quick instance_metadata;
        ] );
      ( "composition",
        [
          Alcotest.test_case "chain" `Quick chain_order;
          Alcotest.test_case "renewal" `Quick renewal;
          Alcotest.test_case "metadata transport" `Quick metadata_transport;
        ] );
    ]
