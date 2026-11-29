open Types
open Service_metadata

module Errors = struct
  type t =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFDisallowedNameException of waf_disallowed_name_exception
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFLimitsExceededException of waf_limits_exceeded_exception
    | `WAFStaleDataException of waf_stale_data_exception
    | `WAFBadRequestException of waf_bad_request_exception
    | `WAFTagOperationException of waf_tag_operation_exception
    | `WAFTagOperationInternalErrorException of waf_tag_operation_internal_error_exception
    | `WAFEntityMigrationException of waf_entity_migration_exception
    | `WAFInvalidOperationException of waf_invalid_operation_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFNonEmptyEntityException of waf_non_empty_entity_exception
    | `WAFReferencedItemException of waf_referenced_item_exception
    | `WAFServiceLinkedRoleErrorException of waf_service_linked_role_error_exception
    | `WAFInvalidPermissionPolicyException of waf_invalid_permission_policy_exception
    | `WAFNonexistentContainerException of waf_nonexistent_container_exception
    | `WAFInvalidRegexPatternException of waf_invalid_regex_pattern_exception
    | `WAFSubscriptionNotFoundException of waf_subscription_not_found_exception ]

  let error_to_string = function
    | `WAFDisallowedNameException _ -> "com.amazonaws.waf#WAFDisallowedNameException"
    | `WAFInternalErrorException _ -> "com.amazonaws.waf#WAFInternalErrorException"
    | `WAFInvalidAccountException _ -> "com.amazonaws.waf#WAFInvalidAccountException"
    | `WAFInvalidParameterException _ -> "com.amazonaws.waf#WAFInvalidParameterException"
    | `WAFLimitsExceededException _ -> "com.amazonaws.waf#WAFLimitsExceededException"
    | `WAFStaleDataException _ -> "com.amazonaws.waf#WAFStaleDataException"
    | `WAFBadRequestException _ -> "com.amazonaws.waf#WAFBadRequestException"
    | `WAFTagOperationException _ -> "com.amazonaws.waf#WAFTagOperationException"
    | `WAFTagOperationInternalErrorException _ ->
        "com.amazonaws.waf#WAFTagOperationInternalErrorException"
    | `WAFEntityMigrationException _ -> "com.amazonaws.waf#WAFEntityMigrationException"
    | `WAFInvalidOperationException _ -> "com.amazonaws.waf#WAFInvalidOperationException"
    | `WAFNonexistentItemException _ -> "com.amazonaws.waf#WAFNonexistentItemException"
    | `WAFNonEmptyEntityException _ -> "com.amazonaws.waf#WAFNonEmptyEntityException"
    | `WAFReferencedItemException _ -> "com.amazonaws.waf#WAFReferencedItemException"
    | `WAFServiceLinkedRoleErrorException _ ->
        "com.amazonaws.waf#WAFServiceLinkedRoleErrorException"
    | `WAFInvalidPermissionPolicyException _ ->
        "com.amazonaws.waf#WAFInvalidPermissionPolicyException"
    | `WAFNonexistentContainerException _ -> "com.amazonaws.waf#WAFNonexistentContainerException"
    | `WAFInvalidRegexPatternException _ -> "com.amazonaws.waf#WAFInvalidRegexPatternException"
    | `WAFSubscriptionNotFoundException _ -> "com.amazonaws.waf#WAFSubscriptionNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "WAFDisallowedNameException" ->
          `WAFDisallowedNameException
            (Json_deserializers.waf_disallowed_name_exception_of_yojson tree path)
      | _, "WAFInternalErrorException" ->
          `WAFInternalErrorException
            (Json_deserializers.waf_internal_error_exception_of_yojson tree path)
      | _, "WAFInvalidAccountException" ->
          `WAFInvalidAccountException
            (Json_deserializers.waf_invalid_account_exception_of_yojson tree path)
      | _, "WAFInvalidParameterException" ->
          `WAFInvalidParameterException
            (Json_deserializers.waf_invalid_parameter_exception_of_yojson tree path)
      | _, "WAFLimitsExceededException" ->
          `WAFLimitsExceededException
            (Json_deserializers.waf_limits_exceeded_exception_of_yojson tree path)
      | _, "WAFStaleDataException" ->
          `WAFStaleDataException (Json_deserializers.waf_stale_data_exception_of_yojson tree path)
      | _, "WAFBadRequestException" ->
          `WAFBadRequestException (Json_deserializers.waf_bad_request_exception_of_yojson tree path)
      | _, "WAFTagOperationException" ->
          `WAFTagOperationException
            (Json_deserializers.waf_tag_operation_exception_of_yojson tree path)
      | _, "WAFTagOperationInternalErrorException" ->
          `WAFTagOperationInternalErrorException
            (Json_deserializers.waf_tag_operation_internal_error_exception_of_yojson tree path)
      | _, "WAFEntityMigrationException" ->
          `WAFEntityMigrationException
            (Json_deserializers.waf_entity_migration_exception_of_yojson tree path)
      | _, "WAFInvalidOperationException" ->
          `WAFInvalidOperationException
            (Json_deserializers.waf_invalid_operation_exception_of_yojson tree path)
      | _, "WAFNonexistentItemException" ->
          `WAFNonexistentItemException
            (Json_deserializers.waf_nonexistent_item_exception_of_yojson tree path)
      | _, "WAFNonEmptyEntityException" ->
          `WAFNonEmptyEntityException
            (Json_deserializers.waf_non_empty_entity_exception_of_yojson tree path)
      | _, "WAFReferencedItemException" ->
          `WAFReferencedItemException
            (Json_deserializers.waf_referenced_item_exception_of_yojson tree path)
      | _, "WAFServiceLinkedRoleErrorException" ->
          `WAFServiceLinkedRoleErrorException
            (Json_deserializers.waf_service_linked_role_error_exception_of_yojson tree path)
      | _, "WAFInvalidPermissionPolicyException" ->
          `WAFInvalidPermissionPolicyException
            (Json_deserializers.waf_invalid_permission_policy_exception_of_yojson tree path)
      | _, "WAFNonexistentContainerException" ->
          `WAFNonexistentContainerException
            (Json_deserializers.waf_nonexistent_container_exception_of_yojson tree path)
      | _, "WAFInvalidRegexPatternException" ->
          `WAFInvalidRegexPatternException
            (Json_deserializers.waf_invalid_regex_pattern_exception_of_yojson tree path)
      | _, "WAFSubscriptionNotFoundException" ->
          `WAFSubscriptionNotFoundException
            (Json_deserializers.waf_subscription_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)
