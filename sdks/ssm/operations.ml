open Types
open Service_metadata

module Errors = struct
  type t =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidResourceId of invalid_resource_id
    | `InvalidResourceType of invalid_resource_type
    | `TooManyTagsError of too_many_tags_error
    | `TooManyUpdates of too_many_updates
    | `OpsItemConflictException of ops_item_conflict_exception
    | `OpsItemInvalidParameterException of ops_item_invalid_parameter_exception
    | `OpsItemLimitExceededException of ops_item_limit_exceeded_exception
    | `OpsItemNotFoundException of ops_item_not_found_exception
    | `OpsItemRelatedItemAlreadyExistsException of ops_item_related_item_already_exists_exception
    | `DuplicateInstanceId of duplicate_instance_id
    | `InvalidCommandId of invalid_command_id
    | `InvalidInstanceId of invalid_instance_id
    | `DoesNotExistException of does_not_exist_exception
    | `InvalidParameters of invalid_parameters
    | `AssociationAlreadyExists of association_already_exists
    | `AssociationLimitExceeded of association_limit_exceeded
    | `InvalidDocument of invalid_document
    | `InvalidDocumentVersion of invalid_document_version
    | `InvalidOutputLocation of invalid_output_location
    | `InvalidSchedule of invalid_schedule
    | `InvalidTag of invalid_tag
    | `InvalidTarget of invalid_target
    | `InvalidTargetMaps of invalid_target_maps
    | `UnsupportedPlatformType of unsupported_platform_type
    | `DocumentAlreadyExists of document_already_exists
    | `DocumentLimitExceeded of document_limit_exceeded
    | `InvalidDocumentContent of invalid_document_content
    | `InvalidDocumentSchemaVersion of invalid_document_schema_version
    | `MaxDocumentSizeExceeded of max_document_size_exceeded
    | `NoLongerSupportedException of no_longer_supported_exception
    | `IdempotentParameterMismatch of idempotent_parameter_mismatch
    | `ResourceLimitExceededException of resource_limit_exceeded_exception
    | `OpsItemAccessDeniedException of ops_item_access_denied_exception
    | `OpsItemAlreadyExistsException of ops_item_already_exists_exception
    | `OpsMetadataAlreadyExistsException of ops_metadata_already_exists_exception
    | `OpsMetadataInvalidArgumentException of ops_metadata_invalid_argument_exception
    | `OpsMetadataLimitExceededException of ops_metadata_limit_exceeded_exception
    | `OpsMetadataTooManyUpdatesException of ops_metadata_too_many_updates_exception
    | `ResourceDataSyncAlreadyExistsException of resource_data_sync_already_exists_exception
    | `ResourceDataSyncCountExceededException of resource_data_sync_count_exceeded_exception
    | `ResourceDataSyncInvalidConfigurationException of
      resource_data_sync_invalid_configuration_exception
    | `InvalidActivation of invalid_activation
    | `InvalidActivationId of invalid_activation_id
    | `AssociationDoesNotExist of association_does_not_exist
    | `AssociatedInstances of associated_instances
    | `InvalidDocumentOperation of invalid_document_operation
    | `InvalidDeleteInventoryParametersException of invalid_delete_inventory_parameters_exception
    | `InvalidInventoryRequestException of invalid_inventory_request_exception
    | `InvalidOptionException of invalid_option_exception
    | `InvalidTypeNameException of invalid_type_name_exception
    | `OpsMetadataNotFoundException of ops_metadata_not_found_exception
    | `ParameterNotFound of parameter_not_found
    | `ResourceInUseException of resource_in_use_exception
    | `ResourceDataSyncNotFoundException of resource_data_sync_not_found_exception
    | `MalformedResourcePolicyDocumentException of malformed_resource_policy_document_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ResourcePolicyConflictException of resource_policy_conflict_exception
    | `ResourcePolicyInvalidParameterException of resource_policy_invalid_parameter_exception
    | `ResourcePolicyNotFoundException of resource_policy_not_found_exception
    | `TargetInUseException of target_in_use_exception
    | `InvalidFilter of invalid_filter
    | `InvalidNextToken of invalid_next_token
    | `InvalidAssociationVersion of invalid_association_version
    | `AssociationExecutionDoesNotExist of association_execution_does_not_exist
    | `InvalidFilterKey of invalid_filter_key
    | `InvalidFilterValue of invalid_filter_value
    | `AutomationExecutionNotFoundException of automation_execution_not_found_exception
    | `InvalidPermissionType of invalid_permission_type
    | `UnsupportedOperatingSystem of unsupported_operating_system
    | `InvalidInstanceInformationFilterValue of invalid_instance_information_filter_value
    | `InvalidInstancePropertyFilterValue of invalid_instance_property_filter_value
    | `InvalidDeletionIdException of invalid_deletion_id_exception
    | `InvalidFilterOption of invalid_filter_option
    | `OpsItemRelatedItemAssociationNotFoundException of
      ops_item_related_item_association_not_found_exception
    | `AccessDeniedException of access_denied_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception
    | `InvalidDocumentType of invalid_document_type
    | `UnsupportedCalendarException of unsupported_calendar_exception
    | `InvalidPluginName of invalid_plugin_name
    | `InvocationDoesNotExist of invocation_does_not_exist
    | `UnsupportedFeatureRequiredException of unsupported_feature_required_exception
    | `InvalidAggregatorException of invalid_aggregator_exception
    | `InvalidInventoryGroupException of invalid_inventory_group_exception
    | `InvalidResultAttributeException of invalid_result_attribute_exception
    | `InvalidKeyId of invalid_key_id
    | `ParameterVersionNotFound of parameter_version_not_found
    | `ServiceSettingNotFound of service_setting_not_found
    | `ParameterVersionLabelLimitExceeded of parameter_version_label_limit_exceeded
    | `UnsupportedOperationException of unsupported_operation_exception
    | `DocumentPermissionLimit of document_permission_limit
    | `ComplianceTypeCountLimitExceededException of compliance_type_count_limit_exceeded_exception
    | `InvalidItemContentException of invalid_item_content_exception
    | `ItemSizeLimitExceededException of item_size_limit_exceeded_exception
    | `TotalSizeLimitExceededException of total_size_limit_exceeded_exception
    | `CustomSchemaCountLimitExceededException of custom_schema_count_limit_exceeded_exception
    | `InvalidInventoryItemContextException of invalid_inventory_item_context_exception
    | `ItemContentMismatchException of item_content_mismatch_exception
    | `SubTypeCountLimitExceededException of sub_type_count_limit_exceeded_exception
    | `UnsupportedInventoryItemContextException of unsupported_inventory_item_context_exception
    | `UnsupportedInventorySchemaVersionException of unsupported_inventory_schema_version_exception
    | `HierarchyLevelLimitExceededException of hierarchy_level_limit_exceeded_exception
    | `HierarchyTypeMismatchException of hierarchy_type_mismatch_exception
    | `IncompatiblePolicyException of incompatible_policy_exception
    | `InvalidAllowedPatternException of invalid_allowed_pattern_exception
    | `InvalidPolicyAttributeException of invalid_policy_attribute_exception
    | `InvalidPolicyTypeException of invalid_policy_type_exception
    | `ParameterAlreadyExists of parameter_already_exists
    | `ParameterLimitExceeded of parameter_limit_exceeded
    | `ParameterMaxVersionLimitExceeded of parameter_max_version_limit_exceeded
    | `ParameterPatternMismatchException of parameter_pattern_mismatch_exception
    | `PoliciesLimitExceededException of policies_limit_exceeded_exception
    | `UnsupportedParameterType of unsupported_parameter_type
    | `ResourcePolicyLimitExceededException of resource_policy_limit_exceeded_exception
    | `AlreadyExistsException of already_exists_exception
    | `FeatureNotAvailableException of feature_not_available_exception
    | `AutomationStepNotFoundException of automation_step_not_found_exception
    | `InvalidAutomationSignalException of invalid_automation_signal_exception
    | `InvalidNotificationConfig of invalid_notification_config
    | `InvalidOutputFolder of invalid_output_folder
    | `InvalidRole of invalid_role
    | `ServiceQuotaExceededException of service_quota_exceeded_exception
    | `InvalidAssociation of invalid_association
    | `AutomationDefinitionNotFoundException of automation_definition_not_found_exception
    | `AutomationDefinitionVersionNotFoundException of
      automation_definition_version_not_found_exception
    | `AutomationExecutionLimitExceededException of automation_execution_limit_exceeded_exception
    | `InvalidAutomationExecutionParametersException of
      invalid_automation_execution_parameters_exception
    | `AutomationDefinitionNotApprovedException of automation_definition_not_approved_exception
    | `TargetNotConnected of target_not_connected
    | `InvalidAutomationStatusUpdateException of invalid_automation_status_update_exception
    | `AssociationVersionLimitExceeded of association_version_limit_exceeded
    | `InvalidUpdate of invalid_update
    | `StatusUnchanged of status_unchanged
    | `DocumentVersionLimitExceeded of document_version_limit_exceeded
    | `DuplicateDocumentContent of duplicate_document_content
    | `DuplicateDocumentVersionName of duplicate_document_version_name
    | `OpsMetadataKeyLimitExceededException of ops_metadata_key_limit_exceeded_exception
    | `ResourceDataSyncConflictException of resource_data_sync_conflict_exception ]

  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.ssm#InternalServerError"
    | `InvalidResourceId _ -> "com.amazonaws.ssm#InvalidResourceId"
    | `InvalidResourceType _ -> "com.amazonaws.ssm#InvalidResourceType"
    | `TooManyTagsError _ -> "com.amazonaws.ssm#TooManyTagsError"
    | `TooManyUpdates _ -> "com.amazonaws.ssm#TooManyUpdates"
    | `OpsItemConflictException _ -> "com.amazonaws.ssm#OpsItemConflictException"
    | `OpsItemInvalidParameterException _ -> "com.amazonaws.ssm#OpsItemInvalidParameterException"
    | `OpsItemLimitExceededException _ -> "com.amazonaws.ssm#OpsItemLimitExceededException"
    | `OpsItemNotFoundException _ -> "com.amazonaws.ssm#OpsItemNotFoundException"
    | `OpsItemRelatedItemAlreadyExistsException _ ->
        "com.amazonaws.ssm#OpsItemRelatedItemAlreadyExistsException"
    | `DuplicateInstanceId _ -> "com.amazonaws.ssm#DuplicateInstanceId"
    | `InvalidCommandId _ -> "com.amazonaws.ssm#InvalidCommandId"
    | `InvalidInstanceId _ -> "com.amazonaws.ssm#InvalidInstanceId"
    | `DoesNotExistException _ -> "com.amazonaws.ssm#DoesNotExistException"
    | `InvalidParameters _ -> "com.amazonaws.ssm#InvalidParameters"
    | `AssociationAlreadyExists _ -> "com.amazonaws.ssm#AssociationAlreadyExists"
    | `AssociationLimitExceeded _ -> "com.amazonaws.ssm#AssociationLimitExceeded"
    | `InvalidDocument _ -> "com.amazonaws.ssm#InvalidDocument"
    | `InvalidDocumentVersion _ -> "com.amazonaws.ssm#InvalidDocumentVersion"
    | `InvalidOutputLocation _ -> "com.amazonaws.ssm#InvalidOutputLocation"
    | `InvalidSchedule _ -> "com.amazonaws.ssm#InvalidSchedule"
    | `InvalidTag _ -> "com.amazonaws.ssm#InvalidTag"
    | `InvalidTarget _ -> "com.amazonaws.ssm#InvalidTarget"
    | `InvalidTargetMaps _ -> "com.amazonaws.ssm#InvalidTargetMaps"
    | `UnsupportedPlatformType _ -> "com.amazonaws.ssm#UnsupportedPlatformType"
    | `DocumentAlreadyExists _ -> "com.amazonaws.ssm#DocumentAlreadyExists"
    | `DocumentLimitExceeded _ -> "com.amazonaws.ssm#DocumentLimitExceeded"
    | `InvalidDocumentContent _ -> "com.amazonaws.ssm#InvalidDocumentContent"
    | `InvalidDocumentSchemaVersion _ -> "com.amazonaws.ssm#InvalidDocumentSchemaVersion"
    | `MaxDocumentSizeExceeded _ -> "com.amazonaws.ssm#MaxDocumentSizeExceeded"
    | `NoLongerSupportedException _ -> "com.amazonaws.ssm#NoLongerSupportedException"
    | `IdempotentParameterMismatch _ -> "com.amazonaws.ssm#IdempotentParameterMismatch"
    | `ResourceLimitExceededException _ -> "com.amazonaws.ssm#ResourceLimitExceededException"
    | `OpsItemAccessDeniedException _ -> "com.amazonaws.ssm#OpsItemAccessDeniedException"
    | `OpsItemAlreadyExistsException _ -> "com.amazonaws.ssm#OpsItemAlreadyExistsException"
    | `OpsMetadataAlreadyExistsException _ -> "com.amazonaws.ssm#OpsMetadataAlreadyExistsException"
    | `OpsMetadataInvalidArgumentException _ ->
        "com.amazonaws.ssm#OpsMetadataInvalidArgumentException"
    | `OpsMetadataLimitExceededException _ -> "com.amazonaws.ssm#OpsMetadataLimitExceededException"
    | `OpsMetadataTooManyUpdatesException _ ->
        "com.amazonaws.ssm#OpsMetadataTooManyUpdatesException"
    | `ResourceDataSyncAlreadyExistsException _ ->
        "com.amazonaws.ssm#ResourceDataSyncAlreadyExistsException"
    | `ResourceDataSyncCountExceededException _ ->
        "com.amazonaws.ssm#ResourceDataSyncCountExceededException"
    | `ResourceDataSyncInvalidConfigurationException _ ->
        "com.amazonaws.ssm#ResourceDataSyncInvalidConfigurationException"
    | `InvalidActivation _ -> "com.amazonaws.ssm#InvalidActivation"
    | `InvalidActivationId _ -> "com.amazonaws.ssm#InvalidActivationId"
    | `AssociationDoesNotExist _ -> "com.amazonaws.ssm#AssociationDoesNotExist"
    | `AssociatedInstances _ -> "com.amazonaws.ssm#AssociatedInstances"
    | `InvalidDocumentOperation _ -> "com.amazonaws.ssm#InvalidDocumentOperation"
    | `InvalidDeleteInventoryParametersException _ ->
        "com.amazonaws.ssm#InvalidDeleteInventoryParametersException"
    | `InvalidInventoryRequestException _ -> "com.amazonaws.ssm#InvalidInventoryRequestException"
    | `InvalidOptionException _ -> "com.amazonaws.ssm#InvalidOptionException"
    | `InvalidTypeNameException _ -> "com.amazonaws.ssm#InvalidTypeNameException"
    | `OpsMetadataNotFoundException _ -> "com.amazonaws.ssm#OpsMetadataNotFoundException"
    | `ParameterNotFound _ -> "com.amazonaws.ssm#ParameterNotFound"
    | `ResourceInUseException _ -> "com.amazonaws.ssm#ResourceInUseException"
    | `ResourceDataSyncNotFoundException _ -> "com.amazonaws.ssm#ResourceDataSyncNotFoundException"
    | `MalformedResourcePolicyDocumentException _ ->
        "com.amazonaws.ssm#MalformedResourcePolicyDocumentException"
    | `ResourceNotFoundException _ -> "com.amazonaws.ssm#ResourceNotFoundException"
    | `ResourcePolicyConflictException _ -> "com.amazonaws.ssm#ResourcePolicyConflictException"
    | `ResourcePolicyInvalidParameterException _ ->
        "com.amazonaws.ssm#ResourcePolicyInvalidParameterException"
    | `ResourcePolicyNotFoundException _ -> "com.amazonaws.ssm#ResourcePolicyNotFoundException"
    | `TargetInUseException _ -> "com.amazonaws.ssm#TargetInUseException"
    | `InvalidFilter _ -> "com.amazonaws.ssm#InvalidFilter"
    | `InvalidNextToken _ -> "com.amazonaws.ssm#InvalidNextToken"
    | `InvalidAssociationVersion _ -> "com.amazonaws.ssm#InvalidAssociationVersion"
    | `AssociationExecutionDoesNotExist _ -> "com.amazonaws.ssm#AssociationExecutionDoesNotExist"
    | `InvalidFilterKey _ -> "com.amazonaws.ssm#InvalidFilterKey"
    | `InvalidFilterValue _ -> "com.amazonaws.ssm#InvalidFilterValue"
    | `AutomationExecutionNotFoundException _ ->
        "com.amazonaws.ssm#AutomationExecutionNotFoundException"
    | `InvalidPermissionType _ -> "com.amazonaws.ssm#InvalidPermissionType"
    | `UnsupportedOperatingSystem _ -> "com.amazonaws.ssm#UnsupportedOperatingSystem"
    | `InvalidInstanceInformationFilterValue _ ->
        "com.amazonaws.ssm#InvalidInstanceInformationFilterValue"
    | `InvalidInstancePropertyFilterValue _ ->
        "com.amazonaws.ssm#InvalidInstancePropertyFilterValue"
    | `InvalidDeletionIdException _ -> "com.amazonaws.ssm#InvalidDeletionIdException"
    | `InvalidFilterOption _ -> "com.amazonaws.ssm#InvalidFilterOption"
    | `OpsItemRelatedItemAssociationNotFoundException _ ->
        "com.amazonaws.ssm#OpsItemRelatedItemAssociationNotFoundException"
    | `AccessDeniedException _ -> "com.amazonaws.ssm#AccessDeniedException"
    | `ThrottlingException _ -> "com.amazonaws.ssm#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.ssm#ValidationException"
    | `InvalidDocumentType _ -> "com.amazonaws.ssm#InvalidDocumentType"
    | `UnsupportedCalendarException _ -> "com.amazonaws.ssm#UnsupportedCalendarException"
    | `InvalidPluginName _ -> "com.amazonaws.ssm#InvalidPluginName"
    | `InvocationDoesNotExist _ -> "com.amazonaws.ssm#InvocationDoesNotExist"
    | `UnsupportedFeatureRequiredException _ ->
        "com.amazonaws.ssm#UnsupportedFeatureRequiredException"
    | `InvalidAggregatorException _ -> "com.amazonaws.ssm#InvalidAggregatorException"
    | `InvalidInventoryGroupException _ -> "com.amazonaws.ssm#InvalidInventoryGroupException"
    | `InvalidResultAttributeException _ -> "com.amazonaws.ssm#InvalidResultAttributeException"
    | `InvalidKeyId _ -> "com.amazonaws.ssm#InvalidKeyId"
    | `ParameterVersionNotFound _ -> "com.amazonaws.ssm#ParameterVersionNotFound"
    | `ServiceSettingNotFound _ -> "com.amazonaws.ssm#ServiceSettingNotFound"
    | `ParameterVersionLabelLimitExceeded _ ->
        "com.amazonaws.ssm#ParameterVersionLabelLimitExceeded"
    | `UnsupportedOperationException _ -> "com.amazonaws.ssm#UnsupportedOperationException"
    | `DocumentPermissionLimit _ -> "com.amazonaws.ssm#DocumentPermissionLimit"
    | `ComplianceTypeCountLimitExceededException _ ->
        "com.amazonaws.ssm#ComplianceTypeCountLimitExceededException"
    | `InvalidItemContentException _ -> "com.amazonaws.ssm#InvalidItemContentException"
    | `ItemSizeLimitExceededException _ -> "com.amazonaws.ssm#ItemSizeLimitExceededException"
    | `TotalSizeLimitExceededException _ -> "com.amazonaws.ssm#TotalSizeLimitExceededException"
    | `CustomSchemaCountLimitExceededException _ ->
        "com.amazonaws.ssm#CustomSchemaCountLimitExceededException"
    | `InvalidInventoryItemContextException _ ->
        "com.amazonaws.ssm#InvalidInventoryItemContextException"
    | `ItemContentMismatchException _ -> "com.amazonaws.ssm#ItemContentMismatchException"
    | `SubTypeCountLimitExceededException _ ->
        "com.amazonaws.ssm#SubTypeCountLimitExceededException"
    | `UnsupportedInventoryItemContextException _ ->
        "com.amazonaws.ssm#UnsupportedInventoryItemContextException"
    | `UnsupportedInventorySchemaVersionException _ ->
        "com.amazonaws.ssm#UnsupportedInventorySchemaVersionException"
    | `HierarchyLevelLimitExceededException _ ->
        "com.amazonaws.ssm#HierarchyLevelLimitExceededException"
    | `HierarchyTypeMismatchException _ -> "com.amazonaws.ssm#HierarchyTypeMismatchException"
    | `IncompatiblePolicyException _ -> "com.amazonaws.ssm#IncompatiblePolicyException"
    | `InvalidAllowedPatternException _ -> "com.amazonaws.ssm#InvalidAllowedPatternException"
    | `InvalidPolicyAttributeException _ -> "com.amazonaws.ssm#InvalidPolicyAttributeException"
    | `InvalidPolicyTypeException _ -> "com.amazonaws.ssm#InvalidPolicyTypeException"
    | `ParameterAlreadyExists _ -> "com.amazonaws.ssm#ParameterAlreadyExists"
    | `ParameterLimitExceeded _ -> "com.amazonaws.ssm#ParameterLimitExceeded"
    | `ParameterMaxVersionLimitExceeded _ -> "com.amazonaws.ssm#ParameterMaxVersionLimitExceeded"
    | `ParameterPatternMismatchException _ -> "com.amazonaws.ssm#ParameterPatternMismatchException"
    | `PoliciesLimitExceededException _ -> "com.amazonaws.ssm#PoliciesLimitExceededException"
    | `UnsupportedParameterType _ -> "com.amazonaws.ssm#UnsupportedParameterType"
    | `ResourcePolicyLimitExceededException _ ->
        "com.amazonaws.ssm#ResourcePolicyLimitExceededException"
    | `AlreadyExistsException _ -> "com.amazonaws.ssm#AlreadyExistsException"
    | `FeatureNotAvailableException _ -> "com.amazonaws.ssm#FeatureNotAvailableException"
    | `AutomationStepNotFoundException _ -> "com.amazonaws.ssm#AutomationStepNotFoundException"
    | `InvalidAutomationSignalException _ -> "com.amazonaws.ssm#InvalidAutomationSignalException"
    | `InvalidNotificationConfig _ -> "com.amazonaws.ssm#InvalidNotificationConfig"
    | `InvalidOutputFolder _ -> "com.amazonaws.ssm#InvalidOutputFolder"
    | `InvalidRole _ -> "com.amazonaws.ssm#InvalidRole"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.ssm#ServiceQuotaExceededException"
    | `InvalidAssociation _ -> "com.amazonaws.ssm#InvalidAssociation"
    | `AutomationDefinitionNotFoundException _ ->
        "com.amazonaws.ssm#AutomationDefinitionNotFoundException"
    | `AutomationDefinitionVersionNotFoundException _ ->
        "com.amazonaws.ssm#AutomationDefinitionVersionNotFoundException"
    | `AutomationExecutionLimitExceededException _ ->
        "com.amazonaws.ssm#AutomationExecutionLimitExceededException"
    | `InvalidAutomationExecutionParametersException _ ->
        "com.amazonaws.ssm#InvalidAutomationExecutionParametersException"
    | `AutomationDefinitionNotApprovedException _ ->
        "com.amazonaws.ssm#AutomationDefinitionNotApprovedException"
    | `TargetNotConnected _ -> "com.amazonaws.ssm#TargetNotConnected"
    | `InvalidAutomationStatusUpdateException _ ->
        "com.amazonaws.ssm#InvalidAutomationStatusUpdateException"
    | `AssociationVersionLimitExceeded _ -> "com.amazonaws.ssm#AssociationVersionLimitExceeded"
    | `InvalidUpdate _ -> "com.amazonaws.ssm#InvalidUpdate"
    | `StatusUnchanged _ -> "com.amazonaws.ssm#StatusUnchanged"
    | `DocumentVersionLimitExceeded _ -> "com.amazonaws.ssm#DocumentVersionLimitExceeded"
    | `DuplicateDocumentContent _ -> "com.amazonaws.ssm#DuplicateDocumentContent"
    | `DuplicateDocumentVersionName _ -> "com.amazonaws.ssm#DuplicateDocumentVersionName"
    | `OpsMetadataKeyLimitExceededException _ ->
        "com.amazonaws.ssm#OpsMetadataKeyLimitExceededException"
    | `ResourceDataSyncConflictException _ -> "com.amazonaws.ssm#ResourceDataSyncConflictException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidResourceId" ->
          `InvalidResourceId (Json_deserializers.invalid_resource_id_of_yojson tree path)
      | _, "InvalidResourceType" ->
          `InvalidResourceType (Json_deserializers.invalid_resource_type_of_yojson tree path)
      | _, "TooManyTagsError" ->
          `TooManyTagsError (Json_deserializers.too_many_tags_error_of_yojson tree path)
      | _, "TooManyUpdates" ->
          `TooManyUpdates (Json_deserializers.too_many_updates_of_yojson tree path)
      | _, "OpsItemConflictException" ->
          `OpsItemConflictException
            (Json_deserializers.ops_item_conflict_exception_of_yojson tree path)
      | _, "OpsItemInvalidParameterException" ->
          `OpsItemInvalidParameterException
            (Json_deserializers.ops_item_invalid_parameter_exception_of_yojson tree path)
      | _, "OpsItemLimitExceededException" ->
          `OpsItemLimitExceededException
            (Json_deserializers.ops_item_limit_exceeded_exception_of_yojson tree path)
      | _, "OpsItemNotFoundException" ->
          `OpsItemNotFoundException
            (Json_deserializers.ops_item_not_found_exception_of_yojson tree path)
      | _, "OpsItemRelatedItemAlreadyExistsException" ->
          `OpsItemRelatedItemAlreadyExistsException
            (Json_deserializers.ops_item_related_item_already_exists_exception_of_yojson tree path)
      | _, "DuplicateInstanceId" ->
          `DuplicateInstanceId (Json_deserializers.duplicate_instance_id_of_yojson tree path)
      | _, "InvalidCommandId" ->
          `InvalidCommandId (Json_deserializers.invalid_command_id_of_yojson tree path)
      | _, "InvalidInstanceId" ->
          `InvalidInstanceId (Json_deserializers.invalid_instance_id_of_yojson tree path)
      | _, "DoesNotExistException" ->
          `DoesNotExistException (Json_deserializers.does_not_exist_exception_of_yojson tree path)
      | _, "InvalidParameters" ->
          `InvalidParameters (Json_deserializers.invalid_parameters_of_yojson tree path)
      | _, "AssociationAlreadyExists" ->
          `AssociationAlreadyExists
            (Json_deserializers.association_already_exists_of_yojson tree path)
      | _, "AssociationLimitExceeded" ->
          `AssociationLimitExceeded
            (Json_deserializers.association_limit_exceeded_of_yojson tree path)
      | _, "InvalidDocument" ->
          `InvalidDocument (Json_deserializers.invalid_document_of_yojson tree path)
      | _, "InvalidDocumentVersion" ->
          `InvalidDocumentVersion (Json_deserializers.invalid_document_version_of_yojson tree path)
      | _, "InvalidOutputLocation" ->
          `InvalidOutputLocation (Json_deserializers.invalid_output_location_of_yojson tree path)
      | _, "InvalidSchedule" ->
          `InvalidSchedule (Json_deserializers.invalid_schedule_of_yojson tree path)
      | _, "InvalidTag" -> `InvalidTag (Json_deserializers.invalid_tag_of_yojson tree path)
      | _, "InvalidTarget" -> `InvalidTarget (Json_deserializers.invalid_target_of_yojson tree path)
      | _, "InvalidTargetMaps" ->
          `InvalidTargetMaps (Json_deserializers.invalid_target_maps_of_yojson tree path)
      | _, "UnsupportedPlatformType" ->
          `UnsupportedPlatformType
            (Json_deserializers.unsupported_platform_type_of_yojson tree path)
      | _, "DocumentAlreadyExists" ->
          `DocumentAlreadyExists (Json_deserializers.document_already_exists_of_yojson tree path)
      | _, "DocumentLimitExceeded" ->
          `DocumentLimitExceeded (Json_deserializers.document_limit_exceeded_of_yojson tree path)
      | _, "InvalidDocumentContent" ->
          `InvalidDocumentContent (Json_deserializers.invalid_document_content_of_yojson tree path)
      | _, "InvalidDocumentSchemaVersion" ->
          `InvalidDocumentSchemaVersion
            (Json_deserializers.invalid_document_schema_version_of_yojson tree path)
      | _, "MaxDocumentSizeExceeded" ->
          `MaxDocumentSizeExceeded
            (Json_deserializers.max_document_size_exceeded_of_yojson tree path)
      | _, "NoLongerSupportedException" ->
          `NoLongerSupportedException
            (Json_deserializers.no_longer_supported_exception_of_yojson tree path)
      | _, "IdempotentParameterMismatch" ->
          `IdempotentParameterMismatch
            (Json_deserializers.idempotent_parameter_mismatch_of_yojson tree path)
      | _, "ResourceLimitExceededException" ->
          `ResourceLimitExceededException
            (Json_deserializers.resource_limit_exceeded_exception_of_yojson tree path)
      | _, "OpsItemAccessDeniedException" ->
          `OpsItemAccessDeniedException
            (Json_deserializers.ops_item_access_denied_exception_of_yojson tree path)
      | _, "OpsItemAlreadyExistsException" ->
          `OpsItemAlreadyExistsException
            (Json_deserializers.ops_item_already_exists_exception_of_yojson tree path)
      | _, "OpsMetadataAlreadyExistsException" ->
          `OpsMetadataAlreadyExistsException
            (Json_deserializers.ops_metadata_already_exists_exception_of_yojson tree path)
      | _, "OpsMetadataInvalidArgumentException" ->
          `OpsMetadataInvalidArgumentException
            (Json_deserializers.ops_metadata_invalid_argument_exception_of_yojson tree path)
      | _, "OpsMetadataLimitExceededException" ->
          `OpsMetadataLimitExceededException
            (Json_deserializers.ops_metadata_limit_exceeded_exception_of_yojson tree path)
      | _, "OpsMetadataTooManyUpdatesException" ->
          `OpsMetadataTooManyUpdatesException
            (Json_deserializers.ops_metadata_too_many_updates_exception_of_yojson tree path)
      | _, "ResourceDataSyncAlreadyExistsException" ->
          `ResourceDataSyncAlreadyExistsException
            (Json_deserializers.resource_data_sync_already_exists_exception_of_yojson tree path)
      | _, "ResourceDataSyncCountExceededException" ->
          `ResourceDataSyncCountExceededException
            (Json_deserializers.resource_data_sync_count_exceeded_exception_of_yojson tree path)
      | _, "ResourceDataSyncInvalidConfigurationException" ->
          `ResourceDataSyncInvalidConfigurationException
            (Json_deserializers.resource_data_sync_invalid_configuration_exception_of_yojson tree
               path)
      | _, "InvalidActivation" ->
          `InvalidActivation (Json_deserializers.invalid_activation_of_yojson tree path)
      | _, "InvalidActivationId" ->
          `InvalidActivationId (Json_deserializers.invalid_activation_id_of_yojson tree path)
      | _, "AssociationDoesNotExist" ->
          `AssociationDoesNotExist
            (Json_deserializers.association_does_not_exist_of_yojson tree path)
      | _, "AssociatedInstances" ->
          `AssociatedInstances (Json_deserializers.associated_instances_of_yojson tree path)
      | _, "InvalidDocumentOperation" ->
          `InvalidDocumentOperation
            (Json_deserializers.invalid_document_operation_of_yojson tree path)
      | _, "InvalidDeleteInventoryParametersException" ->
          `InvalidDeleteInventoryParametersException
            (Json_deserializers.invalid_delete_inventory_parameters_exception_of_yojson tree path)
      | _, "InvalidInventoryRequestException" ->
          `InvalidInventoryRequestException
            (Json_deserializers.invalid_inventory_request_exception_of_yojson tree path)
      | _, "InvalidOptionException" ->
          `InvalidOptionException (Json_deserializers.invalid_option_exception_of_yojson tree path)
      | _, "InvalidTypeNameException" ->
          `InvalidTypeNameException
            (Json_deserializers.invalid_type_name_exception_of_yojson tree path)
      | _, "OpsMetadataNotFoundException" ->
          `OpsMetadataNotFoundException
            (Json_deserializers.ops_metadata_not_found_exception_of_yojson tree path)
      | _, "ParameterNotFound" ->
          `ParameterNotFound (Json_deserializers.parameter_not_found_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceDataSyncNotFoundException" ->
          `ResourceDataSyncNotFoundException
            (Json_deserializers.resource_data_sync_not_found_exception_of_yojson tree path)
      | _, "MalformedResourcePolicyDocumentException" ->
          `MalformedResourcePolicyDocumentException
            (Json_deserializers.malformed_resource_policy_document_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ResourcePolicyConflictException" ->
          `ResourcePolicyConflictException
            (Json_deserializers.resource_policy_conflict_exception_of_yojson tree path)
      | _, "ResourcePolicyInvalidParameterException" ->
          `ResourcePolicyInvalidParameterException
            (Json_deserializers.resource_policy_invalid_parameter_exception_of_yojson tree path)
      | _, "ResourcePolicyNotFoundException" ->
          `ResourcePolicyNotFoundException
            (Json_deserializers.resource_policy_not_found_exception_of_yojson tree path)
      | _, "TargetInUseException" ->
          `TargetInUseException (Json_deserializers.target_in_use_exception_of_yojson tree path)
      | _, "InvalidFilter" -> `InvalidFilter (Json_deserializers.invalid_filter_of_yojson tree path)
      | _, "InvalidNextToken" ->
          `InvalidNextToken (Json_deserializers.invalid_next_token_of_yojson tree path)
      | _, "InvalidAssociationVersion" ->
          `InvalidAssociationVersion
            (Json_deserializers.invalid_association_version_of_yojson tree path)
      | _, "AssociationExecutionDoesNotExist" ->
          `AssociationExecutionDoesNotExist
            (Json_deserializers.association_execution_does_not_exist_of_yojson tree path)
      | _, "InvalidFilterKey" ->
          `InvalidFilterKey (Json_deserializers.invalid_filter_key_of_yojson tree path)
      | _, "InvalidFilterValue" ->
          `InvalidFilterValue (Json_deserializers.invalid_filter_value_of_yojson tree path)
      | _, "AutomationExecutionNotFoundException" ->
          `AutomationExecutionNotFoundException
            (Json_deserializers.automation_execution_not_found_exception_of_yojson tree path)
      | _, "InvalidPermissionType" ->
          `InvalidPermissionType (Json_deserializers.invalid_permission_type_of_yojson tree path)
      | _, "UnsupportedOperatingSystem" ->
          `UnsupportedOperatingSystem
            (Json_deserializers.unsupported_operating_system_of_yojson tree path)
      | _, "InvalidInstanceInformationFilterValue" ->
          `InvalidInstanceInformationFilterValue
            (Json_deserializers.invalid_instance_information_filter_value_of_yojson tree path)
      | _, "InvalidInstancePropertyFilterValue" ->
          `InvalidInstancePropertyFilterValue
            (Json_deserializers.invalid_instance_property_filter_value_of_yojson tree path)
      | _, "InvalidDeletionIdException" ->
          `InvalidDeletionIdException
            (Json_deserializers.invalid_deletion_id_exception_of_yojson tree path)
      | _, "InvalidFilterOption" ->
          `InvalidFilterOption (Json_deserializers.invalid_filter_option_of_yojson tree path)
      | _, "OpsItemRelatedItemAssociationNotFoundException" ->
          `OpsItemRelatedItemAssociationNotFoundException
            (Json_deserializers.ops_item_related_item_association_not_found_exception_of_yojson tree
               path)
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _, "InvalidDocumentType" ->
          `InvalidDocumentType (Json_deserializers.invalid_document_type_of_yojson tree path)
      | _, "UnsupportedCalendarException" ->
          `UnsupportedCalendarException
            (Json_deserializers.unsupported_calendar_exception_of_yojson tree path)
      | _, "InvalidPluginName" ->
          `InvalidPluginName (Json_deserializers.invalid_plugin_name_of_yojson tree path)
      | _, "InvocationDoesNotExist" ->
          `InvocationDoesNotExist (Json_deserializers.invocation_does_not_exist_of_yojson tree path)
      | _, "UnsupportedFeatureRequiredException" ->
          `UnsupportedFeatureRequiredException
            (Json_deserializers.unsupported_feature_required_exception_of_yojson tree path)
      | _, "InvalidAggregatorException" ->
          `InvalidAggregatorException
            (Json_deserializers.invalid_aggregator_exception_of_yojson tree path)
      | _, "InvalidInventoryGroupException" ->
          `InvalidInventoryGroupException
            (Json_deserializers.invalid_inventory_group_exception_of_yojson tree path)
      | _, "InvalidResultAttributeException" ->
          `InvalidResultAttributeException
            (Json_deserializers.invalid_result_attribute_exception_of_yojson tree path)
      | _, "InvalidKeyId" -> `InvalidKeyId (Json_deserializers.invalid_key_id_of_yojson tree path)
      | _, "ParameterVersionNotFound" ->
          `ParameterVersionNotFound
            (Json_deserializers.parameter_version_not_found_of_yojson tree path)
      | _, "ServiceSettingNotFound" ->
          `ServiceSettingNotFound (Json_deserializers.service_setting_not_found_of_yojson tree path)
      | _, "ParameterVersionLabelLimitExceeded" ->
          `ParameterVersionLabelLimitExceeded
            (Json_deserializers.parameter_version_label_limit_exceeded_of_yojson tree path)
      | _, "UnsupportedOperationException" ->
          `UnsupportedOperationException
            (Json_deserializers.unsupported_operation_exception_of_yojson tree path)
      | _, "DocumentPermissionLimit" ->
          `DocumentPermissionLimit
            (Json_deserializers.document_permission_limit_of_yojson tree path)
      | _, "ComplianceTypeCountLimitExceededException" ->
          `ComplianceTypeCountLimitExceededException
            (Json_deserializers.compliance_type_count_limit_exceeded_exception_of_yojson tree path)
      | _, "InvalidItemContentException" ->
          `InvalidItemContentException
            (Json_deserializers.invalid_item_content_exception_of_yojson tree path)
      | _, "ItemSizeLimitExceededException" ->
          `ItemSizeLimitExceededException
            (Json_deserializers.item_size_limit_exceeded_exception_of_yojson tree path)
      | _, "TotalSizeLimitExceededException" ->
          `TotalSizeLimitExceededException
            (Json_deserializers.total_size_limit_exceeded_exception_of_yojson tree path)
      | _, "CustomSchemaCountLimitExceededException" ->
          `CustomSchemaCountLimitExceededException
            (Json_deserializers.custom_schema_count_limit_exceeded_exception_of_yojson tree path)
      | _, "InvalidInventoryItemContextException" ->
          `InvalidInventoryItemContextException
            (Json_deserializers.invalid_inventory_item_context_exception_of_yojson tree path)
      | _, "ItemContentMismatchException" ->
          `ItemContentMismatchException
            (Json_deserializers.item_content_mismatch_exception_of_yojson tree path)
      | _, "SubTypeCountLimitExceededException" ->
          `SubTypeCountLimitExceededException
            (Json_deserializers.sub_type_count_limit_exceeded_exception_of_yojson tree path)
      | _, "UnsupportedInventoryItemContextException" ->
          `UnsupportedInventoryItemContextException
            (Json_deserializers.unsupported_inventory_item_context_exception_of_yojson tree path)
      | _, "UnsupportedInventorySchemaVersionException" ->
          `UnsupportedInventorySchemaVersionException
            (Json_deserializers.unsupported_inventory_schema_version_exception_of_yojson tree path)
      | _, "HierarchyLevelLimitExceededException" ->
          `HierarchyLevelLimitExceededException
            (Json_deserializers.hierarchy_level_limit_exceeded_exception_of_yojson tree path)
      | _, "HierarchyTypeMismatchException" ->
          `HierarchyTypeMismatchException
            (Json_deserializers.hierarchy_type_mismatch_exception_of_yojson tree path)
      | _, "IncompatiblePolicyException" ->
          `IncompatiblePolicyException
            (Json_deserializers.incompatible_policy_exception_of_yojson tree path)
      | _, "InvalidAllowedPatternException" ->
          `InvalidAllowedPatternException
            (Json_deserializers.invalid_allowed_pattern_exception_of_yojson tree path)
      | _, "InvalidPolicyAttributeException" ->
          `InvalidPolicyAttributeException
            (Json_deserializers.invalid_policy_attribute_exception_of_yojson tree path)
      | _, "InvalidPolicyTypeException" ->
          `InvalidPolicyTypeException
            (Json_deserializers.invalid_policy_type_exception_of_yojson tree path)
      | _, "ParameterAlreadyExists" ->
          `ParameterAlreadyExists (Json_deserializers.parameter_already_exists_of_yojson tree path)
      | _, "ParameterLimitExceeded" ->
          `ParameterLimitExceeded (Json_deserializers.parameter_limit_exceeded_of_yojson tree path)
      | _, "ParameterMaxVersionLimitExceeded" ->
          `ParameterMaxVersionLimitExceeded
            (Json_deserializers.parameter_max_version_limit_exceeded_of_yojson tree path)
      | _, "ParameterPatternMismatchException" ->
          `ParameterPatternMismatchException
            (Json_deserializers.parameter_pattern_mismatch_exception_of_yojson tree path)
      | _, "PoliciesLimitExceededException" ->
          `PoliciesLimitExceededException
            (Json_deserializers.policies_limit_exceeded_exception_of_yojson tree path)
      | _, "UnsupportedParameterType" ->
          `UnsupportedParameterType
            (Json_deserializers.unsupported_parameter_type_of_yojson tree path)
      | _, "ResourcePolicyLimitExceededException" ->
          `ResourcePolicyLimitExceededException
            (Json_deserializers.resource_policy_limit_exceeded_exception_of_yojson tree path)
      | _, "AlreadyExistsException" ->
          `AlreadyExistsException (Json_deserializers.already_exists_exception_of_yojson tree path)
      | _, "FeatureNotAvailableException" ->
          `FeatureNotAvailableException
            (Json_deserializers.feature_not_available_exception_of_yojson tree path)
      | _, "AutomationStepNotFoundException" ->
          `AutomationStepNotFoundException
            (Json_deserializers.automation_step_not_found_exception_of_yojson tree path)
      | _, "InvalidAutomationSignalException" ->
          `InvalidAutomationSignalException
            (Json_deserializers.invalid_automation_signal_exception_of_yojson tree path)
      | _, "InvalidNotificationConfig" ->
          `InvalidNotificationConfig
            (Json_deserializers.invalid_notification_config_of_yojson tree path)
      | _, "InvalidOutputFolder" ->
          `InvalidOutputFolder (Json_deserializers.invalid_output_folder_of_yojson tree path)
      | _, "InvalidRole" -> `InvalidRole (Json_deserializers.invalid_role_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "InvalidAssociation" ->
          `InvalidAssociation (Json_deserializers.invalid_association_of_yojson tree path)
      | _, "AutomationDefinitionNotFoundException" ->
          `AutomationDefinitionNotFoundException
            (Json_deserializers.automation_definition_not_found_exception_of_yojson tree path)
      | _, "AutomationDefinitionVersionNotFoundException" ->
          `AutomationDefinitionVersionNotFoundException
            (Json_deserializers.automation_definition_version_not_found_exception_of_yojson tree
               path)
      | _, "AutomationExecutionLimitExceededException" ->
          `AutomationExecutionLimitExceededException
            (Json_deserializers.automation_execution_limit_exceeded_exception_of_yojson tree path)
      | _, "InvalidAutomationExecutionParametersException" ->
          `InvalidAutomationExecutionParametersException
            (Json_deserializers.invalid_automation_execution_parameters_exception_of_yojson tree
               path)
      | _, "AutomationDefinitionNotApprovedException" ->
          `AutomationDefinitionNotApprovedException
            (Json_deserializers.automation_definition_not_approved_exception_of_yojson tree path)
      | _, "TargetNotConnected" ->
          `TargetNotConnected (Json_deserializers.target_not_connected_of_yojson tree path)
      | _, "InvalidAutomationStatusUpdateException" ->
          `InvalidAutomationStatusUpdateException
            (Json_deserializers.invalid_automation_status_update_exception_of_yojson tree path)
      | _, "AssociationVersionLimitExceeded" ->
          `AssociationVersionLimitExceeded
            (Json_deserializers.association_version_limit_exceeded_of_yojson tree path)
      | _, "InvalidUpdate" -> `InvalidUpdate (Json_deserializers.invalid_update_of_yojson tree path)
      | _, "StatusUnchanged" ->
          `StatusUnchanged (Json_deserializers.status_unchanged_of_yojson tree path)
      | _, "DocumentVersionLimitExceeded" ->
          `DocumentVersionLimitExceeded
            (Json_deserializers.document_version_limit_exceeded_of_yojson tree path)
      | _, "DuplicateDocumentContent" ->
          `DuplicateDocumentContent
            (Json_deserializers.duplicate_document_content_of_yojson tree path)
      | _, "DuplicateDocumentVersionName" ->
          `DuplicateDocumentVersionName
            (Json_deserializers.duplicate_document_version_name_of_yojson tree path)
      | _, "OpsMetadataKeyLimitExceededException" ->
          `OpsMetadataKeyLimitExceededException
            (Json_deserializers.ops_metadata_key_limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceDataSyncConflictException" ->
          `ResourceDataSyncConflictException
            (Json_deserializers.resource_data_sync_conflict_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)
end

module AddTagsToResource = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidResourceId of invalid_resource_id
    | `InvalidResourceType of invalid_resource_type
    | `TooManyTagsError of too_many_tags_error
    | `TooManyUpdates of too_many_updates ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : add_tags_to_resource_request) -> [])
      ~input_serializer:(fun (request : add_tags_to_resource_request) ->
        Json_serializers.add_tags_to_resource_request_to_yojson request)
      ~shape_name:"AmazonSSM.AddTagsToResource" ~service
      ~output_deserializer:Json_deserializers.add_tags_to_resource_result_of_yojson
      ~error_deserializer

  let request context (request : add_tags_to_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : add_tags_to_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module AssociateOpsItemRelatedItem = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `OpsItemConflictException of ops_item_conflict_exception
    | `OpsItemInvalidParameterException of ops_item_invalid_parameter_exception
    | `OpsItemLimitExceededException of ops_item_limit_exceeded_exception
    | `OpsItemNotFoundException of ops_item_not_found_exception
    | `OpsItemRelatedItemAlreadyExistsException of ops_item_related_item_already_exists_exception
    ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : associate_ops_item_related_item_request) -> [])
      ~input_serializer:(fun (request : associate_ops_item_related_item_request) ->
        Json_serializers.associate_ops_item_related_item_request_to_yojson request)
      ~shape_name:"AmazonSSM.AssociateOpsItemRelatedItem" ~service
      ~output_deserializer:Json_deserializers.associate_ops_item_related_item_response_of_yojson
      ~error_deserializer

  let request context (request : associate_ops_item_related_item_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : associate_ops_item_related_item_request) =
    Smaws_Lib.Direct.call context operation request
end

module CancelCommand = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DuplicateInstanceId of duplicate_instance_id
    | `InternalServerError of internal_server_error
    | `InvalidCommandId of invalid_command_id
    | `InvalidInstanceId of invalid_instance_id ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : cancel_command_request) -> [])
      ~input_serializer:(fun (request : cancel_command_request) ->
        Json_serializers.cancel_command_request_to_yojson request)
      ~shape_name:"AmazonSSM.CancelCommand" ~service
      ~output_deserializer:Json_deserializers.cancel_command_result_of_yojson ~error_deserializer

  let request context (request : cancel_command_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : cancel_command_request) =
    Smaws_Lib.Direct.call context operation request
