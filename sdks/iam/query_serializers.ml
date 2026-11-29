open Types

let virtual_mfa_device_name_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let serial_number_type_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let path_type_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let user_name_type_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let arn_type_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let tag_key_type_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let tag_value_type_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let tag_to_query path (x : tag) =
  List.concat
    [
      tag_value_type_to_query (List.append path [ "Value" ]) x.value;
      tag_key_type_to_query (List.append path [ "Key" ]) x.key;
    ]

let tag_list_type_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" tag_to_query path xs

let policy_name_type_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let policy_document_type_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let group_name_type_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let thumbprint_type_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let thumbprint_list_type_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" thumbprint_type_to_query path xs

let tag_key_list_type_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" tag_key_type_to_query path xs

let status_type_to_query path (x : status_type) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | Expired -> "Expired"
    | Inactive -> "Inactive"
    | Active -> "Active"
    | Unknown_value v -> v)

let sort_key_type_to_query path (x : sort_key_type) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | LAST_AUTHENTICATED_TIME_DESCENDING -> "LAST_AUTHENTICATED_TIME_DESCENDING"
    | LAST_AUTHENTICATED_TIME_ASCENDING -> "LAST_AUTHENTICATED_TIME_ASCENDING"
    | SERVICE_NAMESPACE_DESCENDING -> "SERVICE_NAMESPACE_DESCENDING"
    | SERVICE_NAMESPACE_ASCENDING -> "SERVICE_NAMESPACE_ASCENDING"
    | Unknown_value v -> v)

let session_duration_type_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.int_field path v

let service_specific_credential_id_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let service_namespace_type_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let service_namespace_list_type_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" service_namespace_type_to_query path
    xs

let service_name_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let server_certificate_name_type_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let role_name_type_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let role_max_session_duration_type_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.int_field path v

let role_description_type_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let instance_profile_name_type_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let requestor_workflow_id_type_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let request_message_type_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let redirect_url_type_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let public_key_material_type_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let public_key_id_type_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let private_key_type_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let private_key_id_type_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let policy_version_id_type_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let policy_scope_type_to_query path (x : policy_scope_type) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with Local -> "Local" | AWS -> "AWS" | All -> "All" | Unknown_value v -> v)

let policy_path_type_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let policy_parameter_value_type_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let policy_parameter_values_list_type_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" policy_parameter_value_type_to_query
    path xs

let policy_parameter_name_type_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let policy_parameter_type_enum_to_query path (x : policy_parameter_type_enum) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with STRING_LIST -> "stringList" | STRING -> "string" | Unknown_value v -> v)

let policy_parameter_to_query path (x : policy_parameter) =
  List.concat
    [
      (match x.type_ with
      | None -> []
      | Some v -> policy_parameter_type_enum_to_query (List.append path [ "Type" ]) v);
      (match x.values with
      | None -> []
      | Some v -> policy_parameter_values_list_type_to_query (List.append path [ "Values" ]) v);
      (match x.name with
      | None -> []
      | Some v -> policy_parameter_name_type_to_query (List.append path [ "Name" ]) v);
    ]

let policy_parameter_list_type_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" policy_parameter_to_query path xs

let boolean_type_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.bool_field path v

let policy_description_type_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let path_prefix_type_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let password_type_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let password_reuse_prevention_type_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.int_field path v

let owner_id_type_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let organizations_policy_id_type_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let organizations_entity_path_type_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let notification_channel_type_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let notes_type_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let minimum_password_length_type_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.int_field path v

let max_password_age_type_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.int_field path v
let max_items_type_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.int_field path v
let marker_type_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let locale_type_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let job_id_type_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let global_endpoint_token_version_to_query path (x : global_endpoint_token_version) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with V2Token -> "v2Token" | V1Token -> "v1Token" | Unknown_value v -> v)

let existing_user_name_type_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let entity_type_to_query path (x : entity_type) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | AWSManagedPolicy -> "AWSManagedPolicy"
    | LocalManagedPolicy -> "LocalManagedPolicy"
    | Group -> "Group"
    | Role -> "Role"
    | User -> "User"
    | Unknown_value v -> v)

let entity_list_type_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" entity_type_to_query path xs

let encoding_type_to_query path (x : encoding_type) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with PEM -> "PEM" | SSH -> "SSH" | Unknown_value v -> v)

let delegation_request_id_type_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let account_id_type_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let delegation_request_description_type_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let delegation_permission_to_query path (x : delegation_permission) =
  List.concat
    [
      (match x.parameters with
      | None -> []
      | Some v -> policy_parameter_list_type_to_query (List.append path [ "Parameters" ]) v);
      (match x.policy_template_arn with
      | None -> []
      | Some v -> arn_type_to_query (List.append path [ "PolicyTemplateArn" ]) v);
    ]

let custom_suffix_type_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let credential_age_days_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.int_field path v
let client_id_type_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let client_id_list_type_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" client_id_type_to_query path xs

let certificate_id_type_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let certificate_body_type_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let certificate_chain_type_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let boolean_object_type_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.bool_field path v

let authentication_code_type_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let assignment_status_type_to_query path (x : assignment_status_type) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | Any -> "Any"
    | Unassigned -> "Unassigned"
    | Assigned -> "Assigned"
    | Unknown_value v -> v)

let assertion_encryption_mode_type_to_query path (x : assertion_encryption_mode_type) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with Allowed -> "Allowed" | Required -> "Required" | Unknown_value v -> v)

let all_users_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.bool_field path v
let account_alias_type_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let access_key_id_type_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let upload_signing_certificate_request_to_query path (x : upload_signing_certificate_request) =
  List.concat
    [
      certificate_body_type_to_query (List.append path [ "CertificateBody" ]) x.certificate_body;
      (match x.user_name with
      | None -> []
      | Some v -> existing_user_name_type_to_query (List.append path [ "UserName" ]) v);
    ]

let upload_server_certificate_request_to_query path (x : upload_server_certificate_request) =
  List.concat
    [
      (match x.tags with
      | None -> []
      | Some v -> tag_list_type_to_query (List.append path [ "Tags" ]) v);
      (match x.certificate_chain with
      | None -> []
      | Some v -> certificate_chain_type_to_query (List.append path [ "CertificateChain" ]) v);
      private_key_type_to_query (List.append path [ "PrivateKey" ]) x.private_key;
      certificate_body_type_to_query (List.append path [ "CertificateBody" ]) x.certificate_body;
      server_certificate_name_type_to_query
        (List.append path [ "ServerCertificateName" ])
        x.server_certificate_name;
      (match x.path with
      | None -> []
      | Some v -> path_type_to_query (List.append path [ "Path" ]) v);
    ]

let upload_ssh_public_key_request_to_query path (x : upload_ssh_public_key_request) =
  List.concat
    [
      public_key_material_type_to_query
        (List.append path [ "SSHPublicKeyBody" ])
        x.ssh_public_key_body;
      user_name_type_to_query (List.append path [ "UserName" ]) x.user_name;
    ]

let update_user_request_to_query path (x : update_user_request) =
  List.concat
    [
      (match x.new_user_name with
      | None -> []
      | Some v -> user_name_type_to_query (List.append path [ "NewUserName" ]) v);
      (match x.new_path with
      | None -> []
      | Some v -> path_type_to_query (List.append path [ "NewPath" ]) v);
      existing_user_name_type_to_query (List.append path [ "UserName" ]) x.user_name;
    ]

let update_signing_certificate_request_to_query path (x : update_signing_certificate_request) =
  List.concat
    [
      status_type_to_query (List.append path [ "Status" ]) x.status;
      certificate_id_type_to_query (List.append path [ "CertificateId" ]) x.certificate_id;
      (match x.user_name with
      | None -> []
      | Some v -> existing_user_name_type_to_query (List.append path [ "UserName" ]) v);
    ]

let update_service_specific_credential_request_to_query path
    (x : update_service_specific_credential_request) =
  List.concat
    [
      status_type_to_query (List.append path [ "Status" ]) x.status;
      service_specific_credential_id_to_query
        (List.append path [ "ServiceSpecificCredentialId" ])
        x.service_specific_credential_id;
      (match x.user_name with
      | None -> []
      | Some v -> user_name_type_to_query (List.append path [ "UserName" ]) v);
    ]

let update_server_certificate_request_to_query path (x : update_server_certificate_request) =
  List.concat
    [
      (match x.new_server_certificate_name with
      | None -> []
      | Some v ->
          server_certificate_name_type_to_query (List.append path [ "NewServerCertificateName" ]) v);
      (match x.new_path with
      | None -> []
      | Some v -> path_type_to_query (List.append path [ "NewPath" ]) v);
      server_certificate_name_type_to_query
        (List.append path [ "ServerCertificateName" ])
        x.server_certificate_name;
    ]

let update_ssh_public_key_request_to_query path (x : update_ssh_public_key_request) =
  List.concat
    [
      status_type_to_query (List.append path [ "Status" ]) x.status;
      public_key_id_type_to_query (List.append path [ "SSHPublicKeyId" ]) x.ssh_public_key_id;
      user_name_type_to_query (List.append path [ "UserName" ]) x.user_name;
    ]

