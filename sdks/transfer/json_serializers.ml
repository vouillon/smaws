open Smaws_Lib.Json.SerializeHelpers
open Types

let workflow_step_type_to_yojson (x : workflow_step_type) =
  match x with
  | DECRYPT -> `String "DECRYPT"
  | DELETE -> `String "DELETE"
  | TAG -> `String "TAG"
  | CUSTOM -> `String "CUSTOM"
  | COPY -> `String "COPY"
  | Unknown_value v -> `String v

let workflow_step_name_to_yojson = string_to_yojson
let s3_bucket_to_yojson = string_to_yojson
let s3_key_to_yojson = string_to_yojson

let s3_input_file_location_to_yojson (x : s3_input_file_location) =
  assoc_to_yojson
    [
      ("Key", option_to_yojson s3_key_to_yojson x.key);
      ("Bucket", option_to_yojson s3_bucket_to_yojson x.bucket);
    ]

let efs_file_system_id_to_yojson = string_to_yojson
let efs_path_to_yojson = string_to_yojson

let efs_file_location_to_yojson (x : efs_file_location) =
  assoc_to_yojson
    [
      ("Path", option_to_yojson efs_path_to_yojson x.path);
      ("FileSystemId", option_to_yojson efs_file_system_id_to_yojson x.file_system_id);
    ]

let input_file_location_to_yojson (x : input_file_location) =
  assoc_to_yojson
    [
      ("EfsFileLocation", option_to_yojson efs_file_location_to_yojson x.efs_file_location);
      ("S3FileLocation", option_to_yojson s3_input_file_location_to_yojson x.s3_file_location);
    ]

let overwrite_existing_to_yojson (x : overwrite_existing) =
  match x with FALSE -> `String "FALSE" | TRUE -> `String "TRUE" | Unknown_value v -> `String v

let source_file_location_to_yojson = string_to_yojson

let copy_step_details_to_yojson (x : copy_step_details) =
  assoc_to_yojson
    [
      ("SourceFileLocation", option_to_yojson source_file_location_to_yojson x.source_file_location);
      ("OverwriteExisting", option_to_yojson overwrite_existing_to_yojson x.overwrite_existing);
      ( "DestinationFileLocation",
        option_to_yojson input_file_location_to_yojson x.destination_file_location );
      ("Name", option_to_yojson workflow_step_name_to_yojson x.name);
    ]

let custom_step_target_to_yojson = string_to_yojson
let custom_step_timeout_seconds_to_yojson = int_to_yojson

let custom_step_details_to_yojson (x : custom_step_details) =
  assoc_to_yojson
    [
      ("SourceFileLocation", option_to_yojson source_file_location_to_yojson x.source_file_location);
      ("TimeoutSeconds", option_to_yojson custom_step_timeout_seconds_to_yojson x.timeout_seconds);
      ("Target", option_to_yojson custom_step_target_to_yojson x.target);
      ("Name", option_to_yojson workflow_step_name_to_yojson x.name);
    ]

let delete_step_details_to_yojson (x : delete_step_details) =
  assoc_to_yojson
    [
      ("SourceFileLocation", option_to_yojson source_file_location_to_yojson x.source_file_location);
      ("Name", option_to_yojson workflow_step_name_to_yojson x.name);
    ]

let s3_tag_key_to_yojson = string_to_yojson
let s3_tag_value_to_yojson = string_to_yojson

let s3_tag_to_yojson (x : s3_tag) =
  assoc_to_yojson
    [ ("Value", Some (s3_tag_value_to_yojson x.value)); ("Key", Some (s3_tag_key_to_yojson x.key)) ]

let s3_tags_to_yojson tree = list_to_yojson s3_tag_to_yojson tree

let tag_step_details_to_yojson (x : tag_step_details) =
  assoc_to_yojson
    [
      ("SourceFileLocation", option_to_yojson source_file_location_to_yojson x.source_file_location);
      ("Tags", option_to_yojson s3_tags_to_yojson x.tags);
      ("Name", option_to_yojson workflow_step_name_to_yojson x.name);
    ]

let encryption_type_to_yojson (x : encryption_type) =
  match x with PGP -> `String "PGP" | Unknown_value v -> `String v

let decrypt_step_details_to_yojson (x : decrypt_step_details) =
  assoc_to_yojson
    [
      ("DestinationFileLocation", Some (input_file_location_to_yojson x.destination_file_location));
      ("OverwriteExisting", option_to_yojson overwrite_existing_to_yojson x.overwrite_existing);
      ("SourceFileLocation", option_to_yojson source_file_location_to_yojson x.source_file_location);
      ("Type", Some (encryption_type_to_yojson x.type_));
      ("Name", option_to_yojson workflow_step_name_to_yojson x.name);
    ]

let workflow_step_to_yojson (x : workflow_step) =
  assoc_to_yojson
    [
      ("DecryptStepDetails", option_to_yojson decrypt_step_details_to_yojson x.decrypt_step_details);
      ("TagStepDetails", option_to_yojson tag_step_details_to_yojson x.tag_step_details);
      ("DeleteStepDetails", option_to_yojson delete_step_details_to_yojson x.delete_step_details);
      ("CustomStepDetails", option_to_yojson custom_step_details_to_yojson x.custom_step_details);
      ("CopyStepDetails", option_to_yojson copy_step_details_to_yojson x.copy_step_details);
      ("Type", option_to_yojson workflow_step_type_to_yojson x.type_);
    ]

let workflow_steps_to_yojson tree = list_to_yojson workflow_step_to_yojson tree
let next_token_to_yojson = string_to_yojson
let workflow_id_to_yojson = string_to_yojson
let workflow_description_to_yojson = string_to_yojson
let arn_to_yojson = string_to_yojson
let max_results_to_yojson = int_to_yojson

let list_workflows_request_to_yojson (x : list_workflows_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
    ]

let delete_workflow_request_to_yojson (x : delete_workflow_request) =
  assoc_to_yojson [ ("WorkflowId", Some (workflow_id_to_yojson x.workflow_id)) ]

let tag_key_to_yojson = string_to_yojson
let tag_value_to_yojson = string_to_yojson

let tag_to_yojson (x : tag) =
  assoc_to_yojson
    [ ("Value", Some (tag_value_to_yojson x.value)); ("Key", Some (tag_key_to_yojson x.key)) ]

let tags_to_yojson tree = list_to_yojson tag_to_yojson tree

let describe_workflow_request_to_yojson (x : describe_workflow_request) =
  assoc_to_yojson [ ("WorkflowId", Some (workflow_id_to_yojson x.workflow_id)) ]

let create_workflow_request_to_yojson (x : create_workflow_request) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tags_to_yojson x.tags);
      ("OnExceptionSteps", option_to_yojson workflow_steps_to_yojson x.on_exception_steps);
      ("Steps", Some (workflow_steps_to_yojson x.steps));
      ("Description", option_to_yojson workflow_description_to_yojson x.description);
    ]

let role_to_yojson = string_to_yojson

let workflow_detail_to_yojson (x : workflow_detail) =
  assoc_to_yojson
    [
      ("ExecutionRole", Some (role_to_yojson x.execution_role));
      ("WorkflowId", Some (workflow_id_to_yojson x.workflow_id));
    ]

let on_upload_workflow_details_to_yojson tree = list_to_yojson workflow_detail_to_yojson tree

let on_partial_upload_workflow_details_to_yojson tree =
  list_to_yojson workflow_detail_to_yojson tree

let workflow_details_to_yojson (x : workflow_details) =
  assoc_to_yojson
    [
      ( "OnPartialUpload",
        option_to_yojson on_partial_upload_workflow_details_to_yojson x.on_partial_upload );
      ("OnUpload", option_to_yojson on_upload_workflow_details_to_yojson x.on_upload);
    ]

let web_app_vpc_endpoint_ip_address_type_to_yojson (x : web_app_vpc_endpoint_ip_address_type) =
  match x with
  | DUALSTACK -> `String "DUALSTACK"
  | IPV4 -> `String "IPV4"
  | Unknown_value v -> `String v