end

module CancelMaintenanceWindowExecution = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DoesNotExistException of does_not_exist_exception
    | `InternalServerError of internal_server_error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : cancel_maintenance_window_execution_request) -> [])
      ~input_serializer:(fun (request : cancel_maintenance_window_execution_request) ->
        Json_serializers.cancel_maintenance_window_execution_request_to_yojson request)
      ~shape_name:"AmazonSSM.CancelMaintenanceWindowExecution" ~service
      ~output_deserializer:Json_deserializers.cancel_maintenance_window_execution_result_of_yojson
      ~error_deserializer

  let request context (request : cancel_maintenance_window_execution_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : cancel_maintenance_window_execution_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateActivation = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidParameters of invalid_parameters ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_activation_request) -> [])
      ~input_serializer:(fun (request : create_activation_request) ->
        Json_serializers.create_activation_request_to_yojson request)
      ~shape_name:"AmazonSSM.CreateActivation" ~service
      ~output_deserializer:Json_deserializers.create_activation_result_of_yojson ~error_deserializer

  let request context (request : create_activation_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_activation_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateAssociation = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AssociationAlreadyExists of association_already_exists
    | `AssociationLimitExceeded of association_limit_exceeded
    | `InternalServerError of internal_server_error
    | `InvalidDocument of invalid_document
    | `InvalidDocumentVersion of invalid_document_version
    | `InvalidInstanceId of invalid_instance_id
    | `InvalidOutputLocation of invalid_output_location
    | `InvalidParameters of invalid_parameters
    | `InvalidSchedule of invalid_schedule
    | `InvalidTag of invalid_tag
    | `InvalidTarget of invalid_target
    | `InvalidTargetMaps of invalid_target_maps
    | `UnsupportedPlatformType of unsupported_platform_type ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_association_request) -> [])
      ~input_serializer:(fun (request : create_association_request) ->
        Json_serializers.create_association_request_to_yojson request)
      ~shape_name:"AmazonSSM.CreateAssociation" ~service
      ~output_deserializer:Json_deserializers.create_association_result_of_yojson
      ~error_deserializer

  let request context (request : create_association_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_association_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateAssociationBatch = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AssociationLimitExceeded of association_limit_exceeded
    | `DuplicateInstanceId of duplicate_instance_id
    | `InternalServerError of internal_server_error
    | `InvalidDocument of invalid_document
    | `InvalidDocumentVersion of invalid_document_version
    | `InvalidInstanceId of invalid_instance_id
    | `InvalidOutputLocation of invalid_output_location
    | `InvalidParameters of invalid_parameters
    | `InvalidSchedule of invalid_schedule
    | `InvalidTarget of invalid_target
    | `InvalidTargetMaps of invalid_target_maps
    | `UnsupportedPlatformType of unsupported_platform_type ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_association_batch_request) -> [])
      ~input_serializer:(fun (request : create_association_batch_request) ->
        Json_serializers.create_association_batch_request_to_yojson request)
      ~shape_name:"AmazonSSM.CreateAssociationBatch" ~service
      ~output_deserializer:Json_deserializers.create_association_batch_result_of_yojson
      ~error_deserializer

  let request context (request : create_association_batch_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_association_batch_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateDocument = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DocumentAlreadyExists of document_already_exists
    | `DocumentLimitExceeded of document_limit_exceeded
    | `InternalServerError of internal_server_error
    | `InvalidDocumentContent of invalid_document_content
    | `InvalidDocumentSchemaVersion of invalid_document_schema_version
    | `MaxDocumentSizeExceeded of max_document_size_exceeded
    | `NoLongerSupportedException of no_longer_supported_exception
    | `TooManyUpdates of too_many_updates ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_document_request) -> [])
      ~input_serializer:(fun (request : create_document_request) ->
        Json_serializers.create_document_request_to_yojson request)
      ~shape_name:"AmazonSSM.CreateDocument" ~service
      ~output_deserializer:Json_deserializers.create_document_result_of_yojson ~error_deserializer

  let request context (request : create_document_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_document_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateMaintenanceWindow = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `IdempotentParameterMismatch of idempotent_parameter_mismatch
    | `InternalServerError of internal_server_error
    | `ResourceLimitExceededException of resource_limit_exceeded_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_maintenance_window_request) -> [])
      ~input_serializer:(fun (request : create_maintenance_window_request) ->
        Json_serializers.create_maintenance_window_request_to_yojson request)
      ~shape_name:"AmazonSSM.CreateMaintenanceWindow" ~service
      ~output_deserializer:Json_deserializers.create_maintenance_window_result_of_yojson
      ~error_deserializer

  let request context (request : create_maintenance_window_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_maintenance_window_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateOpsItem = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `OpsItemAccessDeniedException of ops_item_access_denied_exception
    | `OpsItemAlreadyExistsException of ops_item_already_exists_exception
    | `OpsItemInvalidParameterException of ops_item_invalid_parameter_exception
    | `OpsItemLimitExceededException of ops_item_limit_exceeded_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_ops_item_request) -> [])
      ~input_serializer:(fun (request : create_ops_item_request) ->
        Json_serializers.create_ops_item_request_to_yojson request)
      ~shape_name:"AmazonSSM.CreateOpsItem" ~service
      ~output_deserializer:Json_deserializers.create_ops_item_response_of_yojson ~error_deserializer

  let request context (request : create_ops_item_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_ops_item_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateOpsMetadata = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `OpsMetadataAlreadyExistsException of ops_metadata_already_exists_exception
    | `OpsMetadataInvalidArgumentException of ops_metadata_invalid_argument_exception
    | `OpsMetadataLimitExceededException of ops_metadata_limit_exceeded_exception
    | `OpsMetadataTooManyUpdatesException of ops_metadata_too_many_updates_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_ops_metadata_request) -> [])
      ~input_serializer:(fun (request : create_ops_metadata_request) ->
        Json_serializers.create_ops_metadata_request_to_yojson request)
      ~shape_name:"AmazonSSM.CreateOpsMetadata" ~service
      ~output_deserializer:Json_deserializers.create_ops_metadata_result_of_yojson
      ~error_deserializer

  let request context (request : create_ops_metadata_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_ops_metadata_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreatePatchBaseline = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `IdempotentParameterMismatch of idempotent_parameter_mismatch
    | `InternalServerError of internal_server_error
    | `ResourceLimitExceededException of resource_limit_exceeded_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_patch_baseline_request) -> [])
      ~input_serializer:(fun (request : create_patch_baseline_request) ->
        Json_serializers.create_patch_baseline_request_to_yojson request)
      ~shape_name:"AmazonSSM.CreatePatchBaseline" ~service
      ~output_deserializer:Json_deserializers.create_patch_baseline_result_of_yojson
      ~error_deserializer

  let request context (request : create_patch_baseline_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_patch_baseline_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateResourceDataSync = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `ResourceDataSyncAlreadyExistsException of resource_data_sync_already_exists_exception
    | `ResourceDataSyncCountExceededException of resource_data_sync_count_exceeded_exception
    | `ResourceDataSyncInvalidConfigurationException of
      resource_data_sync_invalid_configuration_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_resource_data_sync_request) -> [])
      ~input_serializer:(fun (request : create_resource_data_sync_request) ->
        Json_serializers.create_resource_data_sync_request_to_yojson request)
      ~shape_name:"AmazonSSM.CreateResourceDataSync" ~service
      ~output_deserializer:Json_deserializers.create_resource_data_sync_result_of_yojson
      ~error_deserializer

  let request context (request : create_resource_data_sync_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_resource_data_sync_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteActivation = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidActivation of invalid_activation
    | `InvalidActivationId of invalid_activation_id
    | `TooManyUpdates of too_many_updates ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_activation_request) -> [])
      ~input_serializer:(fun (request : delete_activation_request) ->
        Json_serializers.delete_activation_request_to_yojson request)
      ~shape_name:"AmazonSSM.DeleteActivation" ~service
      ~output_deserializer:Json_deserializers.delete_activation_result_of_yojson ~error_deserializer

  let request context (request : delete_activation_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_activation_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteAssociation = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AssociationDoesNotExist of association_does_not_exist
    | `InternalServerError of internal_server_error
    | `InvalidDocument of invalid_document
    | `InvalidInstanceId of invalid_instance_id
    | `TooManyUpdates of too_many_updates ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_association_request) -> [])
      ~input_serializer:(fun (request : delete_association_request) ->
        Json_serializers.delete_association_request_to_yojson request)
      ~shape_name:"AmazonSSM.DeleteAssociation" ~service
      ~output_deserializer:Json_deserializers.delete_association_result_of_yojson
      ~error_deserializer

  let request context (request : delete_association_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_association_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteDocument = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AssociatedInstances of associated_instances
    | `InternalServerError of internal_server_error
    | `InvalidDocument of invalid_document
    | `InvalidDocumentOperation of invalid_document_operation
    | `TooManyUpdates of too_many_updates ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_document_request) -> [])
      ~input_serializer:(fun (request : delete_document_request) ->
        Json_serializers.delete_document_request_to_yojson request)
      ~shape_name:"AmazonSSM.DeleteDocument" ~service
      ~output_deserializer:Json_deserializers.delete_document_result_of_yojson ~error_deserializer

  let request context (request : delete_document_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_document_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteInventory = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidDeleteInventoryParametersException of invalid_delete_inventory_parameters_exception
    | `InvalidInventoryRequestException of invalid_inventory_request_exception
    | `InvalidOptionException of invalid_option_exception
    | `InvalidTypeNameException of invalid_type_name_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_inventory_request) -> [])
      ~input_serializer:(fun (request : delete_inventory_request) ->
        Json_serializers.delete_inventory_request_to_yojson request)
      ~shape_name:"AmazonSSM.DeleteInventory" ~service
      ~output_deserializer:Json_deserializers.delete_inventory_result_of_yojson ~error_deserializer

  let request context (request : delete_inventory_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_inventory_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteMaintenanceWindow = struct
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `InternalServerError of internal_server_error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_maintenance_window_request) -> [])
      ~input_serializer:(fun (request : delete_maintenance_window_request) ->
        Json_serializers.delete_maintenance_window_request_to_yojson request)
      ~shape_name:"AmazonSSM.DeleteMaintenanceWindow" ~service
      ~output_deserializer:Json_deserializers.delete_maintenance_window_result_of_yojson
      ~error_deserializer

  let request context (request : delete_maintenance_window_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_maintenance_window_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteOpsItem = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `OpsItemInvalidParameterException of ops_item_invalid_parameter_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_ops_item_request) -> [])
      ~input_serializer:(fun (request : delete_ops_item_request) ->
        Json_serializers.delete_ops_item_request_to_yojson request)
      ~shape_name:"AmazonSSM.DeleteOpsItem" ~service
      ~output_deserializer:Json_deserializers.delete_ops_item_response_of_yojson ~error_deserializer

  let request context (request : delete_ops_item_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_ops_item_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteOpsMetadata = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `OpsMetadataInvalidArgumentException of ops_metadata_invalid_argument_exception
    | `OpsMetadataNotFoundException of ops_metadata_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_ops_metadata_request) -> [])
      ~input_serializer:(fun (request : delete_ops_metadata_request) ->
        Json_serializers.delete_ops_metadata_request_to_yojson request)
      ~shape_name:"AmazonSSM.DeleteOpsMetadata" ~service
      ~output_deserializer:Json_deserializers.delete_ops_metadata_result_of_yojson
      ~error_deserializer

  let request context (request : delete_ops_metadata_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_ops_metadata_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteParameter = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `ParameterNotFound of parameter_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_parameter_request) -> [])
      ~input_serializer:(fun (request : delete_parameter_request) ->
        Json_serializers.delete_parameter_request_to_yojson request)
      ~shape_name:"AmazonSSM.DeleteParameter" ~service
      ~output_deserializer:Json_deserializers.delete_parameter_result_of_yojson ~error_deserializer

  let request context (request : delete_parameter_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_parameter_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteParameters = struct
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `InternalServerError of internal_server_error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_parameters_request) -> [])
      ~input_serializer:(fun (request : delete_parameters_request) ->
        Json_serializers.delete_parameters_request_to_yojson request)
      ~shape_name:"AmazonSSM.DeleteParameters" ~service
      ~output_deserializer:Json_deserializers.delete_parameters_result_of_yojson ~error_deserializer

  let request context (request : delete_parameters_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_parameters_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeletePatchBaseline = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `ResourceInUseException of resource_in_use_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_patch_baseline_request) -> [])
      ~input_serializer:(fun (request : delete_patch_baseline_request) ->
        Json_serializers.delete_patch_baseline_request_to_yojson request)
      ~shape_name:"AmazonSSM.DeletePatchBaseline" ~service
      ~output_deserializer:Json_deserializers.delete_patch_baseline_result_of_yojson
      ~error_deserializer

  let request context (request : delete_patch_baseline_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_patch_baseline_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteResourceDataSync = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `ResourceDataSyncInvalidConfigurationException of
      resource_data_sync_invalid_configuration_exception
    | `ResourceDataSyncNotFoundException of resource_data_sync_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_resource_data_sync_request) -> [])
      ~input_serializer:(fun (request : delete_resource_data_sync_request) ->
        Json_serializers.delete_resource_data_sync_request_to_yojson request)
      ~shape_name:"AmazonSSM.DeleteResourceDataSync" ~service
      ~output_deserializer:Json_deserializers.delete_resource_data_sync_result_of_yojson
      ~error_deserializer

  let request context (request : delete_resource_data_sync_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_resource_data_sync_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteResourcePolicy = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `MalformedResourcePolicyDocumentException of malformed_resource_policy_document_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ResourcePolicyConflictException of resource_policy_conflict_exception
    | `ResourcePolicyInvalidParameterException of resource_policy_invalid_parameter_exception
    | `ResourcePolicyNotFoundException of resource_policy_not_found_exception ]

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
      ~shape_name:"AmazonSSM.DeleteResourcePolicy" ~service
      ~output_deserializer:Json_deserializers.delete_resource_policy_response_of_yojson
      ~error_deserializer

  let request context (request : delete_resource_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_resource_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeregisterManagedInstance = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidInstanceId of invalid_instance_id ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : deregister_managed_instance_request) -> [])
      ~input_serializer:(fun (request : deregister_managed_instance_request) ->
        Json_serializers.deregister_managed_instance_request_to_yojson request)
      ~shape_name:"AmazonSSM.DeregisterManagedInstance" ~service
      ~output_deserializer:Json_deserializers.deregister_managed_instance_result_of_yojson
      ~error_deserializer

  let request context (request : deregister_managed_instance_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : deregister_managed_instance_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeregisterPatchBaselineForPatchGroup = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidResourceId of invalid_resource_id ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : deregister_patch_baseline_for_patch_group_request) -> [])
      ~input_serializer:(fun (request : deregister_patch_baseline_for_patch_group_request) ->
        Json_serializers.deregister_patch_baseline_for_patch_group_request_to_yojson request)
      ~shape_name:"AmazonSSM.DeregisterPatchBaselineForPatchGroup" ~service
      ~output_deserializer:
        Json_deserializers.deregister_patch_baseline_for_patch_group_result_of_yojson
      ~error_deserializer

  let request context (request : deregister_patch_baseline_for_patch_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : deregister_patch_baseline_for_patch_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeregisterTargetFromMaintenanceWindow = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DoesNotExistException of does_not_exist_exception
    | `InternalServerError of internal_server_error
    | `TargetInUseException of target_in_use_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : deregister_target_from_maintenance_window_request) -> [])
      ~input_serializer:(fun (request : deregister_target_from_maintenance_window_request) ->
        Json_serializers.deregister_target_from_maintenance_window_request_to_yojson request)
      ~shape_name:"AmazonSSM.DeregisterTargetFromMaintenanceWindow" ~service
      ~output_deserializer:
        Json_deserializers.deregister_target_from_maintenance_window_result_of_yojson
      ~error_deserializer

  let request context (request : deregister_target_from_maintenance_window_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : deregister_target_from_maintenance_window_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeregisterTaskFromMaintenanceWindow = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DoesNotExistException of does_not_exist_exception
    | `InternalServerError of internal_server_error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : deregister_task_from_maintenance_window_request) -> [])
      ~input_serializer:(fun (request : deregister_task_from_maintenance_window_request) ->
        Json_serializers.deregister_task_from_maintenance_window_request_to_yojson request)
      ~shape_name:"AmazonSSM.DeregisterTaskFromMaintenanceWindow" ~service
      ~output_deserializer:
        Json_deserializers.deregister_task_from_maintenance_window_result_of_yojson
      ~error_deserializer

  let request context (request : deregister_task_from_maintenance_window_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : deregister_task_from_maintenance_window_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeActivations = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidFilter of invalid_filter
    | `InvalidNextToken of invalid_next_token ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_activations_request) -> [])
      ~input_serializer:(fun (request : describe_activations_request) ->
        Json_serializers.describe_activations_request_to_yojson request)
      ~shape_name:"AmazonSSM.DescribeActivations" ~service
      ~output_deserializer:Json_deserializers.describe_activations_result_of_yojson
      ~error_deserializer

  let request context (request : describe_activations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_activations_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_activations_request) (output : describe_activations_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_activations_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_activations_result) =
    match output.activation_list with Some items -> items | None -> []
end

module DescribeAssociation = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AssociationDoesNotExist of association_does_not_exist
    | `InternalServerError of internal_server_error
    | `InvalidAssociationVersion of invalid_association_version
    | `InvalidDocument of invalid_document
    | `InvalidInstanceId of invalid_instance_id ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_association_request) -> [])
      ~input_serializer:(fun (request : describe_association_request) ->
        Json_serializers.describe_association_request_to_yojson request)
      ~shape_name:"AmazonSSM.DescribeAssociation" ~service
      ~output_deserializer:Json_deserializers.describe_association_result_of_yojson
      ~error_deserializer

  let request context (request : describe_association_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_association_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeAssociationExecutionTargets = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AssociationDoesNotExist of association_does_not_exist
    | `AssociationExecutionDoesNotExist of association_execution_does_not_exist
    | `InternalServerError of internal_server_error
    | `InvalidNextToken of invalid_next_token ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_association_execution_targets_request) -> [])
      ~input_serializer:(fun (request : describe_association_execution_targets_request) ->
        Json_serializers.describe_association_execution_targets_request_to_yojson request)
      ~shape_name:"AmazonSSM.DescribeAssociationExecutionTargets" ~service
      ~output_deserializer:
        Json_deserializers.describe_association_execution_targets_result_of_yojson
      ~error_deserializer

  let request context (request : describe_association_execution_targets_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_association_execution_targets_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_association_execution_targets_request)
          (output : describe_association_execution_targets_result)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_association_execution_targets_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_association_execution_targets_result) =
    match output.association_execution_targets with Some items -> items | None -> []
