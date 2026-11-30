open Smaws_Lib

(* Credential sources that call AWS (STS, SSO), against a scripted transport. Files live in a
   temporary HOME; nothing reads the real ~/.aws. *)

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
let now () = 1_700_000_000.
let config = Config.make ~resolveRegion:(fun () -> "eu-west-1") ()

let sts_reply ?(key = "ASIASTS") action =
  ok
    (Printf.sprintf
       {|<%sResponse xmlns="https://sts.amazonaws.com/doc/2011-06-15/"><%sResult><Credentials><AccessKeyId>%s</AccessKeyId><SecretAccessKey>s</SecretAccessKey><SessionToken>t</SessionToken><Expiration>2030-01-01T00:00:00Z</Expiration></Credentials></%sResult><ResponseMetadata><RequestId>r</RequestId></ResponseMetadata></%sResponse>|}
       action action key action action)

let mentions haystack needle =
  let n = String.length needle in
  let rec loop i =
    i + n <= String.length haystack && (String.sub haystack i n = needle || loop (i + 1))
  in
  loop 0

let body (request : Operation.request) = Operation.payload request.body
let header name (request : Operation.request) = List.assoc_opt name request.headers

let expect_ok = function
  | Ok (c : Auth.t) -> c
  | Error message -> Alcotest.failf "expected credentials, got: %s" message

let expect_error ~contains = function
  | Ok _ -> Alcotest.fail "expected an error"
  | Error message ->
      if not (mentions message contains) then
        Alcotest.failf "error %S does not mention %S" message contains

(* A temporary HOME with ~/.aws/config holding [config], and a getenv over it. *)
let with_home ?(env = []) ~config:contents f =
  let home = Filename.temp_dir "smaws" "home" in
  let aws = Filename.concat home ".aws" in
  Sys.mkdir aws 0o700;
  Out_channel.with_open_text (Filename.concat aws "config") (fun oc -> output_string oc contents);
  let getenv name = match name with "HOME" -> Some home | _ -> List.assoc_opt name env in
  f ~home ~getenv

let web_identity () =
  requests := [];
  (respond := fun _ -> sts_reply "AssumeRoleWithWebIdentity");
  let token_file = Filename.temp_file "smaws" ".jwt" in
  Out_channel.with_open_text token_file (fun oc -> output_string oc "oidc-token");
  let getenv = function
    | "AWS_ROLE_ARN" -> Some "arn:aws:iam::123456789012:role/pod"
    | "AWS_WEB_IDENTITY_TOKEN_FILE" -> Some token_file
    | "AWS_ROLE_SESSION_NAME" -> Some "my-pod"
    | _ -> None
  in
  let c = expect_ok (Run.web_identity ~getenv ~config ~now () ()) in
  Alcotest.(check string) "key" "ASIASTS" c.access_key_id;
  Alcotest.(check (option string)) "account from the role ARN" (Some "123456789012") c.account_id;
  Alcotest.(check (option (float 0.))) "expiration" (Some 1893456000.) c.expiration;
  let request = List.hd !requests in
  Alcotest.(check string)
    "regional STS" "https://sts.eu-west-1.amazonaws.com/" (Uri.to_string request.uri);
  Alcotest.(check (option string)) "unsigned" None (header "Authorization" request);
  List.iter
    (fun part -> Alcotest.(check bool) part true (mentions (body request) part))
    [ "Action=AssumeRoleWithWebIdentity"; "WebIdentityToken=oidc-token"; "RoleSessionName=my-pod" ];
  expect_error ~contains:"not set" (Run.web_identity ~getenv:(fun _ -> None) ~config ~now () ())