let saml_metadata_document_type_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let update_saml_provider_request_to_query path (x : update_saml_provider_request) =
  List.concat
    [
      (match x.remove_private_key with
      | None -> []
      | Some v -> private_key_id_type_to_query (List.append path [ "RemovePrivateKey" ]) v);
      (match x.add_private_key with
      | None -> []
      | Some v -> private_key_type_to_query (List.append path [ "AddPrivateKey" ]) v);
      (match x.assertion_encryption_mode with
      | None -> []
      | Some v ->
          assertion_encryption_mode_type_to_query (List.append path [ "AssertionEncryptionMode" ]) v);
      arn_type_to_query (List.append path [ "SAMLProviderArn" ]) x.saml_provider_arn;
      (match x.saml_metadata_document with
      | None -> []
      | Some v ->
          saml_metadata_document_type_to_query (List.append path [ "SAMLMetadataDocument" ]) v);
    ]

let update_role_request_to_query path (x : update_role_request) =
  List.concat
    [
      (match x.max_session_duration with
      | None -> []
      | Some v ->
          role_max_session_duration_type_to_query (List.append path [ "MaxSessionDuration" ]) v);
      (match x.description with
      | None -> []
      | Some v -> role_description_type_to_query (List.append path [ "Description" ]) v);
      role_name_type_to_query (List.append path [ "RoleName" ]) x.role_name;
    ]

let update_role_description_request_to_query path (x : update_role_description_request) =
  List.concat
    [
      role_description_type_to_query (List.append path [ "Description" ]) x.description;
      role_name_type_to_query (List.append path [ "RoleName" ]) x.role_name;
    ]

let update_open_id_connect_provider_thumbprint_request_to_query path
    (x : update_open_id_connect_provider_thumbprint_request) =
  List.concat
    [
      thumbprint_list_type_to_query (List.append path [ "ThumbprintList" ]) x.thumbprint_list;
      arn_type_to_query
        (List.append path [ "OpenIDConnectProviderArn" ])
        x.open_id_connect_provider_arn;
    ]

let update_login_profile_request_to_query path (x : update_login_profile_request) =
  List.concat
    [
      (match x.password_reset_required with
      | None -> []
      | Some v -> boolean_object_type_to_query (List.append path [ "PasswordResetRequired" ]) v);
      (match x.password with
      | None -> []
      | Some v -> password_type_to_query (List.append path [ "Password" ]) v);
      user_name_type_to_query (List.append path [ "UserName" ]) x.user_name;
    ]

let update_group_request_to_query path (x : update_group_request) =
  List.concat
    [
      (match x.new_group_name with
      | None -> []
      | Some v -> group_name_type_to_query (List.append path [ "NewGroupName" ]) v);
      (match x.new_path with
      | None -> []
      | Some v -> path_type_to_query (List.append path [ "NewPath" ]) v);
      group_name_type_to_query (List.append path [ "GroupName" ]) x.group_name;
    ]

let update_delegation_request_request_to_query path (x : update_delegation_request_request) =
  List.concat
    [
      (match x.notes with
      | None -> []
      | Some v -> notes_type_to_query (List.append path [ "Notes" ]) v);
      delegation_request_id_type_to_query
        (List.append path [ "DelegationRequestId" ])
        x.delegation_request_id;
    ]

let update_assume_role_policy_request_to_query path (x : update_assume_role_policy_request) =
  List.concat
    [
      policy_document_type_to_query (List.append path [ "PolicyDocument" ]) x.policy_document;
      role_name_type_to_query (List.append path [ "RoleName" ]) x.role_name;
    ]

let update_account_password_policy_request_to_query path
    (x : update_account_password_policy_request) =
  List.concat
    [
      (match x.hard_expiry with
      | None -> []
      | Some v -> boolean_object_type_to_query (List.append path [ "HardExpiry" ]) v);
      (match x.password_reuse_prevention with
      | None -> []
      | Some v ->
          password_reuse_prevention_type_to_query (List.append path [ "PasswordReusePrevention" ]) v);
      (match x.max_password_age with
      | None -> []
      | Some v -> max_password_age_type_to_query (List.append path [ "MaxPasswordAge" ]) v);
      (match x.allow_users_to_change_password with
      | None -> []
      | Some v -> boolean_type_to_query (List.append path [ "AllowUsersToChangePassword" ]) v);
      (match x.require_lowercase_characters with
      | None -> []
      | Some v -> boolean_type_to_query (List.append path [ "RequireLowercaseCharacters" ]) v);
      (match x.require_uppercase_characters with
      | None -> []
      | Some v -> boolean_type_to_query (List.append path [ "RequireUppercaseCharacters" ]) v);
      (match x.require_numbers with
      | None -> []
      | Some v -> boolean_type_to_query (List.append path [ "RequireNumbers" ]) v);
      (match x.require_symbols with
      | None -> []
      | Some v -> boolean_type_to_query (List.append path [ "RequireSymbols" ]) v);
      (match x.minimum_password_length with
      | None -> []
      | Some v ->
          minimum_password_length_type_to_query (List.append path [ "MinimumPasswordLength" ]) v);
    ]

let update_access_key_request_to_query path (x : update_access_key_request) =
  List.concat
    [
      status_type_to_query (List.append path [ "Status" ]) x.status;
      access_key_id_type_to_query (List.append path [ "AccessKeyId" ]) x.access_key_id;
      (match x.user_name with
      | None -> []
      | Some v -> existing_user_name_type_to_query (List.append path [ "UserName" ]) v);
    ]

let untag_user_request_to_query path (x : untag_user_request) =
  List.concat
    [
      tag_key_list_type_to_query (List.append path [ "TagKeys" ]) x.tag_keys;
      existing_user_name_type_to_query (List.append path [ "UserName" ]) x.user_name;
    ]

let untag_server_certificate_request_to_query path (x : untag_server_certificate_request) =
  List.concat
    [
      tag_key_list_type_to_query (List.append path [ "TagKeys" ]) x.tag_keys;
      server_certificate_name_type_to_query
        (List.append path [ "ServerCertificateName" ])
        x.server_certificate_name;
    ]

let untag_saml_provider_request_to_query path (x : untag_saml_provider_request) =
  List.concat
    [
      tag_key_list_type_to_query (List.append path [ "TagKeys" ]) x.tag_keys;
      arn_type_to_query (List.append path [ "SAMLProviderArn" ]) x.saml_provider_arn;
    ]

let untag_role_request_to_query path (x : untag_role_request) =
  List.concat
    [
      tag_key_list_type_to_query (List.append path [ "TagKeys" ]) x.tag_keys;
      role_name_type_to_query (List.append path [ "RoleName" ]) x.role_name;
    ]

let untag_policy_request_to_query path (x : untag_policy_request) =
  List.concat
    [
      tag_key_list_type_to_query (List.append path [ "TagKeys" ]) x.tag_keys;
      arn_type_to_query (List.append path [ "PolicyArn" ]) x.policy_arn;
    ]

let untag_open_id_connect_provider_request_to_query path
    (x : untag_open_id_connect_provider_request) =
  List.concat
    [
      tag_key_list_type_to_query (List.append path [ "TagKeys" ]) x.tag_keys;
      arn_type_to_query
        (List.append path [ "OpenIDConnectProviderArn" ])
        x.open_id_connect_provider_arn;
    ]

let untag_mfa_device_request_to_query path (x : untag_mfa_device_request) =
  List.concat
    [
      tag_key_list_type_to_query (List.append path [ "TagKeys" ]) x.tag_keys;
      serial_number_type_to_query (List.append path [ "SerialNumber" ]) x.serial_number;
    ]

let untag_instance_profile_request_to_query path (x : untag_instance_profile_request) =
  List.concat
    [
      tag_key_list_type_to_query (List.append path [ "TagKeys" ]) x.tag_keys;
      instance_profile_name_type_to_query
        (List.append path [ "InstanceProfileName" ])
        x.instance_profile_name;
    ]

let tag_user_request_to_query path (x : tag_user_request) =
  List.concat
    [
      tag_list_type_to_query (List.append path [ "Tags" ]) x.tags;
      existing_user_name_type_to_query (List.append path [ "UserName" ]) x.user_name;
    ]

let tag_server_certificate_request_to_query path (x : tag_server_certificate_request) =
  List.concat
    [
      tag_list_type_to_query (List.append path [ "Tags" ]) x.tags;
      server_certificate_name_type_to_query
        (List.append path [ "ServerCertificateName" ])
        x.server_certificate_name;
    ]

let tag_saml_provider_request_to_query path (x : tag_saml_provider_request) =
  List.concat
    [
      tag_list_type_to_query (List.append path [ "Tags" ]) x.tags;
      arn_type_to_query (List.append path [ "SAMLProviderArn" ]) x.saml_provider_arn;
    ]

let tag_role_request_to_query path (x : tag_role_request) =
  List.concat
    [
      tag_list_type_to_query (List.append path [ "Tags" ]) x.tags;
      role_name_type_to_query (List.append path [ "RoleName" ]) x.role_name;
    ]

let tag_policy_request_to_query path (x : tag_policy_request) =
  List.concat
    [
      tag_list_type_to_query (List.append path [ "Tags" ]) x.tags;
      arn_type_to_query (List.append path [ "PolicyArn" ]) x.policy_arn;
    ]