end

module DescribeAssociationExecutions = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AssociationDoesNotExist of association_does_not_exist
    | `InternalServerError of internal_server_error
    | `InvalidNextToken of invalid_next_token ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_association_executions_request) -> [])
      ~input_serializer:(fun (request : describe_association_executions_request) ->
        Json_serializers.describe_association_executions_request_to_yojson request)
      ~shape_name:"AmazonSSM.DescribeAssociationExecutions" ~service
      ~output_deserializer:Json_deserializers.describe_association_executions_result_of_yojson
      ~error_deserializer

  let request context (request : describe_association_executions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_association_executions_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_association_executions_request)
          (output : describe_association_executions_result)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_association_executions_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_association_executions_result) =
    match output.association_executions with Some items -> items | None -> []
end

module DescribeAutomationExecutions = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidFilterKey of invalid_filter_key
    | `InvalidFilterValue of invalid_filter_value
    | `InvalidNextToken of invalid_next_token ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_automation_executions_request) -> [])
      ~input_serializer:(fun (request : describe_automation_executions_request) ->
        Json_serializers.describe_automation_executions_request_to_yojson request)
      ~shape_name:"AmazonSSM.DescribeAutomationExecutions" ~service
      ~output_deserializer:Json_deserializers.describe_automation_executions_result_of_yojson
      ~error_deserializer

  let request context (request : describe_automation_executions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_automation_executions_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_automation_executions_request)
          (output : describe_automation_executions_result)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_automation_executions_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_automation_executions_result) =
    match output.automation_execution_metadata_list with Some items -> items | None -> []