let subnet_id_to_yojson = string_to_yojson
let subnet_ids_to_yojson tree = list_to_yojson subnet_id_to_yojson tree
let vpc_id_to_yojson = string_to_yojson
let security_group_id_to_yojson = string_to_yojson
let security_group_ids_to_yojson tree = list_to_yojson security_group_id_to_yojson tree

let web_app_vpc_config_to_yojson (x : web_app_vpc_config) =
  assoc_to_yojson
    [
      ( "IpAddressType",
        option_to_yojson web_app_vpc_endpoint_ip_address_type_to_yojson x.ip_address_type );
      ("SecurityGroupIds", option_to_yojson security_group_ids_to_yojson x.security_group_ids);
      ("VpcId", option_to_yojson vpc_id_to_yojson x.vpc_id);
      ("SubnetIds", option_to_yojson subnet_ids_to_yojson x.subnet_ids);
    ]

let web_app_unit_count_to_yojson = int_to_yojson

let web_app_units_to_yojson (x : web_app_units) =
  match x with
  | Provisioned arg -> assoc_to_yojson [ ("Provisioned", Some (web_app_unit_count_to_yojson arg)) ]
  | Unknown_value _ -> Stdlib.invalid_arg "web_app_units: Unknown_value has no value to serialise"

let web_app_title_to_yojson = string_to_yojson
let web_app_id_to_yojson = string_to_yojson
let web_app_access_endpoint_to_yojson = string_to_yojson

let list_web_apps_request_to_yojson (x : list_web_apps_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
    ]

let delete_web_app_request_to_yojson (x : delete_web_app_request) =
  assoc_to_yojson [ ("WebAppId", Some (web_app_id_to_yojson x.web_app_id)) ]

let update_web_app_identity_center_config_to_yojson (x : update_web_app_identity_center_config) =
  assoc_to_yojson [ ("Role", option_to_yojson role_to_yojson x.role) ]

let update_web_app_identity_provider_details_to_yojson
    (x : update_web_app_identity_provider_details) =
  match x with
  | IdentityCenterConfig arg ->
      assoc_to_yojson
        [ ("IdentityCenterConfig", Some (update_web_app_identity_center_config_to_yojson arg)) ]
  | Unknown_value _ ->
      Stdlib.invalid_arg
        "update_web_app_identity_provider_details: Unknown_value has no value to serialise"

let update_web_app_vpc_config_to_yojson (x : update_web_app_vpc_config) =
  assoc_to_yojson
    [
      ( "IpAddressType",
        option_to_yojson web_app_vpc_endpoint_ip_address_type_to_yojson x.ip_address_type );
      ("SubnetIds", option_to_yojson subnet_ids_to_yojson x.subnet_ids);
    ]

let update_web_app_endpoint_details_to_yojson (x : update_web_app_endpoint_details) =
  match x with
  | Vpc arg -> assoc_to_yojson [ ("Vpc", Some (update_web_app_vpc_config_to_yojson arg)) ]
  | Unknown_value _ ->
      Stdlib.invalid_arg "update_web_app_endpoint_details: Unknown_value has no value to serialise"

let update_web_app_request_to_yojson (x : update_web_app_request) =
  assoc_to_yojson
    [
      ( "EndpointDetails",
        option_to_yojson update_web_app_endpoint_details_to_yojson x.endpoint_details );
      ("WebAppUnits", option_to_yojson web_app_units_to_yojson x.web_app_units);
      ("AccessEndpoint", option_to_yojson web_app_access_endpoint_to_yojson x.access_endpoint);
      ( "IdentityProviderDetails",
        option_to_yojson update_web_app_identity_provider_details_to_yojson
          x.identity_provider_details );
      ("WebAppId", Some (web_app_id_to_yojson x.web_app_id));
    ]

let identity_center_instance_arn_to_yojson = string_to_yojson

let web_app_endpoint_policy_to_yojson (x : web_app_endpoint_policy) =
  match x with
  | STANDARD -> `String "STANDARD"
  | FIPS -> `String "FIPS"
  | Unknown_value v -> `String v

let vpc_endpoint_id_to_yojson = string_to_yojson

let describe_web_app_request_to_yojson (x : describe_web_app_request) =
  assoc_to_yojson [ ("WebAppId", Some (web_app_id_to_yojson x.web_app_id)) ]

let identity_center_config_to_yojson (x : identity_center_config) =
  assoc_to_yojson
    [
      ("Role", option_to_yojson role_to_yojson x.role);
      ("InstanceArn", option_to_yojson identity_center_instance_arn_to_yojson x.instance_arn);
    ]

let web_app_identity_provider_details_to_yojson (x : web_app_identity_provider_details) =
  match x with
  | IdentityCenterConfig arg ->
      assoc_to_yojson [ ("IdentityCenterConfig", Some (identity_center_config_to_yojson arg)) ]
  | Unknown_value _ ->
      Stdlib.invalid_arg
        "web_app_identity_provider_details: Unknown_value has no value to serialise"

let web_app_endpoint_details_to_yojson (x : web_app_endpoint_details) =
  match x with
  | Vpc arg -> assoc_to_yojson [ ("Vpc", Some (web_app_vpc_config_to_yojson arg)) ]
  | Unknown_value _ ->
      Stdlib.invalid_arg "web_app_endpoint_details: Unknown_value has no value to serialise"

let create_web_app_request_to_yojson (x : create_web_app_request) =
  assoc_to_yojson
    [
      ("EndpointDetails", option_to_yojson web_app_endpoint_details_to_yojson x.endpoint_details);
      ( "WebAppEndpointPolicy",
        option_to_yojson web_app_endpoint_policy_to_yojson x.web_app_endpoint_policy );
      ("Tags", option_to_yojson tags_to_yojson x.tags);
      ("WebAppUnits", option_to_yojson web_app_units_to_yojson x.web_app_units);
      ("AccessEndpoint", option_to_yojson web_app_access_endpoint_to_yojson x.access_endpoint);
      ( "IdentityProviderDetails",
        Some (web_app_identity_provider_details_to_yojson x.identity_provider_details) );
    ]

let web_app_logo_file_to_yojson = blob_to_yojson
let web_app_favicon_file_to_yojson = blob_to_yojson

let delete_web_app_customization_request_to_yojson (x : delete_web_app_customization_request) =
  assoc_to_yojson [ ("WebAppId", Some (web_app_id_to_yojson x.web_app_id)) ]

let update_web_app_customization_request_to_yojson (x : update_web_app_customization_request) =
  assoc_to_yojson
    [
      ("FaviconFile", option_to_yojson web_app_favicon_file_to_yojson x.favicon_file);
      ("LogoFile", option_to_yojson web_app_logo_file_to_yojson x.logo_file);
      ("Title", option_to_yojson web_app_title_to_yojson x.title);
      ("WebAppId", Some (web_app_id_to_yojson x.web_app_id));
    ]

let describe_web_app_customization_request_to_yojson (x : describe_web_app_customization_request) =
  assoc_to_yojson [ ("WebAppId", Some (web_app_id_to_yojson x.web_app_id)) ]

let vpc_lattice_resource_configuration_arn_to_yojson = string_to_yojson
let server_id_to_yojson = string_to_yojson
let home_directory_to_yojson = string_to_yojson

let home_directory_type_to_yojson (x : home_directory_type) =
  match x with
  | LOGICAL -> `String "LOGICAL"
  | PATH -> `String "PATH"
  | Unknown_value v -> `String v

