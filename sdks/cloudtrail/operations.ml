open Types
open Service_metadata

module Errors = struct
  type t =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ChannelARNInvalidException of channel_arn_invalid_exception
    | `ChannelNotFoundException of channel_not_found_exception
    | `CloudTrailARNInvalidException of cloud_trail_arn_invalid_exception
    | `ConflictException of conflict_exception
    | `EventDataStoreARNInvalidException of event_data_store_arn_invalid_exception
    | `EventDataStoreNotFoundException of event_data_store_not_found_exception
    | `InactiveEventDataStoreException of inactive_event_data_store_exception
    | `InvalidTagParameterException of invalid_tag_parameter_exception
    | `InvalidTrailNameException of invalid_trail_name_exception
    | `NoManagementAccountSLRExistsException of no_management_account_slr_exists_exception
    | `NotOrganizationMasterAccountException of not_organization_master_account_exception
    | `OperationNotPermittedException of operation_not_permitted_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ResourceTypeNotSupportedException of resource_type_not_supported_exception
    | `TagsLimitExceededException of tags_limit_exceeded_exception
    | `UnsupportedOperationException of unsupported_operation_exception
    | `InactiveQueryException of inactive_query_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `QueryIdNotFoundException of query_id_not_found_exception
    | `ChannelAlreadyExistsException of channel_already_exists_exception
    | `ChannelMaxLimitExceededException of channel_max_limit_exceeded_exception
    | `InvalidEventDataStoreCategoryException of invalid_event_data_store_category_exception
    | `InvalidSourceException of invalid_source_exception
    | `InsufficientEncryptionPolicyException of insufficient_encryption_policy_exception
    | `InvalidQueryStatementException of invalid_query_statement_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception
    | `CloudTrailAccessNotEnabledException of cloud_trail_access_not_enabled_exception
    | `EventDataStoreAlreadyExistsException of event_data_store_already_exists_exception
    | `EventDataStoreMaxLimitExceededException of event_data_store_max_limit_exceeded_exception
    | `InsufficientDependencyServiceAccessPermissionException of
      insufficient_dependency_service_access_permission_exception
    | `InvalidEventSelectorsException of invalid_event_selectors_exception
    | `InvalidKmsKeyIdException of invalid_kms_key_id_exception
    | `KmsException of kms_exception
    | `KmsKeyNotFoundException of kms_key_not_found_exception
    | `OrganizationNotInAllFeaturesModeException of organization_not_in_all_features_mode_exception
    | `OrganizationsNotInUseException of organizations_not_in_use_exception
    | `ThrottlingException of throttling_exception
    | `CloudTrailInvalidClientTokenIdException of cloud_trail_invalid_client_token_id_exception
    | `CloudWatchLogsDeliveryUnavailableException of cloud_watch_logs_delivery_unavailable_exception
    | `InsufficientS3BucketPolicyException of insufficient_s3_bucket_policy_exception
    | `InsufficientSnsTopicPolicyException of insufficient_sns_topic_policy_exception
    | `InvalidCloudWatchLogsLogGroupArnException of invalid_cloud_watch_logs_log_group_arn_exception
    | `InvalidCloudWatchLogsRoleArnException of invalid_cloud_watch_logs_role_arn_exception
    | `InvalidParameterCombinationException of invalid_parameter_combination_exception
    | `InvalidS3BucketNameException of invalid_s3_bucket_name_exception
    | `InvalidS3PrefixException of invalid_s3_prefix_exception
    | `InvalidSnsTopicNameException of invalid_sns_topic_name_exception
    | `KmsKeyDisabledException of kms_key_disabled_exception
    | `MaximumNumberOfTrailsExceededException of maximum_number_of_trails_exceeded_exception
    | `S3BucketDoesNotExistException of s3_bucket_does_not_exist_exception
    | `TrailAlreadyExistsException of trail_already_exists_exception
    | `TrailNotProvidedException of trail_not_provided_exception
    | `ChannelExistsForEDSException of channel_exists_for_eds_exception
    | `EventDataStoreFederationEnabledException of event_data_store_federation_enabled_exception
    | `EventDataStoreHasOngoingImportException of event_data_store_has_ongoing_import_exception
    | `EventDataStoreTerminationProtectedException of
      event_data_store_termination_protected_exception
    | `ResourceARNNotValidException of resource_arn_not_valid_exception
    | `ResourcePolicyNotFoundException of resource_policy_not_found_exception
    | `InvalidHomeRegionException of invalid_home_region_exception
    | `TrailNotFoundException of trail_not_found_exception
    | `AccountNotFoundException of account_not_found_exception
    | `AccountNotRegisteredException of account_not_registered_exception
    | `NotOrganizationManagementAccountException of not_organization_management_account_exception
    | `AccessDeniedException of access_denied_exception
    | `ConcurrentModificationException of concurrent_modification_exception
    | `GenerateResponseException of generate_response_exception
    | `InvalidEventDataStoreStatusException of invalid_event_data_store_status_exception
    | `ImportNotFoundException of import_not_found_exception
    | `InsightNotEnabledException of insight_not_enabled_exception
    | `InvalidMaxResultsException of invalid_max_results_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `InvalidTimeRangeException of invalid_time_range_exception
    | `InvalidTokenException of invalid_token_exception
    | `InvalidDateRangeException of invalid_date_range_exception
    | `InvalidQueryStatusException of invalid_query_status_exception
    | `InvalidEventCategoryException of invalid_event_category_exception
    | `InvalidLookupAttributesException of invalid_lookup_attributes_exception
    | `InsufficientIAMAccessPermissionException of insufficient_iam_access_permission_exception
    | `InvalidInsightSelectorsException of invalid_insight_selectors_exception
    | `ResourcePolicyNotValidException of resource_policy_not_valid_exception
    | `AccountRegisteredException of account_registered_exception
    | `CannotDelegateManagementAccountException of cannot_delegate_management_account_exception
    | `DelegatedAdminAccountLimitExceededException of
      delegated_admin_account_limit_exceeded_exception
    | `AccountHasOngoingImportException of account_has_ongoing_import_exception
    | `InvalidImportSourceException of invalid_import_source_exception
    | `MaxConcurrentQueriesException of max_concurrent_queries_exception ]

  let error_to_string = function
    | `ChannelARNInvalidException _ -> "com.amazonaws.cloudtrail#ChannelARNInvalidException"
    | `ChannelNotFoundException _ -> "com.amazonaws.cloudtrail#ChannelNotFoundException"
    | `CloudTrailARNInvalidException _ -> "com.amazonaws.cloudtrail#CloudTrailARNInvalidException"
    | `ConflictException _ -> "com.amazonaws.cloudtrail#ConflictException"
    | `EventDataStoreARNInvalidException _ ->
        "com.amazonaws.cloudtrail#EventDataStoreARNInvalidException"
    | `EventDataStoreNotFoundException _ ->
        "com.amazonaws.cloudtrail#EventDataStoreNotFoundException"
    | `InactiveEventDataStoreException _ ->
        "com.amazonaws.cloudtrail#InactiveEventDataStoreException"
    | `InvalidTagParameterException _ -> "com.amazonaws.cloudtrail#InvalidTagParameterException"
    | `InvalidTrailNameException _ -> "com.amazonaws.cloudtrail#InvalidTrailNameException"
    | `NoManagementAccountSLRExistsException _ ->
        "com.amazonaws.cloudtrail#NoManagementAccountSLRExistsException"
    | `NotOrganizationMasterAccountException _ ->
        "com.amazonaws.cloudtrail#NotOrganizationMasterAccountException"
    | `OperationNotPermittedException _ -> "com.amazonaws.cloudtrail#OperationNotPermittedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudtrail#ResourceNotFoundException"
    | `ResourceTypeNotSupportedException _ ->
        "com.amazonaws.cloudtrail#ResourceTypeNotSupportedException"
    | `TagsLimitExceededException _ -> "com.amazonaws.cloudtrail#TagsLimitExceededException"
    | `UnsupportedOperationException _ -> "com.amazonaws.cloudtrail#UnsupportedOperationException"
    | `InactiveQueryException _ -> "com.amazonaws.cloudtrail#InactiveQueryException"
    | `InvalidParameterException _ -> "com.amazonaws.cloudtrail#InvalidParameterException"
    | `QueryIdNotFoundException _ -> "com.amazonaws.cloudtrail#QueryIdNotFoundException"
    | `ChannelAlreadyExistsException _ -> "com.amazonaws.cloudtrail#ChannelAlreadyExistsException"
    | `ChannelMaxLimitExceededException _ ->
        "com.amazonaws.cloudtrail#ChannelMaxLimitExceededException"
    | `InvalidEventDataStoreCategoryException _ ->
        "com.amazonaws.cloudtrail#InvalidEventDataStoreCategoryException"
    | `InvalidSourceException _ -> "com.amazonaws.cloudtrail#InvalidSourceException"
    | `InsufficientEncryptionPolicyException _ ->
        "com.amazonaws.cloudtrail#InsufficientEncryptionPolicyException"
    | `InvalidQueryStatementException _ -> "com.amazonaws.cloudtrail#InvalidQueryStatementException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.cloudtrail#ServiceQuotaExceededException"
    | `CloudTrailAccessNotEnabledException _ ->
        "com.amazonaws.cloudtrail#CloudTrailAccessNotEnabledException"
    | `EventDataStoreAlreadyExistsException _ ->
        "com.amazonaws.cloudtrail#EventDataStoreAlreadyExistsException"
    | `EventDataStoreMaxLimitExceededException _ ->
        "com.amazonaws.cloudtrail#EventDataStoreMaxLimitExceededException"
    | `InsufficientDependencyServiceAccessPermissionException _ ->
        "com.amazonaws.cloudtrail#InsufficientDependencyServiceAccessPermissionException"
    | `InvalidEventSelectorsException _ -> "com.amazonaws.cloudtrail#InvalidEventSelectorsException"
    | `InvalidKmsKeyIdException _ -> "com.amazonaws.cloudtrail#InvalidKmsKeyIdException"
    | `KmsException _ -> "com.amazonaws.cloudtrail#KmsException"
    | `KmsKeyNotFoundException _ -> "com.amazonaws.cloudtrail#KmsKeyNotFoundException"
    | `OrganizationNotInAllFeaturesModeException _ ->
        "com.amazonaws.cloudtrail#OrganizationNotInAllFeaturesModeException"
    | `OrganizationsNotInUseException _ -> "com.amazonaws.cloudtrail#OrganizationsNotInUseException"
    | `ThrottlingException _ -> "com.amazonaws.cloudtrail#ThrottlingException"
    | `CloudTrailInvalidClientTokenIdException _ ->
        "com.amazonaws.cloudtrail#CloudTrailInvalidClientTokenIdException"
    | `CloudWatchLogsDeliveryUnavailableException _ ->
        "com.amazonaws.cloudtrail#CloudWatchLogsDeliveryUnavailableException"
    | `InsufficientS3BucketPolicyException _ ->
        "com.amazonaws.cloudtrail#InsufficientS3BucketPolicyException"
    | `InsufficientSnsTopicPolicyException _ ->
        "com.amazonaws.cloudtrail#InsufficientSnsTopicPolicyException"
    | `InvalidCloudWatchLogsLogGroupArnException _ ->
        "com.amazonaws.cloudtrail#InvalidCloudWatchLogsLogGroupArnException"
    | `InvalidCloudWatchLogsRoleArnException _ ->
        "com.amazonaws.cloudtrail#InvalidCloudWatchLogsRoleArnException"
    | `InvalidParameterCombinationException _ ->
        "com.amazonaws.cloudtrail#InvalidParameterCombinationException"
    | `InvalidS3BucketNameException _ -> "com.amazonaws.cloudtrail#InvalidS3BucketNameException"
    | `InvalidS3PrefixException _ -> "com.amazonaws.cloudtrail#InvalidS3PrefixException"
    | `InvalidSnsTopicNameException _ -> "com.amazonaws.cloudtrail#InvalidSnsTopicNameException"
    | `KmsKeyDisabledException _ -> "com.amazonaws.cloudtrail#KmsKeyDisabledException"
    | `MaximumNumberOfTrailsExceededException _ ->
        "com.amazonaws.cloudtrail#MaximumNumberOfTrailsExceededException"
    | `S3BucketDoesNotExistException _ -> "com.amazonaws.cloudtrail#S3BucketDoesNotExistException"
    | `TrailAlreadyExistsException _ -> "com.amazonaws.cloudtrail#TrailAlreadyExistsException"
    | `TrailNotProvidedException _ -> "com.amazonaws.cloudtrail#TrailNotProvidedException"
    | `ChannelExistsForEDSException _ -> "com.amazonaws.cloudtrail#ChannelExistsForEDSException"
    | `EventDataStoreFederationEnabledException _ ->
        "com.amazonaws.cloudtrail#EventDataStoreFederationEnabledException"
    | `EventDataStoreHasOngoingImportException _ ->
        "com.amazonaws.cloudtrail#EventDataStoreHasOngoingImportException"
    | `EventDataStoreTerminationProtectedException _ ->
        "com.amazonaws.cloudtrail#EventDataStoreTerminationProtectedException"
    | `ResourceARNNotValidException _ -> "com.amazonaws.cloudtrail#ResourceARNNotValidException"
    | `ResourcePolicyNotFoundException _ ->
        "com.amazonaws.cloudtrail#ResourcePolicyNotFoundException"
    | `InvalidHomeRegionException _ -> "com.amazonaws.cloudtrail#InvalidHomeRegionException"
    | `TrailNotFoundException _ -> "com.amazonaws.cloudtrail#TrailNotFoundException"
    | `AccountNotFoundException _ -> "com.amazonaws.cloudtrail#AccountNotFoundException"
    | `AccountNotRegisteredException _ -> "com.amazonaws.cloudtrail#AccountNotRegisteredException"
    | `NotOrganizationManagementAccountException _ ->
        "com.amazonaws.cloudtrail#NotOrganizationManagementAccountException"
    | `AccessDeniedException _ -> "com.amazonaws.cloudtrail#AccessDeniedException"
    | `ConcurrentModificationException _ ->
        "com.amazonaws.cloudtrail#ConcurrentModificationException"
    | `GenerateResponseException _ -> "com.amazonaws.cloudtrail#GenerateResponseException"
    | `InvalidEventDataStoreStatusException _ ->
        "com.amazonaws.cloudtrail#InvalidEventDataStoreStatusException"
    | `ImportNotFoundException _ -> "com.amazonaws.cloudtrail#ImportNotFoundException"
    | `InsightNotEnabledException _ -> "com.amazonaws.cloudtrail#InsightNotEnabledException"
    | `InvalidMaxResultsException _ -> "com.amazonaws.cloudtrail#InvalidMaxResultsException"
    | `InvalidNextTokenException _ -> "com.amazonaws.cloudtrail#InvalidNextTokenException"
    | `InvalidTimeRangeException _ -> "com.amazonaws.cloudtrail#InvalidTimeRangeException"
    | `InvalidTokenException _ -> "com.amazonaws.cloudtrail#InvalidTokenException"
    | `InvalidDateRangeException _ -> "com.amazonaws.cloudtrail#InvalidDateRangeException"
    | `InvalidQueryStatusException _ -> "com.amazonaws.cloudtrail#InvalidQueryStatusException"
    | `InvalidEventCategoryException _ -> "com.amazonaws.cloudtrail#InvalidEventCategoryException"
    | `InvalidLookupAttributesException _ ->
        "com.amazonaws.cloudtrail#InvalidLookupAttributesException"
    | `InsufficientIAMAccessPermissionException _ ->
        "com.amazonaws.cloudtrail#InsufficientIAMAccessPermissionException"
    | `InvalidInsightSelectorsException _ ->
        "com.amazonaws.cloudtrail#InvalidInsightSelectorsException"
    | `ResourcePolicyNotValidException _ ->
        "com.amazonaws.cloudtrail#ResourcePolicyNotValidException"
    | `AccountRegisteredException _ -> "com.amazonaws.cloudtrail#AccountRegisteredException"
    | `CannotDelegateManagementAccountException _ ->
        "com.amazonaws.cloudtrail#CannotDelegateManagementAccountException"
    | `DelegatedAdminAccountLimitExceededException _ ->
        "com.amazonaws.cloudtrail#DelegatedAdminAccountLimitExceededException"
    | `AccountHasOngoingImportException _ ->
        "com.amazonaws.cloudtrail#AccountHasOngoingImportException"
    | `InvalidImportSourceException _ -> "com.amazonaws.cloudtrail#InvalidImportSourceException"
    | `MaxConcurrentQueriesException _ -> "com.amazonaws.cloudtrail#MaxConcurrentQueriesException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ChannelARNInvalidException" ->
          `ChannelARNInvalidException
            (Json_deserializers.channel_arn_invalid_exception_of_yojson tree path)
      | _, "ChannelNotFoundException" ->
          `ChannelNotFoundException
            (Json_deserializers.channel_not_found_exception_of_yojson tree path)
      | _, "CloudTrailARNInvalidException" ->
          `CloudTrailARNInvalidException
            (Json_deserializers.cloud_trail_arn_invalid_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "EventDataStoreARNInvalidException" ->
          `EventDataStoreARNInvalidException
            (Json_deserializers.event_data_store_arn_invalid_exception_of_yojson tree path)
      | _, "EventDataStoreNotFoundException" ->
          `EventDataStoreNotFoundException
            (Json_deserializers.event_data_store_not_found_exception_of_yojson tree path)
      | _, "InactiveEventDataStoreException" ->
          `InactiveEventDataStoreException
            (Json_deserializers.inactive_event_data_store_exception_of_yojson tree path)
      | _, "InvalidTagParameterException" ->
          `InvalidTagParameterException
            (Json_deserializers.invalid_tag_parameter_exception_of_yojson tree path)
      | _, "InvalidTrailNameException" ->
          `InvalidTrailNameException
            (Json_deserializers.invalid_trail_name_exception_of_yojson tree path)
      | _, "NoManagementAccountSLRExistsException" ->
          `NoManagementAccountSLRExistsException
            (Json_deserializers.no_management_account_slr_exists_exception_of_yojson tree path)
      | _, "NotOrganizationMasterAccountException" ->
          `NotOrganizationMasterAccountException
            (Json_deserializers.not_organization_master_account_exception_of_yojson tree path)
      | _, "OperationNotPermittedException" ->
          `OperationNotPermittedException
            (Json_deserializers.operation_not_permitted_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ResourceTypeNotSupportedException" ->
          `ResourceTypeNotSupportedException
            (Json_deserializers.resource_type_not_supported_exception_of_yojson tree path)
      | _, "TagsLimitExceededException" ->
          `TagsLimitExceededException
            (Json_deserializers.tags_limit_exceeded_exception_of_yojson tree path)
      | _, "UnsupportedOperationException" ->
          `UnsupportedOperationException
            (Json_deserializers.unsupported_operation_exception_of_yojson tree path)
      | _, "InactiveQueryException" ->
          `InactiveQueryException (Json_deserializers.inactive_query_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "QueryIdNotFoundException" ->
          `QueryIdNotFoundException
            (Json_deserializers.query_id_not_found_exception_of_yojson tree path)
      | _, "ChannelAlreadyExistsException" ->
          `ChannelAlreadyExistsException
            (Json_deserializers.channel_already_exists_exception_of_yojson tree path)
      | _, "ChannelMaxLimitExceededException" ->
          `ChannelMaxLimitExceededException
            (Json_deserializers.channel_max_limit_exceeded_exception_of_yojson tree path)
      | _, "InvalidEventDataStoreCategoryException" ->
          `InvalidEventDataStoreCategoryException
            (Json_deserializers.invalid_event_data_store_category_exception_of_yojson tree path)
      | _, "InvalidSourceException" ->
          `InvalidSourceException (Json_deserializers.invalid_source_exception_of_yojson tree path)
      | _, "InsufficientEncryptionPolicyException" ->
          `InsufficientEncryptionPolicyException
            (Json_deserializers.insufficient_encryption_policy_exception_of_yojson tree path)
      | _, "InvalidQueryStatementException" ->
          `InvalidQueryStatementException
            (Json_deserializers.invalid_query_statement_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "CloudTrailAccessNotEnabledException" ->
          `CloudTrailAccessNotEnabledException
            (Json_deserializers.cloud_trail_access_not_enabled_exception_of_yojson tree path)
      | _, "EventDataStoreAlreadyExistsException" ->
          `EventDataStoreAlreadyExistsException
            (Json_deserializers.event_data_store_already_exists_exception_of_yojson tree path)
      | _, "EventDataStoreMaxLimitExceededException" ->
          `EventDataStoreMaxLimitExceededException
            (Json_deserializers.event_data_store_max_limit_exceeded_exception_of_yojson tree path)
      | _, "InsufficientDependencyServiceAccessPermissionException" ->
          `InsufficientDependencyServiceAccessPermissionException
            (Json_deserializers
             .insufficient_dependency_service_access_permission_exception_of_yojson tree path)
      | _, "InvalidEventSelectorsException" ->
          `InvalidEventSelectorsException
            (Json_deserializers.invalid_event_selectors_exception_of_yojson tree path)
      | _, "InvalidKmsKeyIdException" ->
          `InvalidKmsKeyIdException
            (Json_deserializers.invalid_kms_key_id_exception_of_yojson tree path)
      | _, "KmsException" -> `KmsException (Json_deserializers.kms_exception_of_yojson tree path)
      | _, "KmsKeyNotFoundException" ->
          `KmsKeyNotFoundException
            (Json_deserializers.kms_key_not_found_exception_of_yojson tree path)
      | _, "OrganizationNotInAllFeaturesModeException" ->
          `OrganizationNotInAllFeaturesModeException
            (Json_deserializers.organization_not_in_all_features_mode_exception_of_yojson tree path)
      | _, "OrganizationsNotInUseException" ->
          `OrganizationsNotInUseException
            (Json_deserializers.organizations_not_in_use_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "CloudTrailInvalidClientTokenIdException" ->
          `CloudTrailInvalidClientTokenIdException
            (Json_deserializers.cloud_trail_invalid_client_token_id_exception_of_yojson tree path)
      | _, "CloudWatchLogsDeliveryUnavailableException" ->
          `CloudWatchLogsDeliveryUnavailableException
            (Json_deserializers.cloud_watch_logs_delivery_unavailable_exception_of_yojson tree path)
      | _, "InsufficientS3BucketPolicyException" ->
          `InsufficientS3BucketPolicyException
            (Json_deserializers.insufficient_s3_bucket_policy_exception_of_yojson tree path)
      | _, "InsufficientSnsTopicPolicyException" ->
          `InsufficientSnsTopicPolicyException
            (Json_deserializers.insufficient_sns_topic_policy_exception_of_yojson tree path)
      | _, "InvalidCloudWatchLogsLogGroupArnException" ->
          `InvalidCloudWatchLogsLogGroupArnException
            (Json_deserializers.invalid_cloud_watch_logs_log_group_arn_exception_of_yojson tree path)
      | _, "InvalidCloudWatchLogsRoleArnException" ->
          `InvalidCloudWatchLogsRoleArnException
            (Json_deserializers.invalid_cloud_watch_logs_role_arn_exception_of_yojson tree path)
      | _, "InvalidParameterCombinationException" ->
          `InvalidParameterCombinationException
            (Json_deserializers.invalid_parameter_combination_exception_of_yojson tree path)
      | _, "InvalidS3BucketNameException" ->
          `InvalidS3BucketNameException
            (Json_deserializers.invalid_s3_bucket_name_exception_of_yojson tree path)
      | _, "InvalidS3PrefixException" ->
          `InvalidS3PrefixException
            (Json_deserializers.invalid_s3_prefix_exception_of_yojson tree path)
      | _, "InvalidSnsTopicNameException" ->
          `InvalidSnsTopicNameException
            (Json_deserializers.invalid_sns_topic_name_exception_of_yojson tree path)
      | _, "KmsKeyDisabledException" ->
          `KmsKeyDisabledException
            (Json_deserializers.kms_key_disabled_exception_of_yojson tree path)
      | _, "MaximumNumberOfTrailsExceededException" ->
          `MaximumNumberOfTrailsExceededException
            (Json_deserializers.maximum_number_of_trails_exceeded_exception_of_yojson tree path)
      | _, "S3BucketDoesNotExistException" ->
          `S3BucketDoesNotExistException
            (Json_deserializers.s3_bucket_does_not_exist_exception_of_yojson tree path)
      | _, "TrailAlreadyExistsException" ->
          `TrailAlreadyExistsException
            (Json_deserializers.trail_already_exists_exception_of_yojson tree path)
      | _, "TrailNotProvidedException" ->
          `TrailNotProvidedException
            (Json_deserializers.trail_not_provided_exception_of_yojson tree path)
      | _, "ChannelExistsForEDSException" ->
          `ChannelExistsForEDSException
            (Json_deserializers.channel_exists_for_eds_exception_of_yojson tree path)
      | _, "EventDataStoreFederationEnabledException" ->
          `EventDataStoreFederationEnabledException
            (Json_deserializers.event_data_store_federation_enabled_exception_of_yojson tree path)
      | _, "EventDataStoreHasOngoingImportException" ->
          `EventDataStoreHasOngoingImportException
            (Json_deserializers.event_data_store_has_ongoing_import_exception_of_yojson tree path)
      | _, "EventDataStoreTerminationProtectedException" ->
          `EventDataStoreTerminationProtectedException
            (Json_deserializers.event_data_store_termination_protected_exception_of_yojson tree path)
      | _, "ResourceARNNotValidException" ->
          `ResourceARNNotValidException
            (Json_deserializers.resource_arn_not_valid_exception_of_yojson tree path)
      | _, "ResourcePolicyNotFoundException" ->
          `ResourcePolicyNotFoundException
            (Json_deserializers.resource_policy_not_found_exception_of_yojson tree path)
      | _, "InvalidHomeRegionException" ->
          `InvalidHomeRegionException
            (Json_deserializers.invalid_home_region_exception_of_yojson tree path)
      | _, "TrailNotFoundException" ->
          `TrailNotFoundException (Json_deserializers.trail_not_found_exception_of_yojson tree path)
      | _, "AccountNotFoundException" ->
          `AccountNotFoundException
            (Json_deserializers.account_not_found_exception_of_yojson tree path)
      | _, "AccountNotRegisteredException" ->
          `AccountNotRegisteredException
            (Json_deserializers.account_not_registered_exception_of_yojson tree path)
      | _, "NotOrganizationManagementAccountException" ->
          `NotOrganizationManagementAccountException
            (Json_deserializers.not_organization_management_account_exception_of_yojson tree path)
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "GenerateResponseException" ->
          `GenerateResponseException
            (Json_deserializers.generate_response_exception_of_yojson tree path)
      | _, "InvalidEventDataStoreStatusException" ->
          `InvalidEventDataStoreStatusException
            (Json_deserializers.invalid_event_data_store_status_exception_of_yojson tree path)
      | _, "ImportNotFoundException" ->
          `ImportNotFoundException
            (Json_deserializers.import_not_found_exception_of_yojson tree path)
      | _, "InsightNotEnabledException" ->
          `InsightNotEnabledException
            (Json_deserializers.insight_not_enabled_exception_of_yojson tree path)
      | _, "InvalidMaxResultsException" ->
          `InvalidMaxResultsException
            (Json_deserializers.invalid_max_results_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "InvalidTimeRangeException" ->
          `InvalidTimeRangeException
            (Json_deserializers.invalid_time_range_exception_of_yojson tree path)
      | _, "InvalidTokenException" ->
          `InvalidTokenException (Json_deserializers.invalid_token_exception_of_yojson tree path)
      | _, "InvalidDateRangeException" ->
          `InvalidDateRangeException
            (Json_deserializers.invalid_date_range_exception_of_yojson tree path)
      | _, "InvalidQueryStatusException" ->
          `InvalidQueryStatusException
            (Json_deserializers.invalid_query_status_exception_of_yojson tree path)
      | _, "InvalidEventCategoryException" ->
          `InvalidEventCategoryException
            (Json_deserializers.invalid_event_category_exception_of_yojson tree path)
      | _, "InvalidLookupAttributesException" ->
          `InvalidLookupAttributesException
            (Json_deserializers.invalid_lookup_attributes_exception_of_yojson tree path)
      | _, "InsufficientIAMAccessPermissionException" ->
          `InsufficientIAMAccessPermissionException
            (Json_deserializers.insufficient_iam_access_permission_exception_of_yojson tree path)
      | _, "InvalidInsightSelectorsException" ->
          `InvalidInsightSelectorsException
            (Json_deserializers.invalid_insight_selectors_exception_of_yojson tree path)
      | _, "ResourcePolicyNotValidException" ->
          `ResourcePolicyNotValidException
            (Json_deserializers.resource_policy_not_valid_exception_of_yojson tree path)
      | _, "AccountRegisteredException" ->
          `AccountRegisteredException
            (Json_deserializers.account_registered_exception_of_yojson tree path)
      | _, "CannotDelegateManagementAccountException" ->
          `CannotDelegateManagementAccountException
            (Json_deserializers.cannot_delegate_management_account_exception_of_yojson tree path)
      | _, "DelegatedAdminAccountLimitExceededException" ->
          `DelegatedAdminAccountLimitExceededException
            (Json_deserializers.delegated_admin_account_limit_exceeded_exception_of_yojson tree path)
      | _, "AccountHasOngoingImportException" ->
          `AccountHasOngoingImportException
            (Json_deserializers.account_has_ongoing_import_exception_of_yojson tree path)
      | _, "InvalidImportSourceException" ->
          `InvalidImportSourceException
            (Json_deserializers.invalid_import_source_exception_of_yojson tree path)
      | _, "MaxConcurrentQueriesException" ->
          `MaxConcurrentQueriesException
            (Json_deserializers.max_concurrent_queries_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)
end

module AddTags = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ChannelARNInvalidException of channel_arn_invalid_exception
    | `ChannelNotFoundException of channel_not_found_exception
    | `CloudTrailARNInvalidException of cloud_trail_arn_invalid_exception
    | `ConflictException of conflict_exception
    | `EventDataStoreARNInvalidException of event_data_store_arn_invalid_exception
    | `EventDataStoreNotFoundException of event_data_store_not_found_exception
    | `InactiveEventDataStoreException of inactive_event_data_store_exception
    | `InvalidTagParameterException of invalid_tag_parameter_exception
    | `InvalidTrailNameException of invalid_trail_name_exception
    | `NoManagementAccountSLRExistsException of no_management_account_slr_exists_exception
    | `NotOrganizationMasterAccountException of not_organization_master_account_exception
    | `OperationNotPermittedException of operation_not_permitted_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ResourceTypeNotSupportedException of resource_type_not_supported_exception
    | `TagsLimitExceededException of tags_limit_exceeded_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : add_tags_request) -> [])
      ~input_serializer:(fun (request : add_tags_request) ->
        Json_serializers.add_tags_request_to_yojson request)
      ~shape_name:"CloudTrail_20131101.AddTags" ~service
      ~output_deserializer:Json_deserializers.add_tags_response_of_yojson ~error_deserializer

  let request context (request : add_tags_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : add_tags_request) =
    Smaws_Lib.Direct.call context operation request