end

module DescribeAutomationStepExecutions = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AutomationExecutionNotFoundException of automation_execution_not_found_exception
    | `InternalServerError of internal_server_error
    | `InvalidFilterKey of invalid_filter_key
    | `InvalidFilterValue of invalid_filter_value
    | `InvalidNextToken of invalid_next_token ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_automation_step_executions_request) -> [])
      ~input_serializer:(fun (request : describe_automation_step_executions_request) ->
        Json_serializers.describe_automation_step_executions_request_to_yojson request)
      ~shape_name:"AmazonSSM.DescribeAutomationStepExecutions" ~service
      ~output_deserializer:Json_deserializers.describe_automation_step_executions_result_of_yojson
      ~error_deserializer

  let request context (request : describe_automation_step_executions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_automation_step_executions_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_automation_step_executions_request)
          (output : describe_automation_step_executions_result)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_automation_step_executions_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_automation_step_executions_result) =
    match output.step_executions with Some items -> items | None -> []
end

module DescribeAvailablePatches = struct
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `InternalServerError of internal_server_error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_available_patches_request) -> [])
      ~input_serializer:(fun (request : describe_available_patches_request) ->
        Json_serializers.describe_available_patches_request_to_yojson request)
      ~shape_name:"AmazonSSM.DescribeAvailablePatches" ~service
      ~output_deserializer:Json_deserializers.describe_available_patches_result_of_yojson
      ~error_deserializer

  let request context (request : describe_available_patches_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_available_patches_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_available_patches_request)
          (output : describe_available_patches_result)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_available_patches_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_available_patches_result) =
    match output.patches with Some items -> items | None -> []
end

module DescribeDocument = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidDocument of invalid_document
    | `InvalidDocumentVersion of invalid_document_version ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_document_request) -> [])
      ~input_serializer:(fun (request : describe_document_request) ->
        Json_serializers.describe_document_request_to_yojson request)
      ~shape_name:"AmazonSSM.DescribeDocument" ~service
      ~output_deserializer:Json_deserializers.describe_document_result_of_yojson ~error_deserializer

  let request context (request : describe_document_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_document_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeDocumentPermission = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidDocument of invalid_document
    | `InvalidDocumentOperation of invalid_document_operation
    | `InvalidNextToken of invalid_next_token
    | `InvalidPermissionType of invalid_permission_type ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_document_permission_request) -> [])
      ~input_serializer:(fun (request : describe_document_permission_request) ->
        Json_serializers.describe_document_permission_request_to_yojson request)
      ~shape_name:"AmazonSSM.DescribeDocumentPermission" ~service
      ~output_deserializer:Json_deserializers.describe_document_permission_response_of_yojson
      ~error_deserializer

  let request context (request : describe_document_permission_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_document_permission_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeEffectiveInstanceAssociations = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidInstanceId of invalid_instance_id
    | `InvalidNextToken of invalid_next_token ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_effective_instance_associations_request) -> [])
      ~input_serializer:(fun (request : describe_effective_instance_associations_request) ->
        Json_serializers.describe_effective_instance_associations_request_to_yojson request)
      ~shape_name:"AmazonSSM.DescribeEffectiveInstanceAssociations" ~service
      ~output_deserializer:
        Json_deserializers.describe_effective_instance_associations_result_of_yojson
      ~error_deserializer

  let request context (request : describe_effective_instance_associations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_effective_instance_associations_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_effective_instance_associations_request)
          (output : describe_effective_instance_associations_result)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_effective_instance_associations_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_effective_instance_associations_result) =
    match output.associations with Some items -> items | None -> []
end

module DescribeEffectivePatchesForPatchBaseline = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DoesNotExistException of does_not_exist_exception
    | `InternalServerError of internal_server_error
    | `InvalidResourceId of invalid_resource_id
    | `UnsupportedOperatingSystem of unsupported_operating_system ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_effective_patches_for_patch_baseline_request) -> [])
      ~input_serializer:(fun (request : describe_effective_patches_for_patch_baseline_request) ->
        Json_serializers.describe_effective_patches_for_patch_baseline_request_to_yojson request)
      ~shape_name:"AmazonSSM.DescribeEffectivePatchesForPatchBaseline" ~service
      ~output_deserializer:
        Json_deserializers.describe_effective_patches_for_patch_baseline_result_of_yojson
      ~error_deserializer

  let request context (request : describe_effective_patches_for_patch_baseline_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : describe_effective_patches_for_patch_baseline_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_effective_patches_for_patch_baseline_request)
          (output : describe_effective_patches_for_patch_baseline_result)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_effective_patches_for_patch_baseline_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_effective_patches_for_patch_baseline_result) =
    match output.effective_patches with Some items -> items | None -> []
end

module DescribeInstanceAssociationsStatus = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidInstanceId of invalid_instance_id
    | `InvalidNextToken of invalid_next_token ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_instance_associations_status_request) -> [])
      ~input_serializer:(fun (request : describe_instance_associations_status_request) ->
        Json_serializers.describe_instance_associations_status_request_to_yojson request)
      ~shape_name:"AmazonSSM.DescribeInstanceAssociationsStatus" ~service
      ~output_deserializer:Json_deserializers.describe_instance_associations_status_result_of_yojson
      ~error_deserializer

  let request context (request : describe_instance_associations_status_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_instance_associations_status_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_instance_associations_status_request)
          (output : describe_instance_associations_status_result)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_instance_associations_status_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_instance_associations_status_result) =
    match output.instance_association_status_infos with Some items -> items | None -> []
end

