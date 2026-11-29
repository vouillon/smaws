open Smaws_Lib.Json.DeserializeHelpers
open Types

let provision_state_enum_of_yojson (tree : t) path =
  ((match tree with
    | `String "ERROR_DEALLOCATING" -> ERROR_DEALLOCATING
    | `String "ERROR_ALLOCATING" -> ERROR_ALLOCATING
    | `String "DEALLOCATED" -> DEALLOCATED
    | `String "DEALLOCATING" -> DEALLOCATING
    | `String "ALLOCATED" -> ALLOCATED
    | `String "ALLOCATING" -> ALLOCATING
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "ProvisionStateEnum")
     : provision_state_enum)
    : provision_state_enum)

let workspace_instance_id_of_yojson = string_of_yojson

let ec2_managed_instance_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     instance_id =
       option_of_yojson
         (value_for_key Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson "InstanceId")
         _list path;
   }
    : ec2_managed_instance)

let workspace_instance_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     ec2_managed_instance =
       option_of_yojson
         (value_for_key ec2_managed_instance_of_yojson "EC2ManagedInstance")
         _list path;
     workspace_instance_id =
       option_of_yojson
         (value_for_key workspace_instance_id_of_yojson "WorkspaceInstanceId")
         _list path;
     provision_state =
       option_of_yojson (value_for_key provision_state_enum_of_yojson "ProvisionState") _list path;
   }
    : workspace_instance)

let workspace_instances_of_yojson tree path = list_of_yojson workspace_instance_of_yojson tree path

let workspace_instance_error_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     error_message =
       option_of_yojson
         (value_for_key Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson "ErrorMessage")
         _list path;
     error_code =
       option_of_yojson
         (value_for_key Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson "ErrorCode")
         _list path;
   }
    : workspace_instance_error)

let workspace_instance_errors_of_yojson tree path =
  list_of_yojson workspace_instance_error_of_yojson tree path

let volume_id_of_yojson = string_of_yojson

let validation_exception_reason_of_yojson (tree : t) path =
  ((match tree with
    | `String "OTHER" -> OTHER
    | `String "DEPENDENCY_FAILURE" -> DEPENDENCY_FAILURE
    | `String "FIELD_VALIDATION_FAILED" -> FIELD_VALIDATION_FAILED
    | `String "CANNOT_PARSE" -> CANNOT_PARSE
    | `String "UNSUPPORTED_OPERATION" -> UNSUPPORTED_OPERATION
    | `String "UNKNOWN_OPERATION" -> UNKNOWN_OPERATION
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "ValidationExceptionReason")
     : validation_exception_reason)
    : validation_exception_reason)

let validation_exception_field_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     message =
       value_for_key_or ~default:"" Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson
         "Message" _list path;
     reason =
       value_for_key_or ~default:"" Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson
         "Reason" _list path;
     name =
       value_for_key_or ~default:"" Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson "Name"
         _list path;
   }
    : validation_exception_field)

let validation_exception_field_list_of_yojson tree path =
  list_of_yojson validation_exception_field_of_yojson tree path

let validation_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     field_list =
       option_of_yojson
         (value_for_key validation_exception_field_list_of_yojson "FieldList")
         _list path;
     reason =
       value_for_key_or
         ~default:(Unknown_value "" : validation_exception_reason)
         validation_exception_reason_of_yojson "Reason" _list path;
     message =
       value_for_key_or ~default:"" Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson
         "Message" _list path;
   }
    : validation_exception)

let untag_resource_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  (() : unit)

let tag_key_of_yojson = string_of_yojson

let throttling_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     retry_after_seconds =
       option_of_yojson
         (value_for_key Smaws_Lib.Smithy_api.Json_deserializers.integer_of_yojson
            "RetryAfterSeconds")
         _list path;
     quota_code =
       option_of_yojson
         (value_for_key Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson "QuotaCode")
         _list path;
     service_code =
       option_of_yojson
         (value_for_key Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson "ServiceCode")
         _list path;
     message =
       value_for_key_or ~default:"" Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson
         "Message" _list path;
   }
    : throttling_exception)

