(** The two STS operations credential providers need ([AssumeRole] and [AssumeRoleWithWebIdentity]),
    written by hand on the awsQuery runtime: the generated STS SDK depends on this library, so it
    can't be used here. *)

module AwsQuery = Protocols_impl.AwsQuery

let xml_namespace = "https://sts.amazonaws.com/doc/2011-06-15/"

let legacy_global_regions =
  [
    "ap-northeast-1";
    "ap-south-1";
    "ap-southeast-1";
    "ap-southeast-2";
    "aws-global";
    "ca-central-1";
    "eu-central-1";
    "eu-north-1";
    "eu-west-1";
    "eu-west-2";
    "eu-west-3";
    "sa-east-1";
    "us-east-1";
    "us-east-2";
    "us-west-1";
    "us-west-2";
  ]

(* The regional (or FIPS/dual-stack/legacy-global) STS endpoint in the region's partition, or an
   explicit custom endpoint from the configuration. *)
let resolve_endpoint (params : Endpoints.params) : (Endpoints.t, string) result =
  let string name =
    match List.assoc_opt name params with Some (Endpoints.String s) -> Some s | _ -> None
  in
  let bool name =
    match List.assoc_opt name params with Some (Endpoints.Bool b) -> b | _ -> false
  in
  match (string "SDK::Endpoint", string "AWS::Region") with
  | Some url, _ -> Ok { url; headers = []; properties = [] }
  | None, Some region -> (
      let use_fips = bool "AWS::UseFIPS" in
      let use_dual_stack = bool "AWS::UseDualStack" in
      let use_global = bool "AWS::STS::UseGlobalEndpoint" in
      match Endpoints.Partition.of_region region with
      | None -> Error ("no partition for region " ^ region)
      | Some _
        when (not use_fips) && (not use_dual_stack)
             && (String.equal region "aws-global"
                || (use_global && List.mem region legacy_global_regions)) ->
          Ok
            {
              url = "https://sts.amazonaws.com";
              headers = [];
              properties =
                [
                  ( "authSchemes",
                    `List
                      [
                        `Assoc
                          [
                            ("name", `String "sigv4");
                            ("signingName", `String "sts");
                            ("signingRegion", `String "us-east-1");
                          ];
                      ] );
                ];
            }
      | Some partition ->
          if use_fips && not partition.supports_fips then
            Error ("FIPS is not supported in partition " ^ partition.name)
          else if use_dual_stack && not partition.supports_dual_stack then
            Error ("DualStack is not supported in partition " ^ partition.name)
          else (
            let prefix = if use_fips then "sts-fips" else "sts" in
            let suffix =
              if use_dual_stack then partition.dual_stack_dns_suffix else partition.dns_suffix
            in
            Ok
              {
                url = Printf.sprintf "https://%s.%s.%s" prefix region suffix;
                headers = [];
                properties = [];
              }))
  | None, None -> Error "no region configured for STS"

let service : Service.descriptor =
  {
    namespace = "sts";
    endpointPrefix = "sts";
    version = "2011-06-15";
    protocol = AwsQuery;
    endpoint_resolver = Some resolve_endpoint;
    query_compatible = false;
  }

let credentials_of_xml i =
  let open Xml.Parse in
  let fields = ref [] in
  Structure.scanSequence i [ "AccessKeyId"; "SecretAccessKey"; "SessionToken"; "Expiration" ]
    (fun tag _ ->
      match tag with
      | ("AccessKeyId" | "SecretAccessKey" | "SessionToken" | "Expiration") as tag ->
          fields := (tag, Read.sequence i tag (fun i _ -> Read.data i) ()) :: !fields
      | _ -> Read.skip_element i);
  let field name = List.assoc_opt name !fields in
  match (field "AccessKeyId", field "SecretAccessKey") with
  | Some access_key_id, Some secret_access_key ->
      Ok
        (Auth.make ?session_token:(field "SessionToken")
           ?expiration:
             (Option.map
                (fun s -> Ptime.to_float_s (AwsQuery.Deserialize.timestamp_iso_of_string s))
                (field "Expiration"))
           ~access_key_id ~secret_access_key ())
  | _ -> Error "STS response without credentials"

(* <AssumeRole[WithWebIdentity]Result>: only the Credentials element matters. *)
let result_of_xml i =
  let open Xml.Parse in
  let credentials = ref (Error "STS response without credentials") in
  Structure.scanSequence i [ "Credentials" ] (fun tag _ ->
      match tag with
      | "Credentials" ->
          credentials := Read.sequence i "Credentials" (fun i _ -> credentials_of_xml i) ()
      | _ -> Read.skip_element i);
  !credentials

let error_of_response (error : AwsQuery.Error.t) ~body:_ =
  `StsError (error.code ^ Option.fold error.message ~none:"" ~some:(fun m -> ": " ^ m))

type assume_role = {
  role_arn : string;
  role_session_name : string;
  external_id : string option;
  duration_seconds : int option;
  mfa : (string * string) option;  (** MFA device serial number and token code *)
}

let optional name = Option.fold ~none:[] ~some:(fun value -> [ (name, [ value ]) ])

let assume_role =
  AwsQuery.operation
    ~endpoint_params:(fun _ -> [])
    ~input_serializer:(fun request ->
      [ ("RoleArn", [ request.role_arn ]); ("RoleSessionName", [ request.role_session_name ]) ]
      @ optional "ExternalId" request.external_id
      @ optional "DurationSeconds" (Option.map string_of_int request.duration_seconds)
      @ optional "SerialNumber" (Option.map fst request.mfa)
      @ optional "TokenCode" (Option.map snd request.mfa))
    ~action:"AssumeRole" ~xmlNamespace:xml_namespace ~service ~output_deserializer:result_of_xml
    ~error_deserializer:error_of_response

type assume_role_with_web_identity = {
  role_arn : string;
  role_session_name : string;
  web_identity_token : string;
  duration_seconds : int option;
}

(* Sent without credentials: the web identity token is the proof of identity. *)
let assume_role_with_web_identity =
  Operation.unsigned
    (AwsQuery.operation
       ~endpoint_params:(fun _ -> [])
       ~input_serializer:(fun (request : assume_role_with_web_identity) ->
         [
           ("RoleArn", [ request.role_arn ]);
           ("RoleSessionName", [ request.role_session_name ]);
           ("WebIdentityToken", [ request.web_identity_token ]);
         ]
         @ optional "DurationSeconds" (Option.map string_of_int request.duration_seconds))
       ~action:"AssumeRoleWithWebIdentity" ~xmlNamespace:xml_namespace ~service
       ~output_deserializer:result_of_xml ~error_deserializer:error_of_response)

let error_to_string = function
  | `StsError message -> message
  | `HttpError failure -> Fmt.str "%a" Http.pp_http_failure failure
  | `XmlParseError message -> "invalid STS response: " ^ message
  | `AWSServiceError e -> Fmt.str "%a" AwsErrors.pp_aws_service_error e