end

module CreateByteMatchSet = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFDisallowedNameException of waf_disallowed_name_exception
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFLimitsExceededException of waf_limits_exceeded_exception
    | `WAFStaleDataException of waf_stale_data_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_byte_match_set_request) -> [])
      ~input_serializer:(fun (request : create_byte_match_set_request) ->
        Json_serializers.create_byte_match_set_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.CreateByteMatchSet" ~service
      ~output_deserializer:Json_deserializers.create_byte_match_set_response_of_yojson
      ~error_deserializer

  let request context (request : create_byte_match_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_byte_match_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateGeoMatchSet = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFDisallowedNameException of waf_disallowed_name_exception
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFLimitsExceededException of waf_limits_exceeded_exception
    | `WAFStaleDataException of waf_stale_data_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_geo_match_set_request) -> [])
      ~input_serializer:(fun (request : create_geo_match_set_request) ->
        Json_serializers.create_geo_match_set_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.CreateGeoMatchSet" ~service
      ~output_deserializer:Json_deserializers.create_geo_match_set_response_of_yojson
      ~error_deserializer

  let request context (request : create_geo_match_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_geo_match_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateIPSet = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFDisallowedNameException of waf_disallowed_name_exception
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFLimitsExceededException of waf_limits_exceeded_exception
    | `WAFStaleDataException of waf_stale_data_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_ip_set_request) -> [])
      ~input_serializer:(fun (request : create_ip_set_request) ->
        Json_serializers.create_ip_set_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.CreateIPSet" ~service
      ~output_deserializer:Json_deserializers.create_ip_set_response_of_yojson ~error_deserializer

  let request context (request : create_ip_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_ip_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateRateBasedRule = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFBadRequestException of waf_bad_request_exception
    | `WAFDisallowedNameException of waf_disallowed_name_exception
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFLimitsExceededException of waf_limits_exceeded_exception
    | `WAFStaleDataException of waf_stale_data_exception
    | `WAFTagOperationException of waf_tag_operation_exception
    | `WAFTagOperationInternalErrorException of waf_tag_operation_internal_error_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_rate_based_rule_request) -> [])
      ~input_serializer:(fun (request : create_rate_based_rule_request) ->
        Json_serializers.create_rate_based_rule_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.CreateRateBasedRule" ~service
      ~output_deserializer:Json_deserializers.create_rate_based_rule_response_of_yojson
      ~error_deserializer

  let request context (request : create_rate_based_rule_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_rate_based_rule_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateRegexMatchSet = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFDisallowedNameException of waf_disallowed_name_exception
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFLimitsExceededException of waf_limits_exceeded_exception
    | `WAFStaleDataException of waf_stale_data_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_regex_match_set_request) -> [])
      ~input_serializer:(fun (request : create_regex_match_set_request) ->
        Json_serializers.create_regex_match_set_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.CreateRegexMatchSet" ~service
      ~output_deserializer:Json_deserializers.create_regex_match_set_response_of_yojson
      ~error_deserializer

  let request context (request : create_regex_match_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_regex_match_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateRegexPatternSet = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFDisallowedNameException of waf_disallowed_name_exception
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFLimitsExceededException of waf_limits_exceeded_exception
    | `WAFStaleDataException of waf_stale_data_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_regex_pattern_set_request) -> [])
      ~input_serializer:(fun (request : create_regex_pattern_set_request) ->
        Json_serializers.create_regex_pattern_set_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.CreateRegexPatternSet" ~service
      ~output_deserializer:Json_deserializers.create_regex_pattern_set_response_of_yojson
      ~error_deserializer

  let request context (request : create_regex_pattern_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_regex_pattern_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateRule = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFBadRequestException of waf_bad_request_exception
    | `WAFDisallowedNameException of waf_disallowed_name_exception
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFLimitsExceededException of waf_limits_exceeded_exception
    | `WAFStaleDataException of waf_stale_data_exception
    | `WAFTagOperationException of waf_tag_operation_exception
    | `WAFTagOperationInternalErrorException of waf_tag_operation_internal_error_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_rule_request) -> [])
      ~input_serializer:(fun (request : create_rule_request) ->
        Json_serializers.create_rule_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.CreateRule" ~service
      ~output_deserializer:Json_deserializers.create_rule_response_of_yojson ~error_deserializer

  let request context (request : create_rule_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_rule_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateRuleGroup = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFBadRequestException of waf_bad_request_exception
    | `WAFDisallowedNameException of waf_disallowed_name_exception
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFLimitsExceededException of waf_limits_exceeded_exception
    | `WAFStaleDataException of waf_stale_data_exception
    | `WAFTagOperationException of waf_tag_operation_exception
    | `WAFTagOperationInternalErrorException of waf_tag_operation_internal_error_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_rule_group_request) -> [])
      ~input_serializer:(fun (request : create_rule_group_request) ->
        Json_serializers.create_rule_group_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.CreateRuleGroup" ~service
      ~output_deserializer:Json_deserializers.create_rule_group_response_of_yojson
      ~error_deserializer

  let request context (request : create_rule_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_rule_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateSizeConstraintSet = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFDisallowedNameException of waf_disallowed_name_exception
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFLimitsExceededException of waf_limits_exceeded_exception
    | `WAFStaleDataException of waf_stale_data_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_size_constraint_set_request) -> [])
      ~input_serializer:(fun (request : create_size_constraint_set_request) ->
        Json_serializers.create_size_constraint_set_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.CreateSizeConstraintSet" ~service
      ~output_deserializer:Json_deserializers.create_size_constraint_set_response_of_yojson
      ~error_deserializer

  let request context (request : create_size_constraint_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_size_constraint_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateSqlInjectionMatchSet = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFDisallowedNameException of waf_disallowed_name_exception
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFLimitsExceededException of waf_limits_exceeded_exception
    | `WAFStaleDataException of waf_stale_data_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_sql_injection_match_set_request) -> [])
      ~input_serializer:(fun (request : create_sql_injection_match_set_request) ->
        Json_serializers.create_sql_injection_match_set_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.CreateSqlInjectionMatchSet" ~service
      ~output_deserializer:Json_deserializers.create_sql_injection_match_set_response_of_yojson
      ~error_deserializer

  let request context (request : create_sql_injection_match_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_sql_injection_match_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateWebACL = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFBadRequestException of waf_bad_request_exception
    | `WAFDisallowedNameException of waf_disallowed_name_exception
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFLimitsExceededException of waf_limits_exceeded_exception
    | `WAFStaleDataException of waf_stale_data_exception
    | `WAFTagOperationException of waf_tag_operation_exception
    | `WAFTagOperationInternalErrorException of waf_tag_operation_internal_error_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_web_acl_request) -> [])
      ~input_serializer:(fun (request : create_web_acl_request) ->
        Json_serializers.create_web_acl_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.CreateWebACL" ~service
      ~output_deserializer:Json_deserializers.create_web_acl_response_of_yojson ~error_deserializer

  let request context (request : create_web_acl_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_web_acl_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateWebACLMigrationStack = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFEntityMigrationException of waf_entity_migration_exception
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidOperationException of waf_invalid_operation_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_web_acl_migration_stack_request) -> [])
      ~input_serializer:(fun (request : create_web_acl_migration_stack_request) ->
        Json_serializers.create_web_acl_migration_stack_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.CreateWebACLMigrationStack" ~service
      ~output_deserializer:Json_deserializers.create_web_acl_migration_stack_response_of_yojson
      ~error_deserializer

  let request context (request : create_web_acl_migration_stack_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_web_acl_migration_stack_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateXssMatchSet = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFDisallowedNameException of waf_disallowed_name_exception
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFLimitsExceededException of waf_limits_exceeded_exception
    | `WAFStaleDataException of waf_stale_data_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_xss_match_set_request) -> [])
      ~input_serializer:(fun (request : create_xss_match_set_request) ->
        Json_serializers.create_xss_match_set_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.CreateXssMatchSet" ~service
      ~output_deserializer:Json_deserializers.create_xss_match_set_response_of_yojson
      ~error_deserializer

  let request context (request : create_xss_match_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_xss_match_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteByteMatchSet = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFNonEmptyEntityException of waf_non_empty_entity_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFReferencedItemException of waf_referenced_item_exception
    | `WAFStaleDataException of waf_stale_data_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_byte_match_set_request) -> [])
      ~input_serializer:(fun (request : delete_byte_match_set_request) ->
        Json_serializers.delete_byte_match_set_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.DeleteByteMatchSet" ~service
      ~output_deserializer:Json_deserializers.delete_byte_match_set_response_of_yojson
      ~error_deserializer

  let request context (request : delete_byte_match_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_byte_match_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteGeoMatchSet = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFNonEmptyEntityException of waf_non_empty_entity_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFReferencedItemException of waf_referenced_item_exception
    | `WAFStaleDataException of waf_stale_data_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_geo_match_set_request) -> [])
      ~input_serializer:(fun (request : delete_geo_match_set_request) ->
        Json_serializers.delete_geo_match_set_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.DeleteGeoMatchSet" ~service
      ~output_deserializer:Json_deserializers.delete_geo_match_set_response_of_yojson
      ~error_deserializer

  let request context (request : delete_geo_match_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_geo_match_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteIPSet = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFNonEmptyEntityException of waf_non_empty_entity_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFReferencedItemException of waf_referenced_item_exception
    | `WAFStaleDataException of waf_stale_data_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_ip_set_request) -> [])
      ~input_serializer:(fun (request : delete_ip_set_request) ->
        Json_serializers.delete_ip_set_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.DeleteIPSet" ~service
      ~output_deserializer:Json_deserializers.delete_ip_set_response_of_yojson ~error_deserializer

  let request context (request : delete_ip_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_ip_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteLoggingConfiguration = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFStaleDataException of waf_stale_data_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_logging_configuration_request) -> [])
      ~input_serializer:(fun (request : delete_logging_configuration_request) ->
        Json_serializers.delete_logging_configuration_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.DeleteLoggingConfiguration" ~service
      ~output_deserializer:Json_deserializers.delete_logging_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : delete_logging_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_logging_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeletePermissionPolicy = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFStaleDataException of waf_stale_data_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_permission_policy_request) -> [])
      ~input_serializer:(fun (request : delete_permission_policy_request) ->
        Json_serializers.delete_permission_policy_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.DeletePermissionPolicy" ~service
      ~output_deserializer:Json_deserializers.delete_permission_policy_response_of_yojson
      ~error_deserializer

  let request context (request : delete_permission_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_permission_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteRateBasedRule = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFNonEmptyEntityException of waf_non_empty_entity_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFReferencedItemException of waf_referenced_item_exception
    | `WAFStaleDataException of waf_stale_data_exception
    | `WAFTagOperationException of waf_tag_operation_exception
    | `WAFTagOperationInternalErrorException of waf_tag_operation_internal_error_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_rate_based_rule_request) -> [])
      ~input_serializer:(fun (request : delete_rate_based_rule_request) ->
        Json_serializers.delete_rate_based_rule_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.DeleteRateBasedRule" ~service
      ~output_deserializer:Json_deserializers.delete_rate_based_rule_response_of_yojson
      ~error_deserializer

  let request context (request : delete_rate_based_rule_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_rate_based_rule_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteRegexMatchSet = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFNonEmptyEntityException of waf_non_empty_entity_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFReferencedItemException of waf_referenced_item_exception
    | `WAFStaleDataException of waf_stale_data_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_regex_match_set_request) -> [])
      ~input_serializer:(fun (request : delete_regex_match_set_request) ->
        Json_serializers.delete_regex_match_set_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.DeleteRegexMatchSet" ~service
      ~output_deserializer:Json_deserializers.delete_regex_match_set_response_of_yojson
      ~error_deserializer

  let request context (request : delete_regex_match_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_regex_match_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteRegexPatternSet = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFNonEmptyEntityException of waf_non_empty_entity_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFReferencedItemException of waf_referenced_item_exception
    | `WAFStaleDataException of waf_stale_data_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_regex_pattern_set_request) -> [])
      ~input_serializer:(fun (request : delete_regex_pattern_set_request) ->
        Json_serializers.delete_regex_pattern_set_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.DeleteRegexPatternSet" ~service
      ~output_deserializer:Json_deserializers.delete_regex_pattern_set_response_of_yojson
      ~error_deserializer

  let request context (request : delete_regex_pattern_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_regex_pattern_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteRule = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFNonEmptyEntityException of waf_non_empty_entity_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFReferencedItemException of waf_referenced_item_exception
    | `WAFStaleDataException of waf_stale_data_exception
    | `WAFTagOperationException of waf_tag_operation_exception
    | `WAFTagOperationInternalErrorException of waf_tag_operation_internal_error_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_rule_request) -> [])
      ~input_serializer:(fun (request : delete_rule_request) ->
        Json_serializers.delete_rule_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.DeleteRule" ~service
      ~output_deserializer:Json_deserializers.delete_rule_response_of_yojson ~error_deserializer

  let request context (request : delete_rule_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_rule_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteRuleGroup = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidOperationException of waf_invalid_operation_exception
    | `WAFNonEmptyEntityException of waf_non_empty_entity_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFReferencedItemException of waf_referenced_item_exception
    | `WAFStaleDataException of waf_stale_data_exception
    | `WAFTagOperationException of waf_tag_operation_exception
    | `WAFTagOperationInternalErrorException of waf_tag_operation_internal_error_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_rule_group_request) -> [])
      ~input_serializer:(fun (request : delete_rule_group_request) ->
        Json_serializers.delete_rule_group_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.DeleteRuleGroup" ~service
      ~output_deserializer:Json_deserializers.delete_rule_group_response_of_yojson
      ~error_deserializer

  let request context (request : delete_rule_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_rule_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteSizeConstraintSet = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFNonEmptyEntityException of waf_non_empty_entity_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFReferencedItemException of waf_referenced_item_exception
    | `WAFStaleDataException of waf_stale_data_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_size_constraint_set_request) -> [])
      ~input_serializer:(fun (request : delete_size_constraint_set_request) ->
        Json_serializers.delete_size_constraint_set_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.DeleteSizeConstraintSet" ~service
      ~output_deserializer:Json_deserializers.delete_size_constraint_set_response_of_yojson
      ~error_deserializer

  let request context (request : delete_size_constraint_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_size_constraint_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteSqlInjectionMatchSet = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFNonEmptyEntityException of waf_non_empty_entity_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFReferencedItemException of waf_referenced_item_exception
    | `WAFStaleDataException of waf_stale_data_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_sql_injection_match_set_request) -> [])
      ~input_serializer:(fun (request : delete_sql_injection_match_set_request) ->
        Json_serializers.delete_sql_injection_match_set_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.DeleteSqlInjectionMatchSet" ~service
      ~output_deserializer:Json_deserializers.delete_sql_injection_match_set_response_of_yojson
      ~error_deserializer

  let request context (request : delete_sql_injection_match_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_sql_injection_match_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteWebACL = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFNonEmptyEntityException of waf_non_empty_entity_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFReferencedItemException of waf_referenced_item_exception
    | `WAFStaleDataException of waf_stale_data_exception
    | `WAFTagOperationException of waf_tag_operation_exception
    | `WAFTagOperationInternalErrorException of waf_tag_operation_internal_error_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_web_acl_request) -> [])
      ~input_serializer:(fun (request : delete_web_acl_request) ->
        Json_serializers.delete_web_acl_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.DeleteWebACL" ~service
      ~output_deserializer:Json_deserializers.delete_web_acl_response_of_yojson ~error_deserializer

  let request context (request : delete_web_acl_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_web_acl_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteXssMatchSet = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFNonEmptyEntityException of waf_non_empty_entity_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFReferencedItemException of waf_referenced_item_exception
    | `WAFStaleDataException of waf_stale_data_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_xss_match_set_request) -> [])
      ~input_serializer:(fun (request : delete_xss_match_set_request) ->
        Json_serializers.delete_xss_match_set_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.DeleteXssMatchSet" ~service
      ~output_deserializer:Json_deserializers.delete_xss_match_set_response_of_yojson
      ~error_deserializer

  let request context (request : delete_xss_match_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_xss_match_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetByteMatchSet = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_byte_match_set_request) -> [])
      ~input_serializer:(fun (request : get_byte_match_set_request) ->
        Json_serializers.get_byte_match_set_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.GetByteMatchSet" ~service
      ~output_deserializer:Json_deserializers.get_byte_match_set_response_of_yojson
      ~error_deserializer

  let request context (request : get_byte_match_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_byte_match_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetChangeToken = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_change_token_request) -> [])
      ~input_serializer:(fun (request : get_change_token_request) ->
        Json_serializers.get_change_token_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.GetChangeToken" ~service
      ~output_deserializer:Json_deserializers.get_change_token_response_of_yojson
      ~error_deserializer

  let request context (request : get_change_token_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_change_token_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetChangeTokenStatus = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_change_token_status_request) -> [])
      ~input_serializer:(fun (request : get_change_token_status_request) ->
        Json_serializers.get_change_token_status_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.GetChangeTokenStatus" ~service
      ~output_deserializer:Json_deserializers.get_change_token_status_response_of_yojson
      ~error_deserializer

  let request context (request : get_change_token_status_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_change_token_status_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetGeoMatchSet = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_geo_match_set_request) -> [])
      ~input_serializer:(fun (request : get_geo_match_set_request) ->
        Json_serializers.get_geo_match_set_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.GetGeoMatchSet" ~service
      ~output_deserializer:Json_deserializers.get_geo_match_set_response_of_yojson
      ~error_deserializer

  let request context (request : get_geo_match_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_geo_match_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetIPSet = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_ip_set_request) -> [])
      ~input_serializer:(fun (request : get_ip_set_request) ->
        Json_serializers.get_ip_set_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.GetIPSet" ~service
      ~output_deserializer:Json_deserializers.get_ip_set_response_of_yojson ~error_deserializer

  let request context (request : get_ip_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_ip_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetLoggingConfiguration = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_logging_configuration_request) -> [])
      ~input_serializer:(fun (request : get_logging_configuration_request) ->
        Json_serializers.get_logging_configuration_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.GetLoggingConfiguration" ~service
      ~output_deserializer:Json_deserializers.get_logging_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : get_logging_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_logging_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetPermissionPolicy = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_permission_policy_request) -> [])
      ~input_serializer:(fun (request : get_permission_policy_request) ->
        Json_serializers.get_permission_policy_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.GetPermissionPolicy" ~service
      ~output_deserializer:Json_deserializers.get_permission_policy_response_of_yojson
      ~error_deserializer

  let request context (request : get_permission_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_permission_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetRateBasedRule = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_rate_based_rule_request) -> [])
      ~input_serializer:(fun (request : get_rate_based_rule_request) ->
        Json_serializers.get_rate_based_rule_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.GetRateBasedRule" ~service
      ~output_deserializer:Json_deserializers.get_rate_based_rule_response_of_yojson
      ~error_deserializer

  let request context (request : get_rate_based_rule_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_rate_based_rule_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetRateBasedRuleManagedKeys = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_rate_based_rule_managed_keys_request) -> [])
      ~input_serializer:(fun (request : get_rate_based_rule_managed_keys_request) ->
        Json_serializers.get_rate_based_rule_managed_keys_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.GetRateBasedRuleManagedKeys" ~service
      ~output_deserializer:Json_deserializers.get_rate_based_rule_managed_keys_response_of_yojson
      ~error_deserializer

  let request context (request : get_rate_based_rule_managed_keys_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_rate_based_rule_managed_keys_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetRegexMatchSet = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_regex_match_set_request) -> [])
      ~input_serializer:(fun (request : get_regex_match_set_request) ->
        Json_serializers.get_regex_match_set_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.GetRegexMatchSet" ~service
      ~output_deserializer:Json_deserializers.get_regex_match_set_response_of_yojson
      ~error_deserializer

  let request context (request : get_regex_match_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_regex_match_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetRegexPatternSet = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_regex_pattern_set_request) -> [])
      ~input_serializer:(fun (request : get_regex_pattern_set_request) ->
        Json_serializers.get_regex_pattern_set_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.GetRegexPatternSet" ~service
      ~output_deserializer:Json_deserializers.get_regex_pattern_set_response_of_yojson
      ~error_deserializer

  let request context (request : get_regex_pattern_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_regex_pattern_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetRule = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_rule_request) -> [])
      ~input_serializer:(fun (request : get_rule_request) ->
        Json_serializers.get_rule_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.GetRule" ~service
      ~output_deserializer:Json_deserializers.get_rule_response_of_yojson ~error_deserializer

  let request context (request : get_rule_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_rule_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetRuleGroup = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_rule_group_request) -> [])
      ~input_serializer:(fun (request : get_rule_group_request) ->
        Json_serializers.get_rule_group_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.GetRuleGroup" ~service
      ~output_deserializer:Json_deserializers.get_rule_group_response_of_yojson ~error_deserializer

  let request context (request : get_rule_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_rule_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetSampledRequests = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_sampled_requests_request) -> [])
      ~input_serializer:(fun (request : get_sampled_requests_request) ->
        Json_serializers.get_sampled_requests_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.GetSampledRequests" ~service
      ~output_deserializer:Json_deserializers.get_sampled_requests_response_of_yojson
      ~error_deserializer

  let request context (request : get_sampled_requests_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_sampled_requests_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetSizeConstraintSet = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_size_constraint_set_request) -> [])
      ~input_serializer:(fun (request : get_size_constraint_set_request) ->
        Json_serializers.get_size_constraint_set_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.GetSizeConstraintSet" ~service
      ~output_deserializer:Json_deserializers.get_size_constraint_set_response_of_yojson
      ~error_deserializer

  let request context (request : get_size_constraint_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_size_constraint_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetSqlInjectionMatchSet = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_sql_injection_match_set_request) -> [])
      ~input_serializer:(fun (request : get_sql_injection_match_set_request) ->
        Json_serializers.get_sql_injection_match_set_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.GetSqlInjectionMatchSet" ~service
      ~output_deserializer:Json_deserializers.get_sql_injection_match_set_response_of_yojson
      ~error_deserializer

  let request context (request : get_sql_injection_match_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_sql_injection_match_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetWebACL = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_web_acl_request) -> [])
      ~input_serializer:(fun (request : get_web_acl_request) ->
        Json_serializers.get_web_acl_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.GetWebACL" ~service
      ~output_deserializer:Json_deserializers.get_web_acl_response_of_yojson ~error_deserializer

  let request context (request : get_web_acl_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_web_acl_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetXssMatchSet = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_xss_match_set_request) -> [])
      ~input_serializer:(fun (request : get_xss_match_set_request) ->
        Json_serializers.get_xss_match_set_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.GetXssMatchSet" ~service
      ~output_deserializer:Json_deserializers.get_xss_match_set_response_of_yojson
      ~error_deserializer

  let request context (request : get_xss_match_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_xss_match_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListActivatedRulesInRuleGroup = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_activated_rules_in_rule_group_request) -> [])
      ~input_serializer:(fun (request : list_activated_rules_in_rule_group_request) ->
        Json_serializers.list_activated_rules_in_rule_group_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.ListActivatedRulesInRuleGroup" ~service
      ~output_deserializer:Json_deserializers.list_activated_rules_in_rule_group_response_of_yojson
      ~error_deserializer

  let request context (request : list_activated_rules_in_rule_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_activated_rules_in_rule_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListByteMatchSets = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_byte_match_sets_request) -> [])
      ~input_serializer:(fun (request : list_byte_match_sets_request) ->
        Json_serializers.list_byte_match_sets_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.ListByteMatchSets" ~service
      ~output_deserializer:Json_deserializers.list_byte_match_sets_response_of_yojson
      ~error_deserializer

  let request context (request : list_byte_match_sets_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_byte_match_sets_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListGeoMatchSets = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_geo_match_sets_request) -> [])
      ~input_serializer:(fun (request : list_geo_match_sets_request) ->
        Json_serializers.list_geo_match_sets_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.ListGeoMatchSets" ~service
      ~output_deserializer:Json_deserializers.list_geo_match_sets_response_of_yojson
      ~error_deserializer

  let request context (request : list_geo_match_sets_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_geo_match_sets_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListIPSets = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_ip_sets_request) -> [])
      ~input_serializer:(fun (request : list_ip_sets_request) ->
        Json_serializers.list_ip_sets_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.ListIPSets" ~service
      ~output_deserializer:Json_deserializers.list_ip_sets_response_of_yojson ~error_deserializer

  let request context (request : list_ip_sets_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_ip_sets_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListLoggingConfigurations = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_logging_configurations_request) -> [])
      ~input_serializer:(fun (request : list_logging_configurations_request) ->
        Json_serializers.list_logging_configurations_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.ListLoggingConfigurations" ~service
      ~output_deserializer:Json_deserializers.list_logging_configurations_response_of_yojson
      ~error_deserializer

  let request context (request : list_logging_configurations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_logging_configurations_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListRateBasedRules = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_rate_based_rules_request) -> [])
      ~input_serializer:(fun (request : list_rate_based_rules_request) ->
        Json_serializers.list_rate_based_rules_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.ListRateBasedRules" ~service
      ~output_deserializer:Json_deserializers.list_rate_based_rules_response_of_yojson
      ~error_deserializer

  let request context (request : list_rate_based_rules_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_rate_based_rules_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListRegexMatchSets = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_regex_match_sets_request) -> [])
      ~input_serializer:(fun (request : list_regex_match_sets_request) ->
        Json_serializers.list_regex_match_sets_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.ListRegexMatchSets" ~service
      ~output_deserializer:Json_deserializers.list_regex_match_sets_response_of_yojson
      ~error_deserializer

  let request context (request : list_regex_match_sets_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_regex_match_sets_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListRegexPatternSets = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_regex_pattern_sets_request) -> [])
      ~input_serializer:(fun (request : list_regex_pattern_sets_request) ->
        Json_serializers.list_regex_pattern_sets_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.ListRegexPatternSets" ~service
      ~output_deserializer:Json_deserializers.list_regex_pattern_sets_response_of_yojson
      ~error_deserializer

  let request context (request : list_regex_pattern_sets_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_regex_pattern_sets_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListRuleGroups = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_rule_groups_request) -> [])
      ~input_serializer:(fun (request : list_rule_groups_request) ->
        Json_serializers.list_rule_groups_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.ListRuleGroups" ~service
      ~output_deserializer:Json_deserializers.list_rule_groups_response_of_yojson
      ~error_deserializer

  let request context (request : list_rule_groups_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_rule_groups_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListRules = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_rules_request) -> [])
      ~input_serializer:(fun (request : list_rules_request) ->
        Json_serializers.list_rules_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.ListRules" ~service
      ~output_deserializer:Json_deserializers.list_rules_response_of_yojson ~error_deserializer

  let request context (request : list_rules_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_rules_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListSizeConstraintSets = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_size_constraint_sets_request) -> [])
      ~input_serializer:(fun (request : list_size_constraint_sets_request) ->
        Json_serializers.list_size_constraint_sets_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.ListSizeConstraintSets" ~service
      ~output_deserializer:Json_deserializers.list_size_constraint_sets_response_of_yojson
      ~error_deserializer

  let request context (request : list_size_constraint_sets_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_size_constraint_sets_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListSqlInjectionMatchSets = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_sql_injection_match_sets_request) -> [])
      ~input_serializer:(fun (request : list_sql_injection_match_sets_request) ->
        Json_serializers.list_sql_injection_match_sets_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.ListSqlInjectionMatchSets" ~service
      ~output_deserializer:Json_deserializers.list_sql_injection_match_sets_response_of_yojson
      ~error_deserializer

  let request context (request : list_sql_injection_match_sets_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_sql_injection_match_sets_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListSubscribedRuleGroups = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_subscribed_rule_groups_request) -> [])
      ~input_serializer:(fun (request : list_subscribed_rule_groups_request) ->
        Json_serializers.list_subscribed_rule_groups_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.ListSubscribedRuleGroups" ~service
      ~output_deserializer:Json_deserializers.list_subscribed_rule_groups_response_of_yojson
      ~error_deserializer

  let request context (request : list_subscribed_rule_groups_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_subscribed_rule_groups_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListTagsForResource = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFBadRequestException of waf_bad_request_exception
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFTagOperationException of waf_tag_operation_exception
    | `WAFTagOperationInternalErrorException of waf_tag_operation_internal_error_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_tags_for_resource_request) -> [])
      ~input_serializer:(fun (request : list_tags_for_resource_request) ->
        Json_serializers.list_tags_for_resource_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_response_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListWebACLs = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_web_ac_ls_request) -> [])
      ~input_serializer:(fun (request : list_web_ac_ls_request) ->
        Json_serializers.list_web_ac_ls_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.ListWebACLs" ~service
      ~output_deserializer:Json_deserializers.list_web_ac_ls_response_of_yojson ~error_deserializer

  let request context (request : list_web_ac_ls_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_web_ac_ls_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListXssMatchSets = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_xss_match_sets_request) -> [])
      ~input_serializer:(fun (request : list_xss_match_sets_request) ->
        Json_serializers.list_xss_match_sets_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.ListXssMatchSets" ~service
      ~output_deserializer:Json_deserializers.list_xss_match_sets_response_of_yojson
      ~error_deserializer

  let request context (request : list_xss_match_sets_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_xss_match_sets_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutLoggingConfiguration = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFServiceLinkedRoleErrorException of waf_service_linked_role_error_exception
    | `WAFStaleDataException of waf_stale_data_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_logging_configuration_request) -> [])
      ~input_serializer:(fun (request : put_logging_configuration_request) ->
        Json_serializers.put_logging_configuration_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.PutLoggingConfiguration" ~service
      ~output_deserializer:Json_deserializers.put_logging_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : put_logging_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_logging_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutPermissionPolicy = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidPermissionPolicyException of waf_invalid_permission_policy_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFStaleDataException of waf_stale_data_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_permission_policy_request) -> [])
      ~input_serializer:(fun (request : put_permission_policy_request) ->
        Json_serializers.put_permission_policy_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.PutPermissionPolicy" ~service
      ~output_deserializer:Json_deserializers.put_permission_policy_response_of_yojson
      ~error_deserializer

  let request context (request : put_permission_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_permission_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFBadRequestException of waf_bad_request_exception
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFLimitsExceededException of waf_limits_exceeded_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFTagOperationException of waf_tag_operation_exception
    | `WAFTagOperationInternalErrorException of waf_tag_operation_internal_error_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : tag_resource_request) -> [])
      ~input_serializer:(fun (request : tag_resource_request) ->
        Json_serializers.tag_resource_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.TagResource" ~service
      ~output_deserializer:Json_deserializers.tag_resource_response_of_yojson ~error_deserializer

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFBadRequestException of waf_bad_request_exception
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFTagOperationException of waf_tag_operation_exception
    | `WAFTagOperationInternalErrorException of waf_tag_operation_internal_error_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : untag_resource_request) -> [])
      ~input_serializer:(fun (request : untag_resource_request) ->
        Json_serializers.untag_resource_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.UntagResource" ~service
      ~output_deserializer:Json_deserializers.untag_resource_response_of_yojson ~error_deserializer

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateByteMatchSet = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFInvalidOperationException of waf_invalid_operation_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFLimitsExceededException of waf_limits_exceeded_exception
    | `WAFNonexistentContainerException of waf_nonexistent_container_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFStaleDataException of waf_stale_data_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_byte_match_set_request) -> [])
      ~input_serializer:(fun (request : update_byte_match_set_request) ->
        Json_serializers.update_byte_match_set_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.UpdateByteMatchSet" ~service
      ~output_deserializer:Json_deserializers.update_byte_match_set_response_of_yojson
      ~error_deserializer

  let request context (request : update_byte_match_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_byte_match_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateGeoMatchSet = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFInvalidOperationException of waf_invalid_operation_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFLimitsExceededException of waf_limits_exceeded_exception
    | `WAFNonexistentContainerException of waf_nonexistent_container_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFReferencedItemException of waf_referenced_item_exception
    | `WAFStaleDataException of waf_stale_data_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_geo_match_set_request) -> [])
      ~input_serializer:(fun (request : update_geo_match_set_request) ->
        Json_serializers.update_geo_match_set_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.UpdateGeoMatchSet" ~service
      ~output_deserializer:Json_deserializers.update_geo_match_set_response_of_yojson
      ~error_deserializer

  let request context (request : update_geo_match_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_geo_match_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateIPSet = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFInvalidOperationException of waf_invalid_operation_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFLimitsExceededException of waf_limits_exceeded_exception
    | `WAFNonexistentContainerException of waf_nonexistent_container_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFReferencedItemException of waf_referenced_item_exception
    | `WAFStaleDataException of waf_stale_data_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_ip_set_request) -> [])
      ~input_serializer:(fun (request : update_ip_set_request) ->
        Json_serializers.update_ip_set_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.UpdateIPSet" ~service
      ~output_deserializer:Json_deserializers.update_ip_set_response_of_yojson ~error_deserializer

  let request context (request : update_ip_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_ip_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateRateBasedRule = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFInvalidOperationException of waf_invalid_operation_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFLimitsExceededException of waf_limits_exceeded_exception
    | `WAFNonexistentContainerException of waf_nonexistent_container_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFReferencedItemException of waf_referenced_item_exception
    | `WAFStaleDataException of waf_stale_data_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_rate_based_rule_request) -> [])
      ~input_serializer:(fun (request : update_rate_based_rule_request) ->
        Json_serializers.update_rate_based_rule_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.UpdateRateBasedRule" ~service
      ~output_deserializer:Json_deserializers.update_rate_based_rule_response_of_yojson
      ~error_deserializer

  let request context (request : update_rate_based_rule_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_rate_based_rule_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateRegexMatchSet = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFDisallowedNameException of waf_disallowed_name_exception
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFInvalidOperationException of waf_invalid_operation_exception
    | `WAFLimitsExceededException of waf_limits_exceeded_exception
    | `WAFNonexistentContainerException of waf_nonexistent_container_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFStaleDataException of waf_stale_data_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_regex_match_set_request) -> [])
      ~input_serializer:(fun (request : update_regex_match_set_request) ->
        Json_serializers.update_regex_match_set_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.UpdateRegexMatchSet" ~service
      ~output_deserializer:Json_deserializers.update_regex_match_set_response_of_yojson
      ~error_deserializer

  let request context (request : update_regex_match_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_regex_match_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateRegexPatternSet = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFInvalidOperationException of waf_invalid_operation_exception
    | `WAFInvalidRegexPatternException of waf_invalid_regex_pattern_exception
    | `WAFLimitsExceededException of waf_limits_exceeded_exception
    | `WAFNonexistentContainerException of waf_nonexistent_container_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFStaleDataException of waf_stale_data_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_regex_pattern_set_request) -> [])
      ~input_serializer:(fun (request : update_regex_pattern_set_request) ->
        Json_serializers.update_regex_pattern_set_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.UpdateRegexPatternSet" ~service
      ~output_deserializer:Json_deserializers.update_regex_pattern_set_response_of_yojson
      ~error_deserializer

  let request context (request : update_regex_pattern_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_regex_pattern_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateRule = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFInvalidOperationException of waf_invalid_operation_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFLimitsExceededException of waf_limits_exceeded_exception
    | `WAFNonexistentContainerException of waf_nonexistent_container_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFReferencedItemException of waf_referenced_item_exception
    | `WAFStaleDataException of waf_stale_data_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_rule_request) -> [])
      ~input_serializer:(fun (request : update_rule_request) ->
        Json_serializers.update_rule_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.UpdateRule" ~service
      ~output_deserializer:Json_deserializers.update_rule_response_of_yojson ~error_deserializer

  let request context (request : update_rule_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_rule_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateRuleGroup = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidOperationException of waf_invalid_operation_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFLimitsExceededException of waf_limits_exceeded_exception
    | `WAFNonexistentContainerException of waf_nonexistent_container_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFStaleDataException of waf_stale_data_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_rule_group_request) -> [])
      ~input_serializer:(fun (request : update_rule_group_request) ->
        Json_serializers.update_rule_group_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.UpdateRuleGroup" ~service
      ~output_deserializer:Json_deserializers.update_rule_group_response_of_yojson
      ~error_deserializer

  let request context (request : update_rule_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_rule_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateSizeConstraintSet = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFInvalidOperationException of waf_invalid_operation_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFLimitsExceededException of waf_limits_exceeded_exception
    | `WAFNonexistentContainerException of waf_nonexistent_container_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFReferencedItemException of waf_referenced_item_exception
    | `WAFStaleDataException of waf_stale_data_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_size_constraint_set_request) -> [])
      ~input_serializer:(fun (request : update_size_constraint_set_request) ->
        Json_serializers.update_size_constraint_set_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.UpdateSizeConstraintSet" ~service
      ~output_deserializer:Json_deserializers.update_size_constraint_set_response_of_yojson
      ~error_deserializer

  let request context (request : update_size_constraint_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_size_constraint_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateSqlInjectionMatchSet = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFInvalidOperationException of waf_invalid_operation_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFLimitsExceededException of waf_limits_exceeded_exception
    | `WAFNonexistentContainerException of waf_nonexistent_container_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFStaleDataException of waf_stale_data_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_sql_injection_match_set_request) -> [])
      ~input_serializer:(fun (request : update_sql_injection_match_set_request) ->
        Json_serializers.update_sql_injection_match_set_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.UpdateSqlInjectionMatchSet" ~service
      ~output_deserializer:Json_deserializers.update_sql_injection_match_set_response_of_yojson
      ~error_deserializer

  let request context (request : update_sql_injection_match_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_sql_injection_match_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateWebACL = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFInvalidOperationException of waf_invalid_operation_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFLimitsExceededException of waf_limits_exceeded_exception
    | `WAFNonexistentContainerException of waf_nonexistent_container_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFReferencedItemException of waf_referenced_item_exception
    | `WAFStaleDataException of waf_stale_data_exception
    | `WAFSubscriptionNotFoundException of waf_subscription_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_web_acl_request) -> [])
      ~input_serializer:(fun (request : update_web_acl_request) ->
        Json_serializers.update_web_acl_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.UpdateWebACL" ~service
      ~output_deserializer:Json_deserializers.update_web_acl_response_of_yojson ~error_deserializer

  let request context (request : update_web_acl_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_web_acl_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateXssMatchSet = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFInvalidOperationException of waf_invalid_operation_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFLimitsExceededException of waf_limits_exceeded_exception
    | `WAFNonexistentContainerException of waf_nonexistent_container_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFStaleDataException of waf_stale_data_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_xss_match_set_request) -> [])
      ~input_serializer:(fun (request : update_xss_match_set_request) ->
        Json_serializers.update_xss_match_set_request_to_yojson request)
      ~shape_name:"AWSWAF_20150824.UpdateXssMatchSet" ~service
      ~output_deserializer:Json_deserializers.update_xss_match_set_response_of_yojson
      ~error_deserializer

  let request context (request : update_xss_match_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_xss_match_set_request) =
    Smaws_Lib.Direct.call context operation request
end