let tag_open_id_connect_provider_request_to_query path (x : tag_open_id_connect_provider_request) =
  List.concat
    [
      tag_list_type_to_query (List.append path [ "Tags" ]) x.tags;
      arn_type_to_query
        (List.append path [ "OpenIDConnectProviderArn" ])
        x.open_id_connect_provider_arn;
    ]

let tag_mfa_device_request_to_query path (x : tag_mfa_device_request) =
  List.concat
    [
      tag_list_type_to_query (List.append path [ "Tags" ]) x.tags;
      serial_number_type_to_query (List.append path [ "SerialNumber" ]) x.serial_number;
    ]

let tag_instance_profile_request_to_query path (x : tag_instance_profile_request) =
  List.concat
    [
      tag_list_type_to_query (List.append path [ "Tags" ]) x.tags;
      instance_profile_name_type_to_query
        (List.append path [ "InstanceProfileName" ])
        x.instance_profile_name;
    ]

let simulation_policy_list_type_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" policy_document_type_to_query path
    xs

let action_name_type_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let action_name_list_type_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" action_name_type_to_query path xs

let resource_name_type_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let resource_name_list_type_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" resource_name_type_to_query path xs

let context_key_name_type_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let context_key_value_type_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let context_key_value_list_type_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" context_key_value_type_to_query path
    xs

let context_key_type_enum_to_query path (x : context_key_type_enum) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | DATE_LIST -> "dateList"
    | DATE -> "date"
    | BINARY_LIST -> "binaryList"
    | BINARY -> "binary"
    | IP_LIST -> "ipList"
    | IP -> "ip"
    | BOOLEAN_LIST -> "booleanList"
    | BOOLEAN -> "boolean"
    | NUMERIC_LIST -> "numericList"
    | NUMERIC -> "numeric"
    | STRING_LIST -> "stringList"
    | STRING -> "string"
    | Unknown_value v -> v)

let context_entry_to_query path (x : context_entry) =
  List.concat
    [
      (match x.context_key_type with
      | None -> []
      | Some v -> context_key_type_enum_to_query (List.append path [ "ContextKeyType" ]) v);
      (match x.context_key_values with
      | None -> []
      | Some v -> context_key_value_list_type_to_query (List.append path [ "ContextKeyValues" ]) v);
      (match x.context_key_name with
      | None -> []
      | Some v -> context_key_name_type_to_query (List.append path [ "ContextKeyName" ]) v);
    ]

let context_entry_list_type_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" context_entry_to_query path xs

let resource_handling_option_type_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let simulate_principal_policy_request_to_query path (x : simulate_principal_policy_request) =
  List.concat
    [
      (match x.marker with
      | None -> []
      | Some v -> marker_type_to_query (List.append path [ "Marker" ]) v);
      (match x.max_items with
      | None -> []
      | Some v -> max_items_type_to_query (List.append path [ "MaxItems" ]) v);
      (match x.resource_handling_option with
      | None -> []
      | Some v ->
          resource_handling_option_type_to_query (List.append path [ "ResourceHandlingOption" ]) v);
      (match x.context_entries with
      | None -> []
      | Some v -> context_entry_list_type_to_query (List.append path [ "ContextEntries" ]) v);
      (match x.caller_arn with
      | None -> []
      | Some v -> resource_name_type_to_query (List.append path [ "CallerArn" ]) v);
      (match x.resource_owner with
      | None -> []
      | Some v -> resource_name_type_to_query (List.append path [ "ResourceOwner" ]) v);
      (match x.resource_policy with
      | None -> []
      | Some v -> policy_document_type_to_query (List.append path [ "ResourcePolicy" ]) v);
      (match x.resource_arns with
      | None -> []
      | Some v -> resource_name_list_type_to_query (List.append path [ "ResourceArns" ]) v);
      action_name_list_type_to_query (List.append path [ "ActionNames" ]) x.action_names;
      (match x.permissions_boundary_policy_input_list with
      | None -> []
      | Some v ->
          simulation_policy_list_type_to_query
            (List.append path [ "PermissionsBoundaryPolicyInputList" ])
            v);
      (match x.policy_input_list with
      | None -> []
      | Some v -> simulation_policy_list_type_to_query (List.append path [ "PolicyInputList" ]) v);
      arn_type_to_query (List.append path [ "PolicySourceArn" ]) x.policy_source_arn;
    ]

let simulate_custom_policy_request_to_query path (x : simulate_custom_policy_request) =
  List.concat
    [
      (match x.marker with
      | None -> []
      | Some v -> marker_type_to_query (List.append path [ "Marker" ]) v);
      (match x.max_items with
      | None -> []
      | Some v -> max_items_type_to_query (List.append path [ "MaxItems" ]) v);
      (match x.resource_handling_option with
      | None -> []
      | Some v ->
          resource_handling_option_type_to_query (List.append path [ "ResourceHandlingOption" ]) v);
      (match x.context_entries with
      | None -> []
      | Some v -> context_entry_list_type_to_query (List.append path [ "ContextEntries" ]) v);
      (match x.caller_arn with
      | None -> []
      | Some v -> resource_name_type_to_query (List.append path [ "CallerArn" ]) v);
      (match x.resource_owner with
      | None -> []
      | Some v -> resource_name_type_to_query (List.append path [ "ResourceOwner" ]) v);
      (match x.resource_policy with
      | None -> []
      | Some v -> policy_document_type_to_query (List.append path [ "ResourcePolicy" ]) v);
      (match x.resource_arns with
      | None -> []
      | Some v -> resource_name_list_type_to_query (List.append path [ "ResourceArns" ]) v);
      action_name_list_type_to_query (List.append path [ "ActionNames" ]) x.action_names;
      (match x.permissions_boundary_policy_input_list with
      | None -> []
      | Some v ->
          simulation_policy_list_type_to_query
            (List.append path [ "PermissionsBoundaryPolicyInputList" ])
            v);
      simulation_policy_list_type_to_query
        (List.append path [ "PolicyInputList" ])
        x.policy_input_list;
    ]

let set_security_token_service_preferences_request_to_query path
    (x : set_security_token_service_preferences_request) =
  List.concat
    [
      global_endpoint_token_version_to_query
        (List.append path [ "GlobalEndpointTokenVersion" ])
        x.global_endpoint_token_version;
    ]

let set_default_policy_version_request_to_query path (x : set_default_policy_version_request) =
  List.concat
    [
      policy_version_id_type_to_query (List.append path [ "VersionId" ]) x.version_id;
      arn_type_to_query (List.append path [ "PolicyArn" ]) x.policy_arn;
    ]

let send_delegation_token_request_to_query path (x : send_delegation_token_request) =
  List.concat
    [
      delegation_request_id_type_to_query
        (List.append path [ "DelegationRequestId" ])
        x.delegation_request_id;
    ]

let saml_provider_name_type_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let resync_mfa_device_request_to_query path (x : resync_mfa_device_request) =
  List.concat
    [
      authentication_code_type_to_query
        (List.append path [ "AuthenticationCode2" ])
        x.authentication_code2;
      authentication_code_type_to_query
        (List.append path [ "AuthenticationCode1" ])
        x.authentication_code1;
      serial_number_type_to_query (List.append path [ "SerialNumber" ]) x.serial_number;
      existing_user_name_type_to_query (List.append path [ "UserName" ]) x.user_name;
    ]

let reset_service_specific_credential_request_to_query path
    (x : reset_service_specific_credential_request) =
  List.concat
    [
      service_specific_credential_id_to_query
        (List.append path [ "ServiceSpecificCredentialId" ])
        x.service_specific_credential_id;
      (match x.user_name with
      | None -> []
      | Some v -> user_name_type_to_query (List.append path [ "UserName" ]) v);
    ]

let remove_user_from_group_request_to_query path (x : remove_user_from_group_request) =
  List.concat
    [
      existing_user_name_type_to_query (List.append path [ "UserName" ]) x.user_name;
      group_name_type_to_query (List.append path [ "GroupName" ]) x.group_name;
    ]

let remove_role_from_instance_profile_request_to_query path
    (x : remove_role_from_instance_profile_request) =
  List.concat
    [
      role_name_type_to_query (List.append path [ "RoleName" ]) x.role_name;
      instance_profile_name_type_to_query
        (List.append path [ "InstanceProfileName" ])
        x.instance_profile_name;
    ]

let remove_client_id_from_open_id_connect_provider_request_to_query path
    (x : remove_client_id_from_open_id_connect_provider_request) =
  List.concat
    [
      client_id_type_to_query (List.append path [ "ClientID" ]) x.client_i_d;
      arn_type_to_query
        (List.append path [ "OpenIDConnectProviderArn" ])
        x.open_id_connect_provider_arn;
    ]

let reject_delegation_request_request_to_query path (x : reject_delegation_request_request) =
  List.concat
    [
      (match x.notes with
      | None -> []
      | Some v -> notes_type_to_query (List.append path [ "Notes" ]) v);
      delegation_request_id_type_to_query
        (List.append path [ "DelegationRequestId" ])
        x.delegation_request_id;
    ]

