open Types

let web_identity_token_duration_seconds_type_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.int_field path v

let web_identity_token_audience_string_type_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let web_identity_token_audience_list_type_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member"
    web_identity_token_audience_string_type_to_query path xs

let user_name_type_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let url_type_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let unrestricted_session_policy_document_type_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let trade_in_token_type_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let token_code_type_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let tag_value_type_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let tag_key_type_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let tag_to_query path (x : tag) =
  List.concat
    [
      tag_value_type_to_query (List.append path [ "Value" ]) x.value;
      tag_key_type_to_query (List.append path [ "Key" ]) x.key;
    ]

let tag_list_type_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" tag_to_query path xs

let tag_key_list_type_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" tag_key_type_to_query path xs

let source_identity_type_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let session_policy_document_type_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let serial_number_type_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let role_session_name_type_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let role_duration_seconds_type_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.int_field path v

let arn_type_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let policy_descriptor_type_to_query path (x : policy_descriptor_type) =
  List.concat
    [ (match x.arn with None -> [] | Some v -> arn_type_to_query (List.append path [ "arn" ]) v) ]

let policy_descriptor_list_type_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" policy_descriptor_type_to_query path
    xs

let jwt_algorithm_type_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let external_id_type_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let encoded_message_type_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let duration_seconds_type_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.int_field path v

let context_assertion_type_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let client_token_type_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let access_key_id_type_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let target_principal_type_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let saml_assertion_type_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let root_duration_seconds_type_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.int_field path v

let provided_context_to_query path (x : provided_context) =
  List.concat
    [
      (match x.context_assertion with
      | None -> []
      | Some v -> context_assertion_type_to_query (List.append path [ "ContextAssertion" ]) v);
      (match x.provider_arn with
      | None -> []
      | Some v -> arn_type_to_query (List.append path [ "ProviderArn" ]) v);
    ]

let provided_contexts_list_type_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" provided_context_to_query path xs

let get_web_identity_token_request_to_query path (x : get_web_identity_token_request) =
  List.concat
    [
      (match x.tags with
      | None -> []
      | Some v -> tag_list_type_to_query (List.append path [ "Tags" ]) v);
      jwt_algorithm_type_to_query (List.append path [ "SigningAlgorithm" ]) x.signing_algorithm;
      (match x.duration_seconds with
      | None -> []
      | Some v ->
          web_identity_token_duration_seconds_type_to_query
            (List.append path [ "DurationSeconds" ])
            v);
      web_identity_token_audience_list_type_to_query (List.append path [ "Audience" ]) x.audience;
    ]

let get_session_token_request_to_query path (x : get_session_token_request) =
  List.concat
    [
      (match x.token_code with
      | None -> []
      | Some v -> token_code_type_to_query (List.append path [ "TokenCode" ]) v);
      (match x.serial_number with
      | None -> []
      | Some v -> serial_number_type_to_query (List.append path [ "SerialNumber" ]) v);
      (match x.duration_seconds with
      | None -> []
      | Some v -> duration_seconds_type_to_query (List.append path [ "DurationSeconds" ]) v);
    ]

let get_federation_token_request_to_query path (x : get_federation_token_request) =
  List.concat
    [
      (match x.tags with
      | None -> []
      | Some v -> tag_list_type_to_query (List.append path [ "Tags" ]) v);
      (match x.duration_seconds with
      | None -> []
      | Some v -> duration_seconds_type_to_query (List.append path [ "DurationSeconds" ]) v);
      (match x.policy_arns with
      | None -> []
      | Some v -> policy_descriptor_list_type_to_query (List.append path [ "PolicyArns" ]) v);
      (match x.policy with
      | None -> []
      | Some v -> session_policy_document_type_to_query (List.append path [ "Policy" ]) v);
      user_name_type_to_query (List.append path [ "Name" ]) x.name;
    ]

let get_delegated_access_token_request_to_query path (x : get_delegated_access_token_request) =
  List.concat
    [ trade_in_token_type_to_query (List.append path [ "TradeInToken" ]) x.trade_in_token ]

let get_caller_identity_request_to_query path _x = []

let get_access_key_info_request_to_query path (x : get_access_key_info_request) =
  List.concat [ access_key_id_type_to_query (List.append path [ "AccessKeyId" ]) x.access_key_id ]