module DescribeInstanceInformation = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidFilterKey of invalid_filter_key
    | `InvalidInstanceId of invalid_instance_id
    | `InvalidInstanceInformationFilterValue of invalid_instance_information_filter_value
    | `InvalidNextToken of invalid_next_token ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_instance_information_request) -> [])
      ~input_serializer:(fun (request : describe_instance_information_request) ->
        Json_serializers.describe_instance_information_request_to_yojson request)
      ~shape_name:"AmazonSSM.DescribeInstanceInformation" ~service
      ~output_deserializer:Json_deserializers.describe_instance_information_result_of_yojson
      ~error_deserializer

  let request context (request : describe_instance_information_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_instance_information_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_instance_information_request)
          (output : describe_instance_information_result)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_instance_information_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_instance_information_result) =
    match output.instance_information_list with Some items -> items | None -> []
end

module DescribeInstancePatchStates = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidNextToken of invalid_next_token ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_instance_patch_states_request) -> [])
      ~input_serializer:(fun (request : describe_instance_patch_states_request) ->
        Json_serializers.describe_instance_patch_states_request_to_yojson request)
      ~shape_name:"AmazonSSM.DescribeInstancePatchStates" ~service
      ~output_deserializer:Json_deserializers.describe_instance_patch_states_result_of_yojson
      ~error_deserializer

  let request context (request : describe_instance_patch_states_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_instance_patch_states_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_instance_patch_states_request)
          (output : describe_instance_patch_states_result)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_instance_patch_states_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_instance_patch_states_result) =
    match output.instance_patch_states with Some items -> items | None -> []
end

module DescribeInstancePatchStatesForPatchGroup = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidFilter of invalid_filter
    | `InvalidNextToken of invalid_next_token ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_instance_patch_states_for_patch_group_request) -> [])
      ~input_serializer:(fun (request : describe_instance_patch_states_for_patch_group_request) ->
        Json_serializers.describe_instance_patch_states_for_patch_group_request_to_yojson request)
      ~shape_name:"AmazonSSM.DescribeInstancePatchStatesForPatchGroup" ~service
      ~output_deserializer:
        Json_deserializers.describe_instance_patch_states_for_patch_group_result_of_yojson
      ~error_deserializer

  let request context (request : describe_instance_patch_states_for_patch_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : describe_instance_patch_states_for_patch_group_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_instance_patch_states_for_patch_group_request)
          (output : describe_instance_patch_states_for_patch_group_result)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_instance_patch_states_for_patch_group_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_instance_patch_states_for_patch_group_result) =
    match output.instance_patch_states with Some items -> items | None -> []
end

module DescribeInstancePatches = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidFilter of invalid_filter
    | `InvalidInstanceId of invalid_instance_id
    | `InvalidNextToken of invalid_next_token ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_instance_patches_request) -> [])
      ~input_serializer:(fun (request : describe_instance_patches_request) ->
        Json_serializers.describe_instance_patches_request_to_yojson request)
      ~shape_name:"AmazonSSM.DescribeInstancePatches" ~service
      ~output_deserializer:Json_deserializers.describe_instance_patches_result_of_yojson
      ~error_deserializer

  let request context (request : describe_instance_patches_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_instance_patches_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_instance_patches_request)
          (output : describe_instance_patches_result)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_instance_patches_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_instance_patches_result) =
    match output.patches with Some items -> items | None -> []
end

module DescribeInstanceProperties = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidActivationId of invalid_activation_id
    | `InvalidDocument of invalid_document
    | `InvalidFilterKey of invalid_filter_key
    | `InvalidInstanceId of invalid_instance_id
    | `InvalidInstancePropertyFilterValue of invalid_instance_property_filter_value
    | `InvalidNextToken of invalid_next_token ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_instance_properties_request) -> [])
      ~input_serializer:(fun (request : describe_instance_properties_request) ->
        Json_serializers.describe_instance_properties_request_to_yojson request)
      ~shape_name:"AmazonSSM.DescribeInstanceProperties" ~service
      ~output_deserializer:Json_deserializers.describe_instance_properties_result_of_yojson
      ~error_deserializer

  let request context (request : describe_instance_properties_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_instance_properties_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_instance_properties_request)
          (output : describe_instance_properties_result)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_instance_properties_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_instance_properties_result) =
    match output.instance_properties with Some items -> items | None -> []
end

module DescribeInventoryDeletions = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidDeletionIdException of invalid_deletion_id_exception
    | `InvalidNextToken of invalid_next_token ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_inventory_deletions_request) -> [])
      ~input_serializer:(fun (request : describe_inventory_deletions_request) ->
        Json_serializers.describe_inventory_deletions_request_to_yojson request)
      ~shape_name:"AmazonSSM.DescribeInventoryDeletions" ~service
      ~output_deserializer:Json_deserializers.describe_inventory_deletions_result_of_yojson
      ~error_deserializer

  let request context (request : describe_inventory_deletions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_inventory_deletions_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_inventory_deletions_request)
          (output : describe_inventory_deletions_result)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_inventory_deletions_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_inventory_deletions_result) =
    match output.inventory_deletions with Some items -> items | None -> []
end

module DescribeMaintenanceWindowExecutionTaskInvocations = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DoesNotExistException of does_not_exist_exception
    | `InternalServerError of internal_server_error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_maintenance_window_execution_task_invocations_request) ->
        [])
      ~input_serializer:(fun
          (request : describe_maintenance_window_execution_task_invocations_request) ->
        Json_serializers.describe_maintenance_window_execution_task_invocations_request_to_yojson
          request)
      ~shape_name:"AmazonSSM.DescribeMaintenanceWindowExecutionTaskInvocations" ~service
      ~output_deserializer:
        Json_deserializers.describe_maintenance_window_execution_task_invocations_result_of_yojson
      ~error_deserializer

  let request context (request : describe_maintenance_window_execution_task_invocations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : describe_maintenance_window_execution_task_invocations_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_maintenance_window_execution_task_invocations_request)
          (output : describe_maintenance_window_execution_task_invocations_result)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_maintenance_window_execution_task_invocations_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_maintenance_window_execution_task_invocations_result) =
    match output.window_execution_task_invocation_identities with Some items -> items | None -> []
end

module DescribeMaintenanceWindowExecutionTasks = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DoesNotExistException of does_not_exist_exception
    | `InternalServerError of internal_server_error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_maintenance_window_execution_tasks_request) -> [])
      ~input_serializer:(fun (request : describe_maintenance_window_execution_tasks_request) ->
        Json_serializers.describe_maintenance_window_execution_tasks_request_to_yojson request)
      ~shape_name:"AmazonSSM.DescribeMaintenanceWindowExecutionTasks" ~service
      ~output_deserializer:
        Json_deserializers.describe_maintenance_window_execution_tasks_result_of_yojson
      ~error_deserializer

  let request context (request : describe_maintenance_window_execution_tasks_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_maintenance_window_execution_tasks_request)
      =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_maintenance_window_execution_tasks_request)
          (output : describe_maintenance_window_execution_tasks_result)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_maintenance_window_execution_tasks_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_maintenance_window_execution_tasks_result) =
    match output.window_execution_task_identities with Some items -> items | None -> []
end

module DescribeMaintenanceWindowExecutions = struct
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `InternalServerError of internal_server_error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_maintenance_window_executions_request) -> [])
      ~input_serializer:(fun (request : describe_maintenance_window_executions_request) ->
        Json_serializers.describe_maintenance_window_executions_request_to_yojson request)
      ~shape_name:"AmazonSSM.DescribeMaintenanceWindowExecutions" ~service
      ~output_deserializer:
        Json_deserializers.describe_maintenance_window_executions_result_of_yojson
      ~error_deserializer

  let request context (request : describe_maintenance_window_executions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_maintenance_window_executions_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_maintenance_window_executions_request)
          (output : describe_maintenance_window_executions_result)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_maintenance_window_executions_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_maintenance_window_executions_result) =
    match output.window_executions with Some items -> items | None -> []
end

module DescribeMaintenanceWindowSchedule = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DoesNotExistException of does_not_exist_exception
    | `InternalServerError of internal_server_error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_maintenance_window_schedule_request) -> [])
      ~input_serializer:(fun (request : describe_maintenance_window_schedule_request) ->
        Json_serializers.describe_maintenance_window_schedule_request_to_yojson request)
      ~shape_name:"AmazonSSM.DescribeMaintenanceWindowSchedule" ~service
      ~output_deserializer:Json_deserializers.describe_maintenance_window_schedule_result_of_yojson
      ~error_deserializer

  let request context (request : describe_maintenance_window_schedule_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_maintenance_window_schedule_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_maintenance_window_schedule_request)
          (output : describe_maintenance_window_schedule_result)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_maintenance_window_schedule_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_maintenance_window_schedule_result) =
    match output.scheduled_window_executions with Some items -> items | None -> []
end

module DescribeMaintenanceWindowTargets = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DoesNotExistException of does_not_exist_exception
    | `InternalServerError of internal_server_error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_maintenance_window_targets_request) -> [])
      ~input_serializer:(fun (request : describe_maintenance_window_targets_request) ->
        Json_serializers.describe_maintenance_window_targets_request_to_yojson request)
      ~shape_name:"AmazonSSM.DescribeMaintenanceWindowTargets" ~service
      ~output_deserializer:Json_deserializers.describe_maintenance_window_targets_result_of_yojson
      ~error_deserializer

  let request context (request : describe_maintenance_window_targets_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_maintenance_window_targets_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_maintenance_window_targets_request)
          (output : describe_maintenance_window_targets_result)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_maintenance_window_targets_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_maintenance_window_targets_result) =
    match output.targets with Some items -> items | None -> []
end

module DescribeMaintenanceWindowTasks = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DoesNotExistException of does_not_exist_exception
    | `InternalServerError of internal_server_error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_maintenance_window_tasks_request) -> [])
      ~input_serializer:(fun (request : describe_maintenance_window_tasks_request) ->
        Json_serializers.describe_maintenance_window_tasks_request_to_yojson request)
      ~shape_name:"AmazonSSM.DescribeMaintenanceWindowTasks" ~service
      ~output_deserializer:Json_deserializers.describe_maintenance_window_tasks_result_of_yojson
      ~error_deserializer

  let request context (request : describe_maintenance_window_tasks_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_maintenance_window_tasks_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_maintenance_window_tasks_request)
          (output : describe_maintenance_window_tasks_result)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_maintenance_window_tasks_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_maintenance_window_tasks_result) =
    match output.tasks with Some items -> items | None -> []
end

module DescribeMaintenanceWindows = struct
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `InternalServerError of internal_server_error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_maintenance_windows_request) -> [])
      ~input_serializer:(fun (request : describe_maintenance_windows_request) ->
        Json_serializers.describe_maintenance_windows_request_to_yojson request)
      ~shape_name:"AmazonSSM.DescribeMaintenanceWindows" ~service
      ~output_deserializer:Json_deserializers.describe_maintenance_windows_result_of_yojson
      ~error_deserializer

  let request context (request : describe_maintenance_windows_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_maintenance_windows_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_maintenance_windows_request)
          (output : describe_maintenance_windows_result)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_maintenance_windows_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_maintenance_windows_result) =
    match output.window_identities with Some items -> items | None -> []
end

module DescribeMaintenanceWindowsForTarget = struct
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `InternalServerError of internal_server_error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_maintenance_windows_for_target_request) -> [])
      ~input_serializer:(fun (request : describe_maintenance_windows_for_target_request) ->
        Json_serializers.describe_maintenance_windows_for_target_request_to_yojson request)
      ~shape_name:"AmazonSSM.DescribeMaintenanceWindowsForTarget" ~service
      ~output_deserializer:
        Json_deserializers.describe_maintenance_windows_for_target_result_of_yojson
      ~error_deserializer

  let request context (request : describe_maintenance_windows_for_target_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_maintenance_windows_for_target_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_maintenance_windows_for_target_request)
          (output : describe_maintenance_windows_for_target_result)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_maintenance_windows_for_target_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_maintenance_windows_for_target_result) =
    match output.window_identities with Some items -> items | None -> []
end

module DescribeOpsItems = struct
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `InternalServerError of internal_server_error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_ops_items_request) -> [])
      ~input_serializer:(fun (request : describe_ops_items_request) ->
        Json_serializers.describe_ops_items_request_to_yojson request)
      ~shape_name:"AmazonSSM.DescribeOpsItems" ~service
      ~output_deserializer:Json_deserializers.describe_ops_items_response_of_yojson
      ~error_deserializer

  let request context (request : describe_ops_items_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_ops_items_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_ops_items_request) (output : describe_ops_items_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_ops_items_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_ops_items_response) =
    match output.ops_item_summaries with Some items -> items | None -> []
end

module DescribeParameters = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidFilterKey of invalid_filter_key
    | `InvalidFilterOption of invalid_filter_option
    | `InvalidFilterValue of invalid_filter_value
    | `InvalidNextToken of invalid_next_token ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_parameters_request) -> [])
      ~input_serializer:(fun (request : describe_parameters_request) ->
        Json_serializers.describe_parameters_request_to_yojson request)
      ~shape_name:"AmazonSSM.DescribeParameters" ~service
      ~output_deserializer:Json_deserializers.describe_parameters_result_of_yojson
      ~error_deserializer

  let request context (request : describe_parameters_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_parameters_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_parameters_request) (output : describe_parameters_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_parameters_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module DescribePatchBaselines = struct
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `InternalServerError of internal_server_error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_patch_baselines_request) -> [])
      ~input_serializer:(fun (request : describe_patch_baselines_request) ->
        Json_serializers.describe_patch_baselines_request_to_yojson request)
      ~shape_name:"AmazonSSM.DescribePatchBaselines" ~service
      ~output_deserializer:Json_deserializers.describe_patch_baselines_result_of_yojson
      ~error_deserializer

  let request context (request : describe_patch_baselines_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_patch_baselines_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_patch_baselines_request)
          (output : describe_patch_baselines_result)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_patch_baselines_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_patch_baselines_result) =
    match output.baseline_identities with Some items -> items | None -> []
end

module DescribePatchGroupState = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidNextToken of invalid_next_token ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_patch_group_state_request) -> [])
      ~input_serializer:(fun (request : describe_patch_group_state_request) ->
        Json_serializers.describe_patch_group_state_request_to_yojson request)
      ~shape_name:"AmazonSSM.DescribePatchGroupState" ~service
      ~output_deserializer:Json_deserializers.describe_patch_group_state_result_of_yojson
      ~error_deserializer

  let request context (request : describe_patch_group_state_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_patch_group_state_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribePatchGroups = struct
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `InternalServerError of internal_server_error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_patch_groups_request) -> [])
      ~input_serializer:(fun (request : describe_patch_groups_request) ->
        Json_serializers.describe_patch_groups_request_to_yojson request)
      ~shape_name:"AmazonSSM.DescribePatchGroups" ~service
      ~output_deserializer:Json_deserializers.describe_patch_groups_result_of_yojson
      ~error_deserializer

  let request context (request : describe_patch_groups_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_patch_groups_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_patch_groups_request) (output : describe_patch_groups_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_patch_groups_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_patch_groups_result) =
    match output.mappings with Some items -> items | None -> []
end

module DescribePatchProperties = struct
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `InternalServerError of internal_server_error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_patch_properties_request) -> [])
      ~input_serializer:(fun (request : describe_patch_properties_request) ->
        Json_serializers.describe_patch_properties_request_to_yojson request)
      ~shape_name:"AmazonSSM.DescribePatchProperties" ~service
      ~output_deserializer:Json_deserializers.describe_patch_properties_result_of_yojson
      ~error_deserializer

  let request context (request : describe_patch_properties_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_patch_properties_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_patch_properties_request)
          (output : describe_patch_properties_result)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_patch_properties_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_patch_properties_result) =
    match output.properties with Some items -> items | None -> []
end

module DescribeSessions = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidFilterKey of invalid_filter_key
    | `InvalidNextToken of invalid_next_token ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_sessions_request) -> [])
      ~input_serializer:(fun (request : describe_sessions_request) ->
        Json_serializers.describe_sessions_request_to_yojson request)
      ~shape_name:"AmazonSSM.DescribeSessions" ~service
      ~output_deserializer:Json_deserializers.describe_sessions_response_of_yojson
      ~error_deserializer

  let request context (request : describe_sessions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_sessions_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_sessions_request) (output : describe_sessions_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_sessions_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_sessions_response) =
    match output.sessions with Some items -> items | None -> []
end

module DisassociateOpsItemRelatedItem = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `OpsItemConflictException of ops_item_conflict_exception
    | `OpsItemInvalidParameterException of ops_item_invalid_parameter_exception
    | `OpsItemNotFoundException of ops_item_not_found_exception
    | `OpsItemRelatedItemAssociationNotFoundException of
      ops_item_related_item_association_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : disassociate_ops_item_related_item_request) -> [])
      ~input_serializer:(fun (request : disassociate_ops_item_related_item_request) ->
        Json_serializers.disassociate_ops_item_related_item_request_to_yojson request)
      ~shape_name:"AmazonSSM.DisassociateOpsItemRelatedItem" ~service
      ~output_deserializer:Json_deserializers.disassociate_ops_item_related_item_response_of_yojson
      ~error_deserializer

  let request context (request : disassociate_ops_item_related_item_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disassociate_ops_item_related_item_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetAccessToken = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerError of internal_server_error
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_access_token_request) -> [])
      ~input_serializer:(fun (request : get_access_token_request) ->
        Json_serializers.get_access_token_request_to_yojson request)
      ~shape_name:"AmazonSSM.GetAccessToken" ~service
      ~output_deserializer:Json_deserializers.get_access_token_response_of_yojson
      ~error_deserializer

  let request context (request : get_access_token_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_access_token_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetAutomationExecution = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AutomationExecutionNotFoundException of automation_execution_not_found_exception
    | `InternalServerError of internal_server_error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_automation_execution_request) -> [])
      ~input_serializer:(fun (request : get_automation_execution_request) ->
        Json_serializers.get_automation_execution_request_to_yojson request)
      ~shape_name:"AmazonSSM.GetAutomationExecution" ~service
      ~output_deserializer:Json_deserializers.get_automation_execution_result_of_yojson
      ~error_deserializer

  let request context (request : get_automation_execution_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_automation_execution_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetCalendarState = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidDocument of invalid_document
    | `InvalidDocumentType of invalid_document_type
    | `UnsupportedCalendarException of unsupported_calendar_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_calendar_state_request) -> [])
      ~input_serializer:(fun (request : get_calendar_state_request) ->
        Json_serializers.get_calendar_state_request_to_yojson request)
      ~shape_name:"AmazonSSM.GetCalendarState" ~service
      ~output_deserializer:Json_deserializers.get_calendar_state_response_of_yojson
      ~error_deserializer

  let request context (request : get_calendar_state_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_calendar_state_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetCommandInvocation = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidCommandId of invalid_command_id
    | `InvalidInstanceId of invalid_instance_id
    | `InvalidPluginName of invalid_plugin_name
    | `InvocationDoesNotExist of invocation_does_not_exist ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_command_invocation_request) -> [])
      ~input_serializer:(fun (request : get_command_invocation_request) ->
        Json_serializers.get_command_invocation_request_to_yojson request)
      ~shape_name:"AmazonSSM.GetCommandInvocation" ~service
      ~output_deserializer:Json_deserializers.get_command_invocation_result_of_yojson
      ~error_deserializer

  let request context (request : get_command_invocation_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_command_invocation_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetConnectionStatus = struct
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `InternalServerError of internal_server_error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_connection_status_request) -> [])
      ~input_serializer:(fun (request : get_connection_status_request) ->
        Json_serializers.get_connection_status_request_to_yojson request)
      ~shape_name:"AmazonSSM.GetConnectionStatus" ~service
      ~output_deserializer:Json_deserializers.get_connection_status_response_of_yojson
      ~error_deserializer

  let request context (request : get_connection_status_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_connection_status_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetDefaultPatchBaseline = struct
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `InternalServerError of internal_server_error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_default_patch_baseline_request) -> [])
      ~input_serializer:(fun (request : get_default_patch_baseline_request) ->
        Json_serializers.get_default_patch_baseline_request_to_yojson request)
      ~shape_name:"AmazonSSM.GetDefaultPatchBaseline" ~service
      ~output_deserializer:Json_deserializers.get_default_patch_baseline_result_of_yojson
      ~error_deserializer

  let request context (request : get_default_patch_baseline_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_default_patch_baseline_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetDeployablePatchSnapshotForInstance = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `UnsupportedFeatureRequiredException of unsupported_feature_required_exception
    | `UnsupportedOperatingSystem of unsupported_operating_system ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_deployable_patch_snapshot_for_instance_request) -> [])
      ~input_serializer:(fun (request : get_deployable_patch_snapshot_for_instance_request) ->
        Json_serializers.get_deployable_patch_snapshot_for_instance_request_to_yojson request)
      ~shape_name:"AmazonSSM.GetDeployablePatchSnapshotForInstance" ~service
      ~output_deserializer:
        Json_deserializers.get_deployable_patch_snapshot_for_instance_result_of_yojson
      ~error_deserializer

  let request context (request : get_deployable_patch_snapshot_for_instance_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_deployable_patch_snapshot_for_instance_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetDocument = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidDocument of invalid_document
    | `InvalidDocumentVersion of invalid_document_version ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_document_request) -> [])
      ~input_serializer:(fun (request : get_document_request) ->
        Json_serializers.get_document_request_to_yojson request)
      ~shape_name:"AmazonSSM.GetDocument" ~service
      ~output_deserializer:Json_deserializers.get_document_result_of_yojson ~error_deserializer

  let request context (request : get_document_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_document_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetExecutionPreview = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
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
      ~endpoint_params:(fun (_ : get_execution_preview_request) -> [])
      ~input_serializer:(fun (request : get_execution_preview_request) ->
        Json_serializers.get_execution_preview_request_to_yojson request)
      ~shape_name:"AmazonSSM.GetExecutionPreview" ~service
      ~output_deserializer:Json_deserializers.get_execution_preview_response_of_yojson
      ~error_deserializer

  let request context (request : get_execution_preview_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_execution_preview_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetInventory = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidAggregatorException of invalid_aggregator_exception
    | `InvalidFilter of invalid_filter
    | `InvalidInventoryGroupException of invalid_inventory_group_exception
    | `InvalidNextToken of invalid_next_token
    | `InvalidResultAttributeException of invalid_result_attribute_exception
    | `InvalidTypeNameException of invalid_type_name_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_inventory_request) -> [])
      ~input_serializer:(fun (request : get_inventory_request) ->
        Json_serializers.get_inventory_request_to_yojson request)
      ~shape_name:"AmazonSSM.GetInventory" ~service
      ~output_deserializer:Json_deserializers.get_inventory_result_of_yojson ~error_deserializer

  let request context (request : get_inventory_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_inventory_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_inventory_request) (output : get_inventory_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_inventory_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : get_inventory_result) =
    match output.entities with Some items -> items | None -> []