end

module CancelQuery = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `EventDataStoreARNInvalidException of event_data_store_arn_invalid_exception
    | `EventDataStoreNotFoundException of event_data_store_not_found_exception
    | `InactiveEventDataStoreException of inactive_event_data_store_exception
    | `InactiveQueryException of inactive_query_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NoManagementAccountSLRExistsException of no_management_account_slr_exists_exception
    | `OperationNotPermittedException of operation_not_permitted_exception
    | `QueryIdNotFoundException of query_id_not_found_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : cancel_query_request) -> [])
      ~input_serializer:(fun (request : cancel_query_request) ->
        Json_serializers.cancel_query_request_to_yojson request)
      ~shape_name:"CloudTrail_20131101.CancelQuery" ~service
      ~output_deserializer:Json_deserializers.cancel_query_response_of_yojson ~error_deserializer

  let request context (request : cancel_query_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : cancel_query_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateChannel = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ChannelAlreadyExistsException of channel_already_exists_exception
    | `ChannelMaxLimitExceededException of channel_max_limit_exceeded_exception
    | `EventDataStoreARNInvalidException of event_data_store_arn_invalid_exception
    | `EventDataStoreNotFoundException of event_data_store_not_found_exception
    | `InactiveEventDataStoreException of inactive_event_data_store_exception
    | `InvalidEventDataStoreCategoryException of invalid_event_data_store_category_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidSourceException of invalid_source_exception
    | `InvalidTagParameterException of invalid_tag_parameter_exception
    | `OperationNotPermittedException of operation_not_permitted_exception
    | `TagsLimitExceededException of tags_limit_exceeded_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_channel_request) -> [])
      ~input_serializer:(fun (request : create_channel_request) ->
        Json_serializers.create_channel_request_to_yojson request)
      ~shape_name:"CloudTrail_20131101.CreateChannel" ~service
      ~output_deserializer:Json_deserializers.create_channel_response_of_yojson ~error_deserializer

  let request context (request : create_channel_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_channel_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateDashboard = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `EventDataStoreNotFoundException of event_data_store_not_found_exception
    | `InactiveEventDataStoreException of inactive_event_data_store_exception
    | `InsufficientEncryptionPolicyException of insufficient_encryption_policy_exception
    | `InvalidQueryStatementException of invalid_query_statement_exception
    | `InvalidTagParameterException of invalid_tag_parameter_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_dashboard_request) -> [])
      ~input_serializer:(fun (request : create_dashboard_request) ->
        Json_serializers.create_dashboard_request_to_yojson request)
      ~shape_name:"CloudTrail_20131101.CreateDashboard" ~service
      ~output_deserializer:Json_deserializers.create_dashboard_response_of_yojson
      ~error_deserializer

  let request context (request : create_dashboard_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_dashboard_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateEventDataStore = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `CloudTrailAccessNotEnabledException of cloud_trail_access_not_enabled_exception
    | `ConflictException of conflict_exception
    | `EventDataStoreAlreadyExistsException of event_data_store_already_exists_exception
    | `EventDataStoreMaxLimitExceededException of event_data_store_max_limit_exceeded_exception
    | `InsufficientDependencyServiceAccessPermissionException of
      insufficient_dependency_service_access_permission_exception
    | `InsufficientEncryptionPolicyException of insufficient_encryption_policy_exception
    | `InvalidEventSelectorsException of invalid_event_selectors_exception
    | `InvalidKmsKeyIdException of invalid_kms_key_id_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidTagParameterException of invalid_tag_parameter_exception
    | `KmsException of kms_exception
    | `KmsKeyNotFoundException of kms_key_not_found_exception
    | `NoManagementAccountSLRExistsException of no_management_account_slr_exists_exception
    | `NotOrganizationMasterAccountException of not_organization_master_account_exception
    | `OperationNotPermittedException of operation_not_permitted_exception
    | `OrganizationNotInAllFeaturesModeException of organization_not_in_all_features_mode_exception
    | `OrganizationsNotInUseException of organizations_not_in_use_exception
    | `ThrottlingException of throttling_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_event_data_store_request) -> [])
      ~input_serializer:(fun (request : create_event_data_store_request) ->
        Json_serializers.create_event_data_store_request_to_yojson request)
      ~shape_name:"CloudTrail_20131101.CreateEventDataStore" ~service
      ~output_deserializer:Json_deserializers.create_event_data_store_response_of_yojson
      ~error_deserializer

  let request context (request : create_event_data_store_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_event_data_store_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateTrail = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `CloudTrailAccessNotEnabledException of cloud_trail_access_not_enabled_exception
    | `CloudTrailInvalidClientTokenIdException of cloud_trail_invalid_client_token_id_exception
    | `CloudWatchLogsDeliveryUnavailableException of cloud_watch_logs_delivery_unavailable_exception
    | `ConflictException of conflict_exception
    | `InsufficientDependencyServiceAccessPermissionException of
      insufficient_dependency_service_access_permission_exception
    | `InsufficientEncryptionPolicyException of insufficient_encryption_policy_exception
    | `InsufficientS3BucketPolicyException of insufficient_s3_bucket_policy_exception
    | `InsufficientSnsTopicPolicyException of insufficient_sns_topic_policy_exception
    | `InvalidCloudWatchLogsLogGroupArnException of invalid_cloud_watch_logs_log_group_arn_exception
    | `InvalidCloudWatchLogsRoleArnException of invalid_cloud_watch_logs_role_arn_exception
    | `InvalidKmsKeyIdException of invalid_kms_key_id_exception
    | `InvalidParameterCombinationException of invalid_parameter_combination_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidS3BucketNameException of invalid_s3_bucket_name_exception
    | `InvalidS3PrefixException of invalid_s3_prefix_exception
    | `InvalidSnsTopicNameException of invalid_sns_topic_name_exception
    | `InvalidTagParameterException of invalid_tag_parameter_exception
    | `InvalidTrailNameException of invalid_trail_name_exception
    | `KmsException of kms_exception
    | `KmsKeyDisabledException of kms_key_disabled_exception
    | `KmsKeyNotFoundException of kms_key_not_found_exception
    | `MaximumNumberOfTrailsExceededException of maximum_number_of_trails_exceeded_exception
    | `NoManagementAccountSLRExistsException of no_management_account_slr_exists_exception
    | `NotOrganizationMasterAccountException of not_organization_master_account_exception
    | `OperationNotPermittedException of operation_not_permitted_exception
    | `OrganizationNotInAllFeaturesModeException of organization_not_in_all_features_mode_exception
    | `OrganizationsNotInUseException of organizations_not_in_use_exception
    | `S3BucketDoesNotExistException of s3_bucket_does_not_exist_exception
    | `TagsLimitExceededException of tags_limit_exceeded_exception
    | `ThrottlingException of throttling_exception
    | `TrailAlreadyExistsException of trail_already_exists_exception
    | `TrailNotProvidedException of trail_not_provided_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_trail_request) -> [])
      ~input_serializer:(fun (request : create_trail_request) ->
        Json_serializers.create_trail_request_to_yojson request)
      ~shape_name:"CloudTrail_20131101.CreateTrail" ~service
      ~output_deserializer:Json_deserializers.create_trail_response_of_yojson ~error_deserializer

  let request context (request : create_trail_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_trail_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteChannel = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ChannelARNInvalidException of channel_arn_invalid_exception
    | `ChannelNotFoundException of channel_not_found_exception
    | `OperationNotPermittedException of operation_not_permitted_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_channel_request) -> [])
      ~input_serializer:(fun (request : delete_channel_request) ->
        Json_serializers.delete_channel_request_to_yojson request)
      ~shape_name:"CloudTrail_20131101.DeleteChannel" ~service
      ~output_deserializer:Json_deserializers.delete_channel_response_of_yojson ~error_deserializer

  let request context (request : delete_channel_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_channel_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteDashboard = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_dashboard_request) -> [])
      ~input_serializer:(fun (request : delete_dashboard_request) ->
        Json_serializers.delete_dashboard_request_to_yojson request)
      ~shape_name:"CloudTrail_20131101.DeleteDashboard" ~service
      ~output_deserializer:Json_deserializers.delete_dashboard_response_of_yojson
      ~error_deserializer

  let request context (request : delete_dashboard_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_dashboard_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteEventDataStore = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ChannelExistsForEDSException of channel_exists_for_eds_exception
    | `ConflictException of conflict_exception
    | `EventDataStoreARNInvalidException of event_data_store_arn_invalid_exception
    | `EventDataStoreFederationEnabledException of event_data_store_federation_enabled_exception
    | `EventDataStoreHasOngoingImportException of event_data_store_has_ongoing_import_exception
    | `EventDataStoreNotFoundException of event_data_store_not_found_exception
    | `EventDataStoreTerminationProtectedException of
      event_data_store_termination_protected_exception
    | `InactiveEventDataStoreException of inactive_event_data_store_exception
    | `InsufficientDependencyServiceAccessPermissionException of
      insufficient_dependency_service_access_permission_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NoManagementAccountSLRExistsException of no_management_account_slr_exists_exception
    | `NotOrganizationMasterAccountException of not_organization_master_account_exception
    | `OperationNotPermittedException of operation_not_permitted_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_event_data_store_request) -> [])
      ~input_serializer:(fun (request : delete_event_data_store_request) ->
        Json_serializers.delete_event_data_store_request_to_yojson request)
      ~shape_name:"CloudTrail_20131101.DeleteEventDataStore" ~service
      ~output_deserializer:Json_deserializers.delete_event_data_store_response_of_yojson
      ~error_deserializer

  let request context (request : delete_event_data_store_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_event_data_store_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteResourcePolicy = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `OperationNotPermittedException of operation_not_permitted_exception
    | `ResourceARNNotValidException of resource_arn_not_valid_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ResourcePolicyNotFoundException of resource_policy_not_found_exception
    | `ResourceTypeNotSupportedException of resource_type_not_supported_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_resource_policy_request) -> [])
      ~input_serializer:(fun (request : delete_resource_policy_request) ->
        Json_serializers.delete_resource_policy_request_to_yojson request)
      ~shape_name:"CloudTrail_20131101.DeleteResourcePolicy" ~service
      ~output_deserializer:Json_deserializers.delete_resource_policy_response_of_yojson
      ~error_deserializer

  let request context (request : delete_resource_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_resource_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteTrail = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `CloudTrailARNInvalidException of cloud_trail_arn_invalid_exception
    | `ConflictException of conflict_exception
    | `InsufficientDependencyServiceAccessPermissionException of
      insufficient_dependency_service_access_permission_exception
    | `InvalidHomeRegionException of invalid_home_region_exception
    | `InvalidTrailNameException of invalid_trail_name_exception
    | `NoManagementAccountSLRExistsException of no_management_account_slr_exists_exception
    | `NotOrganizationMasterAccountException of not_organization_master_account_exception
    | `OperationNotPermittedException of operation_not_permitted_exception
    | `ThrottlingException of throttling_exception
    | `TrailNotFoundException of trail_not_found_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_trail_request) -> [])
      ~input_serializer:(fun (request : delete_trail_request) ->
        Json_serializers.delete_trail_request_to_yojson request)
      ~shape_name:"CloudTrail_20131101.DeleteTrail" ~service
      ~output_deserializer:Json_deserializers.delete_trail_response_of_yojson ~error_deserializer

  let request context (request : delete_trail_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_trail_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeregisterOrganizationDelegatedAdmin = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccountNotFoundException of account_not_found_exception
    | `AccountNotRegisteredException of account_not_registered_exception
    | `CloudTrailAccessNotEnabledException of cloud_trail_access_not_enabled_exception
    | `ConflictException of conflict_exception
    | `InsufficientDependencyServiceAccessPermissionException of
      insufficient_dependency_service_access_permission_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotOrganizationManagementAccountException of not_organization_management_account_exception
    | `OperationNotPermittedException of operation_not_permitted_exception
    | `OrganizationNotInAllFeaturesModeException of organization_not_in_all_features_mode_exception
    | `OrganizationsNotInUseException of organizations_not_in_use_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : deregister_organization_delegated_admin_request) -> [])
      ~input_serializer:(fun (request : deregister_organization_delegated_admin_request) ->
        Json_serializers.deregister_organization_delegated_admin_request_to_yojson request)
      ~shape_name:"CloudTrail_20131101.DeregisterOrganizationDelegatedAdmin" ~service
      ~output_deserializer:
        Json_deserializers.deregister_organization_delegated_admin_response_of_yojson
      ~error_deserializer

  let request context (request : deregister_organization_delegated_admin_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : deregister_organization_delegated_admin_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeQuery = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `EventDataStoreARNInvalidException of event_data_store_arn_invalid_exception
    | `EventDataStoreNotFoundException of event_data_store_not_found_exception
    | `InactiveEventDataStoreException of inactive_event_data_store_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NoManagementAccountSLRExistsException of no_management_account_slr_exists_exception
    | `OperationNotPermittedException of operation_not_permitted_exception
    | `QueryIdNotFoundException of query_id_not_found_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_query_request) -> [])
      ~input_serializer:(fun (request : describe_query_request) ->
        Json_serializers.describe_query_request_to_yojson request)
      ~shape_name:"CloudTrail_20131101.DescribeQuery" ~service
      ~output_deserializer:Json_deserializers.describe_query_response_of_yojson ~error_deserializer

  let request context (request : describe_query_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_query_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeTrails = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `CloudTrailARNInvalidException of cloud_trail_arn_invalid_exception
    | `InvalidTrailNameException of invalid_trail_name_exception
    | `NoManagementAccountSLRExistsException of no_management_account_slr_exists_exception
    | `OperationNotPermittedException of operation_not_permitted_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_trails_request) -> [])
      ~input_serializer:(fun (request : describe_trails_request) ->
        Json_serializers.describe_trails_request_to_yojson request)
      ~shape_name:"CloudTrail_20131101.DescribeTrails" ~service
      ~output_deserializer:Json_deserializers.describe_trails_response_of_yojson ~error_deserializer

  let request context (request : describe_trails_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_trails_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisableFederation = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `CloudTrailAccessNotEnabledException of cloud_trail_access_not_enabled_exception
    | `ConcurrentModificationException of concurrent_modification_exception
    | `EventDataStoreARNInvalidException of event_data_store_arn_invalid_exception
    | `EventDataStoreNotFoundException of event_data_store_not_found_exception
    | `InactiveEventDataStoreException of inactive_event_data_store_exception
    | `InsufficientDependencyServiceAccessPermissionException of
      insufficient_dependency_service_access_permission_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NoManagementAccountSLRExistsException of no_management_account_slr_exists_exception
    | `NotOrganizationMasterAccountException of not_organization_master_account_exception
    | `OperationNotPermittedException of operation_not_permitted_exception
    | `OrganizationNotInAllFeaturesModeException of organization_not_in_all_features_mode_exception
    | `OrganizationsNotInUseException of organizations_not_in_use_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : disable_federation_request) -> [])
      ~input_serializer:(fun (request : disable_federation_request) ->
        Json_serializers.disable_federation_request_to_yojson request)
      ~shape_name:"CloudTrail_20131101.DisableFederation" ~service
      ~output_deserializer:Json_deserializers.disable_federation_response_of_yojson
      ~error_deserializer

  let request context (request : disable_federation_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disable_federation_request) =
    Smaws_Lib.Direct.call context operation request
