open Types
open Service_metadata

module Errors = struct
  type t =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFFeatureNotIncludedInPricingPlanException of
      waf_feature_not_included_in_pricing_plan_exception
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidOperationException of waf_invalid_operation_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFLimitsExceededException of waf_limits_exceeded_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFUnavailableEntityException of waf_unavailable_entity_exception
    | `WAFExpiredManagedRuleGroupVersionException of
      waf_expired_managed_rule_group_version_exception
    | `WAFInvalidResourceException of waf_invalid_resource_exception
    | `WAFSubscriptionNotFoundException of waf_subscription_not_found_exception
    | `WAFDuplicateItemException of waf_duplicate_item_exception
    | `WAFOptimisticLockException of waf_optimistic_lock_exception
    | `WAFTagOperationException of waf_tag_operation_exception
    | `WAFTagOperationInternalErrorException of waf_tag_operation_internal_error_exception
    | `WAFConfigurationWarningException of waf_configuration_warning_exception
    | `WAFAssociatedItemException of waf_associated_item_exception
    | `WAFUnsupportedAggregateKeyTypeException of waf_unsupported_aggregate_key_type_exception
    | `WAFLogDestinationPermissionIssueException of waf_log_destination_permission_issue_exception
    | `WAFServiceLinkedRoleErrorException of waf_service_linked_role_error_exception
    | `WAFInvalidPermissionPolicyException of waf_invalid_permission_policy_exception ]

  let error_to_string = function
    | `WAFFeatureNotIncludedInPricingPlanException _ ->
        "com.amazonaws.wafv2#WAFFeatureNotIncludedInPricingPlanException"
    | `WAFInternalErrorException _ -> "com.amazonaws.wafv2#WAFInternalErrorException"
    | `WAFInvalidOperationException _ -> "com.amazonaws.wafv2#WAFInvalidOperationException"
    | `WAFInvalidParameterException _ -> "com.amazonaws.wafv2#WAFInvalidParameterException"
    | `WAFLimitsExceededException _ -> "com.amazonaws.wafv2#WAFLimitsExceededException"
    | `WAFNonexistentItemException _ -> "com.amazonaws.wafv2#WAFNonexistentItemException"
    | `WAFUnavailableEntityException _ -> "com.amazonaws.wafv2#WAFUnavailableEntityException"
    | `WAFExpiredManagedRuleGroupVersionException _ ->
        "com.amazonaws.wafv2#WAFExpiredManagedRuleGroupVersionException"
    | `WAFInvalidResourceException _ -> "com.amazonaws.wafv2#WAFInvalidResourceException"
    | `WAFSubscriptionNotFoundException _ -> "com.amazonaws.wafv2#WAFSubscriptionNotFoundException"
    | `WAFDuplicateItemException _ -> "com.amazonaws.wafv2#WAFDuplicateItemException"
    | `WAFOptimisticLockException _ -> "com.amazonaws.wafv2#WAFOptimisticLockException"
    | `WAFTagOperationException _ -> "com.amazonaws.wafv2#WAFTagOperationException"
    | `WAFTagOperationInternalErrorException _ ->
        "com.amazonaws.wafv2#WAFTagOperationInternalErrorException"
    | `WAFConfigurationWarningException _ -> "com.amazonaws.wafv2#WAFConfigurationWarningException"
    | `WAFAssociatedItemException _ -> "com.amazonaws.wafv2#WAFAssociatedItemException"
    | `WAFUnsupportedAggregateKeyTypeException _ ->
        "com.amazonaws.wafv2#WAFUnsupportedAggregateKeyTypeException"
    | `WAFLogDestinationPermissionIssueException _ ->
        "com.amazonaws.wafv2#WAFLogDestinationPermissionIssueException"
    | `WAFServiceLinkedRoleErrorException _ ->
        "com.amazonaws.wafv2#WAFServiceLinkedRoleErrorException"
    | `WAFInvalidPermissionPolicyException _ ->
        "com.amazonaws.wafv2#WAFInvalidPermissionPolicyException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "WAFFeatureNotIncludedInPricingPlanException" ->
          `WAFFeatureNotIncludedInPricingPlanException
            (Json_deserializers.waf_feature_not_included_in_pricing_plan_exception_of_yojson tree
               path)
      | _, "WAFInternalErrorException" ->
          `WAFInternalErrorException
            (Json_deserializers.waf_internal_error_exception_of_yojson tree path)
      | _, "WAFInvalidOperationException" ->
          `WAFInvalidOperationException
            (Json_deserializers.waf_invalid_operation_exception_of_yojson tree path)
      | _, "WAFInvalidParameterException" ->
          `WAFInvalidParameterException
            (Json_deserializers.waf_invalid_parameter_exception_of_yojson tree path)
      | _, "WAFLimitsExceededException" ->
          `WAFLimitsExceededException
            (Json_deserializers.waf_limits_exceeded_exception_of_yojson tree path)
      | _, "WAFNonexistentItemException" ->
          `WAFNonexistentItemException
            (Json_deserializers.waf_nonexistent_item_exception_of_yojson tree path)
      | _, "WAFUnavailableEntityException" ->
          `WAFUnavailableEntityException
            (Json_deserializers.waf_unavailable_entity_exception_of_yojson tree path)
      | _, "WAFExpiredManagedRuleGroupVersionException" ->
          `WAFExpiredManagedRuleGroupVersionException
            (Json_deserializers.waf_expired_managed_rule_group_version_exception_of_yojson tree path)
      | _, "WAFInvalidResourceException" ->
          `WAFInvalidResourceException
            (Json_deserializers.waf_invalid_resource_exception_of_yojson tree path)
      | _, "WAFSubscriptionNotFoundException" ->
          `WAFSubscriptionNotFoundException
            (Json_deserializers.waf_subscription_not_found_exception_of_yojson tree path)
      | _, "WAFDuplicateItemException" ->
          `WAFDuplicateItemException
            (Json_deserializers.waf_duplicate_item_exception_of_yojson tree path)
      | _, "WAFOptimisticLockException" ->
          `WAFOptimisticLockException
            (Json_deserializers.waf_optimistic_lock_exception_of_yojson tree path)
      | _, "WAFTagOperationException" ->
          `WAFTagOperationException
            (Json_deserializers.waf_tag_operation_exception_of_yojson tree path)
      | _, "WAFTagOperationInternalErrorException" ->
          `WAFTagOperationInternalErrorException
            (Json_deserializers.waf_tag_operation_internal_error_exception_of_yojson tree path)
      | _, "WAFConfigurationWarningException" ->
          `WAFConfigurationWarningException
            (Json_deserializers.waf_configuration_warning_exception_of_yojson tree path)
      | _, "WAFAssociatedItemException" ->
          `WAFAssociatedItemException
            (Json_deserializers.waf_associated_item_exception_of_yojson tree path)
      | _, "WAFUnsupportedAggregateKeyTypeException" ->
          `WAFUnsupportedAggregateKeyTypeException
            (Json_deserializers.waf_unsupported_aggregate_key_type_exception_of_yojson tree path)
      | _, "WAFLogDestinationPermissionIssueException" ->
          `WAFLogDestinationPermissionIssueException
            (Json_deserializers.waf_log_destination_permission_issue_exception_of_yojson tree path)
      | _, "WAFServiceLinkedRoleErrorException" ->
          `WAFServiceLinkedRoleErrorException
            (Json_deserializers.waf_service_linked_role_error_exception_of_yojson tree path)
      | _, "WAFInvalidPermissionPolicyException" ->
          `WAFInvalidPermissionPolicyException
            (Json_deserializers.waf_invalid_permission_policy_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)
end

module AssociateWebACL = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFFeatureNotIncludedInPricingPlanException of
      waf_feature_not_included_in_pricing_plan_exception
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidOperationException of waf_invalid_operation_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFLimitsExceededException of waf_limits_exceeded_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFUnavailableEntityException of waf_unavailable_entity_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : associate_web_acl_request) -> [])
      ~input_serializer:(fun (request : associate_web_acl_request) ->
        Json_serializers.associate_web_acl_request_to_yojson request)
      ~shape_name:"AWSWAF_20190729.AssociateWebACL" ~service
      ~output_deserializer:Json_deserializers.associate_web_acl_response_of_yojson
      ~error_deserializer

  let request context (request : associate_web_acl_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : associate_web_acl_request) =
    Smaws_Lib.Direct.call context operation request
end

module CheckCapacity = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFExpiredManagedRuleGroupVersionException of
      waf_expired_managed_rule_group_version_exception
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidOperationException of waf_invalid_operation_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFInvalidResourceException of waf_invalid_resource_exception
    | `WAFLimitsExceededException of waf_limits_exceeded_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFSubscriptionNotFoundException of waf_subscription_not_found_exception
    | `WAFUnavailableEntityException of waf_unavailable_entity_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : check_capacity_request) -> [])
      ~input_serializer:(fun (request : check_capacity_request) ->
        Json_serializers.check_capacity_request_to_yojson request)
      ~shape_name:"AWSWAF_20190729.CheckCapacity" ~service
      ~output_deserializer:Json_deserializers.check_capacity_response_of_yojson ~error_deserializer

  let request context (request : check_capacity_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : check_capacity_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateAPIKey = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidOperationException of waf_invalid_operation_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFLimitsExceededException of waf_limits_exceeded_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_api_key_request) -> [])
      ~input_serializer:(fun (request : create_api_key_request) ->
        Json_serializers.create_api_key_request_to_yojson request)
      ~shape_name:"AWSWAF_20190729.CreateAPIKey" ~service
      ~output_deserializer:Json_deserializers.create_api_key_response_of_yojson ~error_deserializer

  let request context (request : create_api_key_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_api_key_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateIPSet = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFDuplicateItemException of waf_duplicate_item_exception
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidOperationException of waf_invalid_operation_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFLimitsExceededException of waf_limits_exceeded_exception
    | `WAFOptimisticLockException of waf_optimistic_lock_exception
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
      ~endpoint_params:(fun (_ : create_ip_set_request) -> [])
      ~input_serializer:(fun (request : create_ip_set_request) ->
        Json_serializers.create_ip_set_request_to_yojson request)
      ~shape_name:"AWSWAF_20190729.CreateIPSet" ~service
      ~output_deserializer:Json_deserializers.create_ip_set_response_of_yojson ~error_deserializer

  let request context (request : create_ip_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_ip_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateRegexPatternSet = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFDuplicateItemException of waf_duplicate_item_exception
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidOperationException of waf_invalid_operation_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFLimitsExceededException of waf_limits_exceeded_exception
    | `WAFOptimisticLockException of waf_optimistic_lock_exception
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
      ~endpoint_params:(fun (_ : create_regex_pattern_set_request) -> [])
      ~input_serializer:(fun (request : create_regex_pattern_set_request) ->
        Json_serializers.create_regex_pattern_set_request_to_yojson request)
      ~shape_name:"AWSWAF_20190729.CreateRegexPatternSet" ~service
      ~output_deserializer:Json_deserializers.create_regex_pattern_set_response_of_yojson
      ~error_deserializer

  let request context (request : create_regex_pattern_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_regex_pattern_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateRuleGroup = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFDuplicateItemException of waf_duplicate_item_exception
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidOperationException of waf_invalid_operation_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFLimitsExceededException of waf_limits_exceeded_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFOptimisticLockException of waf_optimistic_lock_exception
    | `WAFSubscriptionNotFoundException of waf_subscription_not_found_exception
    | `WAFTagOperationException of waf_tag_operation_exception
    | `WAFTagOperationInternalErrorException of waf_tag_operation_internal_error_exception
    | `WAFUnavailableEntityException of waf_unavailable_entity_exception ]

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
      ~shape_name:"AWSWAF_20190729.CreateRuleGroup" ~service
      ~output_deserializer:Json_deserializers.create_rule_group_response_of_yojson
      ~error_deserializer

  let request context (request : create_rule_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_rule_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateWebACL = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFConfigurationWarningException of waf_configuration_warning_exception
    | `WAFDuplicateItemException of waf_duplicate_item_exception
    | `WAFExpiredManagedRuleGroupVersionException of
      waf_expired_managed_rule_group_version_exception
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidOperationException of waf_invalid_operation_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFInvalidResourceException of waf_invalid_resource_exception
    | `WAFLimitsExceededException of waf_limits_exceeded_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFOptimisticLockException of waf_optimistic_lock_exception
    | `WAFSubscriptionNotFoundException of waf_subscription_not_found_exception
    | `WAFTagOperationException of waf_tag_operation_exception
    | `WAFTagOperationInternalErrorException of waf_tag_operation_internal_error_exception
    | `WAFUnavailableEntityException of waf_unavailable_entity_exception ]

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
      ~shape_name:"AWSWAF_20190729.CreateWebACL" ~service
      ~output_deserializer:Json_deserializers.create_web_acl_response_of_yojson ~error_deserializer

  let request context (request : create_web_acl_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_web_acl_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteAPIKey = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidOperationException of waf_invalid_operation_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFOptimisticLockException of waf_optimistic_lock_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_api_key_request) -> [])
      ~input_serializer:(fun (request : delete_api_key_request) ->
        Json_serializers.delete_api_key_request_to_yojson request)
      ~shape_name:"AWSWAF_20190729.DeleteAPIKey" ~service
      ~output_deserializer:Json_deserializers.delete_api_key_response_of_yojson ~error_deserializer

  let request context (request : delete_api_key_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_api_key_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteFirewallManagerRuleGroups = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidOperationException of waf_invalid_operation_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFOptimisticLockException of waf_optimistic_lock_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_firewall_manager_rule_groups_request) -> [])
      ~input_serializer:(fun (request : delete_firewall_manager_rule_groups_request) ->
        Json_serializers.delete_firewall_manager_rule_groups_request_to_yojson request)
      ~shape_name:"AWSWAF_20190729.DeleteFirewallManagerRuleGroups" ~service
      ~output_deserializer:Json_deserializers.delete_firewall_manager_rule_groups_response_of_yojson
      ~error_deserializer

  let request context (request : delete_firewall_manager_rule_groups_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_firewall_manager_rule_groups_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteIPSet = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFAssociatedItemException of waf_associated_item_exception
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidOperationException of waf_invalid_operation_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFOptimisticLockException of waf_optimistic_lock_exception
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
      ~endpoint_params:(fun (_ : delete_ip_set_request) -> [])
      ~input_serializer:(fun (request : delete_ip_set_request) ->
        Json_serializers.delete_ip_set_request_to_yojson request)
      ~shape_name:"AWSWAF_20190729.DeleteIPSet" ~service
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
    | `WAFInvalidOperationException of waf_invalid_operation_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFOptimisticLockException of waf_optimistic_lock_exception ]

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
      ~shape_name:"AWSWAF_20190729.DeleteLoggingConfiguration" ~service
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
      ~endpoint_params:(fun (_ : delete_permission_policy_request) -> [])
      ~input_serializer:(fun (request : delete_permission_policy_request) ->
        Json_serializers.delete_permission_policy_request_to_yojson request)
      ~shape_name:"AWSWAF_20190729.DeletePermissionPolicy" ~service
      ~output_deserializer:Json_deserializers.delete_permission_policy_response_of_yojson
      ~error_deserializer

  let request context (request : delete_permission_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_permission_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteRegexPatternSet = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFAssociatedItemException of waf_associated_item_exception
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidOperationException of waf_invalid_operation_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFOptimisticLockException of waf_optimistic_lock_exception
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
      ~endpoint_params:(fun (_ : delete_regex_pattern_set_request) -> [])
      ~input_serializer:(fun (request : delete_regex_pattern_set_request) ->
        Json_serializers.delete_regex_pattern_set_request_to_yojson request)
      ~shape_name:"AWSWAF_20190729.DeleteRegexPatternSet" ~service
      ~output_deserializer:Json_deserializers.delete_regex_pattern_set_response_of_yojson
      ~error_deserializer

  let request context (request : delete_regex_pattern_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_regex_pattern_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteRuleGroup = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFAssociatedItemException of waf_associated_item_exception
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidOperationException of waf_invalid_operation_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFOptimisticLockException of waf_optimistic_lock_exception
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
      ~shape_name:"AWSWAF_20190729.DeleteRuleGroup" ~service
      ~output_deserializer:Json_deserializers.delete_rule_group_response_of_yojson
      ~error_deserializer

  let request context (request : delete_rule_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_rule_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteWebACL = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFAssociatedItemException of waf_associated_item_exception
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidOperationException of waf_invalid_operation_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFOptimisticLockException of waf_optimistic_lock_exception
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
      ~shape_name:"AWSWAF_20190729.DeleteWebACL" ~service
      ~output_deserializer:Json_deserializers.delete_web_acl_response_of_yojson ~error_deserializer

  let request context (request : delete_web_acl_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_web_acl_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeAllManagedProducts = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidOperationException of waf_invalid_operation_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_all_managed_products_request) -> [])
      ~input_serializer:(fun (request : describe_all_managed_products_request) ->
        Json_serializers.describe_all_managed_products_request_to_yojson request)
      ~shape_name:"AWSWAF_20190729.DescribeAllManagedProducts" ~service
      ~output_deserializer:Json_deserializers.describe_all_managed_products_response_of_yojson
      ~error_deserializer

  let request context (request : describe_all_managed_products_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_all_managed_products_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeManagedProductsByVendor = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidOperationException of waf_invalid_operation_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_managed_products_by_vendor_request) -> [])
      ~input_serializer:(fun (request : describe_managed_products_by_vendor_request) ->
        Json_serializers.describe_managed_products_by_vendor_request_to_yojson request)
      ~shape_name:"AWSWAF_20190729.DescribeManagedProductsByVendor" ~service
      ~output_deserializer:Json_deserializers.describe_managed_products_by_vendor_response_of_yojson
      ~error_deserializer

  let request context (request : describe_managed_products_by_vendor_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_managed_products_by_vendor_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeManagedRuleGroup = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFExpiredManagedRuleGroupVersionException of
      waf_expired_managed_rule_group_version_exception
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidOperationException of waf_invalid_operation_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFInvalidResourceException of waf_invalid_resource_exception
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
      ~endpoint_params:(fun (_ : describe_managed_rule_group_request) -> [])
      ~input_serializer:(fun (request : describe_managed_rule_group_request) ->
        Json_serializers.describe_managed_rule_group_request_to_yojson request)
      ~shape_name:"AWSWAF_20190729.DescribeManagedRuleGroup" ~service
      ~output_deserializer:Json_deserializers.describe_managed_rule_group_response_of_yojson
      ~error_deserializer

  let request context (request : describe_managed_rule_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_managed_rule_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisassociateWebACL = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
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
      ~endpoint_params:(fun (_ : disassociate_web_acl_request) -> [])
      ~input_serializer:(fun (request : disassociate_web_acl_request) ->
        Json_serializers.disassociate_web_acl_request_to_yojson request)
      ~shape_name:"AWSWAF_20190729.DisassociateWebACL" ~service
      ~output_deserializer:Json_deserializers.disassociate_web_acl_response_of_yojson
      ~error_deserializer

  let request context (request : disassociate_web_acl_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disassociate_web_acl_request) =
    Smaws_Lib.Direct.call context operation request
end

module GenerateMobileSdkReleaseUrl = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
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
      ~endpoint_params:(fun (_ : generate_mobile_sdk_release_url_request) -> [])
      ~input_serializer:(fun (request : generate_mobile_sdk_release_url_request) ->
        Json_serializers.generate_mobile_sdk_release_url_request_to_yojson request)
      ~shape_name:"AWSWAF_20190729.GenerateMobileSdkReleaseUrl" ~service
      ~output_deserializer:Json_deserializers.generate_mobile_sdk_release_url_response_of_yojson
      ~error_deserializer

  let request context (request : generate_mobile_sdk_release_url_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : generate_mobile_sdk_release_url_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetDecryptedAPIKey = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidOperationException of waf_invalid_operation_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFInvalidResourceException of waf_invalid_resource_exception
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
      ~endpoint_params:(fun (_ : get_decrypted_api_key_request) -> [])
      ~input_serializer:(fun (request : get_decrypted_api_key_request) ->
        Json_serializers.get_decrypted_api_key_request_to_yojson request)
      ~shape_name:"AWSWAF_20190729.GetDecryptedAPIKey" ~service
      ~output_deserializer:Json_deserializers.get_decrypted_api_key_response_of_yojson
      ~error_deserializer

  let request context (request : get_decrypted_api_key_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_decrypted_api_key_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetIPSet = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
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
      ~endpoint_params:(fun (_ : get_ip_set_request) -> [])
      ~input_serializer:(fun (request : get_ip_set_request) ->
        Json_serializers.get_ip_set_request_to_yojson request)
      ~shape_name:"AWSWAF_20190729.GetIPSet" ~service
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
      ~endpoint_params:(fun (_ : get_logging_configuration_request) -> [])
      ~input_serializer:(fun (request : get_logging_configuration_request) ->
        Json_serializers.get_logging_configuration_request_to_yojson request)
      ~shape_name:"AWSWAF_20190729.GetLoggingConfiguration" ~service
      ~output_deserializer:Json_deserializers.get_logging_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : get_logging_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_logging_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetManagedRuleSet = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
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
      ~endpoint_params:(fun (_ : get_managed_rule_set_request) -> [])
      ~input_serializer:(fun (request : get_managed_rule_set_request) ->
        Json_serializers.get_managed_rule_set_request_to_yojson request)
      ~shape_name:"AWSWAF_20190729.GetManagedRuleSet" ~service
      ~output_deserializer:Json_deserializers.get_managed_rule_set_response_of_yojson
      ~error_deserializer

  let request context (request : get_managed_rule_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_managed_rule_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetMobileSdkRelease = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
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
      ~endpoint_params:(fun (_ : get_mobile_sdk_release_request) -> [])
      ~input_serializer:(fun (request : get_mobile_sdk_release_request) ->
        Json_serializers.get_mobile_sdk_release_request_to_yojson request)
      ~shape_name:"AWSWAF_20190729.GetMobileSdkRelease" ~service
      ~output_deserializer:Json_deserializers.get_mobile_sdk_release_response_of_yojson
      ~error_deserializer

  let request context (request : get_mobile_sdk_release_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_mobile_sdk_release_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetPermissionPolicy = struct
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
      ~endpoint_params:(fun (_ : get_permission_policy_request) -> [])
      ~input_serializer:(fun (request : get_permission_policy_request) ->
        Json_serializers.get_permission_policy_request_to_yojson request)
      ~shape_name:"AWSWAF_20190729.GetPermissionPolicy" ~service
      ~output_deserializer:Json_deserializers.get_permission_policy_response_of_yojson
      ~error_deserializer

  let request context (request : get_permission_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_permission_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetRateBasedStatementManagedKeys = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidOperationException of waf_invalid_operation_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFUnsupportedAggregateKeyTypeException of waf_unsupported_aggregate_key_type_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_rate_based_statement_managed_keys_request) -> [])
      ~input_serializer:(fun (request : get_rate_based_statement_managed_keys_request) ->
        Json_serializers.get_rate_based_statement_managed_keys_request_to_yojson request)
      ~shape_name:"AWSWAF_20190729.GetRateBasedStatementManagedKeys" ~service
      ~output_deserializer:
        Json_deserializers.get_rate_based_statement_managed_keys_response_of_yojson
      ~error_deserializer

  let request context (request : get_rate_based_statement_managed_keys_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_rate_based_statement_managed_keys_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetRegexPatternSet = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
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
      ~endpoint_params:(fun (_ : get_regex_pattern_set_request) -> [])
      ~input_serializer:(fun (request : get_regex_pattern_set_request) ->
        Json_serializers.get_regex_pattern_set_request_to_yojson request)
      ~shape_name:"AWSWAF_20190729.GetRegexPatternSet" ~service
      ~output_deserializer:Json_deserializers.get_regex_pattern_set_response_of_yojson
      ~error_deserializer

  let request context (request : get_regex_pattern_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_regex_pattern_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetRevenueStatistics = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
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
      ~endpoint_params:(fun (_ : get_revenue_statistics_request) -> [])
      ~input_serializer:(fun (request : get_revenue_statistics_request) ->
        Json_serializers.get_revenue_statistics_request_to_yojson request)
      ~shape_name:"AWSWAF_20190729.GetRevenueStatistics" ~service
      ~output_deserializer:Json_deserializers.get_revenue_statistics_response_of_yojson
      ~error_deserializer

  let request context (request : get_revenue_statistics_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_revenue_statistics_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetRevenueStatisticsSummary = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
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
      ~endpoint_params:(fun (_ : get_revenue_statistics_summary_request) -> [])
      ~input_serializer:(fun (request : get_revenue_statistics_summary_request) ->
        Json_serializers.get_revenue_statistics_summary_request_to_yojson request)
      ~shape_name:"AWSWAF_20190729.GetRevenueStatisticsSummary" ~service
      ~output_deserializer:Json_deserializers.get_revenue_statistics_summary_response_of_yojson
      ~error_deserializer

  let request context (request : get_revenue_statistics_summary_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_revenue_statistics_summary_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetRevenueStatisticsTimeSeries = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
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
      ~endpoint_params:(fun (_ : get_revenue_statistics_time_series_request) -> [])
      ~input_serializer:(fun (request : get_revenue_statistics_time_series_request) ->
        Json_serializers.get_revenue_statistics_time_series_request_to_yojson request)
      ~shape_name:"AWSWAF_20190729.GetRevenueStatisticsTimeSeries" ~service
      ~output_deserializer:Json_deserializers.get_revenue_statistics_time_series_response_of_yojson
      ~error_deserializer

  let request context (request : get_revenue_statistics_time_series_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_revenue_statistics_time_series_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetRuleGroup = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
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
      ~endpoint_params:(fun (_ : get_rule_group_request) -> [])
      ~input_serializer:(fun (request : get_rule_group_request) ->
        Json_serializers.get_rule_group_request_to_yojson request)
      ~shape_name:"AWSWAF_20190729.GetRuleGroup" ~service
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
      ~endpoint_params:(fun (_ : get_sampled_requests_request) -> [])
      ~input_serializer:(fun (request : get_sampled_requests_request) ->
        Json_serializers.get_sampled_requests_request_to_yojson request)
      ~shape_name:"AWSWAF_20190729.GetSampledRequests" ~service
      ~output_deserializer:Json_deserializers.get_sampled_requests_response_of_yojson
      ~error_deserializer

  let request context (request : get_sampled_requests_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_sampled_requests_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetTopPathStatisticsByTraffic = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFFeatureNotIncludedInPricingPlanException of
      waf_feature_not_included_in_pricing_plan_exception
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
      ~endpoint_params:(fun (_ : get_top_path_statistics_by_traffic_request) -> [])
      ~input_serializer:(fun (request : get_top_path_statistics_by_traffic_request) ->
        Json_serializers.get_top_path_statistics_by_traffic_request_to_yojson request)
      ~shape_name:"AWSWAF_20190729.GetTopPathStatisticsByTraffic" ~service
      ~output_deserializer:Json_deserializers.get_top_path_statistics_by_traffic_response_of_yojson
      ~error_deserializer

  let request context (request : get_top_path_statistics_by_traffic_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_top_path_statistics_by_traffic_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetWebACL = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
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
      ~endpoint_params:(fun (_ : get_web_acl_request) -> [])
      ~input_serializer:(fun (request : get_web_acl_request) ->
        Json_serializers.get_web_acl_request_to_yojson request)
      ~shape_name:"AWSWAF_20190729.GetWebACL" ~service
      ~output_deserializer:Json_deserializers.get_web_acl_response_of_yojson ~error_deserializer

  let request context (request : get_web_acl_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_web_acl_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetWebACLForResource = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidOperationException of waf_invalid_operation_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFUnavailableEntityException of waf_unavailable_entity_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_web_acl_for_resource_request) -> [])
      ~input_serializer:(fun (request : get_web_acl_for_resource_request) ->
        Json_serializers.get_web_acl_for_resource_request_to_yojson request)
      ~shape_name:"AWSWAF_20190729.GetWebACLForResource" ~service
      ~output_deserializer:Json_deserializers.get_web_acl_for_resource_response_of_yojson
      ~error_deserializer

  let request context (request : get_web_acl_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_web_acl_for_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListAPIKeys = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidOperationException of waf_invalid_operation_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFInvalidResourceException of waf_invalid_resource_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_api_keys_request) -> [])
      ~input_serializer:(fun (request : list_api_keys_request) ->
        Json_serializers.list_api_keys_request_to_yojson request)
      ~shape_name:"AWSWAF_20190729.ListAPIKeys" ~service
      ~output_deserializer:Json_deserializers.list_api_keys_response_of_yojson ~error_deserializer

  let request context (request : list_api_keys_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_api_keys_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListAvailableManagedRuleGroupVersions = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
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
      ~endpoint_params:(fun (_ : list_available_managed_rule_group_versions_request) -> [])
      ~input_serializer:(fun (request : list_available_managed_rule_group_versions_request) ->
        Json_serializers.list_available_managed_rule_group_versions_request_to_yojson request)
      ~shape_name:"AWSWAF_20190729.ListAvailableManagedRuleGroupVersions" ~service
      ~output_deserializer:
        Json_deserializers.list_available_managed_rule_group_versions_response_of_yojson
      ~error_deserializer

  let request context (request : list_available_managed_rule_group_versions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_available_managed_rule_group_versions_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListAvailableManagedRuleGroups = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidOperationException of waf_invalid_operation_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_available_managed_rule_groups_request) -> [])
      ~input_serializer:(fun (request : list_available_managed_rule_groups_request) ->
        Json_serializers.list_available_managed_rule_groups_request_to_yojson request)
      ~shape_name:"AWSWAF_20190729.ListAvailableManagedRuleGroups" ~service
      ~output_deserializer:Json_deserializers.list_available_managed_rule_groups_response_of_yojson
      ~error_deserializer

  let request context (request : list_available_managed_rule_groups_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_available_managed_rule_groups_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListIPSets = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidOperationException of waf_invalid_operation_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception ]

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
      ~shape_name:"AWSWAF_20190729.ListIPSets" ~service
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
    | `WAFInvalidOperationException of waf_invalid_operation_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception ]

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
      ~shape_name:"AWSWAF_20190729.ListLoggingConfigurations" ~service
      ~output_deserializer:Json_deserializers.list_logging_configurations_response_of_yojson
      ~error_deserializer

  let request context (request : list_logging_configurations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_logging_configurations_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListManagedRuleSets = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidOperationException of waf_invalid_operation_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_managed_rule_sets_request) -> [])
      ~input_serializer:(fun (request : list_managed_rule_sets_request) ->
        Json_serializers.list_managed_rule_sets_request_to_yojson request)
      ~shape_name:"AWSWAF_20190729.ListManagedRuleSets" ~service
      ~output_deserializer:Json_deserializers.list_managed_rule_sets_response_of_yojson
      ~error_deserializer

  let request context (request : list_managed_rule_sets_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_managed_rule_sets_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListMobileSdkReleases = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidOperationException of waf_invalid_operation_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_mobile_sdk_releases_request) -> [])
      ~input_serializer:(fun (request : list_mobile_sdk_releases_request) ->
        Json_serializers.list_mobile_sdk_releases_request_to_yojson request)
      ~shape_name:"AWSWAF_20190729.ListMobileSdkReleases" ~service
      ~output_deserializer:Json_deserializers.list_mobile_sdk_releases_response_of_yojson
      ~error_deserializer

  let request context (request : list_mobile_sdk_releases_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_mobile_sdk_releases_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListRegexPatternSets = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidOperationException of waf_invalid_operation_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception ]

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
      ~shape_name:"AWSWAF_20190729.ListRegexPatternSets" ~service
      ~output_deserializer:Json_deserializers.list_regex_pattern_sets_response_of_yojson
      ~error_deserializer

  let request context (request : list_regex_pattern_sets_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_regex_pattern_sets_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListResourcesForWebACL = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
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
      ~endpoint_params:(fun (_ : list_resources_for_web_acl_request) -> [])
      ~input_serializer:(fun (request : list_resources_for_web_acl_request) ->
        Json_serializers.list_resources_for_web_acl_request_to_yojson request)
      ~shape_name:"AWSWAF_20190729.ListResourcesForWebACL" ~service
      ~output_deserializer:Json_deserializers.list_resources_for_web_acl_response_of_yojson
      ~error_deserializer

  let request context (request : list_resources_for_web_acl_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_resources_for_web_acl_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListRuleGroups = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidOperationException of waf_invalid_operation_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception ]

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
      ~shape_name:"AWSWAF_20190729.ListRuleGroups" ~service
      ~output_deserializer:Json_deserializers.list_rule_groups_response_of_yojson
      ~error_deserializer

  let request context (request : list_rule_groups_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_rule_groups_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListSettlementRecords = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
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
      ~endpoint_params:(fun (_ : list_settlement_records_request) -> [])
      ~input_serializer:(fun (request : list_settlement_records_request) ->
        Json_serializers.list_settlement_records_request_to_yojson request)
      ~shape_name:"AWSWAF_20190729.ListSettlementRecords" ~service
      ~output_deserializer:Json_deserializers.list_settlement_records_response_of_yojson
      ~error_deserializer

  let request context (request : list_settlement_records_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_settlement_records_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListTagsForResource = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidOperationException of waf_invalid_operation_exception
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
      ~shape_name:"AWSWAF_20190729.ListTagsForResource" ~service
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
    | `WAFInvalidOperationException of waf_invalid_operation_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception ]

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
      ~shape_name:"AWSWAF_20190729.ListWebACLs" ~service
      ~output_deserializer:Json_deserializers.list_web_ac_ls_response_of_yojson ~error_deserializer

  let request context (request : list_web_ac_ls_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_web_ac_ls_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutLoggingConfiguration = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFFeatureNotIncludedInPricingPlanException of
      waf_feature_not_included_in_pricing_plan_exception
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidOperationException of waf_invalid_operation_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFLimitsExceededException of waf_limits_exceeded_exception
    | `WAFLogDestinationPermissionIssueException of waf_log_destination_permission_issue_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFOptimisticLockException of waf_optimistic_lock_exception
    | `WAFServiceLinkedRoleErrorException of waf_service_linked_role_error_exception ]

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
      ~shape_name:"AWSWAF_20190729.PutLoggingConfiguration" ~service
      ~output_deserializer:Json_deserializers.put_logging_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : put_logging_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_logging_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutManagedRuleSetVersions = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidOperationException of waf_invalid_operation_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFOptimisticLockException of waf_optimistic_lock_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_managed_rule_set_versions_request) -> [])
      ~input_serializer:(fun (request : put_managed_rule_set_versions_request) ->
        Json_serializers.put_managed_rule_set_versions_request_to_yojson request)
      ~shape_name:"AWSWAF_20190729.PutManagedRuleSetVersions" ~service
      ~output_deserializer:Json_deserializers.put_managed_rule_set_versions_response_of_yojson
      ~error_deserializer

  let request context (request : put_managed_rule_set_versions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_managed_rule_set_versions_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutPermissionPolicy = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFInvalidPermissionPolicyException of waf_invalid_permission_policy_exception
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
      ~endpoint_params:(fun (_ : put_permission_policy_request) -> [])
      ~input_serializer:(fun (request : put_permission_policy_request) ->
        Json_serializers.put_permission_policy_request_to_yojson request)
      ~shape_name:"AWSWAF_20190729.PutPermissionPolicy" ~service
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
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidOperationException of waf_invalid_operation_exception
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
      ~shape_name:"AWSWAF_20190729.TagResource" ~service
      ~output_deserializer:Json_deserializers.tag_resource_response_of_yojson ~error_deserializer

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidOperationException of waf_invalid_operation_exception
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
      ~shape_name:"AWSWAF_20190729.UntagResource" ~service
      ~output_deserializer:Json_deserializers.untag_resource_response_of_yojson ~error_deserializer

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateIPSet = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFDuplicateItemException of waf_duplicate_item_exception
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidOperationException of waf_invalid_operation_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFLimitsExceededException of waf_limits_exceeded_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFOptimisticLockException of waf_optimistic_lock_exception ]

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
      ~shape_name:"AWSWAF_20190729.UpdateIPSet" ~service
      ~output_deserializer:Json_deserializers.update_ip_set_response_of_yojson ~error_deserializer

  let request context (request : update_ip_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_ip_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateManagedRuleSetVersionExpiryDate = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidOperationException of waf_invalid_operation_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFOptimisticLockException of waf_optimistic_lock_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_managed_rule_set_version_expiry_date_request) -> [])
      ~input_serializer:(fun (request : update_managed_rule_set_version_expiry_date_request) ->
        Json_serializers.update_managed_rule_set_version_expiry_date_request_to_yojson request)
      ~shape_name:"AWSWAF_20190729.UpdateManagedRuleSetVersionExpiryDate" ~service
      ~output_deserializer:
        Json_deserializers.update_managed_rule_set_version_expiry_date_response_of_yojson
      ~error_deserializer

  let request context (request : update_managed_rule_set_version_expiry_date_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_managed_rule_set_version_expiry_date_request)
      =
    Smaws_Lib.Direct.call context operation request
end

module UpdateRegexPatternSet = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFDuplicateItemException of waf_duplicate_item_exception
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidOperationException of waf_invalid_operation_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFLimitsExceededException of waf_limits_exceeded_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFOptimisticLockException of waf_optimistic_lock_exception ]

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
      ~shape_name:"AWSWAF_20190729.UpdateRegexPatternSet" ~service
      ~output_deserializer:Json_deserializers.update_regex_pattern_set_response_of_yojson
      ~error_deserializer

  let request context (request : update_regex_pattern_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_regex_pattern_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateRuleGroup = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFConfigurationWarningException of waf_configuration_warning_exception
    | `WAFDuplicateItemException of waf_duplicate_item_exception
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidOperationException of waf_invalid_operation_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFLimitsExceededException of waf_limits_exceeded_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFOptimisticLockException of waf_optimistic_lock_exception
    | `WAFSubscriptionNotFoundException of waf_subscription_not_found_exception
    | `WAFUnavailableEntityException of waf_unavailable_entity_exception ]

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
      ~shape_name:"AWSWAF_20190729.UpdateRuleGroup" ~service
      ~output_deserializer:Json_deserializers.update_rule_group_response_of_yojson
      ~error_deserializer

  let request context (request : update_rule_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_rule_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateWebACL = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFConfigurationWarningException of waf_configuration_warning_exception
    | `WAFDuplicateItemException of waf_duplicate_item_exception
    | `WAFExpiredManagedRuleGroupVersionException of
      waf_expired_managed_rule_group_version_exception
    | `WAFFeatureNotIncludedInPricingPlanException of
      waf_feature_not_included_in_pricing_plan_exception
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidOperationException of waf_invalid_operation_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFInvalidResourceException of waf_invalid_resource_exception
    | `WAFLimitsExceededException of waf_limits_exceeded_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFOptimisticLockException of waf_optimistic_lock_exception
    | `WAFSubscriptionNotFoundException of waf_subscription_not_found_exception
    | `WAFUnavailableEntityException of waf_unavailable_entity_exception ]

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
      ~shape_name:"AWSWAF_20190729.UpdateWebACL" ~service
      ~output_deserializer:Json_deserializers.update_web_acl_response_of_yojson ~error_deserializer

  let request context (request : update_web_acl_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_web_acl_request) =
    Smaws_Lib.Direct.call context operation request
end