end

module GetInventorySchema = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidNextToken of invalid_next_token
    | `InvalidTypeNameException of invalid_type_name_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_inventory_schema_request) -> [])
      ~input_serializer:(fun (request : get_inventory_schema_request) ->
        Json_serializers.get_inventory_schema_request_to_yojson request)
      ~shape_name:"AmazonSSM.GetInventorySchema" ~service
      ~output_deserializer:Json_deserializers.get_inventory_schema_result_of_yojson
      ~error_deserializer

  let request context (request : get_inventory_schema_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_inventory_schema_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_inventory_schema_request) (output : get_inventory_schema_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_inventory_schema_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : get_inventory_schema_result) =
    match output.schemas with Some items -> items | None -> []
end

module GetMaintenanceWindow = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DoesNotExistException of does_not_exist_exception
    | `InternalServerError of internal_server_error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_maintenance_window_request) -> [])
      ~input_serializer:(fun (request : get_maintenance_window_request) ->
        Json_serializers.get_maintenance_window_request_to_yojson request)
      ~shape_name:"AmazonSSM.GetMaintenanceWindow" ~service
      ~output_deserializer:Json_deserializers.get_maintenance_window_result_of_yojson
      ~error_deserializer

  let request context (request : get_maintenance_window_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_maintenance_window_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetMaintenanceWindowExecution = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DoesNotExistException of does_not_exist_exception
    | `InternalServerError of internal_server_error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_maintenance_window_execution_request) -> [])
      ~input_serializer:(fun (request : get_maintenance_window_execution_request) ->
        Json_serializers.get_maintenance_window_execution_request_to_yojson request)
      ~shape_name:"AmazonSSM.GetMaintenanceWindowExecution" ~service
      ~output_deserializer:Json_deserializers.get_maintenance_window_execution_result_of_yojson
      ~error_deserializer

  let request context (request : get_maintenance_window_execution_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_maintenance_window_execution_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetMaintenanceWindowExecutionTask = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DoesNotExistException of does_not_exist_exception
    | `InternalServerError of internal_server_error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_maintenance_window_execution_task_request) -> [])
      ~input_serializer:(fun (request : get_maintenance_window_execution_task_request) ->
        Json_serializers.get_maintenance_window_execution_task_request_to_yojson request)
      ~shape_name:"AmazonSSM.GetMaintenanceWindowExecutionTask" ~service
      ~output_deserializer:Json_deserializers.get_maintenance_window_execution_task_result_of_yojson
      ~error_deserializer

  let request context (request : get_maintenance_window_execution_task_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_maintenance_window_execution_task_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetMaintenanceWindowExecutionTaskInvocation = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DoesNotExistException of does_not_exist_exception
    | `InternalServerError of internal_server_error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_maintenance_window_execution_task_invocation_request) -> [])
      ~input_serializer:(fun (request : get_maintenance_window_execution_task_invocation_request) ->
        Json_serializers.get_maintenance_window_execution_task_invocation_request_to_yojson request)
      ~shape_name:"AmazonSSM.GetMaintenanceWindowExecutionTaskInvocation" ~service
      ~output_deserializer:
        Json_deserializers.get_maintenance_window_execution_task_invocation_result_of_yojson
      ~error_deserializer

  let request context (request : get_maintenance_window_execution_task_invocation_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : get_maintenance_window_execution_task_invocation_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetMaintenanceWindowTask = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DoesNotExistException of does_not_exist_exception
    | `InternalServerError of internal_server_error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_maintenance_window_task_request) -> [])
      ~input_serializer:(fun (request : get_maintenance_window_task_request) ->
        Json_serializers.get_maintenance_window_task_request_to_yojson request)
      ~shape_name:"AmazonSSM.GetMaintenanceWindowTask" ~service
      ~output_deserializer:Json_deserializers.get_maintenance_window_task_result_of_yojson
      ~error_deserializer

  let request context (request : get_maintenance_window_task_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_maintenance_window_task_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetOpsItem = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `OpsItemAccessDeniedException of ops_item_access_denied_exception
    | `OpsItemNotFoundException of ops_item_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_ops_item_request) -> [])
      ~input_serializer:(fun (request : get_ops_item_request) ->
        Json_serializers.get_ops_item_request_to_yojson request)
      ~shape_name:"AmazonSSM.GetOpsItem" ~service
      ~output_deserializer:Json_deserializers.get_ops_item_response_of_yojson ~error_deserializer

  let request context (request : get_ops_item_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_ops_item_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetOpsMetadata = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `OpsMetadataInvalidArgumentException of ops_metadata_invalid_argument_exception
    | `OpsMetadataNotFoundException of ops_metadata_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_ops_metadata_request) -> [])
      ~input_serializer:(fun (request : get_ops_metadata_request) ->
        Json_serializers.get_ops_metadata_request_to_yojson request)
      ~shape_name:"AmazonSSM.GetOpsMetadata" ~service
      ~output_deserializer:Json_deserializers.get_ops_metadata_result_of_yojson ~error_deserializer

  let request context (request : get_ops_metadata_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_ops_metadata_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetOpsSummary = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidAggregatorException of invalid_aggregator_exception
    | `InvalidFilter of invalid_filter
    | `InvalidNextToken of invalid_next_token
    | `InvalidTypeNameException of invalid_type_name_exception
    | `ResourceDataSyncNotFoundException of resource_data_sync_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_ops_summary_request) -> [])
      ~input_serializer:(fun (request : get_ops_summary_request) ->
        Json_serializers.get_ops_summary_request_to_yojson request)
      ~shape_name:"AmazonSSM.GetOpsSummary" ~service
      ~output_deserializer:Json_deserializers.get_ops_summary_result_of_yojson ~error_deserializer

  let request context (request : get_ops_summary_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_ops_summary_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_ops_summary_request) (output : get_ops_summary_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_ops_summary_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : get_ops_summary_result) =
    match output.entities with Some items -> items | None -> []
end

module GetParameter = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidKeyId of invalid_key_id
    | `ParameterNotFound of parameter_not_found
    | `ParameterVersionNotFound of parameter_version_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_parameter_request) -> [])
      ~input_serializer:(fun (request : get_parameter_request) ->
        Json_serializers.get_parameter_request_to_yojson request)
      ~shape_name:"AmazonSSM.GetParameter" ~service
      ~output_deserializer:Json_deserializers.get_parameter_result_of_yojson ~error_deserializer

  let request context (request : get_parameter_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_parameter_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetParameterHistory = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidKeyId of invalid_key_id
    | `InvalidNextToken of invalid_next_token
    | `ParameterNotFound of parameter_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_parameter_history_request) -> [])
      ~input_serializer:(fun (request : get_parameter_history_request) ->
        Json_serializers.get_parameter_history_request_to_yojson request)
      ~shape_name:"AmazonSSM.GetParameterHistory" ~service
      ~output_deserializer:Json_deserializers.get_parameter_history_result_of_yojson
      ~error_deserializer

  let request context (request : get_parameter_history_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_parameter_history_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_parameter_history_request) (output : get_parameter_history_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_parameter_history_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module GetParameters = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidKeyId of invalid_key_id ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_parameters_request) -> [])
      ~input_serializer:(fun (request : get_parameters_request) ->
        Json_serializers.get_parameters_request_to_yojson request)
      ~shape_name:"AmazonSSM.GetParameters" ~service
      ~output_deserializer:Json_deserializers.get_parameters_result_of_yojson ~error_deserializer

  let request context (request : get_parameters_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_parameters_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetParametersByPath = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidFilterKey of invalid_filter_key
    | `InvalidFilterOption of invalid_filter_option
    | `InvalidFilterValue of invalid_filter_value
    | `InvalidKeyId of invalid_key_id
    | `InvalidNextToken of invalid_next_token ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_parameters_by_path_request) -> [])
      ~input_serializer:(fun (request : get_parameters_by_path_request) ->
        Json_serializers.get_parameters_by_path_request_to_yojson request)
      ~shape_name:"AmazonSSM.GetParametersByPath" ~service
      ~output_deserializer:Json_deserializers.get_parameters_by_path_result_of_yojson
      ~error_deserializer

  let request context (request : get_parameters_by_path_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_parameters_by_path_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_parameters_by_path_request) (output : get_parameters_by_path_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_parameters_by_path_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module GetPatchBaseline = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DoesNotExistException of does_not_exist_exception
    | `InternalServerError of internal_server_error
    | `InvalidResourceId of invalid_resource_id ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_patch_baseline_request) -> [])
      ~input_serializer:(fun (request : get_patch_baseline_request) ->
        Json_serializers.get_patch_baseline_request_to_yojson request)
      ~shape_name:"AmazonSSM.GetPatchBaseline" ~service
      ~output_deserializer:Json_deserializers.get_patch_baseline_result_of_yojson
      ~error_deserializer

  let request context (request : get_patch_baseline_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_patch_baseline_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetPatchBaselineForPatchGroup = struct
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `InternalServerError of internal_server_error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_patch_baseline_for_patch_group_request) -> [])
      ~input_serializer:(fun (request : get_patch_baseline_for_patch_group_request) ->
        Json_serializers.get_patch_baseline_for_patch_group_request_to_yojson request)
      ~shape_name:"AmazonSSM.GetPatchBaselineForPatchGroup" ~service
      ~output_deserializer:Json_deserializers.get_patch_baseline_for_patch_group_result_of_yojson
      ~error_deserializer

  let request context (request : get_patch_baseline_for_patch_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_patch_baseline_for_patch_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetResourcePolicies = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `ResourceNotFoundException of resource_not_found_exception
    | `ResourcePolicyInvalidParameterException of resource_policy_invalid_parameter_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_resource_policies_request) -> [])
      ~input_serializer:(fun (request : get_resource_policies_request) ->
        Json_serializers.get_resource_policies_request_to_yojson request)
      ~shape_name:"AmazonSSM.GetResourcePolicies" ~service
      ~output_deserializer:Json_deserializers.get_resource_policies_response_of_yojson
      ~error_deserializer

  let request context (request : get_resource_policies_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_resource_policies_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_resource_policies_request) (output : get_resource_policies_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_resource_policies_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : get_resource_policies_response) =
    match output.policies with Some items -> items | None -> []
end

module GetServiceSetting = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `ServiceSettingNotFound of service_setting_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_service_setting_request) -> [])
      ~input_serializer:(fun (request : get_service_setting_request) ->
        Json_serializers.get_service_setting_request_to_yojson request)
      ~shape_name:"AmazonSSM.GetServiceSetting" ~service
      ~output_deserializer:Json_deserializers.get_service_setting_result_of_yojson
      ~error_deserializer

  let request context (request : get_service_setting_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_service_setting_request) =
    Smaws_Lib.Direct.call context operation request
end

module LabelParameterVersion = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `ParameterNotFound of parameter_not_found
    | `ParameterVersionLabelLimitExceeded of parameter_version_label_limit_exceeded
    | `ParameterVersionNotFound of parameter_version_not_found
    | `TooManyUpdates of too_many_updates ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : label_parameter_version_request) -> [])
      ~input_serializer:(fun (request : label_parameter_version_request) ->
        Json_serializers.label_parameter_version_request_to_yojson request)
      ~shape_name:"AmazonSSM.LabelParameterVersion" ~service
      ~output_deserializer:Json_deserializers.label_parameter_version_result_of_yojson
      ~error_deserializer

  let request context (request : label_parameter_version_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : label_parameter_version_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListAssociationVersions = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AssociationDoesNotExist of association_does_not_exist
    | `InternalServerError of internal_server_error
    | `InvalidNextToken of invalid_next_token ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_association_versions_request) -> [])
      ~input_serializer:(fun (request : list_association_versions_request) ->
        Json_serializers.list_association_versions_request_to_yojson request)
      ~shape_name:"AmazonSSM.ListAssociationVersions" ~service
      ~output_deserializer:Json_deserializers.list_association_versions_result_of_yojson
      ~error_deserializer

  let request context (request : list_association_versions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_association_versions_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_association_versions_request)
          (output : list_association_versions_result)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_association_versions_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_association_versions_result) =
    match output.association_versions with Some items -> items | None -> []
end

module ListAssociations = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidNextToken of invalid_next_token ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_associations_request) -> [])
      ~input_serializer:(fun (request : list_associations_request) ->
        Json_serializers.list_associations_request_to_yojson request)
      ~shape_name:"AmazonSSM.ListAssociations" ~service
      ~output_deserializer:Json_deserializers.list_associations_result_of_yojson ~error_deserializer

  let request context (request : list_associations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_associations_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_associations_request) (output : list_associations_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_associations_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_associations_result) =
    match output.associations with Some items -> items | None -> []
end

module ListCommandInvocations = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidCommandId of invalid_command_id
    | `InvalidFilterKey of invalid_filter_key
    | `InvalidInstanceId of invalid_instance_id
    | `InvalidNextToken of invalid_next_token ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_command_invocations_request) -> [])
      ~input_serializer:(fun (request : list_command_invocations_request) ->
        Json_serializers.list_command_invocations_request_to_yojson request)
      ~shape_name:"AmazonSSM.ListCommandInvocations" ~service
      ~output_deserializer:Json_deserializers.list_command_invocations_result_of_yojson
      ~error_deserializer

  let request context (request : list_command_invocations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_command_invocations_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_command_invocations_request)
          (output : list_command_invocations_result)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_command_invocations_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_command_invocations_result) =
    match output.command_invocations with Some items -> items | None -> []
end

module ListCommands = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidCommandId of invalid_command_id
    | `InvalidFilterKey of invalid_filter_key
    | `InvalidInstanceId of invalid_instance_id
    | `InvalidNextToken of invalid_next_token ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_commands_request) -> [])
      ~input_serializer:(fun (request : list_commands_request) ->
        Json_serializers.list_commands_request_to_yojson request)
      ~shape_name:"AmazonSSM.ListCommands" ~service
      ~output_deserializer:Json_deserializers.list_commands_result_of_yojson ~error_deserializer

  let request context (request : list_commands_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_commands_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_commands_request) (output : list_commands_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_commands_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_commands_result) =
    match output.commands with Some items -> items | None -> []
end

module ListComplianceItems = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidFilter of invalid_filter
    | `InvalidNextToken of invalid_next_token
    | `InvalidResourceId of invalid_resource_id
    | `InvalidResourceType of invalid_resource_type ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_compliance_items_request) -> [])
      ~input_serializer:(fun (request : list_compliance_items_request) ->
        Json_serializers.list_compliance_items_request_to_yojson request)
      ~shape_name:"AmazonSSM.ListComplianceItems" ~service
      ~output_deserializer:Json_deserializers.list_compliance_items_result_of_yojson
      ~error_deserializer

  let request context (request : list_compliance_items_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_compliance_items_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_compliance_items_request) (output : list_compliance_items_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_compliance_items_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_compliance_items_result) =
    match output.compliance_items with Some items -> items | None -> []
end

module ListComplianceSummaries = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidFilter of invalid_filter
    | `InvalidNextToken of invalid_next_token ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_compliance_summaries_request) -> [])
      ~input_serializer:(fun (request : list_compliance_summaries_request) ->
        Json_serializers.list_compliance_summaries_request_to_yojson request)
      ~shape_name:"AmazonSSM.ListComplianceSummaries" ~service
      ~output_deserializer:Json_deserializers.list_compliance_summaries_result_of_yojson
      ~error_deserializer

  let request context (request : list_compliance_summaries_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_compliance_summaries_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_compliance_summaries_request)
          (output : list_compliance_summaries_result)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_compliance_summaries_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_compliance_summaries_result) =
    match output.compliance_summary_items with Some items -> items | None -> []
end