let profiles =
  {|[profile base]
aws_access_key_id = AKIABASE
aws_secret_access_key = base-secret

[profile admin]
role_arn = arn:aws:iam::111111111111:role/admin
source_profile = base
external_id = ext-1
role_session_name = me

[profile chained]
role_arn = arn:aws:iam::222222222222:role/deep
source_profile = admin

[profile loop-a]
role_arn = arn:aws:iam::1:role/a
source_profile = loop-b

[profile loop-b]
role_arn = arn:aws:iam::1:role/b
source_profile = loop-a

[profile from-env]
role_arn = arn:aws:iam::333333333333:role/env
credential_source = Environment

[profile mfa]
role_arn = arn:aws:iam::444444444444:role/mfa
source_profile = base
mfa_serial = arn:aws:iam::444444444444:mfa/me
|}

let resolve ?mfa_token ~getenv name = Run.profile ?mfa_token ~getenv ~config ~now ~name () ()

let assume_role () =
  with_home ~config:profiles
    ~env:[ ("AWS_ACCESS_KEY_ID", "AKIAENV"); ("AWS_SECRET_ACCESS_KEY", "e") ]
    (fun ~home:_ ~getenv ->
      requests := [];
      (respond :=
         fun request ->
           sts_reply
             ~key:(if mentions (body request) "deep" then "ASIADEEP" else "ASIAADMIN")
             "AssumeRole");
      let c = expect_ok (resolve ~getenv "admin") in
      Alcotest.(check string) "assumed" "ASIAADMIN" c.access_key_id;
      Alcotest.(check (option string)) "account" (Some "111111111111") c.account_id;
      let request = List.hd !requests in
      Alcotest.(check bool)
        "signed with the source profile's keys" true
        (mentions
           (Option.value (header "Authorization" request) ~default:"")
           "Credential=AKIABASE/");
      List.iter
        (fun part -> Alcotest.(check bool) part true (mentions (body request) part))
        [ "Action=AssumeRole"; "ExternalId=ext-1"; "RoleSessionName=me" ];
      requests := [];
      Alcotest.(check string)
        "chained" "ASIADEEP" (expect_ok (resolve ~getenv "chained")).access_key_id;
      (match List.rev !requests with
      | [ first; second ] ->
          Alcotest.(check bool)
            "first hop signed with base" true
            (mentions
               (Option.value (header "Authorization" first) ~default:"")
               "Credential=AKIABASE/");
          Alcotest.(check bool)
            "second hop signed with the first role" true
            (mentions
               (Option.value (header "Authorization" second) ~default:"")
               "Credential=ASIAADMIN/")
      | _ -> Alcotest.fail "expected two STS calls");
      expect_error ~contains:"cycle" (resolve ~getenv "loop-a");
      requests := [];
      ignore (expect_ok (resolve ~getenv "from-env"));
      Alcotest.(check bool)
        "credential_source = Environment" true
        (mentions
           (Option.value (header "Authorization" (List.hd !requests)) ~default:"")
           "Credential=AKIAENV/");
      expect_error ~contains:"MFA" (resolve ~getenv "mfa");
      requests := [];
      ignore (expect_ok (resolve ~getenv ~mfa_token:(fun _serial -> Ok "123456") "mfa"));
      Alcotest.(check bool)
        "token code sent" true
        (mentions (body (List.hd !requests)) "TokenCode=123456"))

let credential_process () =
  with_home
    ~config:
      {|[profile tool]
credential_process = sh -c 'TOK=proc-tok==; printf "{\"Version\": 1, \"AccessKeyId\": \"AKIAPROC\", \"SecretAccessKey\": \"p\", \"SessionToken\": \"%s\", \"Expiration\": \"2030-01-01T00:00:00Z\"}" "$TOK"'

[profile bad-version]
credential_process = printf '{"Version": 2, "AccessKeyId": "A", "SecretAccessKey": "p"}'

[profile failing]
credential_process = exit 3
|}
    (fun ~home:_ ~getenv ->
      let c = expect_ok (resolve ~getenv "tool") in
      Alcotest.(check string) "key" "AKIAPROC" c.access_key_id;
      Alcotest.(check (option string)) "session token" (Some "proc-tok==") c.session_token;
      Alcotest.(check bool) "expiration" true (c.expiration <> None);
      expect_error ~contains:"Version" (resolve ~getenv "bad-version");
      expect_error ~contains:"code 3" (resolve ~getenv "failing"))