let user_name_to_yojson = string_to_yojson

let list_users_request_to_yojson (x : list_users_request) =
  assoc_to_yojson
    [
      ("ServerId", Some (server_id_to_yojson x.server_id));
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
    ]

let delete_user_request_to_yojson (x : delete_user_request) =
  assoc_to_yojson
    [
      ("UserName", Some (user_name_to_yojson x.user_name));
      ("ServerId", Some (server_id_to_yojson x.server_id));
    ]

let map_entry_to_yojson = string_to_yojson
let map_target_to_yojson = string_to_yojson

let map_type_to_yojson (x : map_type) =
  match x with
  | DIRECTORY -> `String "DIRECTORY"
  | FILE -> `String "FILE"
  | Unknown_value v -> `String v

let home_directory_map_entry_to_yojson (x : home_directory_map_entry) =
  assoc_to_yojson
    [
      ("Type", option_to_yojson map_type_to_yojson x.type_);
      ("Target", Some (map_target_to_yojson x.target));
      ("Entry", Some (map_entry_to_yojson x.entry));
    ]

let home_directory_mappings_to_yojson tree = list_to_yojson home_directory_map_entry_to_yojson tree
let policy_to_yojson = string_to_yojson
let posix_id_to_yojson = long_to_yojson
let secondary_gids_to_yojson tree = list_to_yojson posix_id_to_yojson tree

let posix_profile_to_yojson (x : posix_profile) =
  assoc_to_yojson
    [
      ("SecondaryGids", option_to_yojson secondary_gids_to_yojson x.secondary_gids);
      ("Gid", Some (posix_id_to_yojson x.gid));
      ("Uid", Some (posix_id_to_yojson x.uid));
    ]

let update_user_request_to_yojson (x : update_user_request) =
  assoc_to_yojson
    [
      ("UserName", Some (user_name_to_yojson x.user_name));
      ("ServerId", Some (server_id_to_yojson x.server_id));
      ("Role", option_to_yojson role_to_yojson x.role);
      ("PosixProfile", option_to_yojson posix_profile_to_yojson x.posix_profile);
      ("Policy", option_to_yojson policy_to_yojson x.policy);
      ( "HomeDirectoryMappings",
        option_to_yojson home_directory_mappings_to_yojson x.home_directory_mappings );
      ("HomeDirectoryType", option_to_yojson home_directory_type_to_yojson x.home_directory_type);
      ("HomeDirectory", option_to_yojson home_directory_to_yojson x.home_directory);
    ]

let ssh_public_key_body_to_yojson = string_to_yojson
let ssh_public_key_id_to_yojson = string_to_yojson

let describe_user_request_to_yojson (x : describe_user_request) =
  assoc_to_yojson
    [
      ("UserName", Some (user_name_to_yojson x.user_name));
      ("ServerId", Some (server_id_to_yojson x.server_id));
    ]

let create_user_request_to_yojson (x : create_user_request) =
  assoc_to_yojson
    [
      ("UserName", Some (user_name_to_yojson x.user_name));
      ("Tags", option_to_yojson tags_to_yojson x.tags);
      ("SshPublicKeyBody", option_to_yojson ssh_public_key_body_to_yojson x.ssh_public_key_body);
      ("ServerId", Some (server_id_to_yojson x.server_id));
      ("Role", Some (role_to_yojson x.role));
      ("PosixProfile", option_to_yojson posix_profile_to_yojson x.posix_profile);
      ("Policy", option_to_yojson policy_to_yojson x.policy);
      ( "HomeDirectoryMappings",
        option_to_yojson home_directory_mappings_to_yojson x.home_directory_mappings );
      ("HomeDirectoryType", option_to_yojson home_directory_type_to_yojson x.home_directory_type);
      ("HomeDirectory", option_to_yojson home_directory_to_yojson x.home_directory);
    ]

let user_password_to_yojson = string_to_yojson
let url_to_yojson = string_to_yojson
let certificate_to_yojson = string_to_yojson
let passive_ip_to_yojson = string_to_yojson

let tls_session_resumption_mode_to_yojson (x : tls_session_resumption_mode) =
  match x with
  | ENFORCED -> `String "ENFORCED"
  | ENABLED -> `String "ENABLED"
  | DISABLED -> `String "DISABLED"
  | Unknown_value v -> `String v

let set_stat_option_to_yojson (x : set_stat_option) =
  match x with
  | ENABLE_NO_OP -> `String "ENABLE_NO_OP"
  | DEFAULT -> `String "DEFAULT"
  | Unknown_value v -> `String v

let as2_transport_to_yojson (x : as2_transport) =
  match x with HTTP -> `String "HTTP" | Unknown_value v -> `String v

let as2_transports_to_yojson tree = list_to_yojson as2_transport_to_yojson tree

let protocol_details_to_yojson (x : protocol_details) =
  assoc_to_yojson
    [
      ("As2Transports", option_to_yojson as2_transports_to_yojson x.as2_transports);
      ("SetStatOption", option_to_yojson set_stat_option_to_yojson x.set_stat_option);
      ( "TlsSessionResumptionMode",
        option_to_yojson tls_session_resumption_mode_to_yojson x.tls_session_resumption_mode );
      ("PassiveIp", option_to_yojson passive_ip_to_yojson x.passive_ip);
    ]

let address_allocation_id_to_yojson = string_to_yojson
let address_allocation_ids_to_yojson tree = list_to_yojson address_allocation_id_to_yojson tree

