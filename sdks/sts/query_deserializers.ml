open Types

let unit_of_xml _ = ()
let web_identity_token_type_of_xml i = Smaws_Lib.Xml.Parse.Read.data i
let web_identity_subject_type_of_xml i = Smaws_Lib.Xml.Parse.Read.data i
let user_id_type_of_xml i = Smaws_Lib.Xml.Parse.Read.data i
let token_type_of_xml i = Smaws_Lib.Xml.Parse.Read.data i
let source_identity_type_of_xml i = Smaws_Lib.Xml.Parse.Read.data i
let region_disabled_message_of_xml i = Smaws_Lib.Xml.Parse.Read.data i
let arn_type_of_xml i = Smaws_Lib.Xml.Parse.Read.data i
let packed_policy_too_large_message_of_xml i = Smaws_Lib.Xml.Parse.Read.data i

let non_negative_integer_type_of_xml i =
  Smaws_Lib.Protocols.AwsQuery.Deserialize.int_of_string (Smaws_Lib.Xml.Parse.Read.data i)

let malformed_policy_document_message_of_xml i = Smaws_Lib.Xml.Parse.Read.data i
let invalid_identity_token_message_of_xml i = Smaws_Lib.Xml.Parse.Read.data i
let invalid_authorization_message_of_xml i = Smaws_Lib.Xml.Parse.Read.data i
let idp_rejected_claim_message_of_xml i = Smaws_Lib.Xml.Parse.Read.data i
let idp_communication_error_message_of_xml i = Smaws_Lib.Xml.Parse.Read.data i
let federated_id_type_of_xml i = Smaws_Lib.Xml.Parse.Read.data i
let expired_trade_in_token_exception_message_of_xml i = Smaws_Lib.Xml.Parse.Read.data i
let expired_identity_token_message_of_xml i = Smaws_Lib.Xml.Parse.Read.data i
let decoded_message_type_of_xml i = Smaws_Lib.Xml.Parse.Read.data i

let date_type_of_xml i =
  Smaws_Lib.Protocols.AwsQuery.Deserialize.timestamp_iso_of_string (Smaws_Lib.Xml.Parse.Read.data i)

let assumed_role_id_type_of_xml i = Smaws_Lib.Xml.Parse.Read.data i
let account_type_of_xml i = Smaws_Lib.Xml.Parse.Read.data i
let access_key_secret_type_of_xml i = Smaws_Lib.Xml.Parse.Read.data i
let access_key_id_type_of_xml i = Smaws_Lib.Xml.Parse.Read.data i
let subject_type_of_xml i = Smaws_Lib.Xml.Parse.Read.data i
let subject_of_xml i = Smaws_Lib.Xml.Parse.Read.data i
let session_duration_escalation_exception2_of_xml i = Smaws_Lib.Xml.Parse.Read.data i

let session_duration_escalation_exception_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message"
                 (fun i _ -> session_duration_escalation_exception2_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : session_duration_escalation_exception)

let region_disabled_exception_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message"
                 (fun i _ -> region_disabled_message_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : region_disabled_exception)

let packed_policy_too_large_exception_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message"
                 (fun i _ -> packed_policy_too_large_message_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : packed_policy_too_large_exception)

let outbound_web_identity_federation_disabled_exception2_of_xml i = Smaws_Lib.Xml.Parse.Read.data i

let outbound_web_identity_federation_disabled_exception_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message"
                 (fun i _ -> outbound_web_identity_federation_disabled_exception2_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : outbound_web_identity_federation_disabled_exception)

let name_qualifier_of_xml i = Smaws_Lib.Xml.Parse.Read.data i

let malformed_policy_document_exception_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message"
                 (fun i _ -> malformed_policy_document_message_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : malformed_policy_document_exception)

let jwt_payload_size_exceeded_exception2_of_xml i = Smaws_Lib.Xml.Parse.Read.data i

let jwt_payload_size_exceeded_exception_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message"
                 (fun i _ -> jwt_payload_size_exceeded_exception2_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : jwt_payload_size_exceeded_exception)

let issuer_of_xml i = Smaws_Lib.Xml.Parse.Read.data i

let invalid_identity_token_exception_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message"
                 (fun i _ -> invalid_identity_token_message_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : invalid_identity_token_exception)

let invalid_authorization_message_exception_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message"
                 (fun i _ -> invalid_authorization_message_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : invalid_authorization_message_exception)

let idp_rejected_claim_exception_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message"
                 (fun i _ -> idp_rejected_claim_message_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : idp_rejected_claim_exception)