module ListDocumentMetadataHistory = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidDocument of invalid_document
    | `InvalidDocumentVersion of invalid_document_version
    | `InvalidNextToken of invalid_next_token ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_document_metadata_history_request) -> [])
      ~input_serializer:(fun (request : list_document_metadata_history_request) ->
        Json_serializers.list_document_metadata_history_request_to_yojson request)
      ~shape_name:"AmazonSSM.ListDocumentMetadataHistory" ~service
      ~output_deserializer:Json_deserializers.list_document_metadata_history_response_of_yojson
      ~error_deserializer

  let request context (request : list_document_metadata_history_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_document_metadata_history_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListDocumentVersions = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidDocument of invalid_document
    | `InvalidNextToken of invalid_next_token ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_document_versions_request) -> [])
      ~input_serializer:(fun (request : list_document_versions_request) ->
        Json_serializers.list_document_versions_request_to_yojson request)
      ~shape_name:"AmazonSSM.ListDocumentVersions" ~service
      ~output_deserializer:Json_deserializers.list_document_versions_result_of_yojson
      ~error_deserializer

  let request context (request : list_document_versions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_document_versions_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_document_versions_request) (output : list_document_versions_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_document_versions_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_document_versions_result) =
    match output.document_versions with Some items -> items | None -> []
end

module ListDocuments = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidFilterKey of invalid_filter_key
    | `InvalidNextToken of invalid_next_token ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_documents_request) -> [])
      ~input_serializer:(fun (request : list_documents_request) ->
        Json_serializers.list_documents_request_to_yojson request)
      ~shape_name:"AmazonSSM.ListDocuments" ~service
      ~output_deserializer:Json_deserializers.list_documents_result_of_yojson ~error_deserializer

  let request context (request : list_documents_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_documents_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_documents_request) (output : list_documents_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_documents_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_documents_result) =
    match output.document_identifiers with Some items -> items | None -> []
end

module ListInventoryEntries = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidFilter of invalid_filter
    | `InvalidInstanceId of invalid_instance_id
    | `InvalidNextToken of invalid_next_token
    | `InvalidTypeNameException of invalid_type_name_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_inventory_entries_request) -> [])
      ~input_serializer:(fun (request : list_inventory_entries_request) ->
        Json_serializers.list_inventory_entries_request_to_yojson request)
      ~shape_name:"AmazonSSM.ListInventoryEntries" ~service
      ~output_deserializer:Json_deserializers.list_inventory_entries_result_of_yojson
      ~error_deserializer

  let request context (request : list_inventory_entries_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_inventory_entries_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListNodes = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidFilter of invalid_filter
    | `InvalidNextToken of invalid_next_token
    | `ResourceDataSyncNotFoundException of resource_data_sync_not_found_exception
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
      ~endpoint_params:(fun (_ : list_nodes_request) -> [])
      ~input_serializer:(fun (request : list_nodes_request) ->
        Json_serializers.list_nodes_request_to_yojson request)
      ~shape_name:"AmazonSSM.ListNodes" ~service
      ~output_deserializer:Json_deserializers.list_nodes_result_of_yojson ~error_deserializer

  let request context (request : list_nodes_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_nodes_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_nodes_request) (output : list_nodes_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_nodes_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_nodes_result) =
    match output.nodes with Some items -> items | None -> []
end

module ListNodesSummary = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidAggregatorException of invalid_aggregator_exception
    | `InvalidFilter of invalid_filter
    | `InvalidNextToken of invalid_next_token
    | `ResourceDataSyncNotFoundException of resource_data_sync_not_found_exception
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
      ~endpoint_params:(fun (_ : list_nodes_summary_request) -> [])
      ~input_serializer:(fun (request : list_nodes_summary_request) ->
        Json_serializers.list_nodes_summary_request_to_yojson request)
      ~shape_name:"AmazonSSM.ListNodesSummary" ~service
      ~output_deserializer:Json_deserializers.list_nodes_summary_result_of_yojson
      ~error_deserializer

  let request context (request : list_nodes_summary_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_nodes_summary_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_nodes_summary_request) (output : list_nodes_summary_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_nodes_summary_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_nodes_summary_result) =
    match output.summary with Some items -> items | None -> []
end

module ListOpsItemEvents = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `OpsItemInvalidParameterException of ops_item_invalid_parameter_exception
    | `OpsItemLimitExceededException of ops_item_limit_exceeded_exception
    | `OpsItemNotFoundException of ops_item_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_ops_item_events_request) -> [])
      ~input_serializer:(fun (request : list_ops_item_events_request) ->
        Json_serializers.list_ops_item_events_request_to_yojson request)
      ~shape_name:"AmazonSSM.ListOpsItemEvents" ~service
      ~output_deserializer:Json_deserializers.list_ops_item_events_response_of_yojson
      ~error_deserializer

  let request context (request : list_ops_item_events_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_ops_item_events_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_ops_item_events_request) (output : list_ops_item_events_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_ops_item_events_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_ops_item_events_response) =
    match output.summaries with Some items -> items | None -> []
end

module ListOpsItemRelatedItems = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `OpsItemInvalidParameterException of ops_item_invalid_parameter_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_ops_item_related_items_request) -> [])
      ~input_serializer:(fun (request : list_ops_item_related_items_request) ->
        Json_serializers.list_ops_item_related_items_request_to_yojson request)
      ~shape_name:"AmazonSSM.ListOpsItemRelatedItems" ~service
      ~output_deserializer:Json_deserializers.list_ops_item_related_items_response_of_yojson
      ~error_deserializer

  let request context (request : list_ops_item_related_items_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_ops_item_related_items_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_ops_item_related_items_request)
          (output : list_ops_item_related_items_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_ops_item_related_items_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_ops_item_related_items_response) =
    match output.summaries with Some items -> items | None -> []
end

module ListOpsMetadata = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `OpsMetadataInvalidArgumentException of ops_metadata_invalid_argument_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_ops_metadata_request) -> [])
      ~input_serializer:(fun (request : list_ops_metadata_request) ->
        Json_serializers.list_ops_metadata_request_to_yojson request)
      ~shape_name:"AmazonSSM.ListOpsMetadata" ~service
      ~output_deserializer:Json_deserializers.list_ops_metadata_result_of_yojson ~error_deserializer

  let request context (request : list_ops_metadata_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_ops_metadata_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_ops_metadata_request) (output : list_ops_metadata_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_ops_metadata_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_ops_metadata_result) =
    match output.ops_metadata_list with Some items -> items | None -> []
end

module ListResourceComplianceSummaries = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidFilter of invalid_filter
    | `InvalidNextToken of invalid_next_token ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_resource_compliance_summaries_request) -> [])
      ~input_serializer:(fun (request : list_resource_compliance_summaries_request) ->
        Json_serializers.list_resource_compliance_summaries_request_to_yojson request)
      ~shape_name:"AmazonSSM.ListResourceComplianceSummaries" ~service
      ~output_deserializer:Json_deserializers.list_resource_compliance_summaries_result_of_yojson
      ~error_deserializer

  let request context (request : list_resource_compliance_summaries_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_resource_compliance_summaries_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_resource_compliance_summaries_request)
          (output : list_resource_compliance_summaries_result)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_resource_compliance_summaries_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_resource_compliance_summaries_result) =
    match output.resource_compliance_summary_items with Some items -> items | None -> []
end

module ListResourceDataSync = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidNextToken of invalid_next_token
    | `ResourceDataSyncInvalidConfigurationException of
      resource_data_sync_invalid_configuration_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_resource_data_sync_request) -> [])
      ~input_serializer:(fun (request : list_resource_data_sync_request) ->
        Json_serializers.list_resource_data_sync_request_to_yojson request)
      ~shape_name:"AmazonSSM.ListResourceDataSync" ~service
      ~output_deserializer:Json_deserializers.list_resource_data_sync_result_of_yojson
      ~error_deserializer

  let request context (request : list_resource_data_sync_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_resource_data_sync_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_resource_data_sync_request) (output : list_resource_data_sync_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_resource_data_sync_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_resource_data_sync_result) =
    match output.resource_data_sync_items with Some items -> items | None -> []
end

module ListTagsForResource = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidResourceId of invalid_resource_id
    | `InvalidResourceType of invalid_resource_type ]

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
      ~shape_name:"AmazonSSM.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_result_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyDocumentPermission = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DocumentLimitExceeded of document_limit_exceeded
    | `DocumentPermissionLimit of document_permission_limit
    | `InternalServerError of internal_server_error
    | `InvalidDocument of invalid_document
    | `InvalidPermissionType of invalid_permission_type ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : modify_document_permission_request) -> [])
      ~input_serializer:(fun (request : modify_document_permission_request) ->
        Json_serializers.modify_document_permission_request_to_yojson request)
      ~shape_name:"AmazonSSM.ModifyDocumentPermission" ~service
      ~output_deserializer:Json_deserializers.modify_document_permission_response_of_yojson
      ~error_deserializer

  let request context (request : modify_document_permission_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_document_permission_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutComplianceItems = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ComplianceTypeCountLimitExceededException of compliance_type_count_limit_exceeded_exception
    | `InternalServerError of internal_server_error
    | `InvalidItemContentException of invalid_item_content_exception
    | `InvalidResourceId of invalid_resource_id
    | `InvalidResourceType of invalid_resource_type
    | `ItemSizeLimitExceededException of item_size_limit_exceeded_exception
    | `TotalSizeLimitExceededException of total_size_limit_exceeded_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_compliance_items_request) -> [])
      ~input_serializer:(fun (request : put_compliance_items_request) ->
        Json_serializers.put_compliance_items_request_to_yojson request)
      ~shape_name:"AmazonSSM.PutComplianceItems" ~service
      ~output_deserializer:Json_deserializers.put_compliance_items_result_of_yojson
      ~error_deserializer

  let request context (request : put_compliance_items_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_compliance_items_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutInventory = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `CustomSchemaCountLimitExceededException of custom_schema_count_limit_exceeded_exception
    | `InternalServerError of internal_server_error
    | `InvalidInstanceId of invalid_instance_id
    | `InvalidInventoryItemContextException of invalid_inventory_item_context_exception
    | `InvalidItemContentException of invalid_item_content_exception
    | `InvalidTypeNameException of invalid_type_name_exception
    | `ItemContentMismatchException of item_content_mismatch_exception
    | `ItemSizeLimitExceededException of item_size_limit_exceeded_exception
    | `SubTypeCountLimitExceededException of sub_type_count_limit_exceeded_exception
    | `TotalSizeLimitExceededException of total_size_limit_exceeded_exception
    | `UnsupportedInventoryItemContextException of unsupported_inventory_item_context_exception
    | `UnsupportedInventorySchemaVersionException of unsupported_inventory_schema_version_exception
    ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_inventory_request) -> [])
      ~input_serializer:(fun (request : put_inventory_request) ->
        Json_serializers.put_inventory_request_to_yojson request)
      ~shape_name:"AmazonSSM.PutInventory" ~service
      ~output_deserializer:Json_deserializers.put_inventory_result_of_yojson ~error_deserializer

  let request context (request : put_inventory_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_inventory_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutParameter = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `HierarchyLevelLimitExceededException of hierarchy_level_limit_exceeded_exception
    | `HierarchyTypeMismatchException of hierarchy_type_mismatch_exception
    | `IncompatiblePolicyException of incompatible_policy_exception
    | `InternalServerError of internal_server_error
    | `InvalidAllowedPatternException of invalid_allowed_pattern_exception
    | `InvalidKeyId of invalid_key_id
    | `InvalidPolicyAttributeException of invalid_policy_attribute_exception
    | `InvalidPolicyTypeException of invalid_policy_type_exception
    | `ParameterAlreadyExists of parameter_already_exists
    | `ParameterLimitExceeded of parameter_limit_exceeded
    | `ParameterMaxVersionLimitExceeded of parameter_max_version_limit_exceeded
    | `ParameterPatternMismatchException of parameter_pattern_mismatch_exception
    | `PoliciesLimitExceededException of policies_limit_exceeded_exception
    | `TooManyUpdates of too_many_updates
    | `UnsupportedParameterType of unsupported_parameter_type ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_parameter_request) -> [])
      ~input_serializer:(fun (request : put_parameter_request) ->
        Json_serializers.put_parameter_request_to_yojson request)
      ~shape_name:"AmazonSSM.PutParameter" ~service
      ~output_deserializer:Json_deserializers.put_parameter_result_of_yojson ~error_deserializer

  let request context (request : put_parameter_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_parameter_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutResourcePolicy = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `MalformedResourcePolicyDocumentException of malformed_resource_policy_document_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ResourcePolicyConflictException of resource_policy_conflict_exception
    | `ResourcePolicyInvalidParameterException of resource_policy_invalid_parameter_exception
    | `ResourcePolicyLimitExceededException of resource_policy_limit_exceeded_exception
    | `ResourcePolicyNotFoundException of resource_policy_not_found_exception ]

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
      ~shape_name:"AmazonSSM.PutResourcePolicy" ~service
      ~output_deserializer:Json_deserializers.put_resource_policy_response_of_yojson
      ~error_deserializer

  let request context (request : put_resource_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_resource_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module RegisterDefaultPatchBaseline = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DoesNotExistException of does_not_exist_exception
    | `InternalServerError of internal_server_error
    | `InvalidResourceId of invalid_resource_id ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : register_default_patch_baseline_request) -> [])
      ~input_serializer:(fun (request : register_default_patch_baseline_request) ->
        Json_serializers.register_default_patch_baseline_request_to_yojson request)
      ~shape_name:"AmazonSSM.RegisterDefaultPatchBaseline" ~service
      ~output_deserializer:Json_deserializers.register_default_patch_baseline_result_of_yojson
      ~error_deserializer

  let request context (request : register_default_patch_baseline_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : register_default_patch_baseline_request) =
    Smaws_Lib.Direct.call context operation request
end

module RegisterPatchBaselineForPatchGroup = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AlreadyExistsException of already_exists_exception
    | `DoesNotExistException of does_not_exist_exception
    | `InternalServerError of internal_server_error
    | `InvalidResourceId of invalid_resource_id
    | `ResourceLimitExceededException of resource_limit_exceeded_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : register_patch_baseline_for_patch_group_request) -> [])
      ~input_serializer:(fun (request : register_patch_baseline_for_patch_group_request) ->
        Json_serializers.register_patch_baseline_for_patch_group_request_to_yojson request)
      ~shape_name:"AmazonSSM.RegisterPatchBaselineForPatchGroup" ~service
      ~output_deserializer:
        Json_deserializers.register_patch_baseline_for_patch_group_result_of_yojson
      ~error_deserializer

  let request context (request : register_patch_baseline_for_patch_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : register_patch_baseline_for_patch_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module RegisterTargetWithMaintenanceWindow = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DoesNotExistException of does_not_exist_exception
    | `IdempotentParameterMismatch of idempotent_parameter_mismatch
    | `InternalServerError of internal_server_error
    | `ResourceLimitExceededException of resource_limit_exceeded_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : register_target_with_maintenance_window_request) -> [])
      ~input_serializer:(fun (request : register_target_with_maintenance_window_request) ->
        Json_serializers.register_target_with_maintenance_window_request_to_yojson request)
      ~shape_name:"AmazonSSM.RegisterTargetWithMaintenanceWindow" ~service
      ~output_deserializer:
        Json_deserializers.register_target_with_maintenance_window_result_of_yojson
      ~error_deserializer

  let request context (request : register_target_with_maintenance_window_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : register_target_with_maintenance_window_request) =
    Smaws_Lib.Direct.call context operation request
end

module RegisterTaskWithMaintenanceWindow = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DoesNotExistException of does_not_exist_exception
    | `FeatureNotAvailableException of feature_not_available_exception
    | `IdempotentParameterMismatch of idempotent_parameter_mismatch
    | `InternalServerError of internal_server_error
    | `ResourceLimitExceededException of resource_limit_exceeded_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : register_task_with_maintenance_window_request) -> [])
      ~input_serializer:(fun (request : register_task_with_maintenance_window_request) ->
        Json_serializers.register_task_with_maintenance_window_request_to_yojson request)
      ~shape_name:"AmazonSSM.RegisterTaskWithMaintenanceWindow" ~service
      ~output_deserializer:Json_deserializers.register_task_with_maintenance_window_result_of_yojson
      ~error_deserializer

  let request context (request : register_task_with_maintenance_window_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : register_task_with_maintenance_window_request) =
    Smaws_Lib.Direct.call context operation request
end

module RemoveTagsFromResource = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidResourceId of invalid_resource_id
    | `InvalidResourceType of invalid_resource_type
    | `TooManyUpdates of too_many_updates ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : remove_tags_from_resource_request) -> [])
      ~input_serializer:(fun (request : remove_tags_from_resource_request) ->
        Json_serializers.remove_tags_from_resource_request_to_yojson request)
      ~shape_name:"AmazonSSM.RemoveTagsFromResource" ~service
      ~output_deserializer:Json_deserializers.remove_tags_from_resource_result_of_yojson
      ~error_deserializer

  let request context (request : remove_tags_from_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : remove_tags_from_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module ResetServiceSetting = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `ServiceSettingNotFound of service_setting_not_found
    | `TooManyUpdates of too_many_updates ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : reset_service_setting_request) -> [])
      ~input_serializer:(fun (request : reset_service_setting_request) ->
        Json_serializers.reset_service_setting_request_to_yojson request)
      ~shape_name:"AmazonSSM.ResetServiceSetting" ~service
      ~output_deserializer:Json_deserializers.reset_service_setting_result_of_yojson
      ~error_deserializer

  let request context (request : reset_service_setting_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : reset_service_setting_request) =
    Smaws_Lib.Direct.call context operation request
end

module ResumeSession = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DoesNotExistException of does_not_exist_exception
    | `InternalServerError of internal_server_error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : resume_session_request) -> [])
      ~input_serializer:(fun (request : resume_session_request) ->
        Json_serializers.resume_session_request_to_yojson request)
      ~shape_name:"AmazonSSM.ResumeSession" ~service
      ~output_deserializer:Json_deserializers.resume_session_response_of_yojson ~error_deserializer

  let request context (request : resume_session_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : resume_session_request) =
    Smaws_Lib.Direct.call context operation request
end

module SendAutomationSignal = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AutomationExecutionNotFoundException of automation_execution_not_found_exception
    | `AutomationStepNotFoundException of automation_step_not_found_exception
    | `InternalServerError of internal_server_error
    | `InvalidAutomationSignalException of invalid_automation_signal_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : send_automation_signal_request) -> [])
      ~input_serializer:(fun (request : send_automation_signal_request) ->
        Json_serializers.send_automation_signal_request_to_yojson request)
      ~shape_name:"AmazonSSM.SendAutomationSignal" ~service
      ~output_deserializer:Json_deserializers.send_automation_signal_result_of_yojson
      ~error_deserializer

  let request context (request : send_automation_signal_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : send_automation_signal_request) =
    Smaws_Lib.Direct.call context operation request
end