let endpoint_details_to_yojson (x : endpoint_details) =
  assoc_to_yojson
    [
      ("SecurityGroupIds", option_to_yojson security_group_ids_to_yojson x.security_group_ids);
      ("VpcId", option_to_yojson vpc_id_to_yojson x.vpc_id);
      ("VpcEndpointId", option_to_yojson vpc_endpoint_id_to_yojson x.vpc_endpoint_id);
      ("SubnetIds", option_to_yojson subnet_ids_to_yojson x.subnet_ids);
      ( "AddressAllocationIds",
        option_to_yojson address_allocation_ids_to_yojson x.address_allocation_ids );
    ]

let endpoint_type_to_yojson (x : endpoint_type) =
  match x with
  | VPC_ENDPOINT -> `String "VPC_ENDPOINT"
  | VPC -> `String "VPC"
  | PUBLIC -> `String "PUBLIC"
  | Unknown_value v -> `String v

let host_key_to_yojson = string_to_yojson
let directory_id_to_yojson = string_to_yojson
let function_to_yojson = string_to_yojson

let sftp_authentication_methods_to_yojson (x : sftp_authentication_methods) =
  match x with
  | PUBLIC_KEY_AND_PASSWORD -> `String "PUBLIC_KEY_AND_PASSWORD"
  | PUBLIC_KEY_OR_PASSWORD -> `String "PUBLIC_KEY_OR_PASSWORD"
  | PUBLIC_KEY -> `String "PUBLIC_KEY"
  | PASSWORD -> `String "PASSWORD"
  | Unknown_value v -> `String v

let identity_provider_details_to_yojson (x : identity_provider_details) =
  assoc_to_yojson
    [
      ( "SftpAuthenticationMethods",
        option_to_yojson sftp_authentication_methods_to_yojson x.sftp_authentication_methods );
      ("Function", option_to_yojson function_to_yojson x.\#function);
      ("DirectoryId", option_to_yojson directory_id_to_yojson x.directory_id);
      ("InvocationRole", option_to_yojson role_to_yojson x.invocation_role);
      ("Url", option_to_yojson url_to_yojson x.url);
    ]

let nullable_role_to_yojson = string_to_yojson
let post_authentication_login_banner_to_yojson = string_to_yojson
let pre_authentication_login_banner_to_yojson = string_to_yojson

let protocol_to_yojson (x : protocol) =
  match x with
  | AS2 -> `String "AS2"
  | FTPS -> `String "FTPS"
  | FTP -> `String "FTP"
  | SFTP -> `String "SFTP"
  | Unknown_value v -> `String v

let protocols_to_yojson tree = list_to_yojson protocol_to_yojson tree
let security_policy_name_to_yojson = string_to_yojson
let structured_log_destinations_to_yojson tree = list_to_yojson arn_to_yojson tree

let directory_listing_optimization_to_yojson (x : directory_listing_optimization) =
  match x with
  | DISABLED -> `String "DISABLED"
  | ENABLED -> `String "ENABLED"
  | Unknown_value v -> `String v

let s3_storage_options_to_yojson (x : s3_storage_options) =
  assoc_to_yojson
    [
      ( "DirectoryListingOptimization",
        option_to_yojson directory_listing_optimization_to_yojson x.directory_listing_optimization
      );
    ]

let ip_address_type_to_yojson (x : ip_address_type) =
  match x with
  | DUALSTACK -> `String "DUALSTACK"
  | IPV4 -> `String "IPV4"
  | Unknown_value v -> `String v

let identity_provider_type_to_yojson (x : identity_provider_type) =
  match x with
  | AWS_LAMBDA -> `String "AWS_LAMBDA"
  | AWS_DIRECTORY_SERVICE -> `String "AWS_DIRECTORY_SERVICE"
  | API_GATEWAY -> `String "API_GATEWAY"
  | SERVICE_MANAGED -> `String "SERVICE_MANAGED"
  | Unknown_value v -> `String v

let update_server_request_to_yojson (x : update_server_request) =
  assoc_to_yojson
    [
      ( "IdentityProviderType",
        option_to_yojson identity_provider_type_to_yojson x.identity_provider_type );
      ("IpAddressType", option_to_yojson ip_address_type_to_yojson x.ip_address_type);
      ("S3StorageOptions", option_to_yojson s3_storage_options_to_yojson x.s3_storage_options);
      ( "StructuredLogDestinations",
        option_to_yojson structured_log_destinations_to_yojson x.structured_log_destinations );
      ("WorkflowDetails", option_to_yojson workflow_details_to_yojson x.workflow_details);
      ("ServerId", Some (server_id_to_yojson x.server_id));
      ("SecurityPolicyName", option_to_yojson security_policy_name_to_yojson x.security_policy_name);
      ("Protocols", option_to_yojson protocols_to_yojson x.protocols);
      ( "PreAuthenticationLoginBanner",
        option_to_yojson pre_authentication_login_banner_to_yojson x.pre_authentication_login_banner
      );
      ( "PostAuthenticationLoginBanner",
        option_to_yojson post_authentication_login_banner_to_yojson
          x.post_authentication_login_banner );
      ("LoggingRole", option_to_yojson nullable_role_to_yojson x.logging_role);
      ( "IdentityProviderDetails",
        option_to_yojson identity_provider_details_to_yojson x.identity_provider_details );
      ("HostKey", option_to_yojson host_key_to_yojson x.host_key);
      ("EndpointType", option_to_yojson endpoint_type_to_yojson x.endpoint_type);
      ("EndpointDetails", option_to_yojson endpoint_details_to_yojson x.endpoint_details);
      ("ProtocolDetails", option_to_yojson protocol_details_to_yojson x.protocol_details);
      ("Certificate", option_to_yojson certificate_to_yojson x.certificate);
    ]

let profile_id_to_yojson = string_to_yojson
let certificate_id_to_yojson = string_to_yojson
let certificate_ids_to_yojson tree = list_to_yojson certificate_id_to_yojson tree

let update_profile_request_to_yojson (x : update_profile_request) =
  assoc_to_yojson
    [
      ("CertificateIds", option_to_yojson certificate_ids_to_yojson x.certificate_ids);
      ("ProfileId", Some (profile_id_to_yojson x.profile_id));
    ]

let host_key_id_to_yojson = string_to_yojson
let host_key_description_to_yojson = string_to_yojson

let update_host_key_request_to_yojson (x : update_host_key_request) =
  assoc_to_yojson
    [
      ("Description", Some (host_key_description_to_yojson x.description));
      ("HostKeyId", Some (host_key_id_to_yojson x.host_key_id));
      ("ServerId", Some (server_id_to_yojson x.server_id));
    ]

let sftp_port_to_yojson = int_to_yojson

let update_connector_vpc_lattice_egress_config_to_yojson
    (x : update_connector_vpc_lattice_egress_config) =
  assoc_to_yojson
    [
      ("PortNumber", option_to_yojson sftp_port_to_yojson x.port_number);
      ( "ResourceConfigurationArn",
        option_to_yojson vpc_lattice_resource_configuration_arn_to_yojson
          x.resource_configuration_arn );
    ]

let connector_id_to_yojson = string_to_yojson
let message_subject_to_yojson = string_to_yojson

let compression_enum_to_yojson (x : compression_enum) =
  match x with
  | DISABLED -> `String "DISABLED"
  | ZLIB -> `String "ZLIB"
  | Unknown_value v -> `String v