let decode_authorization_message_request_to_query path (x : decode_authorization_message_request) =
  List.concat
    [ encoded_message_type_to_query (List.append path [ "EncodedMessage" ]) x.encoded_message ]

let assume_root_request_to_query path (x : assume_root_request) =
  List.concat
    [
      (match x.duration_seconds with
      | None -> []
      | Some v -> root_duration_seconds_type_to_query (List.append path [ "DurationSeconds" ]) v);
      policy_descriptor_type_to_query (List.append path [ "TaskPolicyArn" ]) x.task_policy_arn;
      target_principal_type_to_query (List.append path [ "TargetPrincipal" ]) x.target_principal;
    ]

let assume_role_with_web_identity_request_to_query path (x : assume_role_with_web_identity_request)
    =
  List.concat
    [
      (match x.duration_seconds with
      | None -> []
      | Some v -> role_duration_seconds_type_to_query (List.append path [ "DurationSeconds" ]) v);
      (match x.policy with
      | None -> []
      | Some v -> session_policy_document_type_to_query (List.append path [ "Policy" ]) v);
      (match x.policy_arns with
      | None -> []
      | Some v -> policy_descriptor_list_type_to_query (List.append path [ "PolicyArns" ]) v);
      (match x.provider_id with
      | None -> []
      | Some v -> url_type_to_query (List.append path [ "ProviderId" ]) v);
      client_token_type_to_query (List.append path [ "WebIdentityToken" ]) x.web_identity_token;
      role_session_name_type_to_query (List.append path [ "RoleSessionName" ]) x.role_session_name;
      arn_type_to_query (List.append path [ "RoleArn" ]) x.role_arn;
    ]

let assume_role_with_saml_request_to_query path (x : assume_role_with_saml_request) =
  List.concat
    [
      (match x.duration_seconds with
      | None -> []
      | Some v -> role_duration_seconds_type_to_query (List.append path [ "DurationSeconds" ]) v);
      (match x.policy with
      | None -> []
      | Some v -> session_policy_document_type_to_query (List.append path [ "Policy" ]) v);
      (match x.policy_arns with
      | None -> []
      | Some v -> policy_descriptor_list_type_to_query (List.append path [ "PolicyArns" ]) v);
      saml_assertion_type_to_query (List.append path [ "SAMLAssertion" ]) x.saml_assertion;
      arn_type_to_query (List.append path [ "PrincipalArn" ]) x.principal_arn;
      arn_type_to_query (List.append path [ "RoleArn" ]) x.role_arn;
    ]

let assume_role_request_to_query path (x : assume_role_request) =
  List.concat
    [
      (match x.provided_contexts with
      | None -> []
      | Some v -> provided_contexts_list_type_to_query (List.append path [ "ProvidedContexts" ]) v);
      (match x.source_identity with
      | None -> []
      | Some v -> source_identity_type_to_query (List.append path [ "SourceIdentity" ]) v);
      (match x.token_code with
      | None -> []
      | Some v -> token_code_type_to_query (List.append path [ "TokenCode" ]) v);
      (match x.serial_number with
      | None -> []
      | Some v -> serial_number_type_to_query (List.append path [ "SerialNumber" ]) v);
      (match x.external_id with
      | None -> []
      | Some v -> external_id_type_to_query (List.append path [ "ExternalId" ]) v);
      (match x.transitive_tag_keys with
      | None -> []
      | Some v -> tag_key_list_type_to_query (List.append path [ "TransitiveTagKeys" ]) v);
      (match x.tags with
      | None -> []
      | Some v -> tag_list_type_to_query (List.append path [ "Tags" ]) v);
      (match x.duration_seconds with
      | None -> []
      | Some v -> role_duration_seconds_type_to_query (List.append path [ "DurationSeconds" ]) v);
      (match x.policy with
      | None -> []
      | Some v ->
          unrestricted_session_policy_document_type_to_query (List.append path [ "Policy" ]) v);
      (match x.policy_arns with
      | None -> []
      | Some v -> policy_descriptor_list_type_to_query (List.append path [ "PolicyArns" ]) v);
      role_session_name_type_to_query (List.append path [ "RoleSessionName" ]) x.role_session_name;
      arn_type_to_query (List.append path [ "RoleArn" ]) x.role_arn;
    ]