let idp_communication_error_exception_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message"
                 (fun i _ -> idp_communication_error_message_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : idp_communication_error_exception)

let get_web_identity_token_response_of_xml i =
  let r_expiration = ref None in
  let r_web_identity_token = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "Expiration"; "WebIdentityToken" ] (fun tag _ ->
      match tag with
      | "Expiration" ->
          r_expiration :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "Expiration" (fun i _ -> date_type_of_xml i) ())
      | "WebIdentityToken" ->
          r_web_identity_token :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "WebIdentityToken"
                 (fun i _ -> web_identity_token_type_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ expiration = ( ! ) r_expiration; web_identity_token = ( ! ) r_web_identity_token }
    : get_web_identity_token_response)

let credentials_of_xml i =
  let r_expiration = ref None in
  let r_session_token = ref None in
  let r_secret_access_key = ref None in
  let r_access_key_id = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i
    [ "Expiration"; "SessionToken"; "SecretAccessKey"; "AccessKeyId" ] (fun tag _ ->
      match tag with
      | "Expiration" ->
          r_expiration :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "Expiration" (fun i _ -> date_type_of_xml i) ())
      | "SessionToken" ->
          r_session_token :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "SessionToken"
                 (fun i _ -> token_type_of_xml i)
                 ())
      | "SecretAccessKey" ->
          r_secret_access_key :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "SecretAccessKey"
                 (fun i _ -> access_key_secret_type_of_xml i)
                 ())
      | "AccessKeyId" ->
          r_access_key_id :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "AccessKeyId"
                 (fun i _ -> access_key_id_type_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({
     expiration =
       Stdlib.Option.value (( ! ) r_expiration)
         ~default:(Stdlib.Option.get (Smaws_Lib.CoreTypes.Timestamp.of_float_s 0.));
     session_token = Stdlib.Option.value (( ! ) r_session_token) ~default:"";
     secret_access_key = Stdlib.Option.value (( ! ) r_secret_access_key) ~default:"";
     access_key_id = Stdlib.Option.value (( ! ) r_access_key_id) ~default:"";
   }
    : credentials)

let get_session_token_response_of_xml i =
  let r_credentials = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "Credentials" ] (fun tag _ ->
      match tag with
      | "Credentials" ->
          r_credentials :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "Credentials"
                 (fun i _ -> credentials_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ credentials = ( ! ) r_credentials } : get_session_token_response)

let federated_user_of_xml i =
  let r_arn = ref None in
  let r_federated_user_id = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "Arn"; "FederatedUserId" ] (fun tag _ ->
      match tag with
      | "Arn" ->
          r_arn :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "Arn" (fun i _ -> arn_type_of_xml i) ())
      | "FederatedUserId" ->
          r_federated_user_id :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "FederatedUserId"
                 (fun i _ -> federated_id_type_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({
     arn = Stdlib.Option.value (( ! ) r_arn) ~default:"";
     federated_user_id = Stdlib.Option.value (( ! ) r_federated_user_id) ~default:"";
   }
    : federated_user)

let get_federation_token_response_of_xml i =
  let r_packed_policy_size = ref None in
  let r_federated_user = ref None in
  let r_credentials = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i
    [ "PackedPolicySize"; "FederatedUser"; "Credentials" ] (fun tag _ ->
      match tag with
      | "PackedPolicySize" ->
          r_packed_policy_size :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "PackedPolicySize"
                 (fun i _ -> non_negative_integer_type_of_xml i)
                 ())
      | "FederatedUser" ->
          r_federated_user :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "FederatedUser"
                 (fun i _ -> federated_user_of_xml i)
                 ())
      | "Credentials" ->
          r_credentials :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "Credentials"
                 (fun i _ -> credentials_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({
     packed_policy_size = ( ! ) r_packed_policy_size;
     federated_user = ( ! ) r_federated_user;
     credentials = ( ! ) r_credentials;
   }
    : get_federation_token_response)

let get_delegated_access_token_response_of_xml i =
  let r_assumed_principal = ref None in
  let r_packed_policy_size = ref None in
  let r_credentials = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i
    [ "AssumedPrincipal"; "PackedPolicySize"; "Credentials" ] (fun tag _ ->
      match tag with
      | "AssumedPrincipal" ->
          r_assumed_principal :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "AssumedPrincipal"
                 (fun i _ -> arn_type_of_xml i)
                 ())
      | "PackedPolicySize" ->
          r_packed_policy_size :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "PackedPolicySize"
                 (fun i _ -> non_negative_integer_type_of_xml i)
                 ())
      | "Credentials" ->
          r_credentials :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "Credentials"
                 (fun i _ -> credentials_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({
     assumed_principal = ( ! ) r_assumed_principal;
     packed_policy_size = ( ! ) r_packed_policy_size;
     credentials = ( ! ) r_credentials;
   }
    : get_delegated_access_token_response)

let expired_trade_in_token_exception_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message"
                 (fun i _ -> expired_trade_in_token_exception_message_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : expired_trade_in_token_exception)

let get_caller_identity_response_of_xml i =
  let r_arn = ref None in
  let r_account = ref None in
  let r_user_id = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "Arn"; "Account"; "UserId" ] (fun tag _ ->
      match tag with
      | "Arn" ->
          r_arn :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "Arn" (fun i _ -> arn_type_of_xml i) ())
      | "Account" ->
          r_account :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "Account" (fun i _ -> account_type_of_xml i) ())
      | "UserId" ->
          r_user_id :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "UserId" (fun i _ -> user_id_type_of_xml i) ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ arn = ( ! ) r_arn; account = ( ! ) r_account; user_id = ( ! ) r_user_id }
    : get_caller_identity_response)

