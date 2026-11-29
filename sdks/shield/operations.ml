open Types
open Service_metadata

module Errors = struct
  type t =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedForDependencyException of access_denied_for_dependency_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidOperationException of invalid_operation_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `LimitsExceededException of limits_exceeded_exception
    | `NoAssociatedRoleException of no_associated_role_exception
    | `OptimisticLockException of optimistic_lock_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `InvalidResourceException of invalid_resource_exception
    | `ResourceAlreadyExistsException of resource_already_exists_exception
    | `LockedSubscriptionException of locked_subscription_exception
    | `AccessDeniedException of access_denied_exception
    | `InvalidPaginationTokenException of invalid_pagination_token_exception ]

  let error_to_string = function
    | `AccessDeniedForDependencyException _ ->
        "com.amazonaws.shield#AccessDeniedForDependencyException"
    | `InternalErrorException _ -> "com.amazonaws.shield#InternalErrorException"
    | `InvalidOperationException _ -> "com.amazonaws.shield#InvalidOperationException"
    | `InvalidParameterException _ -> "com.amazonaws.shield#InvalidParameterException"
    | `LimitsExceededException _ -> "com.amazonaws.shield#LimitsExceededException"
    | `NoAssociatedRoleException _ -> "com.amazonaws.shield#NoAssociatedRoleException"
    | `OptimisticLockException _ -> "com.amazonaws.shield#OptimisticLockException"
    | `ResourceNotFoundException _ -> "com.amazonaws.shield#ResourceNotFoundException"
    | `InvalidResourceException _ -> "com.amazonaws.shield#InvalidResourceException"
    | `ResourceAlreadyExistsException _ -> "com.amazonaws.shield#ResourceAlreadyExistsException"
    | `LockedSubscriptionException _ -> "com.amazonaws.shield#LockedSubscriptionException"
    | `AccessDeniedException _ -> "com.amazonaws.shield#AccessDeniedException"
    | `InvalidPaginationTokenException _ -> "com.amazonaws.shield#InvalidPaginationTokenException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedForDependencyException" ->
          `AccessDeniedForDependencyException
            (Json_deserializers.access_denied_for_dependency_exception_of_yojson tree path)
      | _, "InternalErrorException" ->
          `InternalErrorException (Json_deserializers.internal_error_exception_of_yojson tree path)
      | _, "InvalidOperationException" ->
          `InvalidOperationException
            (Json_deserializers.invalid_operation_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "LimitsExceededException" ->
          `LimitsExceededException
            (Json_deserializers.limits_exceeded_exception_of_yojson tree path)
      | _, "NoAssociatedRoleException" ->
          `NoAssociatedRoleException
            (Json_deserializers.no_associated_role_exception_of_yojson tree path)
      | _, "OptimisticLockException" ->
          `OptimisticLockException
            (Json_deserializers.optimistic_lock_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "InvalidResourceException" ->
          `InvalidResourceException
            (Json_deserializers.invalid_resource_exception_of_yojson tree path)
      | _, "ResourceAlreadyExistsException" ->
          `ResourceAlreadyExistsException
            (Json_deserializers.resource_already_exists_exception_of_yojson tree path)
      | _, "LockedSubscriptionException" ->
          `LockedSubscriptionException
            (Json_deserializers.locked_subscription_exception_of_yojson tree path)
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidPaginationTokenException" ->
          `InvalidPaginationTokenException
            (Json_deserializers.invalid_pagination_token_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)
end

module AssociateDRTLogBucket = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedForDependencyException of access_denied_for_dependency_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidOperationException of invalid_operation_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `LimitsExceededException of limits_exceeded_exception
    | `NoAssociatedRoleException of no_associated_role_exception
    | `OptimisticLockException of optimistic_lock_exception
    | `ResourceNotFoundException of resource_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : associate_drt_log_bucket_request) -> [])
      ~input_serializer:(fun (request : associate_drt_log_bucket_request) ->
        Json_serializers.associate_drt_log_bucket_request_to_yojson request)
      ~shape_name:"AWSShield_20160616.AssociateDRTLogBucket" ~service
      ~output_deserializer:Json_deserializers.associate_drt_log_bucket_response_of_yojson
      ~error_deserializer

  let request context (request : associate_drt_log_bucket_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : associate_drt_log_bucket_request) =
    Smaws_Lib.Direct.call context operation request
end

module AssociateDRTRole = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedForDependencyException of access_denied_for_dependency_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidOperationException of invalid_operation_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `OptimisticLockException of optimistic_lock_exception
    | `ResourceNotFoundException of resource_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : associate_drt_role_request) -> [])
      ~input_serializer:(fun (request : associate_drt_role_request) ->
        Json_serializers.associate_drt_role_request_to_yojson request)
      ~shape_name:"AWSShield_20160616.AssociateDRTRole" ~service
      ~output_deserializer:Json_deserializers.associate_drt_role_response_of_yojson
      ~error_deserializer

  let request context (request : associate_drt_role_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : associate_drt_role_request) =
    Smaws_Lib.Direct.call context operation request
end

module AssociateHealthCheck = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidResourceException of invalid_resource_exception
    | `LimitsExceededException of limits_exceeded_exception
    | `OptimisticLockException of optimistic_lock_exception
    | `ResourceNotFoundException of resource_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : associate_health_check_request) -> [])
      ~input_serializer:(fun (request : associate_health_check_request) ->
        Json_serializers.associate_health_check_request_to_yojson request)
      ~shape_name:"AWSShield_20160616.AssociateHealthCheck" ~service
      ~output_deserializer:Json_deserializers.associate_health_check_response_of_yojson
      ~error_deserializer

  let request context (request : associate_health_check_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : associate_health_check_request) =
    Smaws_Lib.Direct.call context operation request