let encryption_alg_to_yojson (x : encryption_alg) =
  match x with
  | NONE -> `String "NONE"
  | DES_EDE3_CBC -> `String "DES_EDE3_CBC"
  | AES256_CBC -> `String "AES256_CBC"
  | AES192_CBC -> `String "AES192_CBC"
  | AES128_CBC -> `String "AES128_CBC"
  | Unknown_value v -> `String v

let signing_alg_to_yojson (x : signing_alg) =
  match x with
  | NONE -> `String "NONE"
  | SHA1 -> `String "SHA1"
  | SHA512 -> `String "SHA512"
  | SHA384 -> `String "SHA384"
  | SHA256 -> `String "SHA256"
  | Unknown_value v -> `String v

let mdn_signing_alg_to_yojson (x : mdn_signing_alg) =
  match x with
  | DEFAULT -> `String "DEFAULT"
  | NONE -> `String "NONE"
  | SHA1 -> `String "SHA1"
  | SHA512 -> `String "SHA512"
  | SHA384 -> `String "SHA384"
  | SHA256 -> `String "SHA256"
  | Unknown_value v -> `String v

let mdn_response_to_yojson (x : mdn_response) =
  match x with
  | ASYNC -> `String "ASYNC"
  | NONE -> `String "NONE"
  | SYNC -> `String "SYNC"
  | Unknown_value v -> `String v

let as2_connector_secret_id_to_yojson = string_to_yojson

let preserve_content_type_to_yojson (x : preserve_content_type) =
  match x with
  | DISABLED -> `String "DISABLED"
  | ENABLED -> `String "ENABLED"
  | Unknown_value v -> `String v

let as2_async_mdn_server_ids_to_yojson tree = list_to_yojson server_id_to_yojson tree

let as2_async_mdn_connector_config_to_yojson (x : as2_async_mdn_connector_config) =
  assoc_to_yojson
    [
      ("ServerIds", option_to_yojson as2_async_mdn_server_ids_to_yojson x.server_ids);
      ("Url", option_to_yojson url_to_yojson x.url);
    ]

let as2_connector_config_to_yojson (x : as2_connector_config) =
  assoc_to_yojson
    [
      ( "AsyncMdnConfig",
        option_to_yojson as2_async_mdn_connector_config_to_yojson x.async_mdn_config );
      ( "PreserveContentType",
        option_to_yojson preserve_content_type_to_yojson x.preserve_content_type );
      ( "BasicAuthSecretId",
        option_to_yojson as2_connector_secret_id_to_yojson x.basic_auth_secret_id );
      ("MdnResponse", option_to_yojson mdn_response_to_yojson x.mdn_response);
      ("MdnSigningAlgorithm", option_to_yojson mdn_signing_alg_to_yojson x.mdn_signing_algorithm);
      ("SigningAlgorithm", option_to_yojson signing_alg_to_yojson x.signing_algorithm);
      ("EncryptionAlgorithm", option_to_yojson encryption_alg_to_yojson x.encryption_algorithm);
      ("Compression", option_to_yojson compression_enum_to_yojson x.compression);
      ("MessageSubject", option_to_yojson message_subject_to_yojson x.message_subject);
      ("PartnerProfileId", option_to_yojson profile_id_to_yojson x.partner_profile_id);
      ("LocalProfileId", option_to_yojson profile_id_to_yojson x.local_profile_id);
    ]

let secret_id_to_yojson = string_to_yojson
let sftp_connector_trusted_host_key_to_yojson = string_to_yojson

let sftp_connector_trusted_host_key_list_to_yojson tree =
  list_to_yojson sftp_connector_trusted_host_key_to_yojson tree

let max_concurrent_connections_to_yojson = int_to_yojson

let sftp_connector_config_to_yojson (x : sftp_connector_config) =
  assoc_to_yojson
    [
      ( "MaxConcurrentConnections",
        option_to_yojson max_concurrent_connections_to_yojson x.max_concurrent_connections );
      ( "TrustedHostKeys",
        option_to_yojson sftp_connector_trusted_host_key_list_to_yojson x.trusted_host_keys );
      ("UserSecretId", option_to_yojson secret_id_to_yojson x.user_secret_id);
    ]

let connector_security_policy_name_to_yojson = string_to_yojson

let update_connector_egress_config_to_yojson (x : update_connector_egress_config) =
  match x with
  | VpcLattice arg ->
      assoc_to_yojson
        [ ("VpcLattice", Some (update_connector_vpc_lattice_egress_config_to_yojson arg)) ]
  | Unknown_value _ ->
      Stdlib.invalid_arg "update_connector_egress_config: Unknown_value has no value to serialise"

let connectors_ip_address_type_to_yojson (x : connectors_ip_address_type) =
  match x with
  | DUALSTACK -> `String "DUALSTACK"
  | IPV4 -> `String "IPV4"
  | Unknown_value v -> `String v

let update_connector_request_to_yojson (x : update_connector_request) =
  assoc_to_yojson
    [
      ("IpAddressType", option_to_yojson connectors_ip_address_type_to_yojson x.ip_address_type);
      ("EgressConfig", option_to_yojson update_connector_egress_config_to_yojson x.egress_config);
      ( "SecurityPolicyName",
        option_to_yojson connector_security_policy_name_to_yojson x.security_policy_name );
      ("SftpConfig", option_to_yojson sftp_connector_config_to_yojson x.sftp_config);
      ("LoggingRole", option_to_yojson role_to_yojson x.logging_role);
      ("AccessRole", option_to_yojson role_to_yojson x.access_role);
      ("As2Config", option_to_yojson as2_connector_config_to_yojson x.as2_config);
      ("Url", option_to_yojson url_to_yojson x.url);
      ("ConnectorId", Some (connector_id_to_yojson x.connector_id));
    ]

let cert_date_to_yojson = timestamp_epoch_seconds_to_yojson
let description_to_yojson = string_to_yojson

let update_certificate_request_to_yojson (x : update_certificate_request) =
  assoc_to_yojson
    [
      ("Description", option_to_yojson description_to_yojson x.description);
      ("InactiveDate", option_to_yojson cert_date_to_yojson x.inactive_date);
      ("ActiveDate", option_to_yojson cert_date_to_yojson x.active_date);
      ("CertificateId", Some (certificate_id_to_yojson x.certificate_id));
    ]

let agreement_id_to_yojson = string_to_yojson

let agreement_status_type_to_yojson (x : agreement_status_type) =
  match x with
  | INACTIVE -> `String "INACTIVE"
  | ACTIVE -> `String "ACTIVE"
  | Unknown_value v -> `String v