let resource_not_found_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     resource_type =
       value_for_key_or ~default:"" Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson
         "ResourceType" _list path;
     resource_id =
       value_for_key_or ~default:"" Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson
         "ResourceId" _list path;
     message =
       value_for_key_or ~default:"" Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson
         "Message" _list path;
   }
    : resource_not_found_exception)

let internal_server_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     retry_after_seconds =
       option_of_yojson
         (value_for_key Smaws_Lib.Smithy_api.Json_deserializers.integer_of_yojson
            "RetryAfterSeconds")
         _list path;
     message =
       value_for_key_or ~default:"" Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson
         "Message" _list path;
   }
    : internal_server_exception)

let access_denied_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     message =
       value_for_key_or ~default:"" Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson
         "Message" _list path;
   }
    : access_denied_exception)

let tag_value_of_yojson = string_of_yojson

let tag_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     value = option_of_yojson (value_for_key tag_value_of_yojson "Value") _list path;
     key = option_of_yojson (value_for_key tag_key_of_yojson "Key") _list path;
   }
    : tag)

let tag_list_of_yojson tree path = list_of_yojson tag_of_yojson tree path

let tag_resource_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  (() : unit)

let billing_mode_of_yojson (tree : t) path =
  ((match tree with
    | `String "HOURLY" -> HOURLY
    | `String "MONTHLY" -> MONTHLY
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "BillingMode")
     : billing_mode)
    : billing_mode)