end

module EnableFederation = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `CloudTrailAccessNotEnabledException of cloud_trail_access_not_enabled_exception
    | `ConcurrentModificationException of concurrent_modification_exception
    | `EventDataStoreARNInvalidException of event_data_store_arn_invalid_exception
    | `EventDataStoreFederationEnabledException of event_data_store_federation_enabled_exception
    | `EventDataStoreNotFoundException of event_data_store_not_found_exception
    | `InactiveEventDataStoreException of inactive_event_data_store_exception
    | `InsufficientDependencyServiceAccessPermissionException of
      insufficient_dependency_service_access_permission_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NoManagementAccountSLRExistsException of no_management_account_slr_exists_exception
    | `NotOrganizationMasterAccountException of not_organization_master_account_exception
    | `OperationNotPermittedException of operation_not_permitted_exception
    | `OrganizationNotInAllFeaturesModeException of organization_not_in_all_features_mode_exception
    | `OrganizationsNotInUseException of organizations_not_in_use_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : enable_federation_request) -> [])
      ~input_serializer:(fun (request : enable_federation_request) ->
        Json_serializers.enable_federation_request_to_yojson request)
      ~shape_name:"CloudTrail_20131101.EnableFederation" ~service
      ~output_deserializer:Json_deserializers.enable_federation_response_of_yojson
      ~error_deserializer

  let request context (request : enable_federation_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : enable_federation_request) =
    Smaws_Lib.Direct.call context operation request
end

module GenerateQuery = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `EventDataStoreARNInvalidException of event_data_store_arn_invalid_exception
    | `EventDataStoreNotFoundException of event_data_store_not_found_exception
    | `GenerateResponseException of generate_response_exception
    | `InactiveEventDataStoreException of inactive_event_data_store_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NoManagementAccountSLRExistsException of no_management_account_slr_exists_exception
    | `OperationNotPermittedException of operation_not_permitted_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : generate_query_request) -> [])
      ~input_serializer:(fun (request : generate_query_request) ->
        Json_serializers.generate_query_request_to_yojson request)
      ~shape_name:"CloudTrail_20131101.GenerateQuery" ~service
      ~output_deserializer:Json_deserializers.generate_query_response_of_yojson ~error_deserializer

  let request context (request : generate_query_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : generate_query_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetChannel = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ChannelARNInvalidException of channel_arn_invalid_exception
    | `ChannelNotFoundException of channel_not_found_exception
    | `OperationNotPermittedException of operation_not_permitted_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_channel_request) -> [])
      ~input_serializer:(fun (request : get_channel_request) ->
        Json_serializers.get_channel_request_to_yojson request)
      ~shape_name:"CloudTrail_20131101.GetChannel" ~service
      ~output_deserializer:Json_deserializers.get_channel_response_of_yojson ~error_deserializer

  let request context (request : get_channel_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_channel_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetDashboard = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceNotFoundException of resource_not_found_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_dashboard_request) -> [])
      ~input_serializer:(fun (request : get_dashboard_request) ->
        Json_serializers.get_dashboard_request_to_yojson request)
      ~shape_name:"CloudTrail_20131101.GetDashboard" ~service
      ~output_deserializer:Json_deserializers.get_dashboard_response_of_yojson ~error_deserializer

  let request context (request : get_dashboard_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_dashboard_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetEventConfiguration = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `CloudTrailARNInvalidException of cloud_trail_arn_invalid_exception
    | `EventDataStoreARNInvalidException of event_data_store_arn_invalid_exception
    | `EventDataStoreNotFoundException of event_data_store_not_found_exception
    | `InvalidEventDataStoreCategoryException of invalid_event_data_store_category_exception
    | `InvalidEventDataStoreStatusException of invalid_event_data_store_status_exception
    | `InvalidParameterCombinationException of invalid_parameter_combination_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidTrailNameException of invalid_trail_name_exception
    | `NoManagementAccountSLRExistsException of no_management_account_slr_exists_exception
    | `OperationNotPermittedException of operation_not_permitted_exception
    | `TrailNotFoundException of trail_not_found_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_event_configuration_request) -> [])
      ~input_serializer:(fun (request : get_event_configuration_request) ->
        Json_serializers.get_event_configuration_request_to_yojson request)
      ~shape_name:"CloudTrail_20131101.GetEventConfiguration" ~service
      ~output_deserializer:Json_deserializers.get_event_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : get_event_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_event_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetEventDataStore = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `EventDataStoreARNInvalidException of event_data_store_arn_invalid_exception
    | `EventDataStoreNotFoundException of event_data_store_not_found_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NoManagementAccountSLRExistsException of no_management_account_slr_exists_exception
    | `OperationNotPermittedException of operation_not_permitted_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_event_data_store_request) -> [])
      ~input_serializer:(fun (request : get_event_data_store_request) ->
        Json_serializers.get_event_data_store_request_to_yojson request)
      ~shape_name:"CloudTrail_20131101.GetEventDataStore" ~service
      ~output_deserializer:Json_deserializers.get_event_data_store_response_of_yojson
      ~error_deserializer

  let request context (request : get_event_data_store_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_event_data_store_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetEventSelectors = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `CloudTrailARNInvalidException of cloud_trail_arn_invalid_exception
    | `InvalidTrailNameException of invalid_trail_name_exception
    | `NoManagementAccountSLRExistsException of no_management_account_slr_exists_exception
    | `OperationNotPermittedException of operation_not_permitted_exception
    | `TrailNotFoundException of trail_not_found_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_event_selectors_request) -> [])
      ~input_serializer:(fun (request : get_event_selectors_request) ->
        Json_serializers.get_event_selectors_request_to_yojson request)
      ~shape_name:"CloudTrail_20131101.GetEventSelectors" ~service
      ~output_deserializer:Json_deserializers.get_event_selectors_response_of_yojson
      ~error_deserializer

  let request context (request : get_event_selectors_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_event_selectors_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetImport = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ImportNotFoundException of import_not_found_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `OperationNotPermittedException of operation_not_permitted_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_import_request) -> [])
      ~input_serializer:(fun (request : get_import_request) ->
        Json_serializers.get_import_request_to_yojson request)
      ~shape_name:"CloudTrail_20131101.GetImport" ~service
      ~output_deserializer:Json_deserializers.get_import_response_of_yojson ~error_deserializer

  let request context (request : get_import_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_import_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetInsightSelectors = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `CloudTrailARNInvalidException of cloud_trail_arn_invalid_exception
    | `InsightNotEnabledException of insight_not_enabled_exception
    | `InvalidParameterCombinationException of invalid_parameter_combination_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidTrailNameException of invalid_trail_name_exception
    | `NoManagementAccountSLRExistsException of no_management_account_slr_exists_exception
    | `OperationNotPermittedException of operation_not_permitted_exception
    | `ThrottlingException of throttling_exception
    | `TrailNotFoundException of trail_not_found_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_insight_selectors_request) -> [])
      ~input_serializer:(fun (request : get_insight_selectors_request) ->
        Json_serializers.get_insight_selectors_request_to_yojson request)
      ~shape_name:"CloudTrail_20131101.GetInsightSelectors" ~service
      ~output_deserializer:Json_deserializers.get_insight_selectors_response_of_yojson
      ~error_deserializer

  let request context (request : get_insight_selectors_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_insight_selectors_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetQueryResults = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `EventDataStoreARNInvalidException of event_data_store_arn_invalid_exception
    | `EventDataStoreNotFoundException of event_data_store_not_found_exception
    | `InactiveEventDataStoreException of inactive_event_data_store_exception
    | `InsufficientEncryptionPolicyException of insufficient_encryption_policy_exception
    | `InvalidMaxResultsException of invalid_max_results_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NoManagementAccountSLRExistsException of no_management_account_slr_exists_exception
    | `OperationNotPermittedException of operation_not_permitted_exception
    | `QueryIdNotFoundException of query_id_not_found_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_query_results_request) -> [])
      ~input_serializer:(fun (request : get_query_results_request) ->
        Json_serializers.get_query_results_request_to_yojson request)
      ~shape_name:"CloudTrail_20131101.GetQueryResults" ~service
      ~output_deserializer:Json_deserializers.get_query_results_response_of_yojson
      ~error_deserializer

  let request context (request : get_query_results_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_query_results_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_query_results_request) (output : get_query_results_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_query_results_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module GetResourcePolicy = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `OperationNotPermittedException of operation_not_permitted_exception
    | `ResourceARNNotValidException of resource_arn_not_valid_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ResourcePolicyNotFoundException of resource_policy_not_found_exception
    | `ResourceTypeNotSupportedException of resource_type_not_supported_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_resource_policy_request) -> [])
      ~input_serializer:(fun (request : get_resource_policy_request) ->
        Json_serializers.get_resource_policy_request_to_yojson request)
      ~shape_name:"CloudTrail_20131101.GetResourcePolicy" ~service
      ~output_deserializer:Json_deserializers.get_resource_policy_response_of_yojson
      ~error_deserializer

  let request context (request : get_resource_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_resource_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetTrail = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `CloudTrailARNInvalidException of cloud_trail_arn_invalid_exception
    | `InvalidTrailNameException of invalid_trail_name_exception
    | `OperationNotPermittedException of operation_not_permitted_exception
    | `TrailNotFoundException of trail_not_found_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_trail_request) -> [])
      ~input_serializer:(fun (request : get_trail_request) ->
        Json_serializers.get_trail_request_to_yojson request)
      ~shape_name:"CloudTrail_20131101.GetTrail" ~service
      ~output_deserializer:Json_deserializers.get_trail_response_of_yojson ~error_deserializer

  let request context (request : get_trail_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_trail_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetTrailStatus = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `CloudTrailARNInvalidException of cloud_trail_arn_invalid_exception
    | `InvalidTrailNameException of invalid_trail_name_exception
    | `OperationNotPermittedException of operation_not_permitted_exception
    | `TrailNotFoundException of trail_not_found_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_trail_status_request) -> [])
      ~input_serializer:(fun (request : get_trail_status_request) ->
        Json_serializers.get_trail_status_request_to_yojson request)
      ~shape_name:"CloudTrail_20131101.GetTrailStatus" ~service
      ~output_deserializer:Json_deserializers.get_trail_status_response_of_yojson
      ~error_deserializer

  let request context (request : get_trail_status_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_trail_status_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListChannels = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidNextTokenException of invalid_next_token_exception
    | `OperationNotPermittedException of operation_not_permitted_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_channels_request) -> [])
      ~input_serializer:(fun (request : list_channels_request) ->
        Json_serializers.list_channels_request_to_yojson request)
      ~shape_name:"CloudTrail_20131101.ListChannels" ~service
      ~output_deserializer:Json_deserializers.list_channels_response_of_yojson ~error_deserializer

  let request context (request : list_channels_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_channels_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_channels_request) (output : list_channels_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_channels_request) = Smaws_Lib.Direct.pages context paginator input