let preserve_filename_type_to_yojson (x : preserve_filename_type) =
  match x with
  | DISABLED -> `String "DISABLED"
  | ENABLED -> `String "ENABLED"
  | Unknown_value v -> `String v

let enforce_message_signing_type_to_yojson (x : enforce_message_signing_type) =
  match x with
  | DISABLED -> `String "DISABLED"
  | ENABLED -> `String "ENABLED"
  | Unknown_value v -> `String v

let custom_directories_type_to_yojson (x : custom_directories_type) =
  assoc_to_yojson
    [
      ("TemporaryFilesDirectory", Some (home_directory_to_yojson x.temporary_files_directory));
      ("StatusFilesDirectory", Some (home_directory_to_yojson x.status_files_directory));
      ("PayloadFilesDirectory", Some (home_directory_to_yojson x.payload_files_directory));
      ("MdnFilesDirectory", Some (home_directory_to_yojson x.mdn_files_directory));
      ("FailedFilesDirectory", Some (home_directory_to_yojson x.failed_files_directory));
    ]

let update_agreement_request_to_yojson (x : update_agreement_request) =
  assoc_to_yojson
    [
      ("CustomDirectories", option_to_yojson custom_directories_type_to_yojson x.custom_directories);
      ( "EnforceMessageSigning",
        option_to_yojson enforce_message_signing_type_to_yojson x.enforce_message_signing );
      ("PreserveFilename", option_to_yojson preserve_filename_type_to_yojson x.preserve_filename);
      ("AccessRole", option_to_yojson role_to_yojson x.access_role);
      ("BaseDirectory", option_to_yojson home_directory_to_yojson x.base_directory);
      ("PartnerProfileId", option_to_yojson profile_id_to_yojson x.partner_profile_id);
      ("LocalProfileId", option_to_yojson profile_id_to_yojson x.local_profile_id);
      ("Status", option_to_yojson agreement_status_type_to_yojson x.status);
      ("Description", option_to_yojson description_to_yojson x.description);
      ("ServerId", Some (server_id_to_yojson x.server_id));
      ("AgreementId", Some (agreement_id_to_yojson x.agreement_id));
    ]

let external_id_to_yojson = string_to_yojson

let update_access_request_to_yojson (x : update_access_request) =
  assoc_to_yojson
    [
      ("ExternalId", Some (external_id_to_yojson x.external_id));
      ("ServerId", Some (server_id_to_yojson x.server_id));
      ("Role", option_to_yojson role_to_yojson x.role);
      ("PosixProfile", option_to_yojson posix_profile_to_yojson x.posix_profile);
      ("Policy", option_to_yojson policy_to_yojson x.policy);
      ( "HomeDirectoryMappings",
        option_to_yojson home_directory_mappings_to_yojson x.home_directory_mappings );
      ("HomeDirectoryType", option_to_yojson home_directory_type_to_yojson x.home_directory_type);
      ("HomeDirectory", option_to_yojson home_directory_to_yojson x.home_directory);
    ]

let tag_keys_to_yojson tree = list_to_yojson tag_key_to_yojson tree

let untag_resource_request_to_yojson (x : untag_resource_request) =
  assoc_to_yojson
    [ ("TagKeys", Some (tag_keys_to_yojson x.tag_keys)); ("Arn", Some (arn_to_yojson x.arn)) ]

let domain_to_yojson (x : domain) =
  match x with EFS -> `String "EFS" | S3 -> `String "S3" | Unknown_value v -> `String v

let list_servers_request_to_yojson (x : list_servers_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
    ]

let delete_server_request_to_yojson (x : delete_server_request) =
  assoc_to_yojson [ ("ServerId", Some (server_id_to_yojson x.server_id)) ]

let describe_server_request_to_yojson (x : describe_server_request) =
  assoc_to_yojson [ ("ServerId", Some (server_id_to_yojson x.server_id)) ]

let create_server_request_to_yojson (x : create_server_request) =
  assoc_to_yojson
    [
      ("IpAddressType", option_to_yojson ip_address_type_to_yojson x.ip_address_type);
      ("S3StorageOptions", option_to_yojson s3_storage_options_to_yojson x.s3_storage_options);
      ( "StructuredLogDestinations",
        option_to_yojson structured_log_destinations_to_yojson x.structured_log_destinations );
      ("WorkflowDetails", option_to_yojson workflow_details_to_yojson x.workflow_details);
      ("Tags", option_to_yojson tags_to_yojson x.tags);
      ("SecurityPolicyName", option_to_yojson security_policy_name_to_yojson x.security_policy_name);
      ("ProtocolDetails", option_to_yojson protocol_details_to_yojson x.protocol_details);
      ("Protocols", option_to_yojson protocols_to_yojson x.protocols);
      ( "PreAuthenticationLoginBanner",
        option_to_yojson pre_authentication_login_banner_to_yojson x.pre_authentication_login_banner
      );
      ( "PostAuthenticationLoginBanner",
        option_to_yojson post_authentication_login_banner_to_yojson
          x.post_authentication_login_banner );
      ("LoggingRole", option_to_yojson nullable_role_to_yojson x.logging_role);
      ( "IdentityProviderType",
        option_to_yojson identity_provider_type_to_yojson x.identity_provider_type );
      ( "IdentityProviderDetails",
        option_to_yojson identity_provider_details_to_yojson x.identity_provider_details );
      ("HostKey", option_to_yojson host_key_to_yojson x.host_key);
      ("EndpointType", option_to_yojson endpoint_type_to_yojson x.endpoint_type);
      ("EndpointDetails", option_to_yojson endpoint_details_to_yojson x.endpoint_details);
      ("Domain", option_to_yojson domain_to_yojson x.domain);
      ("Certificate", option_to_yojson certificate_to_yojson x.certificate);
    ]

let as2_id_to_yojson = string_to_yojson

let profile_type_to_yojson (x : profile_type) =
  match x with
  | PARTNER -> `String "PARTNER"
  | LOCAL -> `String "LOCAL"
  | Unknown_value v -> `String v

let list_profiles_request_to_yojson (x : list_profiles_request) =
  assoc_to_yojson
    [
      ("ProfileType", option_to_yojson profile_type_to_yojson x.profile_type);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
    ]

let delete_profile_request_to_yojson (x : delete_profile_request) =
  assoc_to_yojson [ ("ProfileId", Some (profile_id_to_yojson x.profile_id)) ]

let describe_profile_request_to_yojson (x : describe_profile_request) =
  assoc_to_yojson [ ("ProfileId", Some (profile_id_to_yojson x.profile_id)) ]

let create_profile_request_to_yojson (x : create_profile_request) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tags_to_yojson x.tags);
      ("CertificateIds", option_to_yojson certificate_ids_to_yojson x.certificate_ids);
      ("ProfileType", Some (profile_type_to_yojson x.profile_type));
      ("As2Id", Some (as2_id_to_yojson x.as2_id));
    ]

let list_connectors_request_to_yojson (x : list_connectors_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
    ]

let delete_connector_request_to_yojson (x : delete_connector_request) =
  assoc_to_yojson [ ("ConnectorId", Some (connector_id_to_yojson x.connector_id)) ]