let put_user_policy_request_to_query path (x : put_user_policy_request) =
  List.concat
    [
      policy_document_type_to_query (List.append path [ "PolicyDocument" ]) x.policy_document;
      policy_name_type_to_query (List.append path [ "PolicyName" ]) x.policy_name;
      existing_user_name_type_to_query (List.append path [ "UserName" ]) x.user_name;
    ]

let put_user_permissions_boundary_request_to_query path (x : put_user_permissions_boundary_request)
    =
  List.concat
    [
      arn_type_to_query (List.append path [ "PermissionsBoundary" ]) x.permissions_boundary;
      user_name_type_to_query (List.append path [ "UserName" ]) x.user_name;
    ]

let put_role_policy_request_to_query path (x : put_role_policy_request) =
  List.concat
    [
      policy_document_type_to_query (List.append path [ "PolicyDocument" ]) x.policy_document;
      policy_name_type_to_query (List.append path [ "PolicyName" ]) x.policy_name;
      role_name_type_to_query (List.append path [ "RoleName" ]) x.role_name;
    ]

let put_role_permissions_boundary_request_to_query path (x : put_role_permissions_boundary_request)
    =
  List.concat
    [
      arn_type_to_query (List.append path [ "PermissionsBoundary" ]) x.permissions_boundary;
      role_name_type_to_query (List.append path [ "RoleName" ]) x.role_name;
    ]

let put_group_policy_request_to_query path (x : put_group_policy_request) =
  List.concat
    [
      policy_document_type_to_query (List.append path [ "PolicyDocument" ]) x.policy_document;
      policy_name_type_to_query (List.append path [ "PolicyName" ]) x.policy_name;
      group_name_type_to_query (List.append path [ "GroupName" ]) x.group_name;
    ]

let policy_usage_type_to_query path (x : policy_usage_type) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | PermissionsBoundary -> "PermissionsBoundary"
    | PermissionsPolicy -> "PermissionsPolicy"
    | Unknown_value v -> v)

let open_id_connect_provider_url_type_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let list_virtual_mfa_devices_request_to_query path (x : list_virtual_mfa_devices_request) =
  List.concat
    [
      (match x.max_items with
      | None -> []
      | Some v -> max_items_type_to_query (List.append path [ "MaxItems" ]) v);
      (match x.marker with
      | None -> []
      | Some v -> marker_type_to_query (List.append path [ "Marker" ]) v);
      (match x.assignment_status with
      | None -> []
      | Some v -> assignment_status_type_to_query (List.append path [ "AssignmentStatus" ]) v);
    ]

let list_users_request_to_query path (x : list_users_request) =
  List.concat
    [
      (match x.max_items with
      | None -> []
      | Some v -> max_items_type_to_query (List.append path [ "MaxItems" ]) v);
      (match x.marker with
      | None -> []
      | Some v -> marker_type_to_query (List.append path [ "Marker" ]) v);
      (match x.path_prefix with
      | None -> []
      | Some v -> path_prefix_type_to_query (List.append path [ "PathPrefix" ]) v);
    ]

let list_user_tags_request_to_query path (x : list_user_tags_request) =
  List.concat
    [
      (match x.max_items with
      | None -> []
      | Some v -> max_items_type_to_query (List.append path [ "MaxItems" ]) v);
      (match x.marker with
      | None -> []
      | Some v -> marker_type_to_query (List.append path [ "Marker" ]) v);
      existing_user_name_type_to_query (List.append path [ "UserName" ]) x.user_name;
    ]

let list_user_policies_request_to_query path (x : list_user_policies_request) =
  List.concat
    [
      (match x.max_items with
      | None -> []
      | Some v -> max_items_type_to_query (List.append path [ "MaxItems" ]) v);
      (match x.marker with
      | None -> []
      | Some v -> marker_type_to_query (List.append path [ "Marker" ]) v);
      existing_user_name_type_to_query (List.append path [ "UserName" ]) x.user_name;
    ]

let list_signing_certificates_request_to_query path (x : list_signing_certificates_request) =
  List.concat
    [
      (match x.max_items with
      | None -> []
      | Some v -> max_items_type_to_query (List.append path [ "MaxItems" ]) v);
      (match x.marker with
      | None -> []
      | Some v -> marker_type_to_query (List.append path [ "Marker" ]) v);
      (match x.user_name with
      | None -> []
      | Some v -> existing_user_name_type_to_query (List.append path [ "UserName" ]) v);
    ]

let list_service_specific_credentials_request_to_query path
    (x : list_service_specific_credentials_request) =
  List.concat
    [
      (match x.max_items with
      | None -> []
      | Some v -> max_items_type_to_query (List.append path [ "MaxItems" ]) v);
      (match x.marker with
      | None -> []
      | Some v -> marker_type_to_query (List.append path [ "Marker" ]) v);
      (match x.all_users with
      | None -> []
      | Some v -> all_users_to_query (List.append path [ "AllUsers" ]) v);
      (match x.service_name with
      | None -> []
      | Some v -> service_name_to_query (List.append path [ "ServiceName" ]) v);
      (match x.user_name with
      | None -> []
      | Some v -> user_name_type_to_query (List.append path [ "UserName" ]) v);
    ]

let list_server_certificates_request_to_query path (x : list_server_certificates_request) =
  List.concat
    [
      (match x.max_items with
      | None -> []
      | Some v -> max_items_type_to_query (List.append path [ "MaxItems" ]) v);
      (match x.marker with
      | None -> []
      | Some v -> marker_type_to_query (List.append path [ "Marker" ]) v);
      (match x.path_prefix with
      | None -> []
      | Some v -> path_prefix_type_to_query (List.append path [ "PathPrefix" ]) v);
    ]

let list_server_certificate_tags_request_to_query path (x : list_server_certificate_tags_request) =
  List.concat
    [
      (match x.max_items with
      | None -> []
      | Some v -> max_items_type_to_query (List.append path [ "MaxItems" ]) v);
      (match x.marker with
      | None -> []
      | Some v -> marker_type_to_query (List.append path [ "Marker" ]) v);
      server_certificate_name_type_to_query
        (List.append path [ "ServerCertificateName" ])
        x.server_certificate_name;
    ]

let list_ssh_public_keys_request_to_query path (x : list_ssh_public_keys_request) =
  List.concat
    [
      (match x.max_items with
      | None -> []
      | Some v -> max_items_type_to_query (List.append path [ "MaxItems" ]) v);
      (match x.marker with
      | None -> []
      | Some v -> marker_type_to_query (List.append path [ "Marker" ]) v);
      (match x.user_name with
      | None -> []
      | Some v -> user_name_type_to_query (List.append path [ "UserName" ]) v);
    ]

let list_saml_providers_request_to_query path _x = []

let list_saml_provider_tags_request_to_query path (x : list_saml_provider_tags_request) =
  List.concat
    [
      (match x.max_items with
      | None -> []
      | Some v -> max_items_type_to_query (List.append path [ "MaxItems" ]) v);
      (match x.marker with
      | None -> []
      | Some v -> marker_type_to_query (List.append path [ "Marker" ]) v);
      arn_type_to_query (List.append path [ "SAMLProviderArn" ]) x.saml_provider_arn;
    ]

let list_roles_request_to_query path (x : list_roles_request) =
  List.concat
    [
      (match x.max_items with
      | None -> []
      | Some v -> max_items_type_to_query (List.append path [ "MaxItems" ]) v);
      (match x.marker with
      | None -> []
      | Some v -> marker_type_to_query (List.append path [ "Marker" ]) v);
      (match x.path_prefix with
      | None -> []
      | Some v -> path_prefix_type_to_query (List.append path [ "PathPrefix" ]) v);
    ]

let list_role_tags_request_to_query path (x : list_role_tags_request) =
  List.concat
    [
      (match x.max_items with
      | None -> []
      | Some v -> max_items_type_to_query (List.append path [ "MaxItems" ]) v);
      (match x.marker with
      | None -> []
      | Some v -> marker_type_to_query (List.append path [ "Marker" ]) v);
      role_name_type_to_query (List.append path [ "RoleName" ]) x.role_name;
    ]

let list_role_policies_request_to_query path (x : list_role_policies_request) =
  List.concat
    [
      (match x.max_items with
      | None -> []
      | Some v -> max_items_type_to_query (List.append path [ "MaxItems" ]) v);
      (match x.marker with
      | None -> []
      | Some v -> marker_type_to_query (List.append path [ "Marker" ]) v);
      role_name_type_to_query (List.append path [ "RoleName" ]) x.role_name;
    ]

let list_policy_versions_request_to_query path (x : list_policy_versions_request) =
  List.concat
    [
      (match x.max_items with
      | None -> []
      | Some v -> max_items_type_to_query (List.append path [ "MaxItems" ]) v);
      (match x.marker with
      | None -> []
      | Some v -> marker_type_to_query (List.append path [ "Marker" ]) v);
      arn_type_to_query (List.append path [ "PolicyArn" ]) x.policy_arn;
    ]

let list_policy_tags_request_to_query path (x : list_policy_tags_request) =
  List.concat
    [
      (match x.max_items with
      | None -> []
      | Some v -> max_items_type_to_query (List.append path [ "MaxItems" ]) v);
      (match x.marker with
      | None -> []
      | Some v -> marker_type_to_query (List.append path [ "Marker" ]) v);
      arn_type_to_query (List.append path [ "PolicyArn" ]) x.policy_arn;
    ]