end

module ListDashboards = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_dashboards_request) -> [])
      ~input_serializer:(fun (request : list_dashboards_request) ->
        Json_serializers.list_dashboards_request_to_yojson request)
      ~shape_name:"CloudTrail_20131101.ListDashboards" ~service
      ~output_deserializer:Json_deserializers.list_dashboards_response_of_yojson ~error_deserializer

  let request context (request : list_dashboards_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_dashboards_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListEventDataStores = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidMaxResultsException of invalid_max_results_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `NoManagementAccountSLRExistsException of no_management_account_slr_exists_exception
    | `OperationNotPermittedException of operation_not_permitted_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_event_data_stores_request) -> [])
      ~input_serializer:(fun (request : list_event_data_stores_request) ->
        Json_serializers.list_event_data_stores_request_to_yojson request)
      ~shape_name:"CloudTrail_20131101.ListEventDataStores" ~service
      ~output_deserializer:Json_deserializers.list_event_data_stores_response_of_yojson
      ~error_deserializer

  let request context (request : list_event_data_stores_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_event_data_stores_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_event_data_stores_request) (output : list_event_data_stores_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_event_data_stores_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListImportFailures = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidNextTokenException of invalid_next_token_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `OperationNotPermittedException of operation_not_permitted_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_import_failures_request) -> [])
      ~input_serializer:(fun (request : list_import_failures_request) ->
        Json_serializers.list_import_failures_request_to_yojson request)
      ~shape_name:"CloudTrail_20131101.ListImportFailures" ~service
      ~output_deserializer:Json_deserializers.list_import_failures_response_of_yojson
      ~error_deserializer

  let request context (request : list_import_failures_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_import_failures_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_import_failures_request) (output : list_import_failures_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_import_failures_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_import_failures_response) =
    match output.failures with Some items -> items | None -> []
end

module ListImports = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `EventDataStoreARNInvalidException of event_data_store_arn_invalid_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `OperationNotPermittedException of operation_not_permitted_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_imports_request) -> [])
      ~input_serializer:(fun (request : list_imports_request) ->
        Json_serializers.list_imports_request_to_yojson request)
      ~shape_name:"CloudTrail_20131101.ListImports" ~service
      ~output_deserializer:Json_deserializers.list_imports_response_of_yojson ~error_deserializer

  let request context (request : list_imports_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_imports_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_imports_request) (output : list_imports_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_imports_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_imports_response) =
    match output.imports with Some items -> items | None -> []
end

module ListInsightsData = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidParameterException of invalid_parameter_exception
    | `OperationNotPermittedException of operation_not_permitted_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_insights_data_request) -> [])
      ~input_serializer:(fun (request : list_insights_data_request) ->
        Json_serializers.list_insights_data_request_to_yojson request)
      ~shape_name:"CloudTrail_20131101.ListInsightsData" ~service
      ~output_deserializer:Json_deserializers.list_insights_data_response_of_yojson
      ~error_deserializer

  let request context (request : list_insights_data_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_insights_data_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_insights_data_request) (output : list_insights_data_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_insights_data_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_insights_data_response) =
    match output.events with Some items -> items | None -> []