let describe_connector_request_to_yojson (x : describe_connector_request) =
  assoc_to_yojson [ ("ConnectorId", Some (connector_id_to_yojson x.connector_id)) ]

let connector_vpc_lattice_egress_config_to_yojson (x : connector_vpc_lattice_egress_config) =
  assoc_to_yojson
    [
      ("PortNumber", option_to_yojson sftp_port_to_yojson x.port_number);
      ( "ResourceConfigurationArn",
        Some (vpc_lattice_resource_configuration_arn_to_yojson x.resource_configuration_arn) );
    ]

let connector_egress_config_to_yojson (x : connector_egress_config) =
  match x with
  | VpcLattice arg ->
      assoc_to_yojson [ ("VpcLattice", Some (connector_vpc_lattice_egress_config_to_yojson arg)) ]
  | Unknown_value _ ->
      Stdlib.invalid_arg "connector_egress_config: Unknown_value has no value to serialise"

let create_connector_request_to_yojson (x : create_connector_request) =
  assoc_to_yojson
    [
      ("IpAddressType", option_to_yojson connectors_ip_address_type_to_yojson x.ip_address_type);
      ("EgressConfig", option_to_yojson connector_egress_config_to_yojson x.egress_config);
      ( "SecurityPolicyName",
        option_to_yojson connector_security_policy_name_to_yojson x.security_policy_name );
      ("SftpConfig", option_to_yojson sftp_connector_config_to_yojson x.sftp_config);
      ("Tags", option_to_yojson tags_to_yojson x.tags);
      ("LoggingRole", option_to_yojson role_to_yojson x.logging_role);
      ("AccessRole", Some (role_to_yojson x.access_role));
      ("As2Config", option_to_yojson as2_connector_config_to_yojson x.as2_config);
      ("Url", option_to_yojson url_to_yojson x.url);
    ]

let certificate_usage_type_to_yojson (x : certificate_usage_type) =
  match x with
  | TLS -> `String "TLS"
  | ENCRYPTION -> `String "ENCRYPTION"
  | SIGNING -> `String "SIGNING"
  | Unknown_value v -> `String v

let list_certificates_request_to_yojson (x : list_certificates_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
    ]

let delete_certificate_request_to_yojson (x : delete_certificate_request) =
  assoc_to_yojson [ ("CertificateId", Some (certificate_id_to_yojson x.certificate_id)) ]

let certificate_body_type_to_yojson = string_to_yojson
let certificate_chain_type_to_yojson = string_to_yojson

let describe_certificate_request_to_yojson (x : describe_certificate_request) =
  assoc_to_yojson [ ("CertificateId", Some (certificate_id_to_yojson x.certificate_id)) ]

let private_key_type_to_yojson = string_to_yojson

let import_certificate_request_to_yojson (x : import_certificate_request) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tags_to_yojson x.tags);
      ("Description", option_to_yojson description_to_yojson x.description);
      ("InactiveDate", option_to_yojson cert_date_to_yojson x.inactive_date);
      ("ActiveDate", option_to_yojson cert_date_to_yojson x.active_date);
      ("PrivateKey", option_to_yojson private_key_type_to_yojson x.private_key);
      ("CertificateChain", option_to_yojson certificate_chain_type_to_yojson x.certificate_chain);
      ("Certificate", Some (certificate_body_type_to_yojson x.certificate));
      ("Usage", Some (certificate_usage_type_to_yojson x.usage));
    ]

let list_agreements_request_to_yojson (x : list_agreements_request) =
  assoc_to_yojson
    [
      ("ServerId", Some (server_id_to_yojson x.server_id));
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
    ]

let delete_agreement_request_to_yojson (x : delete_agreement_request) =
  assoc_to_yojson
    [
      ("ServerId", Some (server_id_to_yojson x.server_id));
      ("AgreementId", Some (agreement_id_to_yojson x.agreement_id));
    ]

let describe_agreement_request_to_yojson (x : describe_agreement_request) =
  assoc_to_yojson
    [
      ("ServerId", Some (server_id_to_yojson x.server_id));
      ("AgreementId", Some (agreement_id_to_yojson x.agreement_id));
    ]

let create_agreement_request_to_yojson (x : create_agreement_request) =
  assoc_to_yojson
    [
      ("CustomDirectories", option_to_yojson custom_directories_type_to_yojson x.custom_directories);
      ( "EnforceMessageSigning",
        option_to_yojson enforce_message_signing_type_to_yojson x.enforce_message_signing );
      ("PreserveFilename", option_to_yojson preserve_filename_type_to_yojson x.preserve_filename);
      ("Tags", option_to_yojson tags_to_yojson x.tags);
      ("Status", option_to_yojson agreement_status_type_to_yojson x.status);
      ("AccessRole", Some (role_to_yojson x.access_role));
      ("BaseDirectory", option_to_yojson home_directory_to_yojson x.base_directory);
      ("PartnerProfileId", Some (profile_id_to_yojson x.partner_profile_id));
      ("LocalProfileId", Some (profile_id_to_yojson x.local_profile_id));
      ("ServerId", Some (server_id_to_yojson x.server_id));
      ("Description", option_to_yojson description_to_yojson x.description);
    ]

let source_ip_to_yojson = string_to_yojson

let test_identity_provider_request_to_yojson (x : test_identity_provider_request) =
  assoc_to_yojson
    [
      ("UserPassword", option_to_yojson user_password_to_yojson x.user_password);
      ("UserName", Some (user_name_to_yojson x.user_name));
      ("SourceIp", option_to_yojson source_ip_to_yojson x.source_ip);
      ("ServerProtocol", option_to_yojson protocol_to_yojson x.server_protocol);
      ("ServerId", Some (server_id_to_yojson x.server_id));
    ]

let test_connection_request_to_yojson (x : test_connection_request) =
  assoc_to_yojson [ ("ConnectorId", Some (connector_id_to_yojson x.connector_id)) ]

let tag_resource_request_to_yojson (x : tag_resource_request) =
  assoc_to_yojson [ ("Tags", Some (tags_to_yojson x.tags)); ("Arn", Some (arn_to_yojson x.arn)) ]

let stop_server_request_to_yojson (x : stop_server_request) =
  assoc_to_yojson [ ("ServerId", Some (server_id_to_yojson x.server_id)) ]

let start_server_request_to_yojson (x : start_server_request) =
  assoc_to_yojson [ ("ServerId", Some (server_id_to_yojson x.server_id)) ]

let file_path_to_yojson = string_to_yojson

let start_remote_move_request_to_yojson (x : start_remote_move_request) =
  assoc_to_yojson
    [
      ("TargetPath", Some (file_path_to_yojson x.target_path));
      ("SourcePath", Some (file_path_to_yojson x.source_path));
      ("ConnectorId", Some (connector_id_to_yojson x.connector_id));
    ]

let start_remote_delete_request_to_yojson (x : start_remote_delete_request) =
  assoc_to_yojson
    [
      ("DeletePath", Some (file_path_to_yojson x.delete_path));
      ("ConnectorId", Some (connector_id_to_yojson x.connector_id));
    ]