let list_policies_request_to_query path (x : list_policies_request) =
  List.concat
    [
      (match x.max_items with
      | None -> []
      | Some v -> max_items_type_to_query (List.append path [ "MaxItems" ]) v);
      (match x.marker with
      | None -> []
      | Some v -> marker_type_to_query (List.append path [ "Marker" ]) v);
      (match x.policy_usage_filter with
      | None -> []
      | Some v -> policy_usage_type_to_query (List.append path [ "PolicyUsageFilter" ]) v);
      (match x.path_prefix with
      | None -> []
      | Some v -> policy_path_type_to_query (List.append path [ "PathPrefix" ]) v);
      (match x.only_attached with
      | None -> []
      | Some v -> boolean_type_to_query (List.append path [ "OnlyAttached" ]) v);
      (match x.scope with
      | None -> []
      | Some v -> policy_scope_type_to_query (List.append path [ "Scope" ]) v);
    ]

let list_policies_granting_service_access_request_to_query path
    (x : list_policies_granting_service_access_request) =
  List.concat
    [
      service_namespace_list_type_to_query
        (List.append path [ "ServiceNamespaces" ])
        x.service_namespaces;
      arn_type_to_query (List.append path [ "Arn" ]) x.arn;
      (match x.marker with
      | None -> []
      | Some v -> marker_type_to_query (List.append path [ "Marker" ]) v);
    ]

let list_organizations_features_request_to_query path _x = []
let list_open_id_connect_providers_request_to_query path _x = []

let list_open_id_connect_provider_tags_request_to_query path
    (x : list_open_id_connect_provider_tags_request) =
  List.concat
    [
      (match x.max_items with
      | None -> []
      | Some v -> max_items_type_to_query (List.append path [ "MaxItems" ]) v);
      (match x.marker with
      | None -> []
      | Some v -> marker_type_to_query (List.append path [ "Marker" ]) v);
      arn_type_to_query
        (List.append path [ "OpenIDConnectProviderArn" ])
        x.open_id_connect_provider_arn;
    ]

let list_mfa_devices_request_to_query path (x : list_mfa_devices_request) =
  List.concat
    [
      (match x.max_items with
      | None -> []
      | Some v -> max_items_type_to_query (List.append path [ "MaxItems" ]) v);
      (match x.marker with
      | None -> []
      | Some v -> marker_type_to_query (List.append path [ "Marker" ]) v);
      (match x.user_name with
      | None -> []
      | Some v -> existing_user_name_type_to_query (List.append path [ "UserName" ]) v);
    ]

let list_mfa_device_tags_request_to_query path (x : list_mfa_device_tags_request) =
  List.concat
    [
      (match x.max_items with
      | None -> []
      | Some v -> max_items_type_to_query (List.append path [ "MaxItems" ]) v);
      (match x.marker with
      | None -> []
      | Some v -> marker_type_to_query (List.append path [ "Marker" ]) v);
      serial_number_type_to_query (List.append path [ "SerialNumber" ]) x.serial_number;
    ]

let list_instance_profiles_request_to_query path (x : list_instance_profiles_request) =
  List.concat
    [
      (match x.max_items with
      | None -> []
      | Some v -> max_items_type_to_query (List.append path [ "MaxItems" ]) v);
      (match x.marker with
      | None -> []
      | Some v -> marker_type_to_query (List.append path [ "Marker" ]) v);
      (match x.path_prefix with
      | None -> []
      | Some v -> path_prefix_type_to_query (List.append path [ "PathPrefix" ]) v);
    ]

let list_instance_profiles_for_role_request_to_query path
    (x : list_instance_profiles_for_role_request) =
  List.concat
    [
      (match x.max_items with
      | None -> []
      | Some v -> max_items_type_to_query (List.append path [ "MaxItems" ]) v);
      (match x.marker with
      | None -> []
      | Some v -> marker_type_to_query (List.append path [ "Marker" ]) v);
      role_name_type_to_query (List.append path [ "RoleName" ]) x.role_name;
    ]

let list_instance_profile_tags_request_to_query path (x : list_instance_profile_tags_request) =
  List.concat
    [
      (match x.max_items with
      | None -> []
      | Some v -> max_items_type_to_query (List.append path [ "MaxItems" ]) v);
      (match x.marker with
      | None -> []
      | Some v -> marker_type_to_query (List.append path [ "Marker" ]) v);
      instance_profile_name_type_to_query
        (List.append path [ "InstanceProfileName" ])
        x.instance_profile_name;
    ]

let list_groups_request_to_query path (x : list_groups_request) =
  List.concat
    [
      (match x.max_items with
      | None -> []
      | Some v -> max_items_type_to_query (List.append path [ "MaxItems" ]) v);
      (match x.marker with
      | None -> []
      | Some v -> marker_type_to_query (List.append path [ "Marker" ]) v);
      (match x.path_prefix with
      | None -> []
      | Some v -> path_prefix_type_to_query (List.append path [ "PathPrefix" ]) v);
    ]

let list_groups_for_user_request_to_query path (x : list_groups_for_user_request) =
  List.concat
    [
      (match x.max_items with
      | None -> []
      | Some v -> max_items_type_to_query (List.append path [ "MaxItems" ]) v);
      (match x.marker with
      | None -> []
      | Some v -> marker_type_to_query (List.append path [ "Marker" ]) v);
      existing_user_name_type_to_query (List.append path [ "UserName" ]) x.user_name;
    ]

let list_group_policies_request_to_query path (x : list_group_policies_request) =
  List.concat
    [
      (match x.max_items with
      | None -> []
      | Some v -> max_items_type_to_query (List.append path [ "MaxItems" ]) v);
      (match x.marker with
      | None -> []
      | Some v -> marker_type_to_query (List.append path [ "Marker" ]) v);
      group_name_type_to_query (List.append path [ "GroupName" ]) x.group_name;
    ]

let list_entities_for_policy_request_to_query path (x : list_entities_for_policy_request) =
  List.concat
    [
      (match x.max_items with
      | None -> []
      | Some v -> max_items_type_to_query (List.append path [ "MaxItems" ]) v);
      (match x.marker with
      | None -> []
      | Some v -> marker_type_to_query (List.append path [ "Marker" ]) v);
      (match x.policy_usage_filter with
      | None -> []
      | Some v -> policy_usage_type_to_query (List.append path [ "PolicyUsageFilter" ]) v);
      (match x.path_prefix with
      | None -> []
      | Some v -> path_type_to_query (List.append path [ "PathPrefix" ]) v);
      (match x.entity_filter with
      | None -> []
      | Some v -> entity_type_to_query (List.append path [ "EntityFilter" ]) v);
      arn_type_to_query (List.append path [ "PolicyArn" ]) x.policy_arn;
    ]

let list_delegation_requests_request_to_query path (x : list_delegation_requests_request) =
  List.concat
    [
      (match x.max_items with
      | None -> []
      | Some v -> max_items_type_to_query (List.append path [ "MaxItems" ]) v);
      (match x.marker with
      | None -> []
      | Some v -> marker_type_to_query (List.append path [ "Marker" ]) v);
      (match x.owner_id with
      | None -> []
      | Some v -> owner_id_type_to_query (List.append path [ "OwnerId" ]) v);
    ]

let list_attached_user_policies_request_to_query path (x : list_attached_user_policies_request) =
  List.concat
    [
      (match x.max_items with
      | None -> []
      | Some v -> max_items_type_to_query (List.append path [ "MaxItems" ]) v);
      (match x.marker with
      | None -> []
      | Some v -> marker_type_to_query (List.append path [ "Marker" ]) v);
      (match x.path_prefix with
      | None -> []
      | Some v -> policy_path_type_to_query (List.append path [ "PathPrefix" ]) v);
      user_name_type_to_query (List.append path [ "UserName" ]) x.user_name;
    ]

let list_attached_role_policies_request_to_query path (x : list_attached_role_policies_request) =
  List.concat
    [
      (match x.max_items with
      | None -> []
      | Some v -> max_items_type_to_query (List.append path [ "MaxItems" ]) v);
      (match x.marker with
      | None -> []
      | Some v -> marker_type_to_query (List.append path [ "Marker" ]) v);
      (match x.path_prefix with
      | None -> []
      | Some v -> policy_path_type_to_query (List.append path [ "PathPrefix" ]) v);
      role_name_type_to_query (List.append path [ "RoleName" ]) x.role_name;
    ]

let list_attached_group_policies_request_to_query path (x : list_attached_group_policies_request) =
  List.concat
    [
      (match x.max_items with
      | None -> []
      | Some v -> max_items_type_to_query (List.append path [ "MaxItems" ]) v);
      (match x.marker with
      | None -> []
      | Some v -> marker_type_to_query (List.append path [ "Marker" ]) v);
      (match x.path_prefix with
      | None -> []
      | Some v -> policy_path_type_to_query (List.append path [ "PathPrefix" ]) v);
      group_name_type_to_query (List.append path [ "GroupName" ]) x.group_name;
    ]

let list_account_aliases_request_to_query path (x : list_account_aliases_request) =
  List.concat
    [
      (match x.max_items with
      | None -> []
      | Some v -> max_items_type_to_query (List.append path [ "MaxItems" ]) v);
      (match x.marker with
      | None -> []
      | Some v -> marker_type_to_query (List.append path [ "Marker" ]) v);
    ]