let platform_type_enum_of_yojson (tree : t) path =
  ((match tree with
    | `String "SUSE Linux" -> SUSE
    | `String "Red Hat BYOL Linux" -> LINUX_BYOL
    | `String "Red Hat Enterprise Linux" -> RHEL
    | `String "Ubuntu Pro Linux" -> UBUNTU_PRO
    | `String "Linux/UNIX" -> LINUX_UNIX
    | `String "Windows BYOL" -> WINDOWS_BYOL
    | `String "Windows" -> WINDOWS
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "PlatformTypeEnum")
     : platform_type_enum)
    : platform_type_enum)

let instance_configuration_tenancy_enum_of_yojson (tree : t) path =
  ((match tree with
    | `String "DEDICATED" -> DEDICATED
    | `String "SHARED" -> SHARED
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "InstanceConfigurationTenancyEnum")
     : instance_configuration_tenancy_enum)
    : instance_configuration_tenancy_enum)

let supported_instance_configuration_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     tenancy =
       option_of_yojson
         (value_for_key instance_configuration_tenancy_enum_of_yojson "Tenancy")
         _list path;
     platform_type =
       option_of_yojson (value_for_key platform_type_enum_of_yojson "PlatformType") _list path;
     billing_mode = option_of_yojson (value_for_key billing_mode_of_yojson "BillingMode") _list path;
   }
    : supported_instance_configuration)

let supported_instance_configurations_of_yojson tree path =
  list_of_yojson supported_instance_configuration_of_yojson tree path

let service_quota_exceeded_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     quota_code =
       value_for_key_or ~default:"" Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson
         "QuotaCode" _list path;
     service_code =
       value_for_key_or ~default:"" Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson
         "ServiceCode" _list path;
     resource_type =
       value_for_key_or ~default:"" Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson
         "ResourceType" _list path;
     resource_id =
       value_for_key_or ~default:"" Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson
         "ResourceId" _list path;
     message =
       value_for_key_or ~default:"" Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson
         "Message" _list path;
   }
    : service_quota_exceeded_exception)

let region_name_of_yojson = string_of_yojson

let region_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ region_name = option_of_yojson (value_for_key region_name_of_yojson "RegionName") _list path }
    : region)

let region_list_of_yojson tree path = list_of_yojson region_of_yojson tree path
let next_token_of_yojson = string_of_yojson
let instance_type_of_yojson = string_of_yojson

let list_workspace_instances_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     next_token = option_of_yojson (value_for_key next_token_of_yojson "NextToken") _list path;
     workspace_instances =
       value_for_key_or ~default:[] workspace_instances_of_yojson "WorkspaceInstances" _list path;
   }
    : list_workspace_instances_response)

let list_tags_for_resource_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ tags = option_of_yojson (value_for_key tag_list_of_yojson "Tags") _list path }
    : list_tags_for_resource_response)

let list_regions_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     next_token = option_of_yojson (value_for_key next_token_of_yojson "NextToken") _list path;
     regions = value_for_key_or ~default:[] region_list_of_yojson "Regions" _list path;
   }
    : list_regions_response)

let instance_type_info_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     supported_instance_configurations =
       option_of_yojson
         (value_for_key supported_instance_configurations_of_yojson
            "SupportedInstanceConfigurations")
         _list path;
     instance_type =
       option_of_yojson (value_for_key instance_type_of_yojson "InstanceType") _list path;
   }
    : instance_type_info)

let instance_types_of_yojson tree path = list_of_yojson instance_type_info_of_yojson tree path

let list_instance_types_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     next_token = option_of_yojson (value_for_key next_token_of_yojson "NextToken") _list path;
     instance_types =
       value_for_key_or ~default:[] instance_types_of_yojson "InstanceTypes" _list path;
   }
    : list_instance_types_response)

let ec2_instance_error_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     ec2_error_message =
       option_of_yojson
         (value_for_key Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson "EC2ErrorMessage")
         _list path;
     ec2_exception_type =
       option_of_yojson
         (value_for_key Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson "EC2ExceptionType")
         _list path;
     ec2_error_code =
       option_of_yojson
         (value_for_key Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson "EC2ErrorCode")
         _list path;
   }
    : ec2_instance_error)

let ec2_instance_errors_of_yojson tree path = list_of_yojson ec2_instance_error_of_yojson tree path

let billing_configuration_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     billing_mode =
       value_for_key_or
         ~default:(Unknown_value "" : billing_mode)
         billing_mode_of_yojson "BillingMode" _list path;
   }
    : billing_configuration)

let get_workspace_instance_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     billing_configuration =
       option_of_yojson
         (value_for_key billing_configuration_of_yojson "BillingConfiguration")
         _list path;
     ec2_managed_instance =
       option_of_yojson
         (value_for_key ec2_managed_instance_of_yojson "EC2ManagedInstance")
         _list path;
     workspace_instance_id =
       option_of_yojson
         (value_for_key workspace_instance_id_of_yojson "WorkspaceInstanceId")
         _list path;
     provision_state =
       option_of_yojson (value_for_key provision_state_enum_of_yojson "ProvisionState") _list path;
     ec2_instance_errors =
       option_of_yojson (value_for_key ec2_instance_errors_of_yojson "EC2InstanceErrors") _list path;
     workspace_instance_errors =
       option_of_yojson
         (value_for_key workspace_instance_errors_of_yojson "WorkspaceInstanceErrors")
         _list path;
   }
    : get_workspace_instance_response)

let conflict_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     resource_type =
       value_for_key_or ~default:"" Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson
         "ResourceType" _list path;
     resource_id =
       value_for_key_or ~default:"" Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson
         "ResourceId" _list path;
     message =
       value_for_key_or ~default:"" Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson
         "Message" _list path;
   }
    : conflict_exception)

let disassociate_volume_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  (() : unit)

let delete_workspace_instance_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  (() : unit)

let delete_volume_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  (() : unit)

let create_workspace_instance_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     workspace_instance_id =
       option_of_yojson
         (value_for_key workspace_instance_id_of_yojson "WorkspaceInstanceId")
         _list path;
   }
    : create_workspace_instance_response)

let create_volume_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ volume_id = option_of_yojson (value_for_key volume_id_of_yojson "VolumeId") _list path }
    : create_volume_response)

let associate_volume_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  (() : unit)