let default_chain_ignores_service_endpoint_for_sts () =
  with_home ~config:profiles (fun ~home:_ ~getenv ->
      requests := [];
      (respond := fun _ -> sts_reply "AssumeRole");
      let getenv name = match name with "AWS_PROFILE" -> Some "admin" | _ -> getenv name in
      let custom =
        Config.make
          ~resolveRegion:(fun () -> "eu-west-1")
          ~endpoint:{ uri = Some (Uri.of_string "http://localhost:8000"); headers = None }
          ()
      in
      ignore (expect_ok (Run.default ~getenv ~config:custom ~now () ()));
      let request = List.hd !requests in
      Alcotest.(check string)
        "STS uses regional endpoint, not service custom endpoint"
        "https://sts.eu-west-1.amazonaws.com/" (Uri.to_string request.uri);
      (* FIPS, dual-stack, and legacy global endpoint flags in Sts.resolve_endpoint. *)
      let resolve_url params = (Result.get_ok (Sts.resolve_endpoint params)).Endpoints.url in
      Alcotest.(check string)
        "STS FIPS" "https://sts-fips.us-east-1.amazonaws.com"
        (resolve_url [ ("AWS::Region", String "us-east-1"); ("AWS::UseFIPS", Bool true) ]);
      Alcotest.(check string)
        "STS dual-stack" "https://sts.us-east-1.api.aws"
        (resolve_url [ ("AWS::Region", String "us-east-1"); ("AWS::UseDualStack", Bool true) ]);
      Alcotest.(check string)
        "STS legacy global" "https://sts.amazonaws.com"
        (resolve_url
           [ ("AWS::Region", String "eu-west-1"); ("AWS::STS::UseGlobalEndpoint", Bool true) ]);
      Alcotest.(check string)
        "STS aws-global without UseGlobalEndpoint" "https://sts.amazonaws.com"
        (resolve_url [ ("AWS::Region", String "aws-global") ]))

let sso_config =
  {|[profile dev]
sso_session = corp
sso_account_id = 555555555555
sso_role_name = Developer

[sso-session corp]
sso_region = eu-west-1
sso_start_url = https://corp.awsapps.com/start

[profile legacy]
sso_start_url = https://old.awsapps.com/start
sso_region = us-east-1
sso_account_id = 666666666666
sso_role_name = ReadOnly
|}