end

module ListInsightsMetricData = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidTrailNameException of invalid_trail_name_exception
    | `OperationNotPermittedException of operation_not_permitted_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_insights_metric_data_request) -> [])
      ~input_serializer:(fun (request : list_insights_metric_data_request) ->
        Json_serializers.list_insights_metric_data_request_to_yojson request)
      ~shape_name:"CloudTrail_20131101.ListInsightsMetricData" ~service
      ~output_deserializer:Json_deserializers.list_insights_metric_data_response_of_yojson
      ~error_deserializer

  let request context (request : list_insights_metric_data_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_insights_metric_data_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_insights_metric_data_request)
          (output : list_insights_metric_data_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_insights_metric_data_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListPublicKeys = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidTimeRangeException of invalid_time_range_exception
    | `InvalidTokenException of invalid_token_exception
    | `OperationNotPermittedException of operation_not_permitted_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_public_keys_request) -> [])
      ~input_serializer:(fun (request : list_public_keys_request) ->
        Json_serializers.list_public_keys_request_to_yojson request)
      ~shape_name:"CloudTrail_20131101.ListPublicKeys" ~service
      ~output_deserializer:Json_deserializers.list_public_keys_response_of_yojson
      ~error_deserializer

  let request context (request : list_public_keys_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_public_keys_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_public_keys_request) (output : list_public_keys_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_public_keys_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_public_keys_response) =
    match output.public_key_list with Some items -> items | None -> []
end

module ListQueries = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `EventDataStoreARNInvalidException of event_data_store_arn_invalid_exception
    | `EventDataStoreNotFoundException of event_data_store_not_found_exception
    | `InactiveEventDataStoreException of inactive_event_data_store_exception
    | `InvalidDateRangeException of invalid_date_range_exception
    | `InvalidMaxResultsException of invalid_max_results_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidQueryStatusException of invalid_query_status_exception
    | `NoManagementAccountSLRExistsException of no_management_account_slr_exists_exception
    | `OperationNotPermittedException of operation_not_permitted_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_queries_request) -> [])
      ~input_serializer:(fun (request : list_queries_request) ->
        Json_serializers.list_queries_request_to_yojson request)
      ~shape_name:"CloudTrail_20131101.ListQueries" ~service
      ~output_deserializer:Json_deserializers.list_queries_response_of_yojson ~error_deserializer

  let request context (request : list_queries_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_queries_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_queries_request) (output : list_queries_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_queries_request) = Smaws_Lib.Direct.pages context paginator input