let list_access_keys_request_to_query path (x : list_access_keys_request) =
  List.concat
    [
      (match x.max_items with
      | None -> []
      | Some v -> max_items_type_to_query (List.append path [ "MaxItems" ]) v);
      (match x.marker with
      | None -> []
      | Some v -> marker_type_to_query (List.append path [ "Marker" ]) v);
      (match x.user_name with
      | None -> []
      | Some v -> existing_user_name_type_to_query (List.append path [ "UserName" ]) v);
    ]

let get_user_request_to_query path (x : get_user_request) =
  List.concat
    [
      (match x.user_name with
      | None -> []
      | Some v -> existing_user_name_type_to_query (List.append path [ "UserName" ]) v);
    ]

let get_user_policy_request_to_query path (x : get_user_policy_request) =
  List.concat
    [
      policy_name_type_to_query (List.append path [ "PolicyName" ]) x.policy_name;
      existing_user_name_type_to_query (List.append path [ "UserName" ]) x.user_name;
    ]

let deletion_task_id_type_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let get_service_linked_role_deletion_status_request_to_query path
    (x : get_service_linked_role_deletion_status_request) =
  List.concat
    [ deletion_task_id_type_to_query (List.append path [ "DeletionTaskId" ]) x.deletion_task_id ]

let get_service_last_accessed_details_with_entities_request_to_query path
    (x : get_service_last_accessed_details_with_entities_request) =
  List.concat
    [
      (match x.marker with
      | None -> []
      | Some v -> marker_type_to_query (List.append path [ "Marker" ]) v);
      (match x.max_items with
      | None -> []
      | Some v -> max_items_type_to_query (List.append path [ "MaxItems" ]) v);
      service_namespace_type_to_query (List.append path [ "ServiceNamespace" ]) x.service_namespace;
      job_id_type_to_query (List.append path [ "JobId" ]) x.job_id;
    ]

let access_advisor_usage_granularity_type_to_query path (x : access_advisor_usage_granularity_type)
    =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | ACTION_LEVEL -> "ACTION_LEVEL"
    | SERVICE_LEVEL -> "SERVICE_LEVEL"
    | Unknown_value v -> v)

let get_service_last_accessed_details_request_to_query path
    (x : get_service_last_accessed_details_request) =
  List.concat
    [
      (match x.marker with
      | None -> []
      | Some v -> marker_type_to_query (List.append path [ "Marker" ]) v);
      (match x.max_items with
      | None -> []
      | Some v -> max_items_type_to_query (List.append path [ "MaxItems" ]) v);
      job_id_type_to_query (List.append path [ "JobId" ]) x.job_id;
    ]

let get_server_certificate_request_to_query path (x : get_server_certificate_request) =
  List.concat
    [
      server_certificate_name_type_to_query
        (List.append path [ "ServerCertificateName" ])
        x.server_certificate_name;
    ]

let get_ssh_public_key_request_to_query path (x : get_ssh_public_key_request) =
  List.concat
    [
      encoding_type_to_query (List.append path [ "Encoding" ]) x.encoding;
      public_key_id_type_to_query (List.append path [ "SSHPublicKeyId" ]) x.ssh_public_key_id;
      user_name_type_to_query (List.append path [ "UserName" ]) x.user_name;
    ]

let get_saml_provider_request_to_query path (x : get_saml_provider_request) =
  List.concat [ arn_type_to_query (List.append path [ "SAMLProviderArn" ]) x.saml_provider_arn ]

let get_role_request_to_query path (x : get_role_request) =
  List.concat [ role_name_type_to_query (List.append path [ "RoleName" ]) x.role_name ]

let get_role_policy_request_to_query path (x : get_role_policy_request) =
  List.concat
    [
      policy_name_type_to_query (List.append path [ "PolicyName" ]) x.policy_name;
      role_name_type_to_query (List.append path [ "RoleName" ]) x.role_name;
    ]

let get_policy_version_request_to_query path (x : get_policy_version_request) =
  List.concat
    [
      policy_version_id_type_to_query (List.append path [ "VersionId" ]) x.version_id;
      arn_type_to_query (List.append path [ "PolicyArn" ]) x.policy_arn;
    ]

let get_policy_request_to_query path (x : get_policy_request) =
  List.concat [ arn_type_to_query (List.append path [ "PolicyArn" ]) x.policy_arn ]

let get_organizations_access_report_request_to_query path
    (x : get_organizations_access_report_request) =
  List.concat
    [
      (match x.sort_key with
      | None -> []
      | Some v -> sort_key_type_to_query (List.append path [ "SortKey" ]) v);
      (match x.marker with
      | None -> []
      | Some v -> marker_type_to_query (List.append path [ "Marker" ]) v);
      (match x.max_items with
      | None -> []
      | Some v -> max_items_type_to_query (List.append path [ "MaxItems" ]) v);
      job_id_type_to_query (List.append path [ "JobId" ]) x.job_id;
    ]

let get_open_id_connect_provider_request_to_query path (x : get_open_id_connect_provider_request) =
  List.concat
    [
      arn_type_to_query
        (List.append path [ "OpenIDConnectProviderArn" ])
        x.open_id_connect_provider_arn;
    ]

let get_mfa_device_request_to_query path (x : get_mfa_device_request) =
  List.concat
    [
      (match x.user_name with
      | None -> []
      | Some v -> user_name_type_to_query (List.append path [ "UserName" ]) v);
      serial_number_type_to_query (List.append path [ "SerialNumber" ]) x.serial_number;
    ]

let get_login_profile_request_to_query path (x : get_login_profile_request) =
  List.concat
    [
      (match x.user_name with
      | None -> []
      | Some v -> user_name_type_to_query (List.append path [ "UserName" ]) v);
    ]

let get_instance_profile_request_to_query path (x : get_instance_profile_request) =
  List.concat
    [
      instance_profile_name_type_to_query
        (List.append path [ "InstanceProfileName" ])
        x.instance_profile_name;
    ]

let get_human_readable_summary_request_to_query path (x : get_human_readable_summary_request) =
  List.concat
    [
      (match x.locale with
      | None -> []
      | Some v -> locale_type_to_query (List.append path [ "Locale" ]) v);
      arn_type_to_query (List.append path [ "EntityArn" ]) x.entity_arn;
    ]

let get_group_request_to_query path (x : get_group_request) =
  List.concat
    [
      (match x.max_items with
      | None -> []
      | Some v -> max_items_type_to_query (List.append path [ "MaxItems" ]) v);
      (match x.marker with
      | None -> []
      | Some v -> marker_type_to_query (List.append path [ "Marker" ]) v);
      group_name_type_to_query (List.append path [ "GroupName" ]) x.group_name;
    ]

let get_group_policy_request_to_query path (x : get_group_policy_request) =
  List.concat
    [
      policy_name_type_to_query (List.append path [ "PolicyName" ]) x.policy_name;
      group_name_type_to_query (List.append path [ "GroupName" ]) x.group_name;
    ]

let get_delegation_request_request_to_query path (x : get_delegation_request_request) =
  List.concat
    [
      (match x.delegation_permission_check with
      | None -> []
      | Some v -> boolean_type_to_query (List.append path [ "DelegationPermissionCheck" ]) v);
      delegation_request_id_type_to_query
        (List.append path [ "DelegationRequestId" ])
        x.delegation_request_id;
    ]

let get_context_keys_for_principal_policy_request_to_query path
    (x : get_context_keys_for_principal_policy_request) =
  List.concat
    [
      (match x.policy_input_list with
      | None -> []
      | Some v -> simulation_policy_list_type_to_query (List.append path [ "PolicyInputList" ]) v);
      arn_type_to_query (List.append path [ "PolicySourceArn" ]) x.policy_source_arn;
    ]

let get_context_keys_for_custom_policy_request_to_query path
    (x : get_context_keys_for_custom_policy_request) =
  List.concat
    [
      simulation_policy_list_type_to_query
        (List.append path [ "PolicyInputList" ])
        x.policy_input_list;
    ]

let get_account_authorization_details_request_to_query path
    (x : get_account_authorization_details_request) =
  List.concat
    [
      (match x.marker with
      | None -> []
      | Some v -> marker_type_to_query (List.append path [ "Marker" ]) v);
      (match x.max_items with
      | None -> []
      | Some v -> max_items_type_to_query (List.append path [ "MaxItems" ]) v);
      (match x.filter with
      | None -> []
      | Some v -> entity_list_type_to_query (List.append path [ "Filter" ]) v);
    ]

let get_access_key_last_used_request_to_query path (x : get_access_key_last_used_request) =
  List.concat [ access_key_id_type_to_query (List.append path [ "AccessKeyId" ]) x.access_key_id ]

let generate_service_last_accessed_details_request_to_query path
    (x : generate_service_last_accessed_details_request) =
  List.concat
    [
      (match x.granularity with
      | None -> []
      | Some v ->
          access_advisor_usage_granularity_type_to_query (List.append path [ "Granularity" ]) v);
      arn_type_to_query (List.append path [ "Arn" ]) x.arn;
    ]