let transfer_id_to_yojson = string_to_yojson
let file_paths_to_yojson tree = list_to_yojson file_path_to_yojson tree
let custom_http_header_key_type_to_yojson = string_to_yojson
let custom_http_header_value_type_to_yojson = string_to_yojson

let custom_http_header_to_yojson (x : custom_http_header) =
  assoc_to_yojson
    [
      ("Value", option_to_yojson custom_http_header_value_type_to_yojson x.value);
      ("Key", option_to_yojson custom_http_header_key_type_to_yojson x.key);
    ]

let custom_http_headers_to_yojson tree = list_to_yojson custom_http_header_to_yojson tree

let start_file_transfer_request_to_yojson (x : start_file_transfer_request) =
  assoc_to_yojson
    [
      ("CustomHttpHeaders", option_to_yojson custom_http_headers_to_yojson x.custom_http_headers);
      ("RemoteDirectoryPath", option_to_yojson file_path_to_yojson x.remote_directory_path);
      ("LocalDirectoryPath", option_to_yojson file_path_to_yojson x.local_directory_path);
      ("RetrieveFilePaths", option_to_yojson file_paths_to_yojson x.retrieve_file_paths);
      ("SendFilePaths", option_to_yojson file_paths_to_yojson x.send_file_paths);
      ("ConnectorId", Some (connector_id_to_yojson x.connector_id));
    ]

let max_items_to_yojson = int_to_yojson

let start_directory_listing_request_to_yojson (x : start_directory_listing_request) =
  assoc_to_yojson
    [
      ("OutputDirectoryPath", Some (file_path_to_yojson x.output_directory_path));
      ("MaxItems", option_to_yojson max_items_to_yojson x.max_items);
      ("RemoteDirectoryPath", Some (file_path_to_yojson x.remote_directory_path));
      ("ConnectorId", Some (connector_id_to_yojson x.connector_id));
    ]

let execution_id_to_yojson = string_to_yojson
let callback_token_to_yojson = string_to_yojson

let custom_step_status_to_yojson (x : custom_step_status) =
  match x with
  | FAILURE -> `String "FAILURE"
  | SUCCESS -> `String "SUCCESS"
  | Unknown_value v -> `String v

let send_workflow_step_state_request_to_yojson (x : send_workflow_step_state_request) =
  assoc_to_yojson
    [
      ("Status", Some (custom_step_status_to_yojson x.status));
      ("Token", Some (callback_token_to_yojson x.token));
      ("ExecutionId", Some (execution_id_to_yojson x.execution_id));
      ("WorkflowId", Some (workflow_id_to_yojson x.workflow_id));
    ]

let list_tags_for_resource_request_to_yojson (x : list_tags_for_resource_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("Arn", Some (arn_to_yojson x.arn));
    ]

let list_security_policies_request_to_yojson (x : list_security_policies_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
    ]

let list_host_keys_request_to_yojson (x : list_host_keys_request) =
  assoc_to_yojson
    [
      ("ServerId", Some (server_id_to_yojson x.server_id));
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
    ]

let list_file_transfer_results_request_to_yojson (x : list_file_transfer_results_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("TransferId", Some (transfer_id_to_yojson x.transfer_id));
      ("ConnectorId", Some (connector_id_to_yojson x.connector_id));
    ]

let list_executions_request_to_yojson (x : list_executions_request) =
  assoc_to_yojson
    [
      ("WorkflowId", Some (workflow_id_to_yojson x.workflow_id));
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
    ]

let list_accesses_request_to_yojson (x : list_accesses_request) =
  assoc_to_yojson
    [
      ("ServerId", Some (server_id_to_yojson x.server_id));
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
    ]

let import_ssh_public_key_request_to_yojson (x : import_ssh_public_key_request) =
  assoc_to_yojson
    [
      ("UserName", Some (user_name_to_yojson x.user_name));
      ("SshPublicKeyBody", Some (ssh_public_key_body_to_yojson x.ssh_public_key_body));
      ("ServerId", Some (server_id_to_yojson x.server_id));
    ]

let import_host_key_request_to_yojson (x : import_host_key_request) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tags_to_yojson x.tags);
      ("Description", option_to_yojson host_key_description_to_yojson x.description);
      ("HostKeyBody", Some (host_key_to_yojson x.host_key_body));
      ("ServerId", Some (server_id_to_yojson x.server_id));
    ]

let describe_security_policy_request_to_yojson (x : describe_security_policy_request) =
  assoc_to_yojson
    [ ("SecurityPolicyName", Some (security_policy_name_to_yojson x.security_policy_name)) ]

let describe_host_key_request_to_yojson (x : describe_host_key_request) =
  assoc_to_yojson
    [
      ("HostKeyId", Some (host_key_id_to_yojson x.host_key_id));
      ("ServerId", Some (server_id_to_yojson x.server_id));
    ]

let describe_execution_request_to_yojson (x : describe_execution_request) =
  assoc_to_yojson
    [
      ("WorkflowId", Some (workflow_id_to_yojson x.workflow_id));
      ("ExecutionId", Some (execution_id_to_yojson x.execution_id));
    ]

let describe_access_request_to_yojson (x : describe_access_request) =
  assoc_to_yojson
    [
      ("ExternalId", Some (external_id_to_yojson x.external_id));
      ("ServerId", Some (server_id_to_yojson x.server_id));
    ]

let delete_ssh_public_key_request_to_yojson (x : delete_ssh_public_key_request) =
  assoc_to_yojson
    [
      ("UserName", Some (user_name_to_yojson x.user_name));
      ("SshPublicKeyId", Some (ssh_public_key_id_to_yojson x.ssh_public_key_id));
      ("ServerId", Some (server_id_to_yojson x.server_id));
    ]

let delete_host_key_request_to_yojson (x : delete_host_key_request) =
  assoc_to_yojson
    [
      ("HostKeyId", Some (host_key_id_to_yojson x.host_key_id));
      ("ServerId", Some (server_id_to_yojson x.server_id));
    ]

let delete_access_request_to_yojson (x : delete_access_request) =
  assoc_to_yojson
    [
      ("ExternalId", Some (external_id_to_yojson x.external_id));
      ("ServerId", Some (server_id_to_yojson x.server_id));
    ]

let create_access_request_to_yojson (x : create_access_request) =
  assoc_to_yojson
    [
      ("ExternalId", Some (external_id_to_yojson x.external_id));
      ("ServerId", Some (server_id_to_yojson x.server_id));
      ("Role", Some (role_to_yojson x.role));
      ("PosixProfile", option_to_yojson posix_profile_to_yojson x.posix_profile);
      ("Policy", option_to_yojson policy_to_yojson x.policy);
      ( "HomeDirectoryMappings",
        option_to_yojson home_directory_mappings_to_yojson x.home_directory_mappings );
      ("HomeDirectoryType", option_to_yojson home_directory_type_to_yojson x.home_directory_type);
      ("HomeDirectory", option_to_yojson home_directory_to_yojson x.home_directory);
    ]