let get_access_key_info_response_of_xml i =
  let r_account = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "Account" ] (fun tag _ ->
      match tag with
      | "Account" ->
          r_account :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "Account" (fun i _ -> account_type_of_xml i) ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ account = ( ! ) r_account } : get_access_key_info_response)

let expired_token_exception_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message"
                 (fun i _ -> expired_identity_token_message_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : expired_token_exception)

let decode_authorization_message_response_of_xml i =
  let r_decoded_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "DecodedMessage" ] (fun tag _ ->
      match tag with
      | "DecodedMessage" ->
          r_decoded_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DecodedMessage"
                 (fun i _ -> decoded_message_type_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ decoded_message = ( ! ) r_decoded_message } : decode_authorization_message_response)

let audience_of_xml i = Smaws_Lib.Xml.Parse.Read.data i

let assumed_role_user_of_xml i =
  let r_arn = ref None in
  let r_assumed_role_id = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "Arn"; "AssumedRoleId" ] (fun tag _ ->
      match tag with
      | "Arn" ->
          r_arn :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "Arn" (fun i _ -> arn_type_of_xml i) ())
      | "AssumedRoleId" ->
          r_assumed_role_id :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "AssumedRoleId"
                 (fun i _ -> assumed_role_id_type_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({
     arn = Stdlib.Option.value (( ! ) r_arn) ~default:"";
     assumed_role_id = Stdlib.Option.value (( ! ) r_assumed_role_id) ~default:"";
   }
    : assumed_role_user)

let assume_root_response_of_xml i =
  let r_source_identity = ref None in
  let r_credentials = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "SourceIdentity"; "Credentials" ] (fun tag _ ->
      match tag with
      | "SourceIdentity" ->
          r_source_identity :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "SourceIdentity"
                 (fun i _ -> source_identity_type_of_xml i)
                 ())
      | "Credentials" ->
          r_credentials :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "Credentials"
                 (fun i _ -> credentials_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ source_identity = ( ! ) r_source_identity; credentials = ( ! ) r_credentials }
    : assume_root_response)