let generate_organizations_access_report_request_to_query path
    (x : generate_organizations_access_report_request) =
  List.concat
    [
      (match x.organizations_policy_id with
      | None -> []
      | Some v ->
          organizations_policy_id_type_to_query (List.append path [ "OrganizationsPolicyId" ]) v);
      organizations_entity_path_type_to_query (List.append path [ "EntityPath" ]) x.entity_path;
    ]

let enable_organizations_root_sessions_request_to_query path _x = []
let enable_organizations_root_credentials_management_request_to_query path _x = []

let enable_mfa_device_request_to_query path (x : enable_mfa_device_request) =
  List.concat
    [
      authentication_code_type_to_query
        (List.append path [ "AuthenticationCode2" ])
        x.authentication_code2;
      authentication_code_type_to_query
        (List.append path [ "AuthenticationCode1" ])
        x.authentication_code1;
      serial_number_type_to_query (List.append path [ "SerialNumber" ]) x.serial_number;
      existing_user_name_type_to_query (List.append path [ "UserName" ]) x.user_name;
    ]

let disable_organizations_root_sessions_request_to_query path _x = []
let disable_organizations_root_credentials_management_request_to_query path _x = []

let detach_user_policy_request_to_query path (x : detach_user_policy_request) =
  List.concat
    [
      arn_type_to_query (List.append path [ "PolicyArn" ]) x.policy_arn;
      user_name_type_to_query (List.append path [ "UserName" ]) x.user_name;
    ]

let detach_role_policy_request_to_query path (x : detach_role_policy_request) =
  List.concat
    [
      arn_type_to_query (List.append path [ "PolicyArn" ]) x.policy_arn;
      role_name_type_to_query (List.append path [ "RoleName" ]) x.role_name;
    ]

let detach_group_policy_request_to_query path (x : detach_group_policy_request) =
  List.concat
    [
      arn_type_to_query (List.append path [ "PolicyArn" ]) x.policy_arn;
      group_name_type_to_query (List.append path [ "GroupName" ]) x.group_name;
    ]

let delete_virtual_mfa_device_request_to_query path (x : delete_virtual_mfa_device_request) =
  List.concat [ serial_number_type_to_query (List.append path [ "SerialNumber" ]) x.serial_number ]

let delete_user_request_to_query path (x : delete_user_request) =
  List.concat [ existing_user_name_type_to_query (List.append path [ "UserName" ]) x.user_name ]

let delete_user_policy_request_to_query path (x : delete_user_policy_request) =
  List.concat
    [
      policy_name_type_to_query (List.append path [ "PolicyName" ]) x.policy_name;
      existing_user_name_type_to_query (List.append path [ "UserName" ]) x.user_name;
    ]

let delete_user_permissions_boundary_request_to_query path
    (x : delete_user_permissions_boundary_request) =
  List.concat [ user_name_type_to_query (List.append path [ "UserName" ]) x.user_name ]

let delete_signing_certificate_request_to_query path (x : delete_signing_certificate_request) =
  List.concat
    [
      certificate_id_type_to_query (List.append path [ "CertificateId" ]) x.certificate_id;
      (match x.user_name with
      | None -> []
      | Some v -> existing_user_name_type_to_query (List.append path [ "UserName" ]) v);
    ]

let delete_service_specific_credential_request_to_query path
    (x : delete_service_specific_credential_request) =
  List.concat
    [
      service_specific_credential_id_to_query
        (List.append path [ "ServiceSpecificCredentialId" ])
        x.service_specific_credential_id;
      (match x.user_name with
      | None -> []
      | Some v -> user_name_type_to_query (List.append path [ "UserName" ]) v);
    ]

let delete_service_linked_role_request_to_query path (x : delete_service_linked_role_request) =
  List.concat [ role_name_type_to_query (List.append path [ "RoleName" ]) x.role_name ]

let delete_server_certificate_request_to_query path (x : delete_server_certificate_request) =
  List.concat
    [
      server_certificate_name_type_to_query
        (List.append path [ "ServerCertificateName" ])
        x.server_certificate_name;
    ]

let delete_ssh_public_key_request_to_query path (x : delete_ssh_public_key_request) =
  List.concat
    [
      public_key_id_type_to_query (List.append path [ "SSHPublicKeyId" ]) x.ssh_public_key_id;
      user_name_type_to_query (List.append path [ "UserName" ]) x.user_name;
    ]

let delete_saml_provider_request_to_query path (x : delete_saml_provider_request) =
  List.concat [ arn_type_to_query (List.append path [ "SAMLProviderArn" ]) x.saml_provider_arn ]

let delete_role_request_to_query path (x : delete_role_request) =
  List.concat [ role_name_type_to_query (List.append path [ "RoleName" ]) x.role_name ]

let delete_role_policy_request_to_query path (x : delete_role_policy_request) =
  List.concat
    [
      policy_name_type_to_query (List.append path [ "PolicyName" ]) x.policy_name;
      role_name_type_to_query (List.append path [ "RoleName" ]) x.role_name;
    ]

let delete_role_permissions_boundary_request_to_query path
    (x : delete_role_permissions_boundary_request) =
  List.concat [ role_name_type_to_query (List.append path [ "RoleName" ]) x.role_name ]

let delete_policy_version_request_to_query path (x : delete_policy_version_request) =
  List.concat
    [
      policy_version_id_type_to_query (List.append path [ "VersionId" ]) x.version_id;
      arn_type_to_query (List.append path [ "PolicyArn" ]) x.policy_arn;
    ]

let delete_policy_request_to_query path (x : delete_policy_request) =
  List.concat [ arn_type_to_query (List.append path [ "PolicyArn" ]) x.policy_arn ]

let delete_open_id_connect_provider_request_to_query path
    (x : delete_open_id_connect_provider_request) =
  List.concat
    [
      arn_type_to_query
        (List.append path [ "OpenIDConnectProviderArn" ])
        x.open_id_connect_provider_arn;
    ]

let delete_login_profile_request_to_query path (x : delete_login_profile_request) =
  List.concat
    [
      (match x.user_name with
      | None -> []
      | Some v -> user_name_type_to_query (List.append path [ "UserName" ]) v);
    ]

let delete_instance_profile_request_to_query path (x : delete_instance_profile_request) =
  List.concat
    [
      instance_profile_name_type_to_query
        (List.append path [ "InstanceProfileName" ])
        x.instance_profile_name;
    ]

let delete_group_request_to_query path (x : delete_group_request) =
  List.concat [ group_name_type_to_query (List.append path [ "GroupName" ]) x.group_name ]

let delete_group_policy_request_to_query path (x : delete_group_policy_request) =
  List.concat
    [
      policy_name_type_to_query (List.append path [ "PolicyName" ]) x.policy_name;
      group_name_type_to_query (List.append path [ "GroupName" ]) x.group_name;
    ]

let delete_account_alias_request_to_query path (x : delete_account_alias_request) =
  List.concat [ account_alias_type_to_query (List.append path [ "AccountAlias" ]) x.account_alias ]

let delete_access_key_request_to_query path (x : delete_access_key_request) =
  List.concat
    [
      access_key_id_type_to_query (List.append path [ "AccessKeyId" ]) x.access_key_id;
      (match x.user_name with
      | None -> []
      | Some v -> existing_user_name_type_to_query (List.append path [ "UserName" ]) v);
    ]

let deactivate_mfa_device_request_to_query path (x : deactivate_mfa_device_request) =
  List.concat
    [
      serial_number_type_to_query (List.append path [ "SerialNumber" ]) x.serial_number;
      (match x.user_name with
      | None -> []
      | Some v -> existing_user_name_type_to_query (List.append path [ "UserName" ]) v);
    ]

let create_virtual_mfa_device_request_to_query path (x : create_virtual_mfa_device_request) =
  List.concat
    [
      (match x.tags with
      | None -> []
      | Some v -> tag_list_type_to_query (List.append path [ "Tags" ]) v);
      virtual_mfa_device_name_to_query
        (List.append path [ "VirtualMFADeviceName" ])
        x.virtual_mfa_device_name;
      (match x.path with
      | None -> []
      | Some v -> path_type_to_query (List.append path [ "Path" ]) v);
    ]

let create_user_request_to_query path (x : create_user_request) =
  List.concat
    [
      (match x.tags with
      | None -> []
      | Some v -> tag_list_type_to_query (List.append path [ "Tags" ]) v);
      (match x.permissions_boundary with
      | None -> []
      | Some v -> arn_type_to_query (List.append path [ "PermissionsBoundary" ]) v);
      user_name_type_to_query (List.append path [ "UserName" ]) x.user_name;
      (match x.path with
      | None -> []
      | Some v -> path_type_to_query (List.append path [ "Path" ]) v);
    ]

let create_service_specific_credential_request_to_query path
    (x : create_service_specific_credential_request) =
  List.concat
    [
      (match x.credential_age_days with
      | None -> []
      | Some v -> credential_age_days_to_query (List.append path [ "CredentialAgeDays" ]) v);
      service_name_to_query (List.append path [ "ServiceName" ]) x.service_name;
      user_name_type_to_query (List.append path [ "UserName" ]) x.user_name;
    ]