module SendCommand = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DuplicateInstanceId of duplicate_instance_id
    | `InternalServerError of internal_server_error
    | `InvalidDocument of invalid_document
    | `InvalidDocumentVersion of invalid_document_version
    | `InvalidInstanceId of invalid_instance_id
    | `InvalidNotificationConfig of invalid_notification_config
    | `InvalidOutputFolder of invalid_output_folder
    | `InvalidParameters of invalid_parameters
    | `InvalidRole of invalid_role
    | `MaxDocumentSizeExceeded of max_document_size_exceeded
    | `UnsupportedPlatformType of unsupported_platform_type ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : send_command_request) -> [])
      ~input_serializer:(fun (request : send_command_request) ->
        Json_serializers.send_command_request_to_yojson request)
      ~shape_name:"AmazonSSM.SendCommand" ~service
      ~output_deserializer:Json_deserializers.send_command_result_of_yojson ~error_deserializer

  let request context (request : send_command_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : send_command_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartAccessRequest = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerError of internal_server_error
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_access_request_request) -> [])
      ~input_serializer:(fun (request : start_access_request_request) ->
        Json_serializers.start_access_request_request_to_yojson request)
      ~shape_name:"AmazonSSM.StartAccessRequest" ~service
      ~output_deserializer:Json_deserializers.start_access_request_response_of_yojson
      ~error_deserializer

  let request context (request : start_access_request_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_access_request_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartAssociationsOnce = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AssociationDoesNotExist of association_does_not_exist
    | `InvalidAssociation of invalid_association ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_associations_once_request) -> [])
      ~input_serializer:(fun (request : start_associations_once_request) ->
        Json_serializers.start_associations_once_request_to_yojson request)
      ~shape_name:"AmazonSSM.StartAssociationsOnce" ~service
      ~output_deserializer:Json_deserializers.start_associations_once_result_of_yojson
      ~error_deserializer

  let request context (request : start_associations_once_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_associations_once_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartAutomationExecution = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AutomationDefinitionNotFoundException of automation_definition_not_found_exception
    | `AutomationDefinitionVersionNotFoundException of
      automation_definition_version_not_found_exception
    | `AutomationExecutionLimitExceededException of automation_execution_limit_exceeded_exception
    | `IdempotentParameterMismatch of idempotent_parameter_mismatch
    | `InternalServerError of internal_server_error
    | `InvalidAutomationExecutionParametersException of
      invalid_automation_execution_parameters_exception
    | `InvalidTarget of invalid_target ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_automation_execution_request) -> [])
      ~input_serializer:(fun (request : start_automation_execution_request) ->
        Json_serializers.start_automation_execution_request_to_yojson request)
      ~shape_name:"AmazonSSM.StartAutomationExecution" ~service
      ~output_deserializer:Json_deserializers.start_automation_execution_result_of_yojson
      ~error_deserializer

  let request context (request : start_automation_execution_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_automation_execution_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartChangeRequestExecution = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AutomationDefinitionNotApprovedException of automation_definition_not_approved_exception
    | `AutomationDefinitionNotFoundException of automation_definition_not_found_exception
    | `AutomationDefinitionVersionNotFoundException of
      automation_definition_version_not_found_exception
    | `AutomationExecutionLimitExceededException of automation_execution_limit_exceeded_exception
    | `IdempotentParameterMismatch of idempotent_parameter_mismatch
    | `InternalServerError of internal_server_error
    | `InvalidAutomationExecutionParametersException of
      invalid_automation_execution_parameters_exception
    | `NoLongerSupportedException of no_longer_supported_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_change_request_execution_request) -> [])
      ~input_serializer:(fun (request : start_change_request_execution_request) ->
        Json_serializers.start_change_request_execution_request_to_yojson request)
      ~shape_name:"AmazonSSM.StartChangeRequestExecution" ~service
      ~output_deserializer:Json_deserializers.start_change_request_execution_result_of_yojson
      ~error_deserializer

  let request context (request : start_change_request_execution_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_change_request_execution_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartExecutionPreview = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_execution_preview_request) -> [])
      ~input_serializer:(fun (request : start_execution_preview_request) ->
        Json_serializers.start_execution_preview_request_to_yojson request)
      ~shape_name:"AmazonSSM.StartExecutionPreview" ~service
      ~output_deserializer:Json_deserializers.start_execution_preview_response_of_yojson
      ~error_deserializer

  let request context (request : start_execution_preview_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_execution_preview_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartSession = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidDocument of invalid_document
    | `TargetNotConnected of target_not_connected ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_session_request) -> [])
      ~input_serializer:(fun (request : start_session_request) ->
        Json_serializers.start_session_request_to_yojson request)
      ~shape_name:"AmazonSSM.StartSession" ~service
      ~output_deserializer:Json_deserializers.start_session_response_of_yojson ~error_deserializer

  let request context (request : start_session_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_session_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopAutomationExecution = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AutomationExecutionNotFoundException of automation_execution_not_found_exception
    | `InternalServerError of internal_server_error
    | `InvalidAutomationStatusUpdateException of invalid_automation_status_update_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_automation_execution_request) -> [])
      ~input_serializer:(fun (request : stop_automation_execution_request) ->
        Json_serializers.stop_automation_execution_request_to_yojson request)
      ~shape_name:"AmazonSSM.StopAutomationExecution" ~service
      ~output_deserializer:Json_deserializers.stop_automation_execution_result_of_yojson
      ~error_deserializer

  let request context (request : stop_automation_execution_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_automation_execution_request) =
    Smaws_Lib.Direct.call context operation request
end

module TerminateSession = struct
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `InternalServerError of internal_server_error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : terminate_session_request) -> [])
      ~input_serializer:(fun (request : terminate_session_request) ->
        Json_serializers.terminate_session_request_to_yojson request)
      ~shape_name:"AmazonSSM.TerminateSession" ~service
      ~output_deserializer:Json_deserializers.terminate_session_response_of_yojson
      ~error_deserializer

  let request context (request : terminate_session_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : terminate_session_request) =
    Smaws_Lib.Direct.call context operation request
end

module UnlabelParameterVersion = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `ParameterNotFound of parameter_not_found
    | `ParameterVersionNotFound of parameter_version_not_found
    | `TooManyUpdates of too_many_updates ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : unlabel_parameter_version_request) -> [])
      ~input_serializer:(fun (request : unlabel_parameter_version_request) ->
        Json_serializers.unlabel_parameter_version_request_to_yojson request)
      ~shape_name:"AmazonSSM.UnlabelParameterVersion" ~service
      ~output_deserializer:Json_deserializers.unlabel_parameter_version_result_of_yojson
      ~error_deserializer

  let request context (request : unlabel_parameter_version_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : unlabel_parameter_version_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateAssociation = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AssociationDoesNotExist of association_does_not_exist
    | `AssociationVersionLimitExceeded of association_version_limit_exceeded
    | `InternalServerError of internal_server_error
    | `InvalidAssociationVersion of invalid_association_version
    | `InvalidDocument of invalid_document
    | `InvalidDocumentVersion of invalid_document_version
    | `InvalidOutputLocation of invalid_output_location
    | `InvalidParameters of invalid_parameters
    | `InvalidSchedule of invalid_schedule
    | `InvalidTarget of invalid_target
    | `InvalidTargetMaps of invalid_target_maps
    | `InvalidUpdate of invalid_update
    | `TooManyUpdates of too_many_updates ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_association_request) -> [])
      ~input_serializer:(fun (request : update_association_request) ->
        Json_serializers.update_association_request_to_yojson request)
      ~shape_name:"AmazonSSM.UpdateAssociation" ~service
      ~output_deserializer:Json_deserializers.update_association_result_of_yojson
      ~error_deserializer

  let request context (request : update_association_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_association_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateAssociationStatus = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AssociationDoesNotExist of association_does_not_exist
    | `InternalServerError of internal_server_error
    | `InvalidDocument of invalid_document
    | `InvalidInstanceId of invalid_instance_id
    | `StatusUnchanged of status_unchanged
    | `TooManyUpdates of too_many_updates ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_association_status_request) -> [])
      ~input_serializer:(fun (request : update_association_status_request) ->
        Json_serializers.update_association_status_request_to_yojson request)
      ~shape_name:"AmazonSSM.UpdateAssociationStatus" ~service
      ~output_deserializer:Json_deserializers.update_association_status_result_of_yojson
      ~error_deserializer

  let request context (request : update_association_status_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_association_status_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateDocument = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DocumentVersionLimitExceeded of document_version_limit_exceeded
    | `DuplicateDocumentContent of duplicate_document_content
    | `DuplicateDocumentVersionName of duplicate_document_version_name
    | `InternalServerError of internal_server_error
    | `InvalidDocument of invalid_document
    | `InvalidDocumentContent of invalid_document_content
    | `InvalidDocumentOperation of invalid_document_operation
    | `InvalidDocumentSchemaVersion of invalid_document_schema_version
    | `InvalidDocumentVersion of invalid_document_version
    | `MaxDocumentSizeExceeded of max_document_size_exceeded ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_document_request) -> [])
      ~input_serializer:(fun (request : update_document_request) ->
        Json_serializers.update_document_request_to_yojson request)
      ~shape_name:"AmazonSSM.UpdateDocument" ~service
      ~output_deserializer:Json_deserializers.update_document_result_of_yojson ~error_deserializer

  let request context (request : update_document_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_document_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateDocumentDefaultVersion = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidDocument of invalid_document
    | `InvalidDocumentSchemaVersion of invalid_document_schema_version
    | `InvalidDocumentVersion of invalid_document_version ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_document_default_version_request) -> [])
      ~input_serializer:(fun (request : update_document_default_version_request) ->
        Json_serializers.update_document_default_version_request_to_yojson request)
      ~shape_name:"AmazonSSM.UpdateDocumentDefaultVersion" ~service
      ~output_deserializer:Json_deserializers.update_document_default_version_result_of_yojson
      ~error_deserializer

  let request context (request : update_document_default_version_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_document_default_version_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateDocumentMetadata = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidDocument of invalid_document
    | `InvalidDocumentOperation of invalid_document_operation
    | `InvalidDocumentVersion of invalid_document_version
    | `TooManyUpdates of too_many_updates ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_document_metadata_request) -> [])
      ~input_serializer:(fun (request : update_document_metadata_request) ->
        Json_serializers.update_document_metadata_request_to_yojson request)
      ~shape_name:"AmazonSSM.UpdateDocumentMetadata" ~service
      ~output_deserializer:Json_deserializers.update_document_metadata_response_of_yojson
      ~error_deserializer

  let request context (request : update_document_metadata_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_document_metadata_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateMaintenanceWindow = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DoesNotExistException of does_not_exist_exception
    | `InternalServerError of internal_server_error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_maintenance_window_request) -> [])
      ~input_serializer:(fun (request : update_maintenance_window_request) ->
        Json_serializers.update_maintenance_window_request_to_yojson request)
      ~shape_name:"AmazonSSM.UpdateMaintenanceWindow" ~service
      ~output_deserializer:Json_deserializers.update_maintenance_window_result_of_yojson
      ~error_deserializer

  let request context (request : update_maintenance_window_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_maintenance_window_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateMaintenanceWindowTarget = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DoesNotExistException of does_not_exist_exception
    | `InternalServerError of internal_server_error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_maintenance_window_target_request) -> [])
      ~input_serializer:(fun (request : update_maintenance_window_target_request) ->
        Json_serializers.update_maintenance_window_target_request_to_yojson request)
      ~shape_name:"AmazonSSM.UpdateMaintenanceWindowTarget" ~service
      ~output_deserializer:Json_deserializers.update_maintenance_window_target_result_of_yojson
      ~error_deserializer

  let request context (request : update_maintenance_window_target_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_maintenance_window_target_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateMaintenanceWindowTask = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DoesNotExistException of does_not_exist_exception
    | `InternalServerError of internal_server_error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_maintenance_window_task_request) -> [])
      ~input_serializer:(fun (request : update_maintenance_window_task_request) ->
        Json_serializers.update_maintenance_window_task_request_to_yojson request)
      ~shape_name:"AmazonSSM.UpdateMaintenanceWindowTask" ~service
      ~output_deserializer:Json_deserializers.update_maintenance_window_task_result_of_yojson
      ~error_deserializer

  let request context (request : update_maintenance_window_task_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_maintenance_window_task_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateManagedInstanceRole = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidInstanceId of invalid_instance_id ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_managed_instance_role_request) -> [])
      ~input_serializer:(fun (request : update_managed_instance_role_request) ->
        Json_serializers.update_managed_instance_role_request_to_yojson request)
      ~shape_name:"AmazonSSM.UpdateManagedInstanceRole" ~service
      ~output_deserializer:Json_deserializers.update_managed_instance_role_result_of_yojson
      ~error_deserializer

  let request context (request : update_managed_instance_role_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_managed_instance_role_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateOpsItem = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `OpsItemAccessDeniedException of ops_item_access_denied_exception
    | `OpsItemAlreadyExistsException of ops_item_already_exists_exception
    | `OpsItemConflictException of ops_item_conflict_exception
    | `OpsItemInvalidParameterException of ops_item_invalid_parameter_exception
    | `OpsItemLimitExceededException of ops_item_limit_exceeded_exception
    | `OpsItemNotFoundException of ops_item_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_ops_item_request) -> [])
      ~input_serializer:(fun (request : update_ops_item_request) ->
        Json_serializers.update_ops_item_request_to_yojson request)
      ~shape_name:"AmazonSSM.UpdateOpsItem" ~service
      ~output_deserializer:Json_deserializers.update_ops_item_response_of_yojson ~error_deserializer

  let request context (request : update_ops_item_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_ops_item_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateOpsMetadata = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `OpsMetadataInvalidArgumentException of ops_metadata_invalid_argument_exception
    | `OpsMetadataKeyLimitExceededException of ops_metadata_key_limit_exceeded_exception
    | `OpsMetadataNotFoundException of ops_metadata_not_found_exception
    | `OpsMetadataTooManyUpdatesException of ops_metadata_too_many_updates_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_ops_metadata_request) -> [])
      ~input_serializer:(fun (request : update_ops_metadata_request) ->
        Json_serializers.update_ops_metadata_request_to_yojson request)
      ~shape_name:"AmazonSSM.UpdateOpsMetadata" ~service
      ~output_deserializer:Json_deserializers.update_ops_metadata_result_of_yojson
      ~error_deserializer

  let request context (request : update_ops_metadata_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_ops_metadata_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdatePatchBaseline = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DoesNotExistException of does_not_exist_exception
    | `InternalServerError of internal_server_error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_patch_baseline_request) -> [])
      ~input_serializer:(fun (request : update_patch_baseline_request) ->
        Json_serializers.update_patch_baseline_request_to_yojson request)
      ~shape_name:"AmazonSSM.UpdatePatchBaseline" ~service
      ~output_deserializer:Json_deserializers.update_patch_baseline_result_of_yojson
      ~error_deserializer

  let request context (request : update_patch_baseline_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_patch_baseline_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateResourceDataSync = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `ResourceDataSyncConflictException of resource_data_sync_conflict_exception
    | `ResourceDataSyncInvalidConfigurationException of
      resource_data_sync_invalid_configuration_exception
    | `ResourceDataSyncNotFoundException of resource_data_sync_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_resource_data_sync_request) -> [])
      ~input_serializer:(fun (request : update_resource_data_sync_request) ->
        Json_serializers.update_resource_data_sync_request_to_yojson request)
      ~shape_name:"AmazonSSM.UpdateResourceDataSync" ~service
      ~output_deserializer:Json_deserializers.update_resource_data_sync_result_of_yojson
      ~error_deserializer

  let request context (request : update_resource_data_sync_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_resource_data_sync_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateServiceSetting = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `ServiceSettingNotFound of service_setting_not_found
    | `TooManyUpdates of too_many_updates ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_service_setting_request) -> [])
      ~input_serializer:(fun (request : update_service_setting_request) ->
        Json_serializers.update_service_setting_request_to_yojson request)
      ~shape_name:"AmazonSSM.UpdateServiceSetting" ~service
      ~output_deserializer:Json_deserializers.update_service_setting_result_of_yojson
      ~error_deserializer

  let request context (request : update_service_setting_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_service_setting_request) =
    Smaws_Lib.Direct.call context operation request
end

module Waiters = struct
  let rec jmespath_of_get_command_invocation_result (x : get_command_invocation_result) =
    Smaws_Lib.Jmespath.Object
      [
        ( "CloudWatchOutputConfig",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_cloud_watch_output_config v)
            x.cloud_watch_output_config );
        ( "StandardErrorUrl",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.standard_error_url );
        ( "StandardErrorContent",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.standard_error_content );
        ( "StandardOutputUrl",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.standard_output_url );
        ( "StandardOutputContent",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.standard_output_content );
        ( "StatusDetails",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.status_details
        );
        ( "Status",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_command_invocation_status v)
            x.status );
        ( "ExecutionEndDateTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.execution_end_date_time );
        ( "ExecutionElapsedTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.execution_elapsed_time );
        ( "ExecutionStartDateTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.execution_start_date_time );
        ( "ResponseCode",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.response_code );
        ( "PluginName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.plugin_name );
        ( "DocumentVersion",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.document_version );
        ( "DocumentName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.document_name
        );
        ( "Comment",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.comment );
        ( "InstanceId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.instance_id );
        ( "CommandId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.command_id );
      ]

  and jmespath_of_cloud_watch_output_config (x : cloud_watch_output_config) =
    Smaws_Lib.Jmespath.Object
      [
        ( "CloudWatchOutputEnabled",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.cloud_watch_output_enabled );
        ( "CloudWatchLogGroupName",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.cloud_watch_log_group_name );
      ]

  and jmespath_of_command_invocation_status (x : command_invocation_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | CANCELLING -> "Cancelling"
      | FAILED -> "Failed"
      | TIMED_OUT -> "TimedOut"
      | CANCELLED -> "Cancelled"
      | SUCCESS -> "Success"
      | DELAYED -> "Delayed"
      | IN_PROGRESS -> "InProgress"
      | PENDING -> "Pending"
      | Unknown_value v -> v)

  let command_executed =
    {
      Smaws_Lib.Waiter.name = "CommandExecuted";
      operation = GetCommandInvocation.operation;
      to_jmespath = jmespath_of_get_command_invocation_result;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Retry;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Status";
                  expected = "Pending";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Retry;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Status";
                  expected = "InProgress";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Retry;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Status";
                  expected = "Delayed";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Status";
                  expected = "Success";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Status";
                  expected = "Cancelled";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Status";
                  expected = "TimedOut";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Status";
                  expected = "Failed";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Status";
                  expected = "Cancelling";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Retry;
            matcher = Smaws_Lib.Waiter.Error_type "InvocationDoesNotExist";
          };
        ];
      min_delay = 5.;
      max_delay = 120.;
    }

  let wait_until_command_executed context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait command_executed input
end