let write_cache ~home key fields =
  let dir = List.fold_left Filename.concat home [ ".aws"; "sso"; "cache" ] in
  List.iter
    (fun d -> if not (Sys.file_exists d) then Sys.mkdir d 0o700)
    [ Filename.concat home ".aws/sso"; dir ];
  let file = Filename.concat dir (Digestif.SHA1.(to_hex (digest_string key)) ^ ".json") in
  Yojson.Safe.to_file file (`Assoc fields);
  file

let role_credentials =
  ok
    {|{"roleCredentials":{"accessKeyId":"ASIASSO","secretAccessKey":"x","sessionToken":"y","expiration":1893456000000}}|}

let sso () =
  with_home ~config:sso_config (fun ~home ~getenv ->
      let cache =
        write_cache ~home "corp"
          [
            ("accessToken", `String "valid-token");
            ("expiresAt", `String "2030-01-01T00:00:00Z");
            ("refreshToken", `String "refresh-1");
            ("clientId", `String "client");
            ("clientSecret", `String "secret");
          ]
      in
      requests := [];
      (respond := fun _ -> role_credentials);
      let c = expect_ok (resolve ~getenv "dev") in
      Alcotest.(check string) "key" "ASIASSO" c.access_key_id;
      Alcotest.(check (option string)) "account" (Some "555555555555") c.account_id;
      Alcotest.(check (option (float 0.))) "expiration (ms)" (Some 1893456000.) c.expiration;
      let request = List.hd !requests in
      Alcotest.(check string)
        "portal" "https://portal.sso.eu-west-1.amazonaws.com/federation/credentials"
        (Uri.to_string (Uri.with_query request.uri []));
      Alcotest.(check (option string))
        "role" (Some "Developer")
        (Uri.get_query_param request.uri "role_name");
      Alcotest.(check (option string))
        "bearer" (Some "valid-token")
        (header "x-amz-sso_bearer_token" request);
      (* An expired token is refreshed through SSO-OIDC and written back. *)
      ignore
        (write_cache ~home "corp"
           [
             ("accessToken", `String "old");
             ("expiresAt", `String "2020-01-01T00:00:00Z");
             ("refreshToken", `String "refresh-1");
             ("clientId", `String "client");
             ("clientSecret", `String "secret");
           ]);
      requests := [];
      (respond :=
         fun request ->
           if mentions (Uri.to_string request.uri) "oidc." then
             ok {|{"accessToken":"fresh-token","expiresIn":3600,"refreshToken":"refresh-2"}|}
           else role_credentials);
      ignore (expect_ok (resolve ~getenv "dev"));
      (match List.rev !requests with
      | [ refresh; get_credentials ] ->
          Alcotest.(check string)
            "oidc" "https://oidc.eu-west-1.amazonaws.com/token" (Uri.to_string refresh.uri);
          Alcotest.(check bool)
            "refresh grant" true
            (mentions (body refresh) {|"grantType":"refresh_token"|});
          Alcotest.(check (option string))
            "fresh token used" (Some "fresh-token")
            (header "x-amz-sso_bearer_token" get_credentials)
      | _ -> Alcotest.fail "expected a refresh then GetRoleCredentials");
      (match Yojson.Safe.from_file cache with
      | `Assoc fields ->
          Alcotest.(check bool)
            "cache updated" true
            (List.assoc_opt "accessToken" fields = Some (`String "fresh-token"));
          Alcotest.(check bool)
            "refresh token rotated" true
            (List.assoc_opt "refreshToken" fields = Some (`String "refresh-2"))
      | _ -> Alcotest.fail "cache unreadable");
      (* Legacy profiles can't refresh: an expired token asks for a new login. *)
      ignore
        (write_cache ~home "https://old.awsapps.com/start"
           [ ("accessToken", `String "old"); ("expiresAt", `String "2020-01-01T00:00:00Z") ]);
      expect_error ~contains:"aws sso login" (resolve ~getenv "legacy"))

let region () =
  with_home ~config:"[profile eu]\nregion = eu-central-1\n" (fun ~home:_ ~getenv ->
      let with_env extra name =
        match List.assoc_opt name extra with Some v -> Some v | None -> getenv name
      in
      Alcotest.(check (option string))
        "AWS_REGION first" (Some "us-west-2")
        (Credentials.region
           ~getenv:(with_env [ ("AWS_REGION", "us-west-2"); ("AWS_DEFAULT_REGION", "x") ])
           ());
      Alcotest.(check (option string))
        "then AWS_DEFAULT_REGION" (Some "ap-south-1")
        (Credentials.region ~getenv:(with_env [ ("AWS_DEFAULT_REGION", "ap-south-1") ]) ());
      Alcotest.(check (option string))
        "then the profile" (Some "eu-central-1")
        (Credentials.region ~getenv:(with_env [ ("AWS_PROFILE", "eu") ]) ()))

let () =
  Alcotest.run "Credentials (STS, SSO, profiles)"
    [
      ( "sources",
        [
          Alcotest.test_case "web identity" `Quick web_identity;
          Alcotest.test_case "assume-role profiles" `Quick assume_role;
          Alcotest.test_case "credential_process" `Quick credential_process;
          Alcotest.test_case "default chain STS endpoint" `Quick
            default_chain_ignores_service_endpoint_for_sts;
          Alcotest.test_case "SSO" `Quick sso;
          Alcotest.test_case "region" `Quick region;
        ] );
    ]