let create_service_linked_role_request_to_query path (x : create_service_linked_role_request) =
  List.concat
    [
      (match x.custom_suffix with
      | None -> []
      | Some v -> custom_suffix_type_to_query (List.append path [ "CustomSuffix" ]) v);
      (match x.description with
      | None -> []
      | Some v -> role_description_type_to_query (List.append path [ "Description" ]) v);
      group_name_type_to_query (List.append path [ "AWSServiceName" ]) x.aws_service_name;
    ]

let create_saml_provider_request_to_query path (x : create_saml_provider_request) =
  List.concat
    [
      (match x.add_private_key with
      | None -> []
      | Some v -> private_key_type_to_query (List.append path [ "AddPrivateKey" ]) v);
      (match x.assertion_encryption_mode with
      | None -> []
      | Some v ->
          assertion_encryption_mode_type_to_query (List.append path [ "AssertionEncryptionMode" ]) v);
      (match x.tags with
      | None -> []
      | Some v -> tag_list_type_to_query (List.append path [ "Tags" ]) v);
      saml_provider_name_type_to_query (List.append path [ "Name" ]) x.name;
      saml_metadata_document_type_to_query
        (List.append path [ "SAMLMetadataDocument" ])
        x.saml_metadata_document;
    ]

let create_role_request_to_query path (x : create_role_request) =
  List.concat
    [
      (match x.tags with
      | None -> []
      | Some v -> tag_list_type_to_query (List.append path [ "Tags" ]) v);
      (match x.permissions_boundary with
      | None -> []
      | Some v -> arn_type_to_query (List.append path [ "PermissionsBoundary" ]) v);
      (match x.max_session_duration with
      | None -> []
      | Some v ->
          role_max_session_duration_type_to_query (List.append path [ "MaxSessionDuration" ]) v);
      (match x.description with
      | None -> []
      | Some v -> role_description_type_to_query (List.append path [ "Description" ]) v);
      policy_document_type_to_query
        (List.append path [ "AssumeRolePolicyDocument" ])
        x.assume_role_policy_document;
      role_name_type_to_query (List.append path [ "RoleName" ]) x.role_name;
      (match x.path with
      | None -> []
      | Some v -> path_type_to_query (List.append path [ "Path" ]) v);
    ]

let create_policy_version_request_to_query path (x : create_policy_version_request) =
  List.concat
    [
      (match x.set_as_default with
      | None -> []
      | Some v -> boolean_type_to_query (List.append path [ "SetAsDefault" ]) v);
      policy_document_type_to_query (List.append path [ "PolicyDocument" ]) x.policy_document;
      arn_type_to_query (List.append path [ "PolicyArn" ]) x.policy_arn;
    ]

let create_policy_request_to_query path (x : create_policy_request) =
  List.concat
    [
      (match x.tags with
      | None -> []
      | Some v -> tag_list_type_to_query (List.append path [ "Tags" ]) v);
      (match x.description with
      | None -> []
      | Some v -> policy_description_type_to_query (List.append path [ "Description" ]) v);
      policy_document_type_to_query (List.append path [ "PolicyDocument" ]) x.policy_document;
      (match x.path with
      | None -> []
      | Some v -> policy_path_type_to_query (List.append path [ "Path" ]) v);
      policy_name_type_to_query (List.append path [ "PolicyName" ]) x.policy_name;
    ]

let create_open_id_connect_provider_request_to_query path
    (x : create_open_id_connect_provider_request) =
  List.concat
    [
      (match x.tags with
      | None -> []
      | Some v -> tag_list_type_to_query (List.append path [ "Tags" ]) v);
      (match x.thumbprint_list with
      | None -> []
      | Some v -> thumbprint_list_type_to_query (List.append path [ "ThumbprintList" ]) v);
      (match x.client_id_list with
      | None -> []
      | Some v -> client_id_list_type_to_query (List.append path [ "ClientIDList" ]) v);
      open_id_connect_provider_url_type_to_query (List.append path [ "Url" ]) x.url;
    ]

let create_login_profile_request_to_query path (x : create_login_profile_request) =
  List.concat
    [
      (match x.password_reset_required with
      | None -> []
      | Some v -> boolean_type_to_query (List.append path [ "PasswordResetRequired" ]) v);
      (match x.password with
      | None -> []
      | Some v -> password_type_to_query (List.append path [ "Password" ]) v);
      (match x.user_name with
      | None -> []
      | Some v -> user_name_type_to_query (List.append path [ "UserName" ]) v);
    ]

let create_instance_profile_request_to_query path (x : create_instance_profile_request) =
  List.concat
    [
      (match x.tags with
      | None -> []
      | Some v -> tag_list_type_to_query (List.append path [ "Tags" ]) v);
      (match x.path with
      | None -> []
      | Some v -> path_type_to_query (List.append path [ "Path" ]) v);
      instance_profile_name_type_to_query
        (List.append path [ "InstanceProfileName" ])
        x.instance_profile_name;
    ]

let create_group_request_to_query path (x : create_group_request) =
  List.concat
    [
      group_name_type_to_query (List.append path [ "GroupName" ]) x.group_name;
      (match x.path with
      | None -> []
      | Some v -> path_type_to_query (List.append path [ "Path" ]) v);
    ]

let create_delegation_request_request_to_query path (x : create_delegation_request_request) =
  List.concat
    [
      (match x.only_send_by_owner with
      | None -> []
      | Some v -> boolean_type_to_query (List.append path [ "OnlySendByOwner" ]) v);
      session_duration_type_to_query (List.append path [ "SessionDuration" ]) x.session_duration;
      notification_channel_type_to_query
        (List.append path [ "NotificationChannel" ])
        x.notification_channel;
      (match x.redirect_url with
      | None -> []
      | Some v -> redirect_url_type_to_query (List.append path [ "RedirectUrl" ]) v);
      requestor_workflow_id_type_to_query
        (List.append path [ "RequestorWorkflowId" ])
        x.requestor_workflow_id;
      (match x.request_message with
      | None -> []
      | Some v -> request_message_type_to_query (List.append path [ "RequestMessage" ]) v);
      delegation_permission_to_query (List.append path [ "Permissions" ]) x.permissions;
      delegation_request_description_type_to_query
        (List.append path [ "Description" ])
        x.description;
      (match x.owner_account_id with
      | None -> []
      | Some v -> account_id_type_to_query (List.append path [ "OwnerAccountId" ]) v);
    ]

let create_account_alias_request_to_query path (x : create_account_alias_request) =
  List.concat [ account_alias_type_to_query (List.append path [ "AccountAlias" ]) x.account_alias ]

let create_access_key_request_to_query path (x : create_access_key_request) =
  List.concat
    [
      (match x.user_name with
      | None -> []
      | Some v -> existing_user_name_type_to_query (List.append path [ "UserName" ]) v);
    ]

let change_password_request_to_query path (x : change_password_request) =
  List.concat
    [
      password_type_to_query (List.append path [ "NewPassword" ]) x.new_password;
      password_type_to_query (List.append path [ "OldPassword" ]) x.old_password;
    ]

let attach_user_policy_request_to_query path (x : attach_user_policy_request) =
  List.concat
    [
      arn_type_to_query (List.append path [ "PolicyArn" ]) x.policy_arn;
      user_name_type_to_query (List.append path [ "UserName" ]) x.user_name;
    ]

let attach_role_policy_request_to_query path (x : attach_role_policy_request) =
  List.concat
    [
      arn_type_to_query (List.append path [ "PolicyArn" ]) x.policy_arn;
      role_name_type_to_query (List.append path [ "RoleName" ]) x.role_name;
    ]

let attach_group_policy_request_to_query path (x : attach_group_policy_request) =
  List.concat
    [
      arn_type_to_query (List.append path [ "PolicyArn" ]) x.policy_arn;
      group_name_type_to_query (List.append path [ "GroupName" ]) x.group_name;
    ]

let associate_delegation_request_request_to_query path (x : associate_delegation_request_request) =
  List.concat
    [
      delegation_request_id_type_to_query
        (List.append path [ "DelegationRequestId" ])
        x.delegation_request_id;
    ]

let add_user_to_group_request_to_query path (x : add_user_to_group_request) =
  List.concat
    [
      existing_user_name_type_to_query (List.append path [ "UserName" ]) x.user_name;
      group_name_type_to_query (List.append path [ "GroupName" ]) x.group_name;
    ]

let add_role_to_instance_profile_request_to_query path (x : add_role_to_instance_profile_request) =
  List.concat
    [
      role_name_type_to_query (List.append path [ "RoleName" ]) x.role_name;
      instance_profile_name_type_to_query
        (List.append path [ "InstanceProfileName" ])
        x.instance_profile_name;
    ]

let add_client_id_to_open_id_connect_provider_request_to_query path
    (x : add_client_id_to_open_id_connect_provider_request) =
  List.concat
    [
      client_id_type_to_query (List.append path [ "ClientID" ]) x.client_i_d;
      arn_type_to_query
        (List.append path [ "OpenIDConnectProviderArn" ])
        x.open_id_connect_provider_arn;
    ]

let accept_delegation_request_request_to_query path (x : accept_delegation_request_request) =
  List.concat
    [
      delegation_request_id_type_to_query
        (List.append path [ "DelegationRequestId" ])
        x.delegation_request_id;
    ]