let assume_role_with_web_identity_response_of_xml i =
  let r_source_identity = ref None in
  let r_audience = ref None in
  let r_provider = ref None in
  let r_packed_policy_size = ref None in
  let r_assumed_role_user = ref None in
  let r_subject_from_web_identity_token = ref None in
  let r_credentials = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i
    [
      "SourceIdentity";
      "Audience";
      "Provider";
      "PackedPolicySize";
      "AssumedRoleUser";
      "SubjectFromWebIdentityToken";
      "Credentials";
    ] (fun tag _ ->
      match tag with
      | "SourceIdentity" ->
          r_source_identity :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "SourceIdentity"
                 (fun i _ -> source_identity_type_of_xml i)
                 ())
      | "Audience" ->
          r_audience :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "Audience" (fun i _ -> audience_of_xml i) ())
      | "Provider" ->
          r_provider :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "Provider" (fun i _ -> issuer_of_xml i) ())
      | "PackedPolicySize" ->
          r_packed_policy_size :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "PackedPolicySize"
                 (fun i _ -> non_negative_integer_type_of_xml i)
                 ())
      | "AssumedRoleUser" ->
          r_assumed_role_user :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "AssumedRoleUser"
                 (fun i _ -> assumed_role_user_of_xml i)
                 ())
      | "SubjectFromWebIdentityToken" ->
          r_subject_from_web_identity_token :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "SubjectFromWebIdentityToken"
                 (fun i _ -> web_identity_subject_type_of_xml i)
                 ())
      | "Credentials" ->
          r_credentials :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "Credentials"
                 (fun i _ -> credentials_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({
     source_identity = ( ! ) r_source_identity;
     audience = ( ! ) r_audience;
     provider = ( ! ) r_provider;
     packed_policy_size = ( ! ) r_packed_policy_size;
     assumed_role_user = ( ! ) r_assumed_role_user;
     subject_from_web_identity_token = ( ! ) r_subject_from_web_identity_token;
     credentials = ( ! ) r_credentials;
   }
    : assume_role_with_web_identity_response)

let assume_role_with_saml_response_of_xml i =
  let r_source_identity = ref None in
  let r_name_qualifier = ref None in
  let r_audience = ref None in
  let r_issuer = ref None in
  let r_subject_type = ref None in
  let r_subject = ref None in
  let r_packed_policy_size = ref None in
  let r_assumed_role_user = ref None in
  let r_credentials = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i
    [
      "SourceIdentity";
      "NameQualifier";
      "Audience";
      "Issuer";
      "SubjectType";
      "Subject";
      "PackedPolicySize";
      "AssumedRoleUser";
      "Credentials";
    ] (fun tag _ ->
      match tag with
      | "SourceIdentity" ->
          r_source_identity :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "SourceIdentity"
                 (fun i _ -> source_identity_type_of_xml i)
                 ())
      | "NameQualifier" ->
          r_name_qualifier :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "NameQualifier"
                 (fun i _ -> name_qualifier_of_xml i)
                 ())
      | "Audience" ->
          r_audience :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "Audience" (fun i _ -> audience_of_xml i) ())
      | "Issuer" ->
          r_issuer :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "Issuer" (fun i _ -> issuer_of_xml i) ())
      | "SubjectType" ->
          r_subject_type :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "SubjectType"
                 (fun i _ -> subject_type_of_xml i)
                 ())
      | "Subject" ->
          r_subject :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "Subject" (fun i _ -> subject_of_xml i) ())
      | "PackedPolicySize" ->
          r_packed_policy_size :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "PackedPolicySize"
                 (fun i _ -> non_negative_integer_type_of_xml i)
                 ())
      | "AssumedRoleUser" ->
          r_assumed_role_user :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "AssumedRoleUser"
                 (fun i _ -> assumed_role_user_of_xml i)
                 ())
      | "Credentials" ->
          r_credentials :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "Credentials"
                 (fun i _ -> credentials_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({
     source_identity = ( ! ) r_source_identity;
     name_qualifier = ( ! ) r_name_qualifier;
     audience = ( ! ) r_audience;
     issuer = ( ! ) r_issuer;
     subject_type = ( ! ) r_subject_type;
     subject = ( ! ) r_subject;
     packed_policy_size = ( ! ) r_packed_policy_size;
     assumed_role_user = ( ! ) r_assumed_role_user;
     credentials = ( ! ) r_credentials;
   }
    : assume_role_with_saml_response)

let assume_role_response_of_xml i =
  let r_source_identity = ref None in
  let r_packed_policy_size = ref None in
  let r_assumed_role_user = ref None in
  let r_credentials = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i
    [ "SourceIdentity"; "PackedPolicySize"; "AssumedRoleUser"; "Credentials" ] (fun tag _ ->
      match tag with
      | "SourceIdentity" ->
          r_source_identity :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "SourceIdentity"
                 (fun i _ -> source_identity_type_of_xml i)
                 ())
      | "PackedPolicySize" ->
          r_packed_policy_size :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "PackedPolicySize"
                 (fun i _ -> non_negative_integer_type_of_xml i)
                 ())
      | "AssumedRoleUser" ->
          r_assumed_role_user :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "AssumedRoleUser"
                 (fun i _ -> assumed_role_user_of_xml i)
                 ())
      | "Credentials" ->
          r_credentials :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "Credentials"
                 (fun i _ -> credentials_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({
     source_identity = ( ! ) r_source_identity;
     packed_policy_size = ( ! ) r_packed_policy_size;
     assumed_role_user = ( ! ) r_assumed_role_user;
     credentials = ( ! ) r_credentials;
   }
    : assume_role_response)