end

module ListTags = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ChannelARNInvalidException of channel_arn_invalid_exception
    | `CloudTrailARNInvalidException of cloud_trail_arn_invalid_exception
    | `EventDataStoreARNInvalidException of event_data_store_arn_invalid_exception
    | `EventDataStoreNotFoundException of event_data_store_not_found_exception
    | `InactiveEventDataStoreException of inactive_event_data_store_exception
    | `InvalidTokenException of invalid_token_exception
    | `InvalidTrailNameException of invalid_trail_name_exception
    | `NoManagementAccountSLRExistsException of no_management_account_slr_exists_exception
    | `OperationNotPermittedException of operation_not_permitted_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ResourceTypeNotSupportedException of resource_type_not_supported_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_tags_request) -> [])
      ~input_serializer:(fun (request : list_tags_request) ->
        Json_serializers.list_tags_request_to_yojson request)
      ~shape_name:"CloudTrail_20131101.ListTags" ~service
      ~output_deserializer:Json_deserializers.list_tags_response_of_yojson ~error_deserializer

  let request context (request : list_tags_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_tags_request) (output : list_tags_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_tags_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_tags_response) =
    match output.resource_tag_list with Some items -> items | None -> []
end

module ListTrails = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `OperationNotPermittedException of operation_not_permitted_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_trails_request) -> [])
      ~input_serializer:(fun (request : list_trails_request) ->
        Json_serializers.list_trails_request_to_yojson request)
      ~shape_name:"CloudTrail_20131101.ListTrails" ~service
      ~output_deserializer:Json_deserializers.list_trails_response_of_yojson ~error_deserializer

  let request context (request : list_trails_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_trails_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_trails_request) (output : list_trails_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { next_token = Some token });
    }

  let pages context (input : list_trails_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_trails_response) =
    match output.trails with Some items -> items | None -> []
end

module LookupEvents = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidEventCategoryException of invalid_event_category_exception
    | `InvalidLookupAttributesException of invalid_lookup_attributes_exception
    | `InvalidMaxResultsException of invalid_max_results_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `InvalidTimeRangeException of invalid_time_range_exception
    | `OperationNotPermittedException of operation_not_permitted_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : lookup_events_request) -> [])
      ~input_serializer:(fun (request : lookup_events_request) ->
        Json_serializers.lookup_events_request_to_yojson request)
      ~shape_name:"CloudTrail_20131101.LookupEvents" ~service
      ~output_deserializer:Json_deserializers.lookup_events_response_of_yojson ~error_deserializer

  let request context (request : lookup_events_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : lookup_events_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : lookup_events_request) (output : lookup_events_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : lookup_events_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : lookup_events_response) =
    match output.events with Some items -> items | None -> []
end

module PutEventConfiguration = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `CloudTrailARNInvalidException of cloud_trail_arn_invalid_exception
    | `ConflictException of conflict_exception
    | `EventDataStoreARNInvalidException of event_data_store_arn_invalid_exception
    | `EventDataStoreNotFoundException of event_data_store_not_found_exception
    | `InactiveEventDataStoreException of inactive_event_data_store_exception
    | `InsufficientDependencyServiceAccessPermissionException of
      insufficient_dependency_service_access_permission_exception
    | `InsufficientIAMAccessPermissionException of insufficient_iam_access_permission_exception
    | `InvalidEventDataStoreCategoryException of invalid_event_data_store_category_exception
    | `InvalidEventDataStoreStatusException of invalid_event_data_store_status_exception
    | `InvalidHomeRegionException of invalid_home_region_exception
    | `InvalidParameterCombinationException of invalid_parameter_combination_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidTrailNameException of invalid_trail_name_exception
    | `NoManagementAccountSLRExistsException of no_management_account_slr_exists_exception
    | `NotOrganizationMasterAccountException of not_organization_master_account_exception
    | `OperationNotPermittedException of operation_not_permitted_exception
    | `ThrottlingException of throttling_exception
    | `TrailNotFoundException of trail_not_found_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_event_configuration_request) -> [])
      ~input_serializer:(fun (request : put_event_configuration_request) ->
        Json_serializers.put_event_configuration_request_to_yojson request)
      ~shape_name:"CloudTrail_20131101.PutEventConfiguration" ~service
      ~output_deserializer:Json_deserializers.put_event_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : put_event_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_event_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutEventSelectors = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `CloudTrailARNInvalidException of cloud_trail_arn_invalid_exception
    | `ConflictException of conflict_exception
    | `InsufficientDependencyServiceAccessPermissionException of
      insufficient_dependency_service_access_permission_exception
    | `InvalidEventSelectorsException of invalid_event_selectors_exception
    | `InvalidHomeRegionException of invalid_home_region_exception
    | `InvalidTrailNameException of invalid_trail_name_exception
    | `NoManagementAccountSLRExistsException of no_management_account_slr_exists_exception
    | `NotOrganizationMasterAccountException of not_organization_master_account_exception
    | `OperationNotPermittedException of operation_not_permitted_exception
    | `ThrottlingException of throttling_exception
    | `TrailNotFoundException of trail_not_found_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_event_selectors_request) -> [])
      ~input_serializer:(fun (request : put_event_selectors_request) ->
        Json_serializers.put_event_selectors_request_to_yojson request)
      ~shape_name:"CloudTrail_20131101.PutEventSelectors" ~service
      ~output_deserializer:Json_deserializers.put_event_selectors_response_of_yojson
      ~error_deserializer

  let request context (request : put_event_selectors_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_event_selectors_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutInsightSelectors = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `CloudTrailARNInvalidException of cloud_trail_arn_invalid_exception
    | `InsufficientEncryptionPolicyException of insufficient_encryption_policy_exception
    | `InsufficientS3BucketPolicyException of insufficient_s3_bucket_policy_exception
    | `InvalidHomeRegionException of invalid_home_region_exception
    | `InvalidInsightSelectorsException of invalid_insight_selectors_exception
    | `InvalidParameterCombinationException of invalid_parameter_combination_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidTrailNameException of invalid_trail_name_exception
    | `KmsException of kms_exception
    | `NoManagementAccountSLRExistsException of no_management_account_slr_exists_exception
    | `NotOrganizationMasterAccountException of not_organization_master_account_exception
    | `OperationNotPermittedException of operation_not_permitted_exception
    | `S3BucketDoesNotExistException of s3_bucket_does_not_exist_exception
    | `ThrottlingException of throttling_exception
    | `TrailNotFoundException of trail_not_found_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_insight_selectors_request) -> [])
      ~input_serializer:(fun (request : put_insight_selectors_request) ->
        Json_serializers.put_insight_selectors_request_to_yojson request)
      ~shape_name:"CloudTrail_20131101.PutInsightSelectors" ~service
      ~output_deserializer:Json_deserializers.put_insight_selectors_response_of_yojson
      ~error_deserializer

  let request context (request : put_insight_selectors_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_insight_selectors_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutResourcePolicy = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `OperationNotPermittedException of operation_not_permitted_exception
    | `ResourceARNNotValidException of resource_arn_not_valid_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ResourcePolicyNotValidException of resource_policy_not_valid_exception
    | `ResourceTypeNotSupportedException of resource_type_not_supported_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_resource_policy_request) -> [])
      ~input_serializer:(fun (request : put_resource_policy_request) ->
        Json_serializers.put_resource_policy_request_to_yojson request)
      ~shape_name:"CloudTrail_20131101.PutResourcePolicy" ~service
      ~output_deserializer:Json_deserializers.put_resource_policy_response_of_yojson
      ~error_deserializer

  let request context (request : put_resource_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_resource_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module RegisterOrganizationDelegatedAdmin = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccountNotFoundException of account_not_found_exception
    | `AccountRegisteredException of account_registered_exception
    | `CannotDelegateManagementAccountException of cannot_delegate_management_account_exception
    | `CloudTrailAccessNotEnabledException of cloud_trail_access_not_enabled_exception
    | `ConflictException of conflict_exception
    | `DelegatedAdminAccountLimitExceededException of
      delegated_admin_account_limit_exceeded_exception
    | `InsufficientDependencyServiceAccessPermissionException of
      insufficient_dependency_service_access_permission_exception
    | `InsufficientIAMAccessPermissionException of insufficient_iam_access_permission_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotOrganizationManagementAccountException of not_organization_management_account_exception
    | `OperationNotPermittedException of operation_not_permitted_exception
    | `OrganizationNotInAllFeaturesModeException of organization_not_in_all_features_mode_exception
    | `OrganizationsNotInUseException of organizations_not_in_use_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : register_organization_delegated_admin_request) -> [])
      ~input_serializer:(fun (request : register_organization_delegated_admin_request) ->
        Json_serializers.register_organization_delegated_admin_request_to_yojson request)
      ~shape_name:"CloudTrail_20131101.RegisterOrganizationDelegatedAdmin" ~service
      ~output_deserializer:
        Json_deserializers.register_organization_delegated_admin_response_of_yojson
      ~error_deserializer

  let request context (request : register_organization_delegated_admin_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : register_organization_delegated_admin_request) =
    Smaws_Lib.Direct.call context operation request