end

module AssociateProactiveEngagementDetails = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidOperationException of invalid_operation_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `OptimisticLockException of optimistic_lock_exception
    | `ResourceNotFoundException of resource_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : associate_proactive_engagement_details_request) -> [])
      ~input_serializer:(fun (request : associate_proactive_engagement_details_request) ->
        Json_serializers.associate_proactive_engagement_details_request_to_yojson request)
      ~shape_name:"AWSShield_20160616.AssociateProactiveEngagementDetails" ~service
      ~output_deserializer:
        Json_deserializers.associate_proactive_engagement_details_response_of_yojson
      ~error_deserializer

  let request context (request : associate_proactive_engagement_details_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : associate_proactive_engagement_details_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateProtection = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidOperationException of invalid_operation_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidResourceException of invalid_resource_exception
    | `LimitsExceededException of limits_exceeded_exception
    | `OptimisticLockException of optimistic_lock_exception
    | `ResourceAlreadyExistsException of resource_already_exists_exception
    | `ResourceNotFoundException of resource_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_protection_request) -> [])
      ~input_serializer:(fun (request : create_protection_request) ->
        Json_serializers.create_protection_request_to_yojson request)
      ~shape_name:"AWSShield_20160616.CreateProtection" ~service
      ~output_deserializer:Json_deserializers.create_protection_response_of_yojson
      ~error_deserializer

  let request context (request : create_protection_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_protection_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateProtectionGroup = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `LimitsExceededException of limits_exceeded_exception
    | `OptimisticLockException of optimistic_lock_exception
    | `ResourceAlreadyExistsException of resource_already_exists_exception
    | `ResourceNotFoundException of resource_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_protection_group_request) -> [])
      ~input_serializer:(fun (request : create_protection_group_request) ->
        Json_serializers.create_protection_group_request_to_yojson request)
      ~shape_name:"AWSShield_20160616.CreateProtectionGroup" ~service
      ~output_deserializer:Json_deserializers.create_protection_group_response_of_yojson
      ~error_deserializer

  let request context (request : create_protection_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_protection_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateSubscription = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `ResourceAlreadyExistsException of resource_already_exists_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_subscription_request) -> [])
      ~input_serializer:(fun (request : create_subscription_request) ->
        Json_serializers.create_subscription_request_to_yojson request)
      ~shape_name:"AWSShield_20160616.CreateSubscription" ~service
      ~output_deserializer:Json_deserializers.create_subscription_response_of_yojson
      ~error_deserializer

  let request context (request : create_subscription_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_subscription_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteProtection = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `OptimisticLockException of optimistic_lock_exception
    | `ResourceNotFoundException of resource_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_protection_request) -> [])
      ~input_serializer:(fun (request : delete_protection_request) ->
        Json_serializers.delete_protection_request_to_yojson request)
      ~shape_name:"AWSShield_20160616.DeleteProtection" ~service
      ~output_deserializer:Json_deserializers.delete_protection_response_of_yojson
      ~error_deserializer

  let request context (request : delete_protection_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_protection_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteProtectionGroup = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `OptimisticLockException of optimistic_lock_exception
    | `ResourceNotFoundException of resource_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_protection_group_request) -> [])
      ~input_serializer:(fun (request : delete_protection_group_request) ->
        Json_serializers.delete_protection_group_request_to_yojson request)
      ~shape_name:"AWSShield_20160616.DeleteProtectionGroup" ~service
      ~output_deserializer:Json_deserializers.delete_protection_group_response_of_yojson
      ~error_deserializer

  let request context (request : delete_protection_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_protection_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteSubscription = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `LockedSubscriptionException of locked_subscription_exception
    | `ResourceNotFoundException of resource_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_subscription_request) -> [])
      ~input_serializer:(fun (request : delete_subscription_request) ->
        Json_serializers.delete_subscription_request_to_yojson request)
      ~shape_name:"AWSShield_20160616.DeleteSubscription" ~service
      ~output_deserializer:Json_deserializers.delete_subscription_response_of_yojson
      ~error_deserializer

  let request context (request : delete_subscription_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_subscription_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeAttack = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalErrorException of internal_error_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_attack_request) -> [])
      ~input_serializer:(fun (request : describe_attack_request) ->
        Json_serializers.describe_attack_request_to_yojson request)
      ~shape_name:"AWSShield_20160616.DescribeAttack" ~service
      ~output_deserializer:Json_deserializers.describe_attack_response_of_yojson ~error_deserializer

  let request context (request : describe_attack_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_attack_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeAttackStatistics = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error | `InternalErrorException of internal_error_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_attack_statistics_request) -> [])
      ~input_serializer:(fun (request : describe_attack_statistics_request) ->
        Json_serializers.describe_attack_statistics_request_to_yojson request)
      ~shape_name:"AWSShield_20160616.DescribeAttackStatistics" ~service
      ~output_deserializer:Json_deserializers.describe_attack_statistics_response_of_yojson
      ~error_deserializer

  let request context (request : describe_attack_statistics_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_attack_statistics_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeDRTAccess = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `ResourceNotFoundException of resource_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_drt_access_request) -> [])
      ~input_serializer:(fun (request : describe_drt_access_request) ->
        Json_serializers.describe_drt_access_request_to_yojson request)
      ~shape_name:"AWSShield_20160616.DescribeDRTAccess" ~service
      ~output_deserializer:Json_deserializers.describe_drt_access_response_of_yojson
      ~error_deserializer

  let request context (request : describe_drt_access_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_drt_access_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeEmergencyContactSettings = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `ResourceNotFoundException of resource_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_emergency_contact_settings_request) -> [])
      ~input_serializer:(fun (request : describe_emergency_contact_settings_request) ->
        Json_serializers.describe_emergency_contact_settings_request_to_yojson request)
      ~shape_name:"AWSShield_20160616.DescribeEmergencyContactSettings" ~service
      ~output_deserializer:Json_deserializers.describe_emergency_contact_settings_response_of_yojson
      ~error_deserializer

  let request context (request : describe_emergency_contact_settings_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_emergency_contact_settings_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeProtection = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `ResourceNotFoundException of resource_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_protection_request) -> [])
      ~input_serializer:(fun (request : describe_protection_request) ->
        Json_serializers.describe_protection_request_to_yojson request)
      ~shape_name:"AWSShield_20160616.DescribeProtection" ~service
      ~output_deserializer:Json_deserializers.describe_protection_response_of_yojson
      ~error_deserializer

  let request context (request : describe_protection_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_protection_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeProtectionGroup = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `ResourceNotFoundException of resource_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_protection_group_request) -> [])
      ~input_serializer:(fun (request : describe_protection_group_request) ->
        Json_serializers.describe_protection_group_request_to_yojson request)
      ~shape_name:"AWSShield_20160616.DescribeProtectionGroup" ~service
      ~output_deserializer:Json_deserializers.describe_protection_group_response_of_yojson
      ~error_deserializer

  let request context (request : describe_protection_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_protection_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeSubscription = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `ResourceNotFoundException of resource_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_subscription_request) -> [])
      ~input_serializer:(fun (request : describe_subscription_request) ->
        Json_serializers.describe_subscription_request_to_yojson request)
      ~shape_name:"AWSShield_20160616.DescribeSubscription" ~service
      ~output_deserializer:Json_deserializers.describe_subscription_response_of_yojson
      ~error_deserializer

  let request context (request : describe_subscription_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_subscription_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisableApplicationLayerAutomaticResponse = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidOperationException of invalid_operation_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `OptimisticLockException of optimistic_lock_exception
    | `ResourceNotFoundException of resource_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : disable_application_layer_automatic_response_request) -> [])
      ~input_serializer:(fun (request : disable_application_layer_automatic_response_request) ->
        Json_serializers.disable_application_layer_automatic_response_request_to_yojson request)
      ~shape_name:"AWSShield_20160616.DisableApplicationLayerAutomaticResponse" ~service
      ~output_deserializer:
        Json_deserializers.disable_application_layer_automatic_response_response_of_yojson
      ~error_deserializer

  let request context (request : disable_application_layer_automatic_response_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disable_application_layer_automatic_response_request)
      =
    Smaws_Lib.Direct.call context operation request
end

module DisableProactiveEngagement = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidOperationException of invalid_operation_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `OptimisticLockException of optimistic_lock_exception
    | `ResourceNotFoundException of resource_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : disable_proactive_engagement_request) -> [])
      ~input_serializer:(fun (request : disable_proactive_engagement_request) ->
        Json_serializers.disable_proactive_engagement_request_to_yojson request)
      ~shape_name:"AWSShield_20160616.DisableProactiveEngagement" ~service
      ~output_deserializer:Json_deserializers.disable_proactive_engagement_response_of_yojson
      ~error_deserializer

  let request context (request : disable_proactive_engagement_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disable_proactive_engagement_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisassociateDRTLogBucket = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedForDependencyException of access_denied_for_dependency_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidOperationException of invalid_operation_exception
    | `NoAssociatedRoleException of no_associated_role_exception
    | `OptimisticLockException of optimistic_lock_exception
    | `ResourceNotFoundException of resource_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : disassociate_drt_log_bucket_request) -> [])
      ~input_serializer:(fun (request : disassociate_drt_log_bucket_request) ->
        Json_serializers.disassociate_drt_log_bucket_request_to_yojson request)
      ~shape_name:"AWSShield_20160616.DisassociateDRTLogBucket" ~service
      ~output_deserializer:Json_deserializers.disassociate_drt_log_bucket_response_of_yojson
      ~error_deserializer

  let request context (request : disassociate_drt_log_bucket_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disassociate_drt_log_bucket_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisassociateDRTRole = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidOperationException of invalid_operation_exception
    | `OptimisticLockException of optimistic_lock_exception
    | `ResourceNotFoundException of resource_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : disassociate_drt_role_request) -> [])
      ~input_serializer:(fun (request : disassociate_drt_role_request) ->
        Json_serializers.disassociate_drt_role_request_to_yojson request)
      ~shape_name:"AWSShield_20160616.DisassociateDRTRole" ~service
      ~output_deserializer:Json_deserializers.disassociate_drt_role_response_of_yojson
      ~error_deserializer

  let request context (request : disassociate_drt_role_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disassociate_drt_role_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisassociateHealthCheck = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidResourceException of invalid_resource_exception
    | `OptimisticLockException of optimistic_lock_exception
    | `ResourceNotFoundException of resource_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : disassociate_health_check_request) -> [])
      ~input_serializer:(fun (request : disassociate_health_check_request) ->
        Json_serializers.disassociate_health_check_request_to_yojson request)
      ~shape_name:"AWSShield_20160616.DisassociateHealthCheck" ~service
      ~output_deserializer:Json_deserializers.disassociate_health_check_response_of_yojson
      ~error_deserializer

  let request context (request : disassociate_health_check_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disassociate_health_check_request) =
    Smaws_Lib.Direct.call context operation request