end

module RemoveTags = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ChannelARNInvalidException of channel_arn_invalid_exception
    | `ChannelNotFoundException of channel_not_found_exception
    | `CloudTrailARNInvalidException of cloud_trail_arn_invalid_exception
    | `ConflictException of conflict_exception
    | `EventDataStoreARNInvalidException of event_data_store_arn_invalid_exception
    | `EventDataStoreNotFoundException of event_data_store_not_found_exception
    | `InactiveEventDataStoreException of inactive_event_data_store_exception
    | `InvalidTagParameterException of invalid_tag_parameter_exception
    | `InvalidTrailNameException of invalid_trail_name_exception
    | `NoManagementAccountSLRExistsException of no_management_account_slr_exists_exception
    | `NotOrganizationMasterAccountException of not_organization_master_account_exception
    | `OperationNotPermittedException of operation_not_permitted_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ResourceTypeNotSupportedException of resource_type_not_supported_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : remove_tags_request) -> [])
      ~input_serializer:(fun (request : remove_tags_request) ->
        Json_serializers.remove_tags_request_to_yojson request)
      ~shape_name:"CloudTrail_20131101.RemoveTags" ~service
      ~output_deserializer:Json_deserializers.remove_tags_response_of_yojson ~error_deserializer

  let request context (request : remove_tags_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : remove_tags_request) =
    Smaws_Lib.Direct.call context operation request
end

module RestoreEventDataStore = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `CloudTrailAccessNotEnabledException of cloud_trail_access_not_enabled_exception
    | `EventDataStoreARNInvalidException of event_data_store_arn_invalid_exception
    | `EventDataStoreMaxLimitExceededException of event_data_store_max_limit_exceeded_exception
    | `EventDataStoreNotFoundException of event_data_store_not_found_exception
    | `InsufficientDependencyServiceAccessPermissionException of
      insufficient_dependency_service_access_permission_exception
    | `InvalidEventDataStoreStatusException of invalid_event_data_store_status_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NoManagementAccountSLRExistsException of no_management_account_slr_exists_exception
    | `NotOrganizationMasterAccountException of not_organization_master_account_exception
    | `OperationNotPermittedException of operation_not_permitted_exception
    | `OrganizationNotInAllFeaturesModeException of organization_not_in_all_features_mode_exception
    | `OrganizationsNotInUseException of organizations_not_in_use_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : restore_event_data_store_request) -> [])
      ~input_serializer:(fun (request : restore_event_data_store_request) ->
        Json_serializers.restore_event_data_store_request_to_yojson request)
      ~shape_name:"CloudTrail_20131101.RestoreEventDataStore" ~service
      ~output_deserializer:Json_deserializers.restore_event_data_store_response_of_yojson
      ~error_deserializer

  let request context (request : restore_event_data_store_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : restore_event_data_store_request) =
    Smaws_Lib.Direct.call context operation request
end

module SearchSampleQueries = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidParameterException of invalid_parameter_exception
    | `OperationNotPermittedException of operation_not_permitted_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : search_sample_queries_request) -> [])
      ~input_serializer:(fun (request : search_sample_queries_request) ->
        Json_serializers.search_sample_queries_request_to_yojson request)
      ~shape_name:"CloudTrail_20131101.SearchSampleQueries" ~service
      ~output_deserializer:Json_deserializers.search_sample_queries_response_of_yojson
      ~error_deserializer

  let request context (request : search_sample_queries_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : search_sample_queries_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartDashboardRefresh = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `EventDataStoreNotFoundException of event_data_store_not_found_exception
    | `InactiveEventDataStoreException of inactive_event_data_store_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_dashboard_refresh_request) -> [])
      ~input_serializer:(fun (request : start_dashboard_refresh_request) ->
        Json_serializers.start_dashboard_refresh_request_to_yojson request)
      ~shape_name:"CloudTrail_20131101.StartDashboardRefresh" ~service
      ~output_deserializer:Json_deserializers.start_dashboard_refresh_response_of_yojson
      ~error_deserializer

  let request context (request : start_dashboard_refresh_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_dashboard_refresh_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartEventDataStoreIngestion = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `EventDataStoreARNInvalidException of event_data_store_arn_invalid_exception
    | `EventDataStoreNotFoundException of event_data_store_not_found_exception
    | `InsufficientDependencyServiceAccessPermissionException of
      insufficient_dependency_service_access_permission_exception
    | `InvalidEventDataStoreCategoryException of invalid_event_data_store_category_exception
    | `InvalidEventDataStoreStatusException of invalid_event_data_store_status_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NoManagementAccountSLRExistsException of no_management_account_slr_exists_exception
    | `NotOrganizationMasterAccountException of not_organization_master_account_exception
    | `OperationNotPermittedException of operation_not_permitted_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_event_data_store_ingestion_request) -> [])
      ~input_serializer:(fun (request : start_event_data_store_ingestion_request) ->
        Json_serializers.start_event_data_store_ingestion_request_to_yojson request)
      ~shape_name:"CloudTrail_20131101.StartEventDataStoreIngestion" ~service
      ~output_deserializer:Json_deserializers.start_event_data_store_ingestion_response_of_yojson
      ~error_deserializer

  let request context (request : start_event_data_store_ingestion_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_event_data_store_ingestion_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartImport = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccountHasOngoingImportException of account_has_ongoing_import_exception
    | `EventDataStoreARNInvalidException of event_data_store_arn_invalid_exception
    | `EventDataStoreNotFoundException of event_data_store_not_found_exception
    | `ImportNotFoundException of import_not_found_exception
    | `InactiveEventDataStoreException of inactive_event_data_store_exception
    | `InsufficientEncryptionPolicyException of insufficient_encryption_policy_exception
    | `InvalidEventDataStoreCategoryException of invalid_event_data_store_category_exception
    | `InvalidEventDataStoreStatusException of invalid_event_data_store_status_exception
    | `InvalidImportSourceException of invalid_import_source_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `OperationNotPermittedException of operation_not_permitted_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_import_request) -> [])
      ~input_serializer:(fun (request : start_import_request) ->
        Json_serializers.start_import_request_to_yojson request)
      ~shape_name:"CloudTrail_20131101.StartImport" ~service
      ~output_deserializer:Json_deserializers.start_import_response_of_yojson ~error_deserializer

  let request context (request : start_import_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_import_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartLogging = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `CloudTrailARNInvalidException of cloud_trail_arn_invalid_exception
    | `ConflictException of conflict_exception
    | `InsufficientDependencyServiceAccessPermissionException of
      insufficient_dependency_service_access_permission_exception
    | `InvalidHomeRegionException of invalid_home_region_exception
    | `InvalidTrailNameException of invalid_trail_name_exception
    | `NoManagementAccountSLRExistsException of no_management_account_slr_exists_exception
    | `NotOrganizationMasterAccountException of not_organization_master_account_exception
    | `OperationNotPermittedException of operation_not_permitted_exception
    | `ThrottlingException of throttling_exception
    | `TrailNotFoundException of trail_not_found_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_logging_request) -> [])
      ~input_serializer:(fun (request : start_logging_request) ->
        Json_serializers.start_logging_request_to_yojson request)
      ~shape_name:"CloudTrail_20131101.StartLogging" ~service
      ~output_deserializer:Json_deserializers.start_logging_response_of_yojson ~error_deserializer

  let request context (request : start_logging_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_logging_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartQuery = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `EventDataStoreARNInvalidException of event_data_store_arn_invalid_exception
    | `EventDataStoreNotFoundException of event_data_store_not_found_exception
    | `InactiveEventDataStoreException of inactive_event_data_store_exception
    | `InsufficientEncryptionPolicyException of insufficient_encryption_policy_exception
    | `InsufficientS3BucketPolicyException of insufficient_s3_bucket_policy_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidQueryStatementException of invalid_query_statement_exception
    | `InvalidS3BucketNameException of invalid_s3_bucket_name_exception
    | `InvalidS3PrefixException of invalid_s3_prefix_exception
    | `MaxConcurrentQueriesException of max_concurrent_queries_exception
    | `NoManagementAccountSLRExistsException of no_management_account_slr_exists_exception
    | `OperationNotPermittedException of operation_not_permitted_exception
    | `S3BucketDoesNotExistException of s3_bucket_does_not_exist_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_query_request) -> [])
      ~input_serializer:(fun (request : start_query_request) ->
        Json_serializers.start_query_request_to_yojson request)
      ~shape_name:"CloudTrail_20131101.StartQuery" ~service
      ~output_deserializer:Json_deserializers.start_query_response_of_yojson ~error_deserializer

  let request context (request : start_query_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_query_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopEventDataStoreIngestion = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `EventDataStoreARNInvalidException of event_data_store_arn_invalid_exception
    | `EventDataStoreNotFoundException of event_data_store_not_found_exception
    | `InsufficientDependencyServiceAccessPermissionException of
      insufficient_dependency_service_access_permission_exception
    | `InvalidEventDataStoreCategoryException of invalid_event_data_store_category_exception
    | `InvalidEventDataStoreStatusException of invalid_event_data_store_status_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NoManagementAccountSLRExistsException of no_management_account_slr_exists_exception
    | `NotOrganizationMasterAccountException of not_organization_master_account_exception
    | `OperationNotPermittedException of operation_not_permitted_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_event_data_store_ingestion_request) -> [])
      ~input_serializer:(fun (request : stop_event_data_store_ingestion_request) ->
        Json_serializers.stop_event_data_store_ingestion_request_to_yojson request)
      ~shape_name:"CloudTrail_20131101.StopEventDataStoreIngestion" ~service
      ~output_deserializer:Json_deserializers.stop_event_data_store_ingestion_response_of_yojson
      ~error_deserializer

  let request context (request : stop_event_data_store_ingestion_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_event_data_store_ingestion_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopImport = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ImportNotFoundException of import_not_found_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `OperationNotPermittedException of operation_not_permitted_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_import_request) -> [])
      ~input_serializer:(fun (request : stop_import_request) ->
        Json_serializers.stop_import_request_to_yojson request)
      ~shape_name:"CloudTrail_20131101.StopImport" ~service
      ~output_deserializer:Json_deserializers.stop_import_response_of_yojson ~error_deserializer

  let request context (request : stop_import_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_import_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopLogging = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `CloudTrailARNInvalidException of cloud_trail_arn_invalid_exception
    | `ConflictException of conflict_exception
    | `InsufficientDependencyServiceAccessPermissionException of
      insufficient_dependency_service_access_permission_exception
    | `InvalidHomeRegionException of invalid_home_region_exception
    | `InvalidTrailNameException of invalid_trail_name_exception
    | `NoManagementAccountSLRExistsException of no_management_account_slr_exists_exception
    | `NotOrganizationMasterAccountException of not_organization_master_account_exception
    | `OperationNotPermittedException of operation_not_permitted_exception
    | `ThrottlingException of throttling_exception
    | `TrailNotFoundException of trail_not_found_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_logging_request) -> [])
      ~input_serializer:(fun (request : stop_logging_request) ->
        Json_serializers.stop_logging_request_to_yojson request)
      ~shape_name:"CloudTrail_20131101.StopLogging" ~service
      ~output_deserializer:Json_deserializers.stop_logging_response_of_yojson ~error_deserializer

  let request context (request : stop_logging_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_logging_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateChannel = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ChannelAlreadyExistsException of channel_already_exists_exception
    | `ChannelARNInvalidException of channel_arn_invalid_exception
    | `ChannelNotFoundException of channel_not_found_exception
    | `EventDataStoreARNInvalidException of event_data_store_arn_invalid_exception
    | `EventDataStoreNotFoundException of event_data_store_not_found_exception
    | `InactiveEventDataStoreException of inactive_event_data_store_exception
    | `InvalidEventDataStoreCategoryException of invalid_event_data_store_category_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `OperationNotPermittedException of operation_not_permitted_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_channel_request) -> [])
      ~input_serializer:(fun (request : update_channel_request) ->
        Json_serializers.update_channel_request_to_yojson request)
      ~shape_name:"CloudTrail_20131101.UpdateChannel" ~service
      ~output_deserializer:Json_deserializers.update_channel_response_of_yojson ~error_deserializer

  let request context (request : update_channel_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_channel_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateDashboard = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `EventDataStoreNotFoundException of event_data_store_not_found_exception
    | `InactiveEventDataStoreException of inactive_event_data_store_exception
    | `InsufficientEncryptionPolicyException of insufficient_encryption_policy_exception
    | `InvalidQueryStatementException of invalid_query_statement_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_dashboard_request) -> [])
      ~input_serializer:(fun (request : update_dashboard_request) ->
        Json_serializers.update_dashboard_request_to_yojson request)
      ~shape_name:"CloudTrail_20131101.UpdateDashboard" ~service
      ~output_deserializer:Json_deserializers.update_dashboard_response_of_yojson
      ~error_deserializer

  let request context (request : update_dashboard_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_dashboard_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateEventDataStore = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `CloudTrailAccessNotEnabledException of cloud_trail_access_not_enabled_exception
    | `ConflictException of conflict_exception
    | `EventDataStoreAlreadyExistsException of event_data_store_already_exists_exception
    | `EventDataStoreARNInvalidException of event_data_store_arn_invalid_exception
    | `EventDataStoreHasOngoingImportException of event_data_store_has_ongoing_import_exception
    | `EventDataStoreNotFoundException of event_data_store_not_found_exception
    | `InactiveEventDataStoreException of inactive_event_data_store_exception
    | `InsufficientDependencyServiceAccessPermissionException of
      insufficient_dependency_service_access_permission_exception
    | `InsufficientEncryptionPolicyException of insufficient_encryption_policy_exception
    | `InvalidEventSelectorsException of invalid_event_selectors_exception
    | `InvalidInsightSelectorsException of invalid_insight_selectors_exception
    | `InvalidKmsKeyIdException of invalid_kms_key_id_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `KmsException of kms_exception
    | `KmsKeyNotFoundException of kms_key_not_found_exception
    | `NoManagementAccountSLRExistsException of no_management_account_slr_exists_exception
    | `NotOrganizationMasterAccountException of not_organization_master_account_exception
    | `OperationNotPermittedException of operation_not_permitted_exception
    | `OrganizationNotInAllFeaturesModeException of organization_not_in_all_features_mode_exception
    | `OrganizationsNotInUseException of organizations_not_in_use_exception
    | `ThrottlingException of throttling_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_event_data_store_request) -> [])
      ~input_serializer:(fun (request : update_event_data_store_request) ->
        Json_serializers.update_event_data_store_request_to_yojson request)
      ~shape_name:"CloudTrail_20131101.UpdateEventDataStore" ~service
      ~output_deserializer:Json_deserializers.update_event_data_store_response_of_yojson
      ~error_deserializer

  let request context (request : update_event_data_store_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_event_data_store_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateTrail = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `CloudTrailAccessNotEnabledException of cloud_trail_access_not_enabled_exception
    | `CloudTrailARNInvalidException of cloud_trail_arn_invalid_exception
    | `CloudTrailInvalidClientTokenIdException of cloud_trail_invalid_client_token_id_exception
    | `CloudWatchLogsDeliveryUnavailableException of cloud_watch_logs_delivery_unavailable_exception
    | `ConflictException of conflict_exception
    | `InsufficientDependencyServiceAccessPermissionException of
      insufficient_dependency_service_access_permission_exception
    | `InsufficientEncryptionPolicyException of insufficient_encryption_policy_exception
    | `InsufficientS3BucketPolicyException of insufficient_s3_bucket_policy_exception
    | `InsufficientSnsTopicPolicyException of insufficient_sns_topic_policy_exception
    | `InvalidCloudWatchLogsLogGroupArnException of invalid_cloud_watch_logs_log_group_arn_exception
    | `InvalidCloudWatchLogsRoleArnException of invalid_cloud_watch_logs_role_arn_exception
    | `InvalidEventSelectorsException of invalid_event_selectors_exception
    | `InvalidHomeRegionException of invalid_home_region_exception
    | `InvalidKmsKeyIdException of invalid_kms_key_id_exception
    | `InvalidParameterCombinationException of invalid_parameter_combination_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidS3BucketNameException of invalid_s3_bucket_name_exception
    | `InvalidS3PrefixException of invalid_s3_prefix_exception
    | `InvalidSnsTopicNameException of invalid_sns_topic_name_exception
    | `InvalidTrailNameException of invalid_trail_name_exception
    | `KmsException of kms_exception
    | `KmsKeyDisabledException of kms_key_disabled_exception
    | `KmsKeyNotFoundException of kms_key_not_found_exception
    | `NoManagementAccountSLRExistsException of no_management_account_slr_exists_exception
    | `NotOrganizationMasterAccountException of not_organization_master_account_exception
    | `OperationNotPermittedException of operation_not_permitted_exception
    | `OrganizationNotInAllFeaturesModeException of organization_not_in_all_features_mode_exception
    | `OrganizationsNotInUseException of organizations_not_in_use_exception
    | `S3BucketDoesNotExistException of s3_bucket_does_not_exist_exception
    | `ThrottlingException of throttling_exception
    | `TrailNotFoundException of trail_not_found_exception
    | `TrailNotProvidedException of trail_not_provided_exception
    | `UnsupportedOperationException of unsupported_operation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_trail_request) -> [])
      ~input_serializer:(fun (request : update_trail_request) ->
        Json_serializers.update_trail_request_to_yojson request)
      ~shape_name:"CloudTrail_20131101.UpdateTrail" ~service
      ~output_deserializer:Json_deserializers.update_trail_response_of_yojson ~error_deserializer

  let request context (request : update_trail_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_trail_request) =
    Smaws_Lib.Direct.call context operation request
end