end

module EnableApplicationLayerAutomaticResponse = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidOperationException of invalid_operation_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `LimitsExceededException of limits_exceeded_exception
    | `OptimisticLockException of optimistic_lock_exception
    | `ResourceNotFoundException of resource_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : enable_application_layer_automatic_response_request) -> [])
      ~input_serializer:(fun (request : enable_application_layer_automatic_response_request) ->
        Json_serializers.enable_application_layer_automatic_response_request_to_yojson request)
      ~shape_name:"AWSShield_20160616.EnableApplicationLayerAutomaticResponse" ~service
      ~output_deserializer:
        Json_deserializers.enable_application_layer_automatic_response_response_of_yojson
      ~error_deserializer

  let request context (request : enable_application_layer_automatic_response_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : enable_application_layer_automatic_response_request)
      =
    Smaws_Lib.Direct.call context operation request
end

module EnableProactiveEngagement = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidOperationException of invalid_operation_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `OptimisticLockException of optimistic_lock_exception
    | `ResourceNotFoundException of resource_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : enable_proactive_engagement_request) -> [])
      ~input_serializer:(fun (request : enable_proactive_engagement_request) ->
        Json_serializers.enable_proactive_engagement_request_to_yojson request)
      ~shape_name:"AWSShield_20160616.EnableProactiveEngagement" ~service
      ~output_deserializer:Json_deserializers.enable_proactive_engagement_response_of_yojson
      ~error_deserializer

  let request context (request : enable_proactive_engagement_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : enable_proactive_engagement_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetSubscriptionState = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error | `InternalErrorException of internal_error_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_subscription_state_request) -> [])
      ~input_serializer:(fun (request : get_subscription_state_request) ->
        Json_serializers.get_subscription_state_request_to_yojson request)
      ~shape_name:"AWSShield_20160616.GetSubscriptionState" ~service
      ~output_deserializer:Json_deserializers.get_subscription_state_response_of_yojson
      ~error_deserializer

  let request context (request : get_subscription_state_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_subscription_state_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListAttacks = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidOperationException of invalid_operation_exception
    | `InvalidParameterException of invalid_parameter_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_attacks_request) -> [])
      ~input_serializer:(fun (request : list_attacks_request) ->
        Json_serializers.list_attacks_request_to_yojson request)
      ~shape_name:"AWSShield_20160616.ListAttacks" ~service
      ~output_deserializer:Json_deserializers.list_attacks_response_of_yojson ~error_deserializer

  let request context (request : list_attacks_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_attacks_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_attacks_request) (output : list_attacks_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_attacks_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_attacks_response) =
    match output.attack_summaries with Some items -> items | None -> []
end

module ListProtectionGroups = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidPaginationTokenException of invalid_pagination_token_exception
    | `ResourceNotFoundException of resource_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_protection_groups_request) -> [])
      ~input_serializer:(fun (request : list_protection_groups_request) ->
        Json_serializers.list_protection_groups_request_to_yojson request)
      ~shape_name:"AWSShield_20160616.ListProtectionGroups" ~service
      ~output_deserializer:Json_deserializers.list_protection_groups_response_of_yojson
      ~error_deserializer

  let request context (request : list_protection_groups_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_protection_groups_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_protection_groups_request) (output : list_protection_groups_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_protection_groups_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListProtections = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidPaginationTokenException of invalid_pagination_token_exception
    | `ResourceNotFoundException of resource_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_protections_request) -> [])
      ~input_serializer:(fun (request : list_protections_request) ->
        Json_serializers.list_protections_request_to_yojson request)
      ~shape_name:"AWSShield_20160616.ListProtections" ~service
      ~output_deserializer:Json_deserializers.list_protections_response_of_yojson
      ~error_deserializer

  let request context (request : list_protections_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_protections_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_protections_request) (output : list_protections_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_protections_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_protections_response) =
    match output.protections with Some items -> items | None -> []
end

module ListResourcesInProtectionGroup = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidPaginationTokenException of invalid_pagination_token_exception
    | `ResourceNotFoundException of resource_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_resources_in_protection_group_request) -> [])
      ~input_serializer:(fun (request : list_resources_in_protection_group_request) ->
        Json_serializers.list_resources_in_protection_group_request_to_yojson request)
      ~shape_name:"AWSShield_20160616.ListResourcesInProtectionGroup" ~service
      ~output_deserializer:Json_deserializers.list_resources_in_protection_group_response_of_yojson
      ~error_deserializer

  let request context (request : list_resources_in_protection_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_resources_in_protection_group_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_resources_in_protection_group_request)
          (output : list_resources_in_protection_group_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_resources_in_protection_group_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListTagsForResource = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidResourceException of invalid_resource_exception
    | `ResourceNotFoundException of resource_not_found_exception ]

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
      ~shape_name:"AWSShield_20160616.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_response_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidResourceException of invalid_resource_exception
    | `ResourceNotFoundException of resource_not_found_exception ]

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
      ~shape_name:"AWSShield_20160616.TagResource" ~service
      ~output_deserializer:Json_deserializers.tag_resource_response_of_yojson ~error_deserializer

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidResourceException of invalid_resource_exception
    | `ResourceNotFoundException of resource_not_found_exception ]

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
      ~shape_name:"AWSShield_20160616.UntagResource" ~service
      ~output_deserializer:Json_deserializers.untag_resource_response_of_yojson ~error_deserializer

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateApplicationLayerAutomaticResponse = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidOperationException of invalid_operation_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `OptimisticLockException of optimistic_lock_exception
    | `ResourceNotFoundException of resource_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_application_layer_automatic_response_request) -> [])
      ~input_serializer:(fun (request : update_application_layer_automatic_response_request) ->
        Json_serializers.update_application_layer_automatic_response_request_to_yojson request)
      ~shape_name:"AWSShield_20160616.UpdateApplicationLayerAutomaticResponse" ~service
      ~output_deserializer:
        Json_deserializers.update_application_layer_automatic_response_response_of_yojson
      ~error_deserializer

  let request context (request : update_application_layer_automatic_response_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_application_layer_automatic_response_request)
      =
    Smaws_Lib.Direct.call context operation request
end

module UpdateEmergencyContactSettings = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `OptimisticLockException of optimistic_lock_exception
    | `ResourceNotFoundException of resource_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_emergency_contact_settings_request) -> [])
      ~input_serializer:(fun (request : update_emergency_contact_settings_request) ->
        Json_serializers.update_emergency_contact_settings_request_to_yojson request)
      ~shape_name:"AWSShield_20160616.UpdateEmergencyContactSettings" ~service
      ~output_deserializer:Json_deserializers.update_emergency_contact_settings_response_of_yojson
      ~error_deserializer

  let request context (request : update_emergency_contact_settings_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_emergency_contact_settings_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateProtectionGroup = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `OptimisticLockException of optimistic_lock_exception
    | `ResourceNotFoundException of resource_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_protection_group_request) -> [])
      ~input_serializer:(fun (request : update_protection_group_request) ->
        Json_serializers.update_protection_group_request_to_yojson request)
      ~shape_name:"AWSShield_20160616.UpdateProtectionGroup" ~service
      ~output_deserializer:Json_deserializers.update_protection_group_response_of_yojson
      ~error_deserializer

  let request context (request : update_protection_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_protection_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateSubscription = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `LockedSubscriptionException of locked_subscription_exception
    | `OptimisticLockException of optimistic_lock_exception
    | `ResourceNotFoundException of resource_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_subscription_request) -> [])
      ~input_serializer:(fun (request : update_subscription_request) ->
        Json_serializers.update_subscription_request_to_yojson request)
      ~shape_name:"AWSShield_20160616.UpdateSubscription" ~service
      ~output_deserializer:Json_deserializers.update_subscription_response_of_yojson
      ~error_deserializer

  let request context (request : update_subscription_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_subscription_request) =
    Smaws_Lib.Direct.call context operation request
end
