open Types
open Service_metadata

module AssociateResourceTypes = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.configservice#ConflictException"
    | `NoSuchConfigurationRecorderException _ ->
        "com.amazonaws.configservice#NoSuchConfigurationRecorderException"
    | `ValidationException _ -> "com.amazonaws.configservice#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "NoSuchConfigurationRecorderException" ->
          `NoSuchConfigurationRecorderException
            (Json_deserializers.no_such_configuration_recorder_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : associate_resource_types_request) -> [])
      ~input_serializer:(fun (request : associate_resource_types_request) ->
        Json_serializers.associate_resource_types_request_to_yojson request)
      ~shape_name:"StarlingDoveService.AssociateResourceTypes" ~service
      ~output_deserializer:Json_deserializers.associate_resource_types_response_of_yojson
      ~error_deserializer

  let request context (request : associate_resource_types_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : associate_resource_types_request) =
    Smaws_Lib.Direct.call context operation request
end

module BatchGetAggregateResourceConfig = struct
  let error_to_string = function
    | `NoSuchConfigurationAggregatorException _ ->
        "com.amazonaws.configservice#NoSuchConfigurationAggregatorException"
    | `ValidationException _ -> "com.amazonaws.configservice#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "NoSuchConfigurationAggregatorException" ->
          `NoSuchConfigurationAggregatorException
            (Json_deserializers.no_such_configuration_aggregator_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_get_aggregate_resource_config_request) -> [])
      ~input_serializer:(fun (request : batch_get_aggregate_resource_config_request) ->
        Json_serializers.batch_get_aggregate_resource_config_request_to_yojson request)
      ~shape_name:"StarlingDoveService.BatchGetAggregateResourceConfig" ~service
      ~output_deserializer:Json_deserializers.batch_get_aggregate_resource_config_response_of_yojson
      ~error_deserializer

  let request context (request : batch_get_aggregate_resource_config_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_get_aggregate_resource_config_request) =
    Smaws_Lib.Direct.call context operation request
end

module BatchGetResourceConfig = struct
  let error_to_string = function
    | `NoAvailableConfigurationRecorderException _ ->
        "com.amazonaws.configservice#NoAvailableConfigurationRecorderException"
    | `ValidationException _ -> "com.amazonaws.configservice#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "NoAvailableConfigurationRecorderException" ->
          `NoAvailableConfigurationRecorderException
            (Json_deserializers.no_available_configuration_recorder_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_get_resource_config_request) -> [])
      ~input_serializer:(fun (request : batch_get_resource_config_request) ->
        Json_serializers.batch_get_resource_config_request_to_yojson request)
      ~shape_name:"StarlingDoveService.BatchGetResourceConfig" ~service
      ~output_deserializer:Json_deserializers.batch_get_resource_config_response_of_yojson
      ~error_deserializer

  let request context (request : batch_get_resource_config_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_get_resource_config_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteAggregationAuthorization = struct
  let error_to_string = function
    | `InvalidParameterValueException _ ->
        "com.amazonaws.configservice#InvalidParameterValueException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_aggregation_authorization_request) -> [])
      ~input_serializer:(fun (request : delete_aggregation_authorization_request) ->
        Json_serializers.delete_aggregation_authorization_request_to_yojson request)
      ~shape_name:"StarlingDoveService.DeleteAggregationAuthorization" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_aggregation_authorization_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_aggregation_authorization_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteConfigRule = struct
  let error_to_string = function
    | `NoSuchConfigRuleException _ -> "com.amazonaws.configservice#NoSuchConfigRuleException"
    | `ResourceInUseException _ -> "com.amazonaws.configservice#ResourceInUseException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "NoSuchConfigRuleException" ->
          `NoSuchConfigRuleException
            (Json_deserializers.no_such_config_rule_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_config_rule_request) -> [])
      ~input_serializer:(fun (request : delete_config_rule_request) ->
        Json_serializers.delete_config_rule_request_to_yojson request)
      ~shape_name:"StarlingDoveService.DeleteConfigRule" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_config_rule_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_config_rule_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteConfigurationAggregator = struct
  let error_to_string = function
    | `NoSuchConfigurationAggregatorException _ ->
        "com.amazonaws.configservice#NoSuchConfigurationAggregatorException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "NoSuchConfigurationAggregatorException" ->
          `NoSuchConfigurationAggregatorException
            (Json_deserializers.no_such_configuration_aggregator_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_configuration_aggregator_request) -> [])
      ~input_serializer:(fun (request : delete_configuration_aggregator_request) ->
        Json_serializers.delete_configuration_aggregator_request_to_yojson request)
      ~shape_name:"StarlingDoveService.DeleteConfigurationAggregator" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_configuration_aggregator_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_configuration_aggregator_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteConfigurationRecorder = struct
  let error_to_string = function
    | `NoSuchConfigurationRecorderException _ ->
        "com.amazonaws.configservice#NoSuchConfigurationRecorderException"
    | `UnmodifiableEntityException _ -> "com.amazonaws.configservice#UnmodifiableEntityException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "NoSuchConfigurationRecorderException" ->
          `NoSuchConfigurationRecorderException
            (Json_deserializers.no_such_configuration_recorder_exception_of_yojson tree path)
      | _, "UnmodifiableEntityException" ->
          `UnmodifiableEntityException
            (Json_deserializers.unmodifiable_entity_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_configuration_recorder_request) -> [])
      ~input_serializer:(fun (request : delete_configuration_recorder_request) ->
        Json_serializers.delete_configuration_recorder_request_to_yojson request)
      ~shape_name:"StarlingDoveService.DeleteConfigurationRecorder" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_configuration_recorder_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_configuration_recorder_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteConformancePack = struct
  let error_to_string = function
    | `NoSuchConformancePackException _ ->
        "com.amazonaws.configservice#NoSuchConformancePackException"
    | `ResourceInUseException _ -> "com.amazonaws.configservice#ResourceInUseException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "NoSuchConformancePackException" ->
          `NoSuchConformancePackException
            (Json_deserializers.no_such_conformance_pack_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_conformance_pack_request) -> [])
      ~input_serializer:(fun (request : delete_conformance_pack_request) ->
        Json_serializers.delete_conformance_pack_request_to_yojson request)
      ~shape_name:"StarlingDoveService.DeleteConformancePack" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_conformance_pack_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_conformance_pack_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteDeliveryChannel = struct
  let error_to_string = function
    | `LastDeliveryChannelDeleteFailedException _ ->
        "com.amazonaws.configservice#LastDeliveryChannelDeleteFailedException"
    | `NoSuchDeliveryChannelException _ ->
        "com.amazonaws.configservice#NoSuchDeliveryChannelException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "LastDeliveryChannelDeleteFailedException" ->
          `LastDeliveryChannelDeleteFailedException
            (Json_deserializers.last_delivery_channel_delete_failed_exception_of_yojson tree path)
      | _, "NoSuchDeliveryChannelException" ->
          `NoSuchDeliveryChannelException
            (Json_deserializers.no_such_delivery_channel_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_delivery_channel_request) -> [])
      ~input_serializer:(fun (request : delete_delivery_channel_request) ->
        Json_serializers.delete_delivery_channel_request_to_yojson request)
      ~shape_name:"StarlingDoveService.DeleteDeliveryChannel" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_delivery_channel_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_delivery_channel_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteEvaluationResults = struct
  let error_to_string = function
    | `NoSuchConfigRuleException _ -> "com.amazonaws.configservice#NoSuchConfigRuleException"
    | `ResourceInUseException _ -> "com.amazonaws.configservice#ResourceInUseException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "NoSuchConfigRuleException" ->
          `NoSuchConfigRuleException
            (Json_deserializers.no_such_config_rule_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_evaluation_results_request) -> [])
      ~input_serializer:(fun (request : delete_evaluation_results_request) ->
        Json_serializers.delete_evaluation_results_request_to_yojson request)
      ~shape_name:"StarlingDoveService.DeleteEvaluationResults" ~service
      ~output_deserializer:Json_deserializers.delete_evaluation_results_response_of_yojson
      ~error_deserializer

  let request context (request : delete_evaluation_results_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_evaluation_results_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteOrganizationConfigRule = struct
  let error_to_string = function
    | `NoSuchOrganizationConfigRuleException _ ->
        "com.amazonaws.configservice#NoSuchOrganizationConfigRuleException"
    | `OrganizationAccessDeniedException _ ->
        "com.amazonaws.configservice#OrganizationAccessDeniedException"
    | `ResourceInUseException _ -> "com.amazonaws.configservice#ResourceInUseException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "NoSuchOrganizationConfigRuleException" ->
          `NoSuchOrganizationConfigRuleException
            (Json_deserializers.no_such_organization_config_rule_exception_of_yojson tree path)
      | _, "OrganizationAccessDeniedException" ->
          `OrganizationAccessDeniedException
            (Json_deserializers.organization_access_denied_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_organization_config_rule_request) -> [])
      ~input_serializer:(fun (request : delete_organization_config_rule_request) ->
        Json_serializers.delete_organization_config_rule_request_to_yojson request)
      ~shape_name:"StarlingDoveService.DeleteOrganizationConfigRule" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_organization_config_rule_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_organization_config_rule_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteOrganizationConformancePack = struct
  let error_to_string = function
    | `NoSuchOrganizationConformancePackException _ ->
        "com.amazonaws.configservice#NoSuchOrganizationConformancePackException"
    | `OrganizationAccessDeniedException _ ->
        "com.amazonaws.configservice#OrganizationAccessDeniedException"
    | `ResourceInUseException _ -> "com.amazonaws.configservice#ResourceInUseException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "NoSuchOrganizationConformancePackException" ->
          `NoSuchOrganizationConformancePackException
            (Json_deserializers.no_such_organization_conformance_pack_exception_of_yojson tree path)
      | _, "OrganizationAccessDeniedException" ->
          `OrganizationAccessDeniedException
            (Json_deserializers.organization_access_denied_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_organization_conformance_pack_request) -> [])
      ~input_serializer:(fun (request : delete_organization_conformance_pack_request) ->
        Json_serializers.delete_organization_conformance_pack_request_to_yojson request)
      ~shape_name:"StarlingDoveService.DeleteOrganizationConformancePack" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_organization_conformance_pack_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_organization_conformance_pack_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeletePendingAggregationRequest = struct
  let error_to_string = function
    | `InvalidParameterValueException _ ->
        "com.amazonaws.configservice#InvalidParameterValueException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_pending_aggregation_request_request) -> [])
      ~input_serializer:(fun (request : delete_pending_aggregation_request_request) ->
        Json_serializers.delete_pending_aggregation_request_request_to_yojson request)
      ~shape_name:"StarlingDoveService.DeletePendingAggregationRequest" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_pending_aggregation_request_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_pending_aggregation_request_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteRemediationConfiguration = struct
  let error_to_string = function
    | `InsufficientPermissionsException _ ->
        "com.amazonaws.configservice#InsufficientPermissionsException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.configservice#InvalidParameterValueException"
    | `NoSuchRemediationConfigurationException _ ->
        "com.amazonaws.configservice#NoSuchRemediationConfigurationException"
    | `RemediationInProgressException _ ->
        "com.amazonaws.configservice#RemediationInProgressException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InsufficientPermissionsException" ->
          `InsufficientPermissionsException
            (Json_deserializers.insufficient_permissions_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "NoSuchRemediationConfigurationException" ->
          `NoSuchRemediationConfigurationException
            (Json_deserializers.no_such_remediation_configuration_exception_of_yojson tree path)
      | _, "RemediationInProgressException" ->
          `RemediationInProgressException
            (Json_deserializers.remediation_in_progress_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_remediation_configuration_request) -> [])
      ~input_serializer:(fun (request : delete_remediation_configuration_request) ->
        Json_serializers.delete_remediation_configuration_request_to_yojson request)
      ~shape_name:"StarlingDoveService.DeleteRemediationConfiguration" ~service
      ~output_deserializer:Json_deserializers.delete_remediation_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : delete_remediation_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_remediation_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteRemediationExceptions = struct
  let error_to_string = function
    | `NoSuchRemediationExceptionException _ ->
        "com.amazonaws.configservice#NoSuchRemediationExceptionException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "NoSuchRemediationExceptionException" ->
          `NoSuchRemediationExceptionException
            (Json_deserializers.no_such_remediation_exception_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_remediation_exceptions_request) -> [])
      ~input_serializer:(fun (request : delete_remediation_exceptions_request) ->
        Json_serializers.delete_remediation_exceptions_request_to_yojson request)
      ~shape_name:"StarlingDoveService.DeleteRemediationExceptions" ~service
      ~output_deserializer:Json_deserializers.delete_remediation_exceptions_response_of_yojson
      ~error_deserializer

  let request context (request : delete_remediation_exceptions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_remediation_exceptions_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteResourceConfig = struct
  let error_to_string = function
    | `NoRunningConfigurationRecorderException _ ->
        "com.amazonaws.configservice#NoRunningConfigurationRecorderException"
    | `ValidationException _ -> "com.amazonaws.configservice#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "NoRunningConfigurationRecorderException" ->
          `NoRunningConfigurationRecorderException
            (Json_deserializers.no_running_configuration_recorder_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_resource_config_request) -> [])
      ~input_serializer:(fun (request : delete_resource_config_request) ->
        Json_serializers.delete_resource_config_request_to_yojson request)
      ~shape_name:"StarlingDoveService.DeleteResourceConfig" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_resource_config_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_resource_config_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteRetentionConfiguration = struct
  let error_to_string = function
    | `InvalidParameterValueException _ ->
        "com.amazonaws.configservice#InvalidParameterValueException"
    | `NoSuchRetentionConfigurationException _ ->
        "com.amazonaws.configservice#NoSuchRetentionConfigurationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "NoSuchRetentionConfigurationException" ->
          `NoSuchRetentionConfigurationException
            (Json_deserializers.no_such_retention_configuration_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_retention_configuration_request) -> [])
      ~input_serializer:(fun (request : delete_retention_configuration_request) ->
        Json_serializers.delete_retention_configuration_request_to_yojson request)
      ~shape_name:"StarlingDoveService.DeleteRetentionConfiguration" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_retention_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_retention_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteServiceLinkedConfigurationRecorder = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.configservice#ConflictException"
    | `NoSuchConfigurationRecorderException _ ->
        "com.amazonaws.configservice#NoSuchConfigurationRecorderException"
    | `ValidationException _ -> "com.amazonaws.configservice#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "NoSuchConfigurationRecorderException" ->
          `NoSuchConfigurationRecorderException
            (Json_deserializers.no_such_configuration_recorder_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_service_linked_configuration_recorder_request) -> [])
      ~input_serializer:(fun (request : delete_service_linked_configuration_recorder_request) ->
        Json_serializers.delete_service_linked_configuration_recorder_request_to_yojson request)
      ~shape_name:"StarlingDoveService.DeleteServiceLinkedConfigurationRecorder" ~service
      ~output_deserializer:
        Json_deserializers.delete_service_linked_configuration_recorder_response_of_yojson
      ~error_deserializer

  let request context (request : delete_service_linked_configuration_recorder_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_service_linked_configuration_recorder_request)
      =
    Smaws_Lib.Direct.call context operation request
end

module DeleteStoredQuery = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.configservice#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.configservice#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_stored_query_request) -> [])
      ~input_serializer:(fun (request : delete_stored_query_request) ->
        Json_serializers.delete_stored_query_request_to_yojson request)
      ~shape_name:"StarlingDoveService.DeleteStoredQuery" ~service
      ~output_deserializer:Json_deserializers.delete_stored_query_response_of_yojson
      ~error_deserializer

  let request context (request : delete_stored_query_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_stored_query_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeliverConfigSnapshot = struct
  let error_to_string = function
    | `NoAvailableConfigurationRecorderException _ ->
        "com.amazonaws.configservice#NoAvailableConfigurationRecorderException"
    | `NoRunningConfigurationRecorderException _ ->
        "com.amazonaws.configservice#NoRunningConfigurationRecorderException"
    | `NoSuchDeliveryChannelException _ ->
        "com.amazonaws.configservice#NoSuchDeliveryChannelException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "NoAvailableConfigurationRecorderException" ->
          `NoAvailableConfigurationRecorderException
            (Json_deserializers.no_available_configuration_recorder_exception_of_yojson tree path)
      | _, "NoRunningConfigurationRecorderException" ->
          `NoRunningConfigurationRecorderException
            (Json_deserializers.no_running_configuration_recorder_exception_of_yojson tree path)
      | _, "NoSuchDeliveryChannelException" ->
          `NoSuchDeliveryChannelException
            (Json_deserializers.no_such_delivery_channel_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : deliver_config_snapshot_request) -> [])
      ~input_serializer:(fun (request : deliver_config_snapshot_request) ->
        Json_serializers.deliver_config_snapshot_request_to_yojson request)
      ~shape_name:"StarlingDoveService.DeliverConfigSnapshot" ~service
      ~output_deserializer:Json_deserializers.deliver_config_snapshot_response_of_yojson
      ~error_deserializer

  let request context (request : deliver_config_snapshot_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : deliver_config_snapshot_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeAggregateComplianceByConfigRules = struct
  let error_to_string = function
    | `InvalidLimitException _ -> "com.amazonaws.configservice#InvalidLimitException"
    | `InvalidNextTokenException _ -> "com.amazonaws.configservice#InvalidNextTokenException"
    | `NoSuchConfigurationAggregatorException _ ->
        "com.amazonaws.configservice#NoSuchConfigurationAggregatorException"
    | `ValidationException _ -> "com.amazonaws.configservice#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidLimitException" ->
          `InvalidLimitException (Json_deserializers.invalid_limit_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "NoSuchConfigurationAggregatorException" ->
          `NoSuchConfigurationAggregatorException
            (Json_deserializers.no_such_configuration_aggregator_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_aggregate_compliance_by_config_rules_request) -> [])
      ~input_serializer:(fun (request : describe_aggregate_compliance_by_config_rules_request) ->
        Json_serializers.describe_aggregate_compliance_by_config_rules_request_to_yojson request)
      ~shape_name:"StarlingDoveService.DescribeAggregateComplianceByConfigRules" ~service
      ~output_deserializer:
        Json_deserializers.describe_aggregate_compliance_by_config_rules_response_of_yojson
      ~error_deserializer

  let request context (request : describe_aggregate_compliance_by_config_rules_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : describe_aggregate_compliance_by_config_rules_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_aggregate_compliance_by_config_rules_request)
          (output : describe_aggregate_compliance_by_config_rules_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_aggregate_compliance_by_config_rules_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module DescribeAggregateComplianceByConformancePacks = struct
  let error_to_string = function
    | `InvalidLimitException _ -> "com.amazonaws.configservice#InvalidLimitException"
    | `InvalidNextTokenException _ -> "com.amazonaws.configservice#InvalidNextTokenException"
    | `NoSuchConfigurationAggregatorException _ ->
        "com.amazonaws.configservice#NoSuchConfigurationAggregatorException"
    | `ValidationException _ -> "com.amazonaws.configservice#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidLimitException" ->
          `InvalidLimitException (Json_deserializers.invalid_limit_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "NoSuchConfigurationAggregatorException" ->
          `NoSuchConfigurationAggregatorException
            (Json_deserializers.no_such_configuration_aggregator_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_aggregate_compliance_by_conformance_packs_request) -> [])
      ~input_serializer:(fun
          (request : describe_aggregate_compliance_by_conformance_packs_request) ->
        Json_serializers.describe_aggregate_compliance_by_conformance_packs_request_to_yojson
          request)
      ~shape_name:"StarlingDoveService.DescribeAggregateComplianceByConformancePacks" ~service
      ~output_deserializer:
        Json_deserializers.describe_aggregate_compliance_by_conformance_packs_response_of_yojson
      ~error_deserializer

  let request context (request : describe_aggregate_compliance_by_conformance_packs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : describe_aggregate_compliance_by_conformance_packs_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_aggregate_compliance_by_conformance_packs_request)
          (output : describe_aggregate_compliance_by_conformance_packs_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_aggregate_compliance_by_conformance_packs_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_aggregate_compliance_by_conformance_packs_response) =
    match output.aggregate_compliance_by_conformance_packs with Some items -> items | None -> []
end

module DescribeAggregationAuthorizations = struct
  let error_to_string = function
    | `InvalidLimitException _ -> "com.amazonaws.configservice#InvalidLimitException"
    | `InvalidNextTokenException _ -> "com.amazonaws.configservice#InvalidNextTokenException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.configservice#InvalidParameterValueException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidLimitException" ->
          `InvalidLimitException (Json_deserializers.invalid_limit_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_aggregation_authorizations_request) -> [])
      ~input_serializer:(fun (request : describe_aggregation_authorizations_request) ->
        Json_serializers.describe_aggregation_authorizations_request_to_yojson request)
      ~shape_name:"StarlingDoveService.DescribeAggregationAuthorizations" ~service
      ~output_deserializer:Json_deserializers.describe_aggregation_authorizations_response_of_yojson
      ~error_deserializer

  let request context (request : describe_aggregation_authorizations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_aggregation_authorizations_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_aggregation_authorizations_request)
          (output : describe_aggregation_authorizations_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_aggregation_authorizations_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_aggregation_authorizations_response) =
    match output.aggregation_authorizations with Some items -> items | None -> []
end

module DescribeComplianceByConfigRule = struct
  let error_to_string = function
    | `InvalidNextTokenException _ -> "com.amazonaws.configservice#InvalidNextTokenException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.configservice#InvalidParameterValueException"
    | `NoSuchConfigRuleException _ -> "com.amazonaws.configservice#NoSuchConfigRuleException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "NoSuchConfigRuleException" ->
          `NoSuchConfigRuleException
            (Json_deserializers.no_such_config_rule_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_compliance_by_config_rule_request) -> [])
      ~input_serializer:(fun (request : describe_compliance_by_config_rule_request) ->
        Json_serializers.describe_compliance_by_config_rule_request_to_yojson request)
      ~shape_name:"StarlingDoveService.DescribeComplianceByConfigRule" ~service
      ~output_deserializer:Json_deserializers.describe_compliance_by_config_rule_response_of_yojson
      ~error_deserializer

  let request context (request : describe_compliance_by_config_rule_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_compliance_by_config_rule_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_compliance_by_config_rule_request)
          (output : describe_compliance_by_config_rule_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_compliance_by_config_rule_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_compliance_by_config_rule_response) =
    match output.compliance_by_config_rules with Some items -> items | None -> []
end

module DescribeComplianceByResource = struct
  let error_to_string = function
    | `InvalidNextTokenException _ -> "com.amazonaws.configservice#InvalidNextTokenException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.configservice#InvalidParameterValueException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_compliance_by_resource_request) -> [])
      ~input_serializer:(fun (request : describe_compliance_by_resource_request) ->
        Json_serializers.describe_compliance_by_resource_request_to_yojson request)
      ~shape_name:"StarlingDoveService.DescribeComplianceByResource" ~service
      ~output_deserializer:Json_deserializers.describe_compliance_by_resource_response_of_yojson
      ~error_deserializer

  let request context (request : describe_compliance_by_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_compliance_by_resource_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_compliance_by_resource_request)
          (output : describe_compliance_by_resource_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_compliance_by_resource_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_compliance_by_resource_response) =
    match output.compliance_by_resources with Some items -> items | None -> []
end

module DescribeConfigRuleEvaluationStatus = struct
  let error_to_string = function
    | `InvalidNextTokenException _ -> "com.amazonaws.configservice#InvalidNextTokenException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.configservice#InvalidParameterValueException"
    | `NoSuchConfigRuleException _ -> "com.amazonaws.configservice#NoSuchConfigRuleException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "NoSuchConfigRuleException" ->
          `NoSuchConfigRuleException
            (Json_deserializers.no_such_config_rule_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_config_rule_evaluation_status_request) -> [])
      ~input_serializer:(fun (request : describe_config_rule_evaluation_status_request) ->
        Json_serializers.describe_config_rule_evaluation_status_request_to_yojson request)
      ~shape_name:"StarlingDoveService.DescribeConfigRuleEvaluationStatus" ~service
      ~output_deserializer:
        Json_deserializers.describe_config_rule_evaluation_status_response_of_yojson
      ~error_deserializer

  let request context (request : describe_config_rule_evaluation_status_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_config_rule_evaluation_status_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_config_rule_evaluation_status_request)
          (output : describe_config_rule_evaluation_status_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_config_rule_evaluation_status_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_config_rule_evaluation_status_response) =
    match output.config_rules_evaluation_status with Some items -> items | None -> []
end

module DescribeConfigRules = struct
  let error_to_string = function
    | `InvalidNextTokenException _ -> "com.amazonaws.configservice#InvalidNextTokenException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.configservice#InvalidParameterValueException"
    | `NoSuchConfigRuleException _ -> "com.amazonaws.configservice#NoSuchConfigRuleException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "NoSuchConfigRuleException" ->
          `NoSuchConfigRuleException
            (Json_deserializers.no_such_config_rule_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_config_rules_request) -> [])
      ~input_serializer:(fun (request : describe_config_rules_request) ->
        Json_serializers.describe_config_rules_request_to_yojson request)
      ~shape_name:"StarlingDoveService.DescribeConfigRules" ~service
      ~output_deserializer:Json_deserializers.describe_config_rules_response_of_yojson
      ~error_deserializer

  let request context (request : describe_config_rules_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_config_rules_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_config_rules_request) (output : describe_config_rules_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_config_rules_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_config_rules_response) =
    match output.config_rules with Some items -> items | None -> []
end

module DescribeConfigurationAggregators = struct
  let error_to_string = function
    | `InvalidLimitException _ -> "com.amazonaws.configservice#InvalidLimitException"
    | `InvalidNextTokenException _ -> "com.amazonaws.configservice#InvalidNextTokenException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.configservice#InvalidParameterValueException"
    | `NoSuchConfigurationAggregatorException _ ->
        "com.amazonaws.configservice#NoSuchConfigurationAggregatorException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidLimitException" ->
          `InvalidLimitException (Json_deserializers.invalid_limit_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "NoSuchConfigurationAggregatorException" ->
          `NoSuchConfigurationAggregatorException
            (Json_deserializers.no_such_configuration_aggregator_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_configuration_aggregators_request) -> [])
      ~input_serializer:(fun (request : describe_configuration_aggregators_request) ->
        Json_serializers.describe_configuration_aggregators_request_to_yojson request)
      ~shape_name:"StarlingDoveService.DescribeConfigurationAggregators" ~service
      ~output_deserializer:Json_deserializers.describe_configuration_aggregators_response_of_yojson
      ~error_deserializer

  let request context (request : describe_configuration_aggregators_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_configuration_aggregators_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_configuration_aggregators_request)
          (output : describe_configuration_aggregators_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_configuration_aggregators_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_configuration_aggregators_response) =
    match output.configuration_aggregators with Some items -> items | None -> []
end

module DescribeConfigurationAggregatorSourcesStatus = struct
  let error_to_string = function
    | `InvalidLimitException _ -> "com.amazonaws.configservice#InvalidLimitException"
    | `InvalidNextTokenException _ -> "com.amazonaws.configservice#InvalidNextTokenException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.configservice#InvalidParameterValueException"
    | `NoSuchConfigurationAggregatorException _ ->
        "com.amazonaws.configservice#NoSuchConfigurationAggregatorException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidLimitException" ->
          `InvalidLimitException (Json_deserializers.invalid_limit_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "NoSuchConfigurationAggregatorException" ->
          `NoSuchConfigurationAggregatorException
            (Json_deserializers.no_such_configuration_aggregator_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_configuration_aggregator_sources_status_request) -> [])
      ~input_serializer:(fun (request : describe_configuration_aggregator_sources_status_request) ->
        Json_serializers.describe_configuration_aggregator_sources_status_request_to_yojson request)
      ~shape_name:"StarlingDoveService.DescribeConfigurationAggregatorSourcesStatus" ~service
      ~output_deserializer:
        Json_deserializers.describe_configuration_aggregator_sources_status_response_of_yojson
      ~error_deserializer

  let request context (request : describe_configuration_aggregator_sources_status_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : describe_configuration_aggregator_sources_status_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_configuration_aggregator_sources_status_request)
          (output : describe_configuration_aggregator_sources_status_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_configuration_aggregator_sources_status_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_configuration_aggregator_sources_status_response) =
    match output.aggregated_source_status_list with Some items -> items | None -> []
end

module DescribeConfigurationRecorders = struct
  let error_to_string = function
    | `NoSuchConfigurationRecorderException _ ->
        "com.amazonaws.configservice#NoSuchConfigurationRecorderException"
    | `ValidationException _ -> "com.amazonaws.configservice#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "NoSuchConfigurationRecorderException" ->
          `NoSuchConfigurationRecorderException
            (Json_deserializers.no_such_configuration_recorder_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_configuration_recorders_request) -> [])
      ~input_serializer:(fun (request : describe_configuration_recorders_request) ->
        Json_serializers.describe_configuration_recorders_request_to_yojson request)
      ~shape_name:"StarlingDoveService.DescribeConfigurationRecorders" ~service
      ~output_deserializer:Json_deserializers.describe_configuration_recorders_response_of_yojson
      ~error_deserializer

  let request context (request : describe_configuration_recorders_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_configuration_recorders_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeConfigurationRecorderStatus = struct
  let error_to_string = function
    | `NoSuchConfigurationRecorderException _ ->
        "com.amazonaws.configservice#NoSuchConfigurationRecorderException"
    | `ValidationException _ -> "com.amazonaws.configservice#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "NoSuchConfigurationRecorderException" ->
          `NoSuchConfigurationRecorderException
            (Json_deserializers.no_such_configuration_recorder_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_configuration_recorder_status_request) -> [])
      ~input_serializer:(fun (request : describe_configuration_recorder_status_request) ->
        Json_serializers.describe_configuration_recorder_status_request_to_yojson request)
      ~shape_name:"StarlingDoveService.DescribeConfigurationRecorderStatus" ~service
      ~output_deserializer:
        Json_deserializers.describe_configuration_recorder_status_response_of_yojson
      ~error_deserializer

  let request context (request : describe_configuration_recorder_status_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_configuration_recorder_status_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeConformancePackCompliance = struct
  let error_to_string = function
    | `InvalidLimitException _ -> "com.amazonaws.configservice#InvalidLimitException"
    | `InvalidNextTokenException _ -> "com.amazonaws.configservice#InvalidNextTokenException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.configservice#InvalidParameterValueException"
    | `NoSuchConfigRuleInConformancePackException _ ->
        "com.amazonaws.configservice#NoSuchConfigRuleInConformancePackException"
    | `NoSuchConformancePackException _ ->
        "com.amazonaws.configservice#NoSuchConformancePackException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidLimitException" ->
          `InvalidLimitException (Json_deserializers.invalid_limit_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "NoSuchConfigRuleInConformancePackException" ->
          `NoSuchConfigRuleInConformancePackException
            (Json_deserializers.no_such_config_rule_in_conformance_pack_exception_of_yojson tree
               path)
      | _, "NoSuchConformancePackException" ->
          `NoSuchConformancePackException
            (Json_deserializers.no_such_conformance_pack_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_conformance_pack_compliance_request) -> [])
      ~input_serializer:(fun (request : describe_conformance_pack_compliance_request) ->
        Json_serializers.describe_conformance_pack_compliance_request_to_yojson request)
      ~shape_name:"StarlingDoveService.DescribeConformancePackCompliance" ~service
      ~output_deserializer:
        Json_deserializers.describe_conformance_pack_compliance_response_of_yojson
      ~error_deserializer

  let request context (request : describe_conformance_pack_compliance_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_conformance_pack_compliance_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_conformance_pack_compliance_request)
          (output : describe_conformance_pack_compliance_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_conformance_pack_compliance_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_conformance_pack_compliance_response) =
    match Some output.conformance_pack_rule_compliance_list with Some items -> items | None -> []
end

module DescribeConformancePacks = struct
  let error_to_string = function
    | `InvalidLimitException _ -> "com.amazonaws.configservice#InvalidLimitException"
    | `InvalidNextTokenException _ -> "com.amazonaws.configservice#InvalidNextTokenException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.configservice#InvalidParameterValueException"
    | `NoSuchConformancePackException _ ->
        "com.amazonaws.configservice#NoSuchConformancePackException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidLimitException" ->
          `InvalidLimitException (Json_deserializers.invalid_limit_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "NoSuchConformancePackException" ->
          `NoSuchConformancePackException
            (Json_deserializers.no_such_conformance_pack_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_conformance_packs_request) -> [])
      ~input_serializer:(fun (request : describe_conformance_packs_request) ->
        Json_serializers.describe_conformance_packs_request_to_yojson request)
      ~shape_name:"StarlingDoveService.DescribeConformancePacks" ~service
      ~output_deserializer:Json_deserializers.describe_conformance_packs_response_of_yojson
      ~error_deserializer

  let request context (request : describe_conformance_packs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_conformance_packs_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_conformance_packs_request)
          (output : describe_conformance_packs_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_conformance_packs_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_conformance_packs_response) =
    match output.conformance_pack_details with Some items -> items | None -> []
end

module DescribeConformancePackStatus = struct
  let error_to_string = function
    | `InvalidLimitException _ -> "com.amazonaws.configservice#InvalidLimitException"
    | `InvalidNextTokenException _ -> "com.amazonaws.configservice#InvalidNextTokenException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.configservice#InvalidParameterValueException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidLimitException" ->
          `InvalidLimitException (Json_deserializers.invalid_limit_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_conformance_pack_status_request) -> [])
      ~input_serializer:(fun (request : describe_conformance_pack_status_request) ->
        Json_serializers.describe_conformance_pack_status_request_to_yojson request)
      ~shape_name:"StarlingDoveService.DescribeConformancePackStatus" ~service
      ~output_deserializer:Json_deserializers.describe_conformance_pack_status_response_of_yojson
      ~error_deserializer

  let request context (request : describe_conformance_pack_status_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_conformance_pack_status_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_conformance_pack_status_request)
          (output : describe_conformance_pack_status_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_conformance_pack_status_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_conformance_pack_status_response) =
    match output.conformance_pack_status_details with Some items -> items | None -> []
end

module DescribeDeliveryChannels = struct
  let error_to_string = function
    | `NoSuchDeliveryChannelException _ ->
        "com.amazonaws.configservice#NoSuchDeliveryChannelException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "NoSuchDeliveryChannelException" ->
          `NoSuchDeliveryChannelException
            (Json_deserializers.no_such_delivery_channel_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_delivery_channels_request) -> [])
      ~input_serializer:(fun (request : describe_delivery_channels_request) ->
        Json_serializers.describe_delivery_channels_request_to_yojson request)
      ~shape_name:"StarlingDoveService.DescribeDeliveryChannels" ~service
      ~output_deserializer:Json_deserializers.describe_delivery_channels_response_of_yojson
      ~error_deserializer

  let request context (request : describe_delivery_channels_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_delivery_channels_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeDeliveryChannelStatus = struct
  let error_to_string = function
    | `NoSuchDeliveryChannelException _ ->
        "com.amazonaws.configservice#NoSuchDeliveryChannelException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "NoSuchDeliveryChannelException" ->
          `NoSuchDeliveryChannelException
            (Json_deserializers.no_such_delivery_channel_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_delivery_channel_status_request) -> [])
      ~input_serializer:(fun (request : describe_delivery_channel_status_request) ->
        Json_serializers.describe_delivery_channel_status_request_to_yojson request)
      ~shape_name:"StarlingDoveService.DescribeDeliveryChannelStatus" ~service
      ~output_deserializer:Json_deserializers.describe_delivery_channel_status_response_of_yojson
      ~error_deserializer

  let request context (request : describe_delivery_channel_status_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_delivery_channel_status_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeOrganizationConfigRules = struct
  let error_to_string = function
    | `InvalidLimitException _ -> "com.amazonaws.configservice#InvalidLimitException"
    | `InvalidNextTokenException _ -> "com.amazonaws.configservice#InvalidNextTokenException"
    | `NoSuchOrganizationConfigRuleException _ ->
        "com.amazonaws.configservice#NoSuchOrganizationConfigRuleException"
    | `OrganizationAccessDeniedException _ ->
        "com.amazonaws.configservice#OrganizationAccessDeniedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidLimitException" ->
          `InvalidLimitException (Json_deserializers.invalid_limit_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "NoSuchOrganizationConfigRuleException" ->
          `NoSuchOrganizationConfigRuleException
            (Json_deserializers.no_such_organization_config_rule_exception_of_yojson tree path)
      | _, "OrganizationAccessDeniedException" ->
          `OrganizationAccessDeniedException
            (Json_deserializers.organization_access_denied_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_organization_config_rules_request) -> [])
      ~input_serializer:(fun (request : describe_organization_config_rules_request) ->
        Json_serializers.describe_organization_config_rules_request_to_yojson request)
      ~shape_name:"StarlingDoveService.DescribeOrganizationConfigRules" ~service
      ~output_deserializer:Json_deserializers.describe_organization_config_rules_response_of_yojson
      ~error_deserializer

  let request context (request : describe_organization_config_rules_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_organization_config_rules_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_organization_config_rules_request)
          (output : describe_organization_config_rules_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_organization_config_rules_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_organization_config_rules_response) =
    match output.organization_config_rules with Some items -> items | None -> []
end

module DescribeOrganizationConfigRuleStatuses = struct
  let error_to_string = function
    | `InvalidLimitException _ -> "com.amazonaws.configservice#InvalidLimitException"
    | `InvalidNextTokenException _ -> "com.amazonaws.configservice#InvalidNextTokenException"
    | `NoSuchOrganizationConfigRuleException _ ->
        "com.amazonaws.configservice#NoSuchOrganizationConfigRuleException"
    | `OrganizationAccessDeniedException _ ->
        "com.amazonaws.configservice#OrganizationAccessDeniedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidLimitException" ->
          `InvalidLimitException (Json_deserializers.invalid_limit_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "NoSuchOrganizationConfigRuleException" ->
          `NoSuchOrganizationConfigRuleException
            (Json_deserializers.no_such_organization_config_rule_exception_of_yojson tree path)
      | _, "OrganizationAccessDeniedException" ->
          `OrganizationAccessDeniedException
            (Json_deserializers.organization_access_denied_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_organization_config_rule_statuses_request) -> [])
      ~input_serializer:(fun (request : describe_organization_config_rule_statuses_request) ->
        Json_serializers.describe_organization_config_rule_statuses_request_to_yojson request)
      ~shape_name:"StarlingDoveService.DescribeOrganizationConfigRuleStatuses" ~service
      ~output_deserializer:
        Json_deserializers.describe_organization_config_rule_statuses_response_of_yojson
      ~error_deserializer

  let request context (request : describe_organization_config_rule_statuses_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_organization_config_rule_statuses_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_organization_config_rule_statuses_request)
          (output : describe_organization_config_rule_statuses_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_organization_config_rule_statuses_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_organization_config_rule_statuses_response) =
    match output.organization_config_rule_statuses with Some items -> items | None -> []
end

module DescribeOrganizationConformancePacks = struct
  let error_to_string = function
    | `InvalidLimitException _ -> "com.amazonaws.configservice#InvalidLimitException"
    | `InvalidNextTokenException _ -> "com.amazonaws.configservice#InvalidNextTokenException"
    | `NoSuchOrganizationConformancePackException _ ->
        "com.amazonaws.configservice#NoSuchOrganizationConformancePackException"
    | `OrganizationAccessDeniedException _ ->
        "com.amazonaws.configservice#OrganizationAccessDeniedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidLimitException" ->
          `InvalidLimitException (Json_deserializers.invalid_limit_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "NoSuchOrganizationConformancePackException" ->
          `NoSuchOrganizationConformancePackException
            (Json_deserializers.no_such_organization_conformance_pack_exception_of_yojson tree path)
      | _, "OrganizationAccessDeniedException" ->
          `OrganizationAccessDeniedException
            (Json_deserializers.organization_access_denied_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_organization_conformance_packs_request) -> [])
      ~input_serializer:(fun (request : describe_organization_conformance_packs_request) ->
        Json_serializers.describe_organization_conformance_packs_request_to_yojson request)
      ~shape_name:"StarlingDoveService.DescribeOrganizationConformancePacks" ~service
      ~output_deserializer:
        Json_deserializers.describe_organization_conformance_packs_response_of_yojson
      ~error_deserializer

  let request context (request : describe_organization_conformance_packs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_organization_conformance_packs_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_organization_conformance_packs_request)
          (output : describe_organization_conformance_packs_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_organization_conformance_packs_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_organization_conformance_packs_response) =
    match output.organization_conformance_packs with Some items -> items | None -> []
end

module DescribeOrganizationConformancePackStatuses = struct
  let error_to_string = function
    | `InvalidLimitException _ -> "com.amazonaws.configservice#InvalidLimitException"
    | `InvalidNextTokenException _ -> "com.amazonaws.configservice#InvalidNextTokenException"
    | `NoSuchOrganizationConformancePackException _ ->
        "com.amazonaws.configservice#NoSuchOrganizationConformancePackException"
    | `OrganizationAccessDeniedException _ ->
        "com.amazonaws.configservice#OrganizationAccessDeniedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidLimitException" ->
          `InvalidLimitException (Json_deserializers.invalid_limit_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "NoSuchOrganizationConformancePackException" ->
          `NoSuchOrganizationConformancePackException
            (Json_deserializers.no_such_organization_conformance_pack_exception_of_yojson tree path)
      | _, "OrganizationAccessDeniedException" ->
          `OrganizationAccessDeniedException
            (Json_deserializers.organization_access_denied_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_organization_conformance_pack_statuses_request) -> [])
      ~input_serializer:(fun (request : describe_organization_conformance_pack_statuses_request) ->
        Json_serializers.describe_organization_conformance_pack_statuses_request_to_yojson request)
      ~shape_name:"StarlingDoveService.DescribeOrganizationConformancePackStatuses" ~service
      ~output_deserializer:
        Json_deserializers.describe_organization_conformance_pack_statuses_response_of_yojson
      ~error_deserializer

  let request context (request : describe_organization_conformance_pack_statuses_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : describe_organization_conformance_pack_statuses_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_organization_conformance_pack_statuses_request)
          (output : describe_organization_conformance_pack_statuses_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_organization_conformance_pack_statuses_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_organization_conformance_pack_statuses_response) =
    match output.organization_conformance_pack_statuses with Some items -> items | None -> []
end

module DescribePendingAggregationRequests = struct
  let error_to_string = function
    | `InvalidLimitException _ -> "com.amazonaws.configservice#InvalidLimitException"
    | `InvalidNextTokenException _ -> "com.amazonaws.configservice#InvalidNextTokenException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.configservice#InvalidParameterValueException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidLimitException" ->
          `InvalidLimitException (Json_deserializers.invalid_limit_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_pending_aggregation_requests_request) -> [])
      ~input_serializer:(fun (request : describe_pending_aggregation_requests_request) ->
        Json_serializers.describe_pending_aggregation_requests_request_to_yojson request)
      ~shape_name:"StarlingDoveService.DescribePendingAggregationRequests" ~service
      ~output_deserializer:
        Json_deserializers.describe_pending_aggregation_requests_response_of_yojson
      ~error_deserializer

  let request context (request : describe_pending_aggregation_requests_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_pending_aggregation_requests_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_pending_aggregation_requests_request)
          (output : describe_pending_aggregation_requests_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_pending_aggregation_requests_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_pending_aggregation_requests_response) =
    match output.pending_aggregation_requests with Some items -> items | None -> []
end

module DescribeRemediationConfigurations = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_remediation_configurations_request) -> [])
      ~input_serializer:(fun (request : describe_remediation_configurations_request) ->
        Json_serializers.describe_remediation_configurations_request_to_yojson request)
      ~shape_name:"StarlingDoveService.DescribeRemediationConfigurations" ~service
      ~output_deserializer:Json_deserializers.describe_remediation_configurations_response_of_yojson
      ~error_deserializer

  let request context (request : describe_remediation_configurations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_remediation_configurations_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeRemediationExceptions = struct
  let error_to_string = function
    | `InvalidNextTokenException _ -> "com.amazonaws.configservice#InvalidNextTokenException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.configservice#InvalidParameterValueException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_remediation_exceptions_request) -> [])
      ~input_serializer:(fun (request : describe_remediation_exceptions_request) ->
        Json_serializers.describe_remediation_exceptions_request_to_yojson request)
      ~shape_name:"StarlingDoveService.DescribeRemediationExceptions" ~service
      ~output_deserializer:Json_deserializers.describe_remediation_exceptions_response_of_yojson
      ~error_deserializer

  let request context (request : describe_remediation_exceptions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_remediation_exceptions_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_remediation_exceptions_request)
          (output : describe_remediation_exceptions_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_remediation_exceptions_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module DescribeRemediationExecutionStatus = struct
  let error_to_string = function
    | `InvalidNextTokenException _ -> "com.amazonaws.configservice#InvalidNextTokenException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.configservice#InvalidParameterValueException"
    | `NoSuchRemediationConfigurationException _ ->
        "com.amazonaws.configservice#NoSuchRemediationConfigurationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "NoSuchRemediationConfigurationException" ->
          `NoSuchRemediationConfigurationException
            (Json_deserializers.no_such_remediation_configuration_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_remediation_execution_status_request) -> [])
      ~input_serializer:(fun (request : describe_remediation_execution_status_request) ->
        Json_serializers.describe_remediation_execution_status_request_to_yojson request)
      ~shape_name:"StarlingDoveService.DescribeRemediationExecutionStatus" ~service
      ~output_deserializer:
        Json_deserializers.describe_remediation_execution_status_response_of_yojson
      ~error_deserializer

  let request context (request : describe_remediation_execution_status_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_remediation_execution_status_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_remediation_execution_status_request)
          (output : describe_remediation_execution_status_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_remediation_execution_status_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_remediation_execution_status_response) =
    match output.remediation_execution_statuses with Some items -> items | None -> []
end

module DescribeRetentionConfigurations = struct
  let error_to_string = function
    | `InvalidNextTokenException _ -> "com.amazonaws.configservice#InvalidNextTokenException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.configservice#InvalidParameterValueException"
    | `NoSuchRetentionConfigurationException _ ->
        "com.amazonaws.configservice#NoSuchRetentionConfigurationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "NoSuchRetentionConfigurationException" ->
          `NoSuchRetentionConfigurationException
            (Json_deserializers.no_such_retention_configuration_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_retention_configurations_request) -> [])
      ~input_serializer:(fun (request : describe_retention_configurations_request) ->
        Json_serializers.describe_retention_configurations_request_to_yojson request)
      ~shape_name:"StarlingDoveService.DescribeRetentionConfigurations" ~service
      ~output_deserializer:Json_deserializers.describe_retention_configurations_response_of_yojson
      ~error_deserializer

  let request context (request : describe_retention_configurations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_retention_configurations_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_retention_configurations_request)
          (output : describe_retention_configurations_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_retention_configurations_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_retention_configurations_response) =
    match output.retention_configurations with Some items -> items | None -> []
end

module DisassociateResourceTypes = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.configservice#ConflictException"
    | `NoSuchConfigurationRecorderException _ ->
        "com.amazonaws.configservice#NoSuchConfigurationRecorderException"
    | `ValidationException _ -> "com.amazonaws.configservice#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "NoSuchConfigurationRecorderException" ->
          `NoSuchConfigurationRecorderException
            (Json_deserializers.no_such_configuration_recorder_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : disassociate_resource_types_request) -> [])
      ~input_serializer:(fun (request : disassociate_resource_types_request) ->
        Json_serializers.disassociate_resource_types_request_to_yojson request)
      ~shape_name:"StarlingDoveService.DisassociateResourceTypes" ~service
      ~output_deserializer:Json_deserializers.disassociate_resource_types_response_of_yojson
      ~error_deserializer

  let request context (request : disassociate_resource_types_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disassociate_resource_types_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetAggregateComplianceDetailsByConfigRule = struct
  let error_to_string = function
    | `InvalidLimitException _ -> "com.amazonaws.configservice#InvalidLimitException"
    | `InvalidNextTokenException _ -> "com.amazonaws.configservice#InvalidNextTokenException"
    | `NoSuchConfigurationAggregatorException _ ->
        "com.amazonaws.configservice#NoSuchConfigurationAggregatorException"
    | `ValidationException _ -> "com.amazonaws.configservice#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidLimitException" ->
          `InvalidLimitException (Json_deserializers.invalid_limit_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "NoSuchConfigurationAggregatorException" ->
          `NoSuchConfigurationAggregatorException
            (Json_deserializers.no_such_configuration_aggregator_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_aggregate_compliance_details_by_config_rule_request) -> [])
      ~input_serializer:(fun (request : get_aggregate_compliance_details_by_config_rule_request) ->
        Json_serializers.get_aggregate_compliance_details_by_config_rule_request_to_yojson request)
      ~shape_name:"StarlingDoveService.GetAggregateComplianceDetailsByConfigRule" ~service
      ~output_deserializer:
        Json_deserializers.get_aggregate_compliance_details_by_config_rule_response_of_yojson
      ~error_deserializer

  let request context (request : get_aggregate_compliance_details_by_config_rule_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : get_aggregate_compliance_details_by_config_rule_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_aggregate_compliance_details_by_config_rule_request)
          (output : get_aggregate_compliance_details_by_config_rule_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_aggregate_compliance_details_by_config_rule_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : get_aggregate_compliance_details_by_config_rule_response) =
    match output.aggregate_evaluation_results with Some items -> items | None -> []
end

module GetAggregateConfigRuleComplianceSummary = struct
  let error_to_string = function
    | `InvalidLimitException _ -> "com.amazonaws.configservice#InvalidLimitException"
    | `InvalidNextTokenException _ -> "com.amazonaws.configservice#InvalidNextTokenException"
    | `NoSuchConfigurationAggregatorException _ ->
        "com.amazonaws.configservice#NoSuchConfigurationAggregatorException"
    | `ValidationException _ -> "com.amazonaws.configservice#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidLimitException" ->
          `InvalidLimitException (Json_deserializers.invalid_limit_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "NoSuchConfigurationAggregatorException" ->
          `NoSuchConfigurationAggregatorException
            (Json_deserializers.no_such_configuration_aggregator_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_aggregate_config_rule_compliance_summary_request) -> [])
      ~input_serializer:(fun (request : get_aggregate_config_rule_compliance_summary_request) ->
        Json_serializers.get_aggregate_config_rule_compliance_summary_request_to_yojson request)
      ~shape_name:"StarlingDoveService.GetAggregateConfigRuleComplianceSummary" ~service
      ~output_deserializer:
        Json_deserializers.get_aggregate_config_rule_compliance_summary_response_of_yojson
      ~error_deserializer

  let request context (request : get_aggregate_config_rule_compliance_summary_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_aggregate_config_rule_compliance_summary_request)
      =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_aggregate_config_rule_compliance_summary_request)
          (output : get_aggregate_config_rule_compliance_summary_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_aggregate_config_rule_compliance_summary_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module GetAggregateConformancePackComplianceSummary = struct
  let error_to_string = function
    | `InvalidLimitException _ -> "com.amazonaws.configservice#InvalidLimitException"
    | `InvalidNextTokenException _ -> "com.amazonaws.configservice#InvalidNextTokenException"
    | `NoSuchConfigurationAggregatorException _ ->
        "com.amazonaws.configservice#NoSuchConfigurationAggregatorException"
    | `ValidationException _ -> "com.amazonaws.configservice#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidLimitException" ->
          `InvalidLimitException (Json_deserializers.invalid_limit_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "NoSuchConfigurationAggregatorException" ->
          `NoSuchConfigurationAggregatorException
            (Json_deserializers.no_such_configuration_aggregator_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_aggregate_conformance_pack_compliance_summary_request) -> [])
      ~input_serializer:(fun
          (request : get_aggregate_conformance_pack_compliance_summary_request) ->
        Json_serializers.get_aggregate_conformance_pack_compliance_summary_request_to_yojson request)
      ~shape_name:"StarlingDoveService.GetAggregateConformancePackComplianceSummary" ~service
      ~output_deserializer:
        Json_deserializers.get_aggregate_conformance_pack_compliance_summary_response_of_yojson
      ~error_deserializer

  let request context (request : get_aggregate_conformance_pack_compliance_summary_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : get_aggregate_conformance_pack_compliance_summary_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_aggregate_conformance_pack_compliance_summary_request)
          (output : get_aggregate_conformance_pack_compliance_summary_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_aggregate_conformance_pack_compliance_summary_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module GetAggregateDiscoveredResourceCounts = struct
  let error_to_string = function
    | `InvalidLimitException _ -> "com.amazonaws.configservice#InvalidLimitException"
    | `InvalidNextTokenException _ -> "com.amazonaws.configservice#InvalidNextTokenException"
    | `NoSuchConfigurationAggregatorException _ ->
        "com.amazonaws.configservice#NoSuchConfigurationAggregatorException"
    | `ValidationException _ -> "com.amazonaws.configservice#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidLimitException" ->
          `InvalidLimitException (Json_deserializers.invalid_limit_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "NoSuchConfigurationAggregatorException" ->
          `NoSuchConfigurationAggregatorException
            (Json_deserializers.no_such_configuration_aggregator_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_aggregate_discovered_resource_counts_request) -> [])
      ~input_serializer:(fun (request : get_aggregate_discovered_resource_counts_request) ->
        Json_serializers.get_aggregate_discovered_resource_counts_request_to_yojson request)
      ~shape_name:"StarlingDoveService.GetAggregateDiscoveredResourceCounts" ~service
      ~output_deserializer:
        Json_deserializers.get_aggregate_discovered_resource_counts_response_of_yojson
      ~error_deserializer

  let request context (request : get_aggregate_discovered_resource_counts_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_aggregate_discovered_resource_counts_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_aggregate_discovered_resource_counts_request)
          (output : get_aggregate_discovered_resource_counts_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_aggregate_discovered_resource_counts_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module GetAggregateResourceConfig = struct
  let error_to_string = function
    | `NoSuchConfigurationAggregatorException _ ->
        "com.amazonaws.configservice#NoSuchConfigurationAggregatorException"
    | `OversizedConfigurationItemException _ ->
        "com.amazonaws.configservice#OversizedConfigurationItemException"
    | `ResourceNotDiscoveredException _ ->
        "com.amazonaws.configservice#ResourceNotDiscoveredException"
    | `ValidationException _ -> "com.amazonaws.configservice#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "NoSuchConfigurationAggregatorException" ->
          `NoSuchConfigurationAggregatorException
            (Json_deserializers.no_such_configuration_aggregator_exception_of_yojson tree path)
      | _, "OversizedConfigurationItemException" ->
          `OversizedConfigurationItemException
            (Json_deserializers.oversized_configuration_item_exception_of_yojson tree path)
      | _, "ResourceNotDiscoveredException" ->
          `ResourceNotDiscoveredException
            (Json_deserializers.resource_not_discovered_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_aggregate_resource_config_request) -> [])
      ~input_serializer:(fun (request : get_aggregate_resource_config_request) ->
        Json_serializers.get_aggregate_resource_config_request_to_yojson request)
      ~shape_name:"StarlingDoveService.GetAggregateResourceConfig" ~service
      ~output_deserializer:Json_deserializers.get_aggregate_resource_config_response_of_yojson
      ~error_deserializer

  let request context (request : get_aggregate_resource_config_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_aggregate_resource_config_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetComplianceDetailsByConfigRule = struct
  let error_to_string = function
    | `InvalidNextTokenException _ -> "com.amazonaws.configservice#InvalidNextTokenException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.configservice#InvalidParameterValueException"
    | `NoSuchConfigRuleException _ -> "com.amazonaws.configservice#NoSuchConfigRuleException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "NoSuchConfigRuleException" ->
          `NoSuchConfigRuleException
            (Json_deserializers.no_such_config_rule_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_compliance_details_by_config_rule_request) -> [])
      ~input_serializer:(fun (request : get_compliance_details_by_config_rule_request) ->
        Json_serializers.get_compliance_details_by_config_rule_request_to_yojson request)
      ~shape_name:"StarlingDoveService.GetComplianceDetailsByConfigRule" ~service
      ~output_deserializer:
        Json_deserializers.get_compliance_details_by_config_rule_response_of_yojson
      ~error_deserializer

  let request context (request : get_compliance_details_by_config_rule_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_compliance_details_by_config_rule_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_compliance_details_by_config_rule_request)
          (output : get_compliance_details_by_config_rule_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_compliance_details_by_config_rule_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : get_compliance_details_by_config_rule_response) =
    match output.evaluation_results with Some items -> items | None -> []
end

module GetComplianceDetailsByResource = struct
  let error_to_string = function
    | `InvalidParameterValueException _ ->
        "com.amazonaws.configservice#InvalidParameterValueException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_compliance_details_by_resource_request) -> [])
      ~input_serializer:(fun (request : get_compliance_details_by_resource_request) ->
        Json_serializers.get_compliance_details_by_resource_request_to_yojson request)
      ~shape_name:"StarlingDoveService.GetComplianceDetailsByResource" ~service
      ~output_deserializer:Json_deserializers.get_compliance_details_by_resource_response_of_yojson
      ~error_deserializer

  let request context (request : get_compliance_details_by_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_compliance_details_by_resource_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_compliance_details_by_resource_request)
          (output : get_compliance_details_by_resource_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_compliance_details_by_resource_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : get_compliance_details_by_resource_response) =
    match output.evaluation_results with Some items -> items | None -> []
end

module GetComplianceSummaryByConfigRule = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : Smaws_Lib.Smithy_api.Types.unit_) -> [])
      ~input_serializer:(fun (request : Smaws_Lib.Smithy_api.Types.unit_) ->
        Smaws_Lib.Smithy_api.Json_serializers.unit__to_yojson request)
      ~shape_name:"StarlingDoveService.GetComplianceSummaryByConfigRule" ~service
      ~output_deserializer:
        Json_deserializers.get_compliance_summary_by_config_rule_response_of_yojson
      ~error_deserializer

  let request context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.call context operation request
end

module GetComplianceSummaryByResourceType = struct
  let error_to_string = function
    | `InvalidParameterValueException _ ->
        "com.amazonaws.configservice#InvalidParameterValueException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_compliance_summary_by_resource_type_request) -> [])
      ~input_serializer:(fun (request : get_compliance_summary_by_resource_type_request) ->
        Json_serializers.get_compliance_summary_by_resource_type_request_to_yojson request)
      ~shape_name:"StarlingDoveService.GetComplianceSummaryByResourceType" ~service
      ~output_deserializer:
        Json_deserializers.get_compliance_summary_by_resource_type_response_of_yojson
      ~error_deserializer

  let request context (request : get_compliance_summary_by_resource_type_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_compliance_summary_by_resource_type_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetConformancePackComplianceDetails = struct
  let error_to_string = function
    | `InvalidLimitException _ -> "com.amazonaws.configservice#InvalidLimitException"
    | `InvalidNextTokenException _ -> "com.amazonaws.configservice#InvalidNextTokenException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.configservice#InvalidParameterValueException"
    | `NoSuchConfigRuleInConformancePackException _ ->
        "com.amazonaws.configservice#NoSuchConfigRuleInConformancePackException"
    | `NoSuchConformancePackException _ ->
        "com.amazonaws.configservice#NoSuchConformancePackException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidLimitException" ->
          `InvalidLimitException (Json_deserializers.invalid_limit_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "NoSuchConfigRuleInConformancePackException" ->
          `NoSuchConfigRuleInConformancePackException
            (Json_deserializers.no_such_config_rule_in_conformance_pack_exception_of_yojson tree
               path)
      | _, "NoSuchConformancePackException" ->
          `NoSuchConformancePackException
            (Json_deserializers.no_such_conformance_pack_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_conformance_pack_compliance_details_request) -> [])
      ~input_serializer:(fun (request : get_conformance_pack_compliance_details_request) ->
        Json_serializers.get_conformance_pack_compliance_details_request_to_yojson request)
      ~shape_name:"StarlingDoveService.GetConformancePackComplianceDetails" ~service
      ~output_deserializer:
        Json_deserializers.get_conformance_pack_compliance_details_response_of_yojson
      ~error_deserializer

  let request context (request : get_conformance_pack_compliance_details_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_conformance_pack_compliance_details_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_conformance_pack_compliance_details_request)
          (output : get_conformance_pack_compliance_details_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_conformance_pack_compliance_details_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module GetConformancePackComplianceSummary = struct
  let error_to_string = function
    | `InvalidLimitException _ -> "com.amazonaws.configservice#InvalidLimitException"
    | `InvalidNextTokenException _ -> "com.amazonaws.configservice#InvalidNextTokenException"
    | `NoSuchConformancePackException _ ->
        "com.amazonaws.configservice#NoSuchConformancePackException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidLimitException" ->
          `InvalidLimitException (Json_deserializers.invalid_limit_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "NoSuchConformancePackException" ->
          `NoSuchConformancePackException
            (Json_deserializers.no_such_conformance_pack_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_conformance_pack_compliance_summary_request) -> [])
      ~input_serializer:(fun (request : get_conformance_pack_compliance_summary_request) ->
        Json_serializers.get_conformance_pack_compliance_summary_request_to_yojson request)
      ~shape_name:"StarlingDoveService.GetConformancePackComplianceSummary" ~service
      ~output_deserializer:
        Json_deserializers.get_conformance_pack_compliance_summary_response_of_yojson
      ~error_deserializer

  let request context (request : get_conformance_pack_compliance_summary_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_conformance_pack_compliance_summary_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_conformance_pack_compliance_summary_request)
          (output : get_conformance_pack_compliance_summary_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_conformance_pack_compliance_summary_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : get_conformance_pack_compliance_summary_response) =
    match output.conformance_pack_compliance_summary_list with Some items -> items | None -> []
end

module GetCustomRulePolicy = struct
  let error_to_string = function
    | `NoSuchConfigRuleException _ -> "com.amazonaws.configservice#NoSuchConfigRuleException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "NoSuchConfigRuleException" ->
          `NoSuchConfigRuleException
            (Json_deserializers.no_such_config_rule_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_custom_rule_policy_request) -> [])
      ~input_serializer:(fun (request : get_custom_rule_policy_request) ->
        Json_serializers.get_custom_rule_policy_request_to_yojson request)
      ~shape_name:"StarlingDoveService.GetCustomRulePolicy" ~service
      ~output_deserializer:Json_deserializers.get_custom_rule_policy_response_of_yojson
      ~error_deserializer

  let request context (request : get_custom_rule_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_custom_rule_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetDiscoveredResourceCounts = struct
  let error_to_string = function
    | `InvalidLimitException _ -> "com.amazonaws.configservice#InvalidLimitException"
    | `InvalidNextTokenException _ -> "com.amazonaws.configservice#InvalidNextTokenException"
    | `ValidationException _ -> "com.amazonaws.configservice#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidLimitException" ->
          `InvalidLimitException (Json_deserializers.invalid_limit_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_discovered_resource_counts_request) -> [])
      ~input_serializer:(fun (request : get_discovered_resource_counts_request) ->
        Json_serializers.get_discovered_resource_counts_request_to_yojson request)
      ~shape_name:"StarlingDoveService.GetDiscoveredResourceCounts" ~service
      ~output_deserializer:Json_deserializers.get_discovered_resource_counts_response_of_yojson
      ~error_deserializer

  let request context (request : get_discovered_resource_counts_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_discovered_resource_counts_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_discovered_resource_counts_request)
          (output : get_discovered_resource_counts_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_discovered_resource_counts_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module GetOrganizationConfigRuleDetailedStatus = struct
  let error_to_string = function
    | `InvalidLimitException _ -> "com.amazonaws.configservice#InvalidLimitException"
    | `InvalidNextTokenException _ -> "com.amazonaws.configservice#InvalidNextTokenException"
    | `NoSuchOrganizationConfigRuleException _ ->
        "com.amazonaws.configservice#NoSuchOrganizationConfigRuleException"
    | `OrganizationAccessDeniedException _ ->
        "com.amazonaws.configservice#OrganizationAccessDeniedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidLimitException" ->
          `InvalidLimitException (Json_deserializers.invalid_limit_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "NoSuchOrganizationConfigRuleException" ->
          `NoSuchOrganizationConfigRuleException
            (Json_deserializers.no_such_organization_config_rule_exception_of_yojson tree path)
      | _, "OrganizationAccessDeniedException" ->
          `OrganizationAccessDeniedException
            (Json_deserializers.organization_access_denied_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_organization_config_rule_detailed_status_request) -> [])
      ~input_serializer:(fun (request : get_organization_config_rule_detailed_status_request) ->
        Json_serializers.get_organization_config_rule_detailed_status_request_to_yojson request)
      ~shape_name:"StarlingDoveService.GetOrganizationConfigRuleDetailedStatus" ~service
      ~output_deserializer:
        Json_deserializers.get_organization_config_rule_detailed_status_response_of_yojson
      ~error_deserializer

  let request context (request : get_organization_config_rule_detailed_status_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_organization_config_rule_detailed_status_request)
      =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_organization_config_rule_detailed_status_request)
          (output : get_organization_config_rule_detailed_status_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_organization_config_rule_detailed_status_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : get_organization_config_rule_detailed_status_response) =
    match output.organization_config_rule_detailed_status with Some items -> items | None -> []
end

module GetOrganizationConformancePackDetailedStatus = struct
  let error_to_string = function
    | `InvalidLimitException _ -> "com.amazonaws.configservice#InvalidLimitException"
    | `InvalidNextTokenException _ -> "com.amazonaws.configservice#InvalidNextTokenException"
    | `NoSuchOrganizationConformancePackException _ ->
        "com.amazonaws.configservice#NoSuchOrganizationConformancePackException"
    | `OrganizationAccessDeniedException _ ->
        "com.amazonaws.configservice#OrganizationAccessDeniedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidLimitException" ->
          `InvalidLimitException (Json_deserializers.invalid_limit_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "NoSuchOrganizationConformancePackException" ->
          `NoSuchOrganizationConformancePackException
            (Json_deserializers.no_such_organization_conformance_pack_exception_of_yojson tree path)
      | _, "OrganizationAccessDeniedException" ->
          `OrganizationAccessDeniedException
            (Json_deserializers.organization_access_denied_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_organization_conformance_pack_detailed_status_request) -> [])
      ~input_serializer:(fun
          (request : get_organization_conformance_pack_detailed_status_request) ->
        Json_serializers.get_organization_conformance_pack_detailed_status_request_to_yojson request)
      ~shape_name:"StarlingDoveService.GetOrganizationConformancePackDetailedStatus" ~service
      ~output_deserializer:
        Json_deserializers.get_organization_conformance_pack_detailed_status_response_of_yojson
      ~error_deserializer

  let request context (request : get_organization_conformance_pack_detailed_status_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : get_organization_conformance_pack_detailed_status_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_organization_conformance_pack_detailed_status_request)
          (output : get_organization_conformance_pack_detailed_status_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_organization_conformance_pack_detailed_status_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : get_organization_conformance_pack_detailed_status_response) =
    match output.organization_conformance_pack_detailed_statuses with
    | Some items -> items
    | None -> []
end

module GetOrganizationCustomRulePolicy = struct
  let error_to_string = function
    | `NoSuchOrganizationConfigRuleException _ ->
        "com.amazonaws.configservice#NoSuchOrganizationConfigRuleException"
    | `OrganizationAccessDeniedException _ ->
        "com.amazonaws.configservice#OrganizationAccessDeniedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "NoSuchOrganizationConfigRuleException" ->
          `NoSuchOrganizationConfigRuleException
            (Json_deserializers.no_such_organization_config_rule_exception_of_yojson tree path)
      | _, "OrganizationAccessDeniedException" ->
          `OrganizationAccessDeniedException
            (Json_deserializers.organization_access_denied_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_organization_custom_rule_policy_request) -> [])
      ~input_serializer:(fun (request : get_organization_custom_rule_policy_request) ->
        Json_serializers.get_organization_custom_rule_policy_request_to_yojson request)
      ~shape_name:"StarlingDoveService.GetOrganizationCustomRulePolicy" ~service
      ~output_deserializer:Json_deserializers.get_organization_custom_rule_policy_response_of_yojson
      ~error_deserializer

  let request context (request : get_organization_custom_rule_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_organization_custom_rule_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetResourceConfigHistory = struct
  let error_to_string = function
    | `InvalidLimitException _ -> "com.amazonaws.configservice#InvalidLimitException"
    | `InvalidNextTokenException _ -> "com.amazonaws.configservice#InvalidNextTokenException"
    | `InvalidTimeRangeException _ -> "com.amazonaws.configservice#InvalidTimeRangeException"
    | `NoAvailableConfigurationRecorderException _ ->
        "com.amazonaws.configservice#NoAvailableConfigurationRecorderException"
    | `ResourceNotDiscoveredException _ ->
        "com.amazonaws.configservice#ResourceNotDiscoveredException"
    | `ValidationException _ -> "com.amazonaws.configservice#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidLimitException" ->
          `InvalidLimitException (Json_deserializers.invalid_limit_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "InvalidTimeRangeException" ->
          `InvalidTimeRangeException
            (Json_deserializers.invalid_time_range_exception_of_yojson tree path)
      | _, "NoAvailableConfigurationRecorderException" ->
          `NoAvailableConfigurationRecorderException
            (Json_deserializers.no_available_configuration_recorder_exception_of_yojson tree path)
      | _, "ResourceNotDiscoveredException" ->
          `ResourceNotDiscoveredException
            (Json_deserializers.resource_not_discovered_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_resource_config_history_request) -> [])
      ~input_serializer:(fun (request : get_resource_config_history_request) ->
        Json_serializers.get_resource_config_history_request_to_yojson request)
      ~shape_name:"StarlingDoveService.GetResourceConfigHistory" ~service
      ~output_deserializer:Json_deserializers.get_resource_config_history_response_of_yojson
      ~error_deserializer

  let request context (request : get_resource_config_history_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_resource_config_history_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_resource_config_history_request)
          (output : get_resource_config_history_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_resource_config_history_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : get_resource_config_history_response) =
    match output.configuration_items with Some items -> items | None -> []
end

module GetResourceEvaluationSummary = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.configservice#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_resource_evaluation_summary_request) -> [])
      ~input_serializer:(fun (request : get_resource_evaluation_summary_request) ->
        Json_serializers.get_resource_evaluation_summary_request_to_yojson request)
      ~shape_name:"StarlingDoveService.GetResourceEvaluationSummary" ~service
      ~output_deserializer:Json_deserializers.get_resource_evaluation_summary_response_of_yojson
      ~error_deserializer

  let request context (request : get_resource_evaluation_summary_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_resource_evaluation_summary_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetStoredQuery = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.configservice#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.configservice#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_stored_query_request) -> [])
      ~input_serializer:(fun (request : get_stored_query_request) ->
        Json_serializers.get_stored_query_request_to_yojson request)
      ~shape_name:"StarlingDoveService.GetStoredQuery" ~service
      ~output_deserializer:Json_deserializers.get_stored_query_response_of_yojson
      ~error_deserializer

  let request context (request : get_stored_query_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_stored_query_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListAggregateDiscoveredResources = struct
  let error_to_string = function
    | `InvalidLimitException _ -> "com.amazonaws.configservice#InvalidLimitException"
    | `InvalidNextTokenException _ -> "com.amazonaws.configservice#InvalidNextTokenException"
    | `NoSuchConfigurationAggregatorException _ ->
        "com.amazonaws.configservice#NoSuchConfigurationAggregatorException"
    | `ValidationException _ -> "com.amazonaws.configservice#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidLimitException" ->
          `InvalidLimitException (Json_deserializers.invalid_limit_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "NoSuchConfigurationAggregatorException" ->
          `NoSuchConfigurationAggregatorException
            (Json_deserializers.no_such_configuration_aggregator_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_aggregate_discovered_resources_request) -> [])
      ~input_serializer:(fun (request : list_aggregate_discovered_resources_request) ->
        Json_serializers.list_aggregate_discovered_resources_request_to_yojson request)
      ~shape_name:"StarlingDoveService.ListAggregateDiscoveredResources" ~service
      ~output_deserializer:Json_deserializers.list_aggregate_discovered_resources_response_of_yojson
      ~error_deserializer

  let request context (request : list_aggregate_discovered_resources_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_aggregate_discovered_resources_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_aggregate_discovered_resources_request)
          (output : list_aggregate_discovered_resources_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_aggregate_discovered_resources_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_aggregate_discovered_resources_response) =
    match output.resource_identifiers with Some items -> items | None -> []
end

module ListConfigurationRecorders = struct
  let error_to_string = function
    | `ValidationException _ -> "com.amazonaws.configservice#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_configuration_recorders_request) -> [])
      ~input_serializer:(fun (request : list_configuration_recorders_request) ->
        Json_serializers.list_configuration_recorders_request_to_yojson request)
      ~shape_name:"StarlingDoveService.ListConfigurationRecorders" ~service
      ~output_deserializer:Json_deserializers.list_configuration_recorders_response_of_yojson
      ~error_deserializer

  let request context (request : list_configuration_recorders_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_configuration_recorders_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_configuration_recorders_request)
          (output : list_configuration_recorders_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_configuration_recorders_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_configuration_recorders_response) =
    match Some output.configuration_recorder_summaries with Some items -> items | None -> []
end

module ListConformancePackComplianceScores = struct
  let error_to_string = function
    | `InvalidLimitException _ -> "com.amazonaws.configservice#InvalidLimitException"
    | `InvalidNextTokenException _ -> "com.amazonaws.configservice#InvalidNextTokenException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.configservice#InvalidParameterValueException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidLimitException" ->
          `InvalidLimitException (Json_deserializers.invalid_limit_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_conformance_pack_compliance_scores_request) -> [])
      ~input_serializer:(fun (request : list_conformance_pack_compliance_scores_request) ->
        Json_serializers.list_conformance_pack_compliance_scores_request_to_yojson request)
      ~shape_name:"StarlingDoveService.ListConformancePackComplianceScores" ~service
      ~output_deserializer:
        Json_deserializers.list_conformance_pack_compliance_scores_response_of_yojson
      ~error_deserializer

  let request context (request : list_conformance_pack_compliance_scores_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_conformance_pack_compliance_scores_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_conformance_pack_compliance_scores_request)
          (output : list_conformance_pack_compliance_scores_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_conformance_pack_compliance_scores_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListDiscoveredResources = struct
  let error_to_string = function
    | `InvalidLimitException _ -> "com.amazonaws.configservice#InvalidLimitException"
    | `InvalidNextTokenException _ -> "com.amazonaws.configservice#InvalidNextTokenException"
    | `NoAvailableConfigurationRecorderException _ ->
        "com.amazonaws.configservice#NoAvailableConfigurationRecorderException"
    | `ValidationException _ -> "com.amazonaws.configservice#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidLimitException" ->
          `InvalidLimitException (Json_deserializers.invalid_limit_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "NoAvailableConfigurationRecorderException" ->
          `NoAvailableConfigurationRecorderException
            (Json_deserializers.no_available_configuration_recorder_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_discovered_resources_request) -> [])
      ~input_serializer:(fun (request : list_discovered_resources_request) ->
        Json_serializers.list_discovered_resources_request_to_yojson request)
      ~shape_name:"StarlingDoveService.ListDiscoveredResources" ~service
      ~output_deserializer:Json_deserializers.list_discovered_resources_response_of_yojson
      ~error_deserializer

  let request context (request : list_discovered_resources_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_discovered_resources_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_discovered_resources_request)
          (output : list_discovered_resources_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_discovered_resources_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_discovered_resources_response) =
    match output.resource_identifiers with Some items -> items | None -> []
end

module ListResourceEvaluations = struct
  let error_to_string = function
    | `InvalidNextTokenException _ -> "com.amazonaws.configservice#InvalidNextTokenException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.configservice#InvalidParameterValueException"
    | `InvalidTimeRangeException _ -> "com.amazonaws.configservice#InvalidTimeRangeException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "InvalidTimeRangeException" ->
          `InvalidTimeRangeException
            (Json_deserializers.invalid_time_range_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_resource_evaluations_request) -> [])
      ~input_serializer:(fun (request : list_resource_evaluations_request) ->
        Json_serializers.list_resource_evaluations_request_to_yojson request)
      ~shape_name:"StarlingDoveService.ListResourceEvaluations" ~service
      ~output_deserializer:Json_deserializers.list_resource_evaluations_response_of_yojson
      ~error_deserializer

  let request context (request : list_resource_evaluations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_resource_evaluations_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_resource_evaluations_request)
          (output : list_resource_evaluations_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_resource_evaluations_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_resource_evaluations_response) =
    match output.resource_evaluations with Some items -> items | None -> []
end

module ListStoredQueries = struct
  let error_to_string = function
    | `InvalidNextTokenException _ -> "com.amazonaws.configservice#InvalidNextTokenException"
    | `ValidationException _ -> "com.amazonaws.configservice#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_stored_queries_request) -> [])
      ~input_serializer:(fun (request : list_stored_queries_request) ->
        Json_serializers.list_stored_queries_request_to_yojson request)
      ~shape_name:"StarlingDoveService.ListStoredQueries" ~service
      ~output_deserializer:Json_deserializers.list_stored_queries_response_of_yojson
      ~error_deserializer

  let request context (request : list_stored_queries_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_stored_queries_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_stored_queries_request) (output : list_stored_queries_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_stored_queries_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListTagsForResource = struct
  let error_to_string = function
    | `InvalidLimitException _ -> "com.amazonaws.configservice#InvalidLimitException"
    | `InvalidNextTokenException _ -> "com.amazonaws.configservice#InvalidNextTokenException"
    | `ResourceNotFoundException _ -> "com.amazonaws.configservice#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.configservice#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidLimitException" ->
          `InvalidLimitException (Json_deserializers.invalid_limit_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_tags_for_resource_request) -> [])
      ~input_serializer:(fun (request : list_tags_for_resource_request) ->
        Json_serializers.list_tags_for_resource_request_to_yojson request)
      ~shape_name:"StarlingDoveService.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_response_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_tags_for_resource_request) (output : list_tags_for_resource_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_tags_for_resource_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_tags_for_resource_response) =
    match output.tags with Some items -> items | None -> []
end

module PutAggregationAuthorization = struct
  let error_to_string = function
    | `InvalidParameterValueException _ ->
        "com.amazonaws.configservice#InvalidParameterValueException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_aggregation_authorization_request) -> [])
      ~input_serializer:(fun (request : put_aggregation_authorization_request) ->
        Json_serializers.put_aggregation_authorization_request_to_yojson request)
      ~shape_name:"StarlingDoveService.PutAggregationAuthorization" ~service
      ~output_deserializer:Json_deserializers.put_aggregation_authorization_response_of_yojson
      ~error_deserializer

  let request context (request : put_aggregation_authorization_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_aggregation_authorization_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutConfigRule = struct
  let error_to_string = function
    | `InsufficientPermissionsException _ ->
        "com.amazonaws.configservice#InsufficientPermissionsException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.configservice#InvalidParameterValueException"
    | `MaxNumberOfConfigRulesExceededException _ ->
        "com.amazonaws.configservice#MaxNumberOfConfigRulesExceededException"
    | `NoAvailableConfigurationRecorderException _ ->
        "com.amazonaws.configservice#NoAvailableConfigurationRecorderException"
    | `ResourceInUseException _ -> "com.amazonaws.configservice#ResourceInUseException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InsufficientPermissionsException" ->
          `InsufficientPermissionsException
            (Json_deserializers.insufficient_permissions_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "MaxNumberOfConfigRulesExceededException" ->
          `MaxNumberOfConfigRulesExceededException
            (Json_deserializers.max_number_of_config_rules_exceeded_exception_of_yojson tree path)
      | _, "NoAvailableConfigurationRecorderException" ->
          `NoAvailableConfigurationRecorderException
            (Json_deserializers.no_available_configuration_recorder_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_config_rule_request) -> [])
      ~input_serializer:(fun (request : put_config_rule_request) ->
        Json_serializers.put_config_rule_request_to_yojson request)
      ~shape_name:"StarlingDoveService.PutConfigRule" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : put_config_rule_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_config_rule_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutConfigurationAggregator = struct
  let error_to_string = function
    | `InvalidParameterValueException _ ->
        "com.amazonaws.configservice#InvalidParameterValueException"
    | `InvalidRoleException _ -> "com.amazonaws.configservice#InvalidRoleException"
    | `LimitExceededException _ -> "com.amazonaws.configservice#LimitExceededException"
    | `NoAvailableOrganizationException _ ->
        "com.amazonaws.configservice#NoAvailableOrganizationException"
    | `OrganizationAccessDeniedException _ ->
        "com.amazonaws.configservice#OrganizationAccessDeniedException"
    | `OrganizationAllFeaturesNotEnabledException _ ->
        "com.amazonaws.configservice#OrganizationAllFeaturesNotEnabledException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "InvalidRoleException" ->
          `InvalidRoleException (Json_deserializers.invalid_role_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NoAvailableOrganizationException" ->
          `NoAvailableOrganizationException
            (Json_deserializers.no_available_organization_exception_of_yojson tree path)
      | _, "OrganizationAccessDeniedException" ->
          `OrganizationAccessDeniedException
            (Json_deserializers.organization_access_denied_exception_of_yojson tree path)
      | _, "OrganizationAllFeaturesNotEnabledException" ->
          `OrganizationAllFeaturesNotEnabledException
            (Json_deserializers.organization_all_features_not_enabled_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_configuration_aggregator_request) -> [])
      ~input_serializer:(fun (request : put_configuration_aggregator_request) ->
        Json_serializers.put_configuration_aggregator_request_to_yojson request)
      ~shape_name:"StarlingDoveService.PutConfigurationAggregator" ~service
      ~output_deserializer:Json_deserializers.put_configuration_aggregator_response_of_yojson
      ~error_deserializer

  let request context (request : put_configuration_aggregator_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_configuration_aggregator_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutConfigurationRecorder = struct
  let error_to_string = function
    | `InvalidConfigurationRecorderNameException _ ->
        "com.amazonaws.configservice#InvalidConfigurationRecorderNameException"
    | `InvalidRecordingGroupException _ ->
        "com.amazonaws.configservice#InvalidRecordingGroupException"
    | `InvalidRoleException _ -> "com.amazonaws.configservice#InvalidRoleException"
    | `MaxNumberOfConfigurationRecordersExceededException _ ->
        "com.amazonaws.configservice#MaxNumberOfConfigurationRecordersExceededException"
    | `UnmodifiableEntityException _ -> "com.amazonaws.configservice#UnmodifiableEntityException"
    | `ValidationException _ -> "com.amazonaws.configservice#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidConfigurationRecorderNameException" ->
          `InvalidConfigurationRecorderNameException
            (Json_deserializers.invalid_configuration_recorder_name_exception_of_yojson tree path)
      | _, "InvalidRecordingGroupException" ->
          `InvalidRecordingGroupException
            (Json_deserializers.invalid_recording_group_exception_of_yojson tree path)
      | _, "InvalidRoleException" ->
          `InvalidRoleException (Json_deserializers.invalid_role_exception_of_yojson tree path)
      | _, "MaxNumberOfConfigurationRecordersExceededException" ->
          `MaxNumberOfConfigurationRecordersExceededException
            (Json_deserializers.max_number_of_configuration_recorders_exceeded_exception_of_yojson
               tree path)
      | _, "UnmodifiableEntityException" ->
          `UnmodifiableEntityException
            (Json_deserializers.unmodifiable_entity_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_configuration_recorder_request) -> [])
      ~input_serializer:(fun (request : put_configuration_recorder_request) ->
        Json_serializers.put_configuration_recorder_request_to_yojson request)
      ~shape_name:"StarlingDoveService.PutConfigurationRecorder" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : put_configuration_recorder_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_configuration_recorder_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutConformancePack = struct
  let error_to_string = function
    | `ConformancePackTemplateValidationException _ ->
        "com.amazonaws.configservice#ConformancePackTemplateValidationException"
    | `InsufficientPermissionsException _ ->
        "com.amazonaws.configservice#InsufficientPermissionsException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.configservice#InvalidParameterValueException"
    | `MaxNumberOfConformancePacksExceededException _ ->
        "com.amazonaws.configservice#MaxNumberOfConformancePacksExceededException"
    | `ResourceInUseException _ -> "com.amazonaws.configservice#ResourceInUseException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConformancePackTemplateValidationException" ->
          `ConformancePackTemplateValidationException
            (Json_deserializers.conformance_pack_template_validation_exception_of_yojson tree path)
      | _, "InsufficientPermissionsException" ->
          `InsufficientPermissionsException
            (Json_deserializers.insufficient_permissions_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "MaxNumberOfConformancePacksExceededException" ->
          `MaxNumberOfConformancePacksExceededException
            (Json_deserializers.max_number_of_conformance_packs_exceeded_exception_of_yojson tree
               path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_conformance_pack_request) -> [])
      ~input_serializer:(fun (request : put_conformance_pack_request) ->
        Json_serializers.put_conformance_pack_request_to_yojson request)
      ~shape_name:"StarlingDoveService.PutConformancePack" ~service
      ~output_deserializer:Json_deserializers.put_conformance_pack_response_of_yojson
      ~error_deserializer

  let request context (request : put_conformance_pack_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_conformance_pack_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutDeliveryChannel = struct
  let error_to_string = function
    | `InsufficientDeliveryPolicyException _ ->
        "com.amazonaws.configservice#InsufficientDeliveryPolicyException"
    | `InvalidDeliveryChannelNameException _ ->
        "com.amazonaws.configservice#InvalidDeliveryChannelNameException"
    | `InvalidS3KeyPrefixException _ -> "com.amazonaws.configservice#InvalidS3KeyPrefixException"
    | `InvalidS3KmsKeyArnException _ -> "com.amazonaws.configservice#InvalidS3KmsKeyArnException"
    | `InvalidSNSTopicARNException _ -> "com.amazonaws.configservice#InvalidSNSTopicARNException"
    | `MaxNumberOfDeliveryChannelsExceededException _ ->
        "com.amazonaws.configservice#MaxNumberOfDeliveryChannelsExceededException"
    | `NoAvailableConfigurationRecorderException _ ->
        "com.amazonaws.configservice#NoAvailableConfigurationRecorderException"
    | `NoSuchBucketException _ -> "com.amazonaws.configservice#NoSuchBucketException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InsufficientDeliveryPolicyException" ->
          `InsufficientDeliveryPolicyException
            (Json_deserializers.insufficient_delivery_policy_exception_of_yojson tree path)
      | _, "InvalidDeliveryChannelNameException" ->
          `InvalidDeliveryChannelNameException
            (Json_deserializers.invalid_delivery_channel_name_exception_of_yojson tree path)
      | _, "InvalidS3KeyPrefixException" ->
          `InvalidS3KeyPrefixException
            (Json_deserializers.invalid_s3_key_prefix_exception_of_yojson tree path)
      | _, "InvalidS3KmsKeyArnException" ->
          `InvalidS3KmsKeyArnException
            (Json_deserializers.invalid_s3_kms_key_arn_exception_of_yojson tree path)
      | _, "InvalidSNSTopicARNException" ->
          `InvalidSNSTopicARNException
            (Json_deserializers.invalid_sns_topic_arn_exception_of_yojson tree path)
      | _, "MaxNumberOfDeliveryChannelsExceededException" ->
          `MaxNumberOfDeliveryChannelsExceededException
            (Json_deserializers.max_number_of_delivery_channels_exceeded_exception_of_yojson tree
               path)
      | _, "NoAvailableConfigurationRecorderException" ->
          `NoAvailableConfigurationRecorderException
            (Json_deserializers.no_available_configuration_recorder_exception_of_yojson tree path)
      | _, "NoSuchBucketException" ->
          `NoSuchBucketException (Json_deserializers.no_such_bucket_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_delivery_channel_request) -> [])
      ~input_serializer:(fun (request : put_delivery_channel_request) ->
        Json_serializers.put_delivery_channel_request_to_yojson request)
      ~shape_name:"StarlingDoveService.PutDeliveryChannel" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : put_delivery_channel_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_delivery_channel_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutEvaluations = struct
  let error_to_string = function
    | `InvalidParameterValueException _ ->
        "com.amazonaws.configservice#InvalidParameterValueException"
    | `InvalidResultTokenException _ -> "com.amazonaws.configservice#InvalidResultTokenException"
    | `NoSuchConfigRuleException _ -> "com.amazonaws.configservice#NoSuchConfigRuleException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "InvalidResultTokenException" ->
          `InvalidResultTokenException
            (Json_deserializers.invalid_result_token_exception_of_yojson tree path)
      | _, "NoSuchConfigRuleException" ->
          `NoSuchConfigRuleException
            (Json_deserializers.no_such_config_rule_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_evaluations_request) -> [])
      ~input_serializer:(fun (request : put_evaluations_request) ->
        Json_serializers.put_evaluations_request_to_yojson request)
      ~shape_name:"StarlingDoveService.PutEvaluations" ~service
      ~output_deserializer:Json_deserializers.put_evaluations_response_of_yojson ~error_deserializer

  let request context (request : put_evaluations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_evaluations_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutExternalEvaluation = struct
  let error_to_string = function
    | `InvalidParameterValueException _ ->
        "com.amazonaws.configservice#InvalidParameterValueException"
    | `NoSuchConfigRuleException _ -> "com.amazonaws.configservice#NoSuchConfigRuleException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "NoSuchConfigRuleException" ->
          `NoSuchConfigRuleException
            (Json_deserializers.no_such_config_rule_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_external_evaluation_request) -> [])
      ~input_serializer:(fun (request : put_external_evaluation_request) ->
        Json_serializers.put_external_evaluation_request_to_yojson request)
      ~shape_name:"StarlingDoveService.PutExternalEvaluation" ~service
      ~output_deserializer:Json_deserializers.put_external_evaluation_response_of_yojson
      ~error_deserializer

  let request context (request : put_external_evaluation_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_external_evaluation_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutOrganizationConfigRule = struct
  let error_to_string = function
    | `InsufficientPermissionsException _ ->
        "com.amazonaws.configservice#InsufficientPermissionsException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.configservice#InvalidParameterValueException"
    | `MaxNumberOfOrganizationConfigRulesExceededException _ ->
        "com.amazonaws.configservice#MaxNumberOfOrganizationConfigRulesExceededException"
    | `NoAvailableOrganizationException _ ->
        "com.amazonaws.configservice#NoAvailableOrganizationException"
    | `OrganizationAccessDeniedException _ ->
        "com.amazonaws.configservice#OrganizationAccessDeniedException"
    | `OrganizationAllFeaturesNotEnabledException _ ->
        "com.amazonaws.configservice#OrganizationAllFeaturesNotEnabledException"
    | `ResourceInUseException _ -> "com.amazonaws.configservice#ResourceInUseException"
    | `ValidationException _ -> "com.amazonaws.configservice#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InsufficientPermissionsException" ->
          `InsufficientPermissionsException
            (Json_deserializers.insufficient_permissions_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "MaxNumberOfOrganizationConfigRulesExceededException" ->
          `MaxNumberOfOrganizationConfigRulesExceededException
            (Json_deserializers.max_number_of_organization_config_rules_exceeded_exception_of_yojson
               tree path)
      | _, "NoAvailableOrganizationException" ->
          `NoAvailableOrganizationException
            (Json_deserializers.no_available_organization_exception_of_yojson tree path)
      | _, "OrganizationAccessDeniedException" ->
          `OrganizationAccessDeniedException
            (Json_deserializers.organization_access_denied_exception_of_yojson tree path)
      | _, "OrganizationAllFeaturesNotEnabledException" ->
          `OrganizationAllFeaturesNotEnabledException
            (Json_deserializers.organization_all_features_not_enabled_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_organization_config_rule_request) -> [])
      ~input_serializer:(fun (request : put_organization_config_rule_request) ->
        Json_serializers.put_organization_config_rule_request_to_yojson request)
      ~shape_name:"StarlingDoveService.PutOrganizationConfigRule" ~service
      ~output_deserializer:Json_deserializers.put_organization_config_rule_response_of_yojson
      ~error_deserializer

  let request context (request : put_organization_config_rule_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_organization_config_rule_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutOrganizationConformancePack = struct
  let error_to_string = function
    | `InsufficientPermissionsException _ ->
        "com.amazonaws.configservice#InsufficientPermissionsException"
    | `MaxNumberOfOrganizationConformancePacksExceededException _ ->
        "com.amazonaws.configservice#MaxNumberOfOrganizationConformancePacksExceededException"
    | `NoAvailableOrganizationException _ ->
        "com.amazonaws.configservice#NoAvailableOrganizationException"
    | `OrganizationAccessDeniedException _ ->
        "com.amazonaws.configservice#OrganizationAccessDeniedException"
    | `OrganizationAllFeaturesNotEnabledException _ ->
        "com.amazonaws.configservice#OrganizationAllFeaturesNotEnabledException"
    | `OrganizationConformancePackTemplateValidationException _ ->
        "com.amazonaws.configservice#OrganizationConformancePackTemplateValidationException"
    | `ResourceInUseException _ -> "com.amazonaws.configservice#ResourceInUseException"
    | `ValidationException _ -> "com.amazonaws.configservice#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InsufficientPermissionsException" ->
          `InsufficientPermissionsException
            (Json_deserializers.insufficient_permissions_exception_of_yojson tree path)
      | _, "MaxNumberOfOrganizationConformancePacksExceededException" ->
          `MaxNumberOfOrganizationConformancePacksExceededException
            (Json_deserializers
             .max_number_of_organization_conformance_packs_exceeded_exception_of_yojson tree path)
      | _, "NoAvailableOrganizationException" ->
          `NoAvailableOrganizationException
            (Json_deserializers.no_available_organization_exception_of_yojson tree path)
      | _, "OrganizationAccessDeniedException" ->
          `OrganizationAccessDeniedException
            (Json_deserializers.organization_access_denied_exception_of_yojson tree path)
      | _, "OrganizationAllFeaturesNotEnabledException" ->
          `OrganizationAllFeaturesNotEnabledException
            (Json_deserializers.organization_all_features_not_enabled_exception_of_yojson tree path)
      | _, "OrganizationConformancePackTemplateValidationException" ->
          `OrganizationConformancePackTemplateValidationException
            (Json_deserializers
             .organization_conformance_pack_template_validation_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_organization_conformance_pack_request) -> [])
      ~input_serializer:(fun (request : put_organization_conformance_pack_request) ->
        Json_serializers.put_organization_conformance_pack_request_to_yojson request)
      ~shape_name:"StarlingDoveService.PutOrganizationConformancePack" ~service
      ~output_deserializer:Json_deserializers.put_organization_conformance_pack_response_of_yojson
      ~error_deserializer

  let request context (request : put_organization_conformance_pack_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_organization_conformance_pack_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutRemediationConfigurations = struct
  let error_to_string = function
    | `InsufficientPermissionsException _ ->
        "com.amazonaws.configservice#InsufficientPermissionsException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.configservice#InvalidParameterValueException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InsufficientPermissionsException" ->
          `InsufficientPermissionsException
            (Json_deserializers.insufficient_permissions_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_remediation_configurations_request) -> [])
      ~input_serializer:(fun (request : put_remediation_configurations_request) ->
        Json_serializers.put_remediation_configurations_request_to_yojson request)
      ~shape_name:"StarlingDoveService.PutRemediationConfigurations" ~service
      ~output_deserializer:Json_deserializers.put_remediation_configurations_response_of_yojson
      ~error_deserializer

  let request context (request : put_remediation_configurations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_remediation_configurations_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutRemediationExceptions = struct
  let error_to_string = function
    | `InsufficientPermissionsException _ ->
        "com.amazonaws.configservice#InsufficientPermissionsException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.configservice#InvalidParameterValueException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InsufficientPermissionsException" ->
          `InsufficientPermissionsException
            (Json_deserializers.insufficient_permissions_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_remediation_exceptions_request) -> [])
      ~input_serializer:(fun (request : put_remediation_exceptions_request) ->
        Json_serializers.put_remediation_exceptions_request_to_yojson request)
      ~shape_name:"StarlingDoveService.PutRemediationExceptions" ~service
      ~output_deserializer:Json_deserializers.put_remediation_exceptions_response_of_yojson
      ~error_deserializer

  let request context (request : put_remediation_exceptions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_remediation_exceptions_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutResourceConfig = struct
  let error_to_string = function
    | `InsufficientPermissionsException _ ->
        "com.amazonaws.configservice#InsufficientPermissionsException"
    | `MaxActiveResourcesExceededException _ ->
        "com.amazonaws.configservice#MaxActiveResourcesExceededException"
    | `NoRunningConfigurationRecorderException _ ->
        "com.amazonaws.configservice#NoRunningConfigurationRecorderException"
    | `ValidationException _ -> "com.amazonaws.configservice#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InsufficientPermissionsException" ->
          `InsufficientPermissionsException
            (Json_deserializers.insufficient_permissions_exception_of_yojson tree path)
      | _, "MaxActiveResourcesExceededException" ->
          `MaxActiveResourcesExceededException
            (Json_deserializers.max_active_resources_exceeded_exception_of_yojson tree path)
      | _, "NoRunningConfigurationRecorderException" ->
          `NoRunningConfigurationRecorderException
            (Json_deserializers.no_running_configuration_recorder_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_resource_config_request) -> [])
      ~input_serializer:(fun (request : put_resource_config_request) ->
        Json_serializers.put_resource_config_request_to_yojson request)
      ~shape_name:"StarlingDoveService.PutResourceConfig" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : put_resource_config_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_resource_config_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutRetentionConfiguration = struct
  let error_to_string = function
    | `InvalidParameterValueException _ ->
        "com.amazonaws.configservice#InvalidParameterValueException"
    | `MaxNumberOfRetentionConfigurationsExceededException _ ->
        "com.amazonaws.configservice#MaxNumberOfRetentionConfigurationsExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "MaxNumberOfRetentionConfigurationsExceededException" ->
          `MaxNumberOfRetentionConfigurationsExceededException
            (Json_deserializers.max_number_of_retention_configurations_exceeded_exception_of_yojson
               tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_retention_configuration_request) -> [])
      ~input_serializer:(fun (request : put_retention_configuration_request) ->
        Json_serializers.put_retention_configuration_request_to_yojson request)
      ~shape_name:"StarlingDoveService.PutRetentionConfiguration" ~service
      ~output_deserializer:Json_deserializers.put_retention_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : put_retention_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_retention_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutServiceLinkedConfigurationRecorder = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.configservice#ConflictException"
    | `InsufficientPermissionsException _ ->
        "com.amazonaws.configservice#InsufficientPermissionsException"
    | `LimitExceededException _ -> "com.amazonaws.configservice#LimitExceededException"
    | `ValidationException _ -> "com.amazonaws.configservice#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InsufficientPermissionsException" ->
          `InsufficientPermissionsException
            (Json_deserializers.insufficient_permissions_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_service_linked_configuration_recorder_request) -> [])
      ~input_serializer:(fun (request : put_service_linked_configuration_recorder_request) ->
        Json_serializers.put_service_linked_configuration_recorder_request_to_yojson request)
      ~shape_name:"StarlingDoveService.PutServiceLinkedConfigurationRecorder" ~service
      ~output_deserializer:
        Json_deserializers.put_service_linked_configuration_recorder_response_of_yojson
      ~error_deserializer

  let request context (request : put_service_linked_configuration_recorder_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_service_linked_configuration_recorder_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutStoredQuery = struct
  let error_to_string = function
    | `ResourceConcurrentModificationException _ ->
        "com.amazonaws.configservice#ResourceConcurrentModificationException"
    | `TooManyTagsException _ -> "com.amazonaws.configservice#TooManyTagsException"
    | `ValidationException _ -> "com.amazonaws.configservice#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceConcurrentModificationException" ->
          `ResourceConcurrentModificationException
            (Json_deserializers.resource_concurrent_modification_exception_of_yojson tree path)
      | _, "TooManyTagsException" ->
          `TooManyTagsException (Json_deserializers.too_many_tags_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_stored_query_request) -> [])
      ~input_serializer:(fun (request : put_stored_query_request) ->
        Json_serializers.put_stored_query_request_to_yojson request)
      ~shape_name:"StarlingDoveService.PutStoredQuery" ~service
      ~output_deserializer:Json_deserializers.put_stored_query_response_of_yojson
      ~error_deserializer

  let request context (request : put_stored_query_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_stored_query_request) =
    Smaws_Lib.Direct.call context operation request
end

module SelectAggregateResourceConfig = struct
  let error_to_string = function
    | `InvalidExpressionException _ -> "com.amazonaws.configservice#InvalidExpressionException"
    | `InvalidLimitException _ -> "com.amazonaws.configservice#InvalidLimitException"
    | `InvalidNextTokenException _ -> "com.amazonaws.configservice#InvalidNextTokenException"
    | `NoSuchConfigurationAggregatorException _ ->
        "com.amazonaws.configservice#NoSuchConfigurationAggregatorException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidExpressionException" ->
          `InvalidExpressionException
            (Json_deserializers.invalid_expression_exception_of_yojson tree path)
      | _, "InvalidLimitException" ->
          `InvalidLimitException (Json_deserializers.invalid_limit_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "NoSuchConfigurationAggregatorException" ->
          `NoSuchConfigurationAggregatorException
            (Json_deserializers.no_such_configuration_aggregator_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : select_aggregate_resource_config_request) -> [])
      ~input_serializer:(fun (request : select_aggregate_resource_config_request) ->
        Json_serializers.select_aggregate_resource_config_request_to_yojson request)
      ~shape_name:"StarlingDoveService.SelectAggregateResourceConfig" ~service
      ~output_deserializer:Json_deserializers.select_aggregate_resource_config_response_of_yojson
      ~error_deserializer

  let request context (request : select_aggregate_resource_config_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : select_aggregate_resource_config_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : select_aggregate_resource_config_request)
          (output : select_aggregate_resource_config_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : select_aggregate_resource_config_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : select_aggregate_resource_config_response) =
    match output.results with Some items -> items | None -> []
end

module SelectResourceConfig = struct
  let error_to_string = function
    | `InvalidExpressionException _ -> "com.amazonaws.configservice#InvalidExpressionException"
    | `InvalidLimitException _ -> "com.amazonaws.configservice#InvalidLimitException"
    | `InvalidNextTokenException _ -> "com.amazonaws.configservice#InvalidNextTokenException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidExpressionException" ->
          `InvalidExpressionException
            (Json_deserializers.invalid_expression_exception_of_yojson tree path)
      | _, "InvalidLimitException" ->
          `InvalidLimitException (Json_deserializers.invalid_limit_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : select_resource_config_request) -> [])
      ~input_serializer:(fun (request : select_resource_config_request) ->
        Json_serializers.select_resource_config_request_to_yojson request)
      ~shape_name:"StarlingDoveService.SelectResourceConfig" ~service
      ~output_deserializer:Json_deserializers.select_resource_config_response_of_yojson
      ~error_deserializer

  let request context (request : select_resource_config_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : select_resource_config_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : select_resource_config_request) (output : select_resource_config_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : select_resource_config_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : select_resource_config_response) =
    match output.results with Some items -> items | None -> []
end

module StartConfigRulesEvaluation = struct
  let error_to_string = function
    | `InvalidParameterValueException _ ->
        "com.amazonaws.configservice#InvalidParameterValueException"
    | `LimitExceededException _ -> "com.amazonaws.configservice#LimitExceededException"
    | `NoSuchConfigRuleException _ -> "com.amazonaws.configservice#NoSuchConfigRuleException"
    | `ResourceInUseException _ -> "com.amazonaws.configservice#ResourceInUseException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NoSuchConfigRuleException" ->
          `NoSuchConfigRuleException
            (Json_deserializers.no_such_config_rule_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_config_rules_evaluation_request) -> [])
      ~input_serializer:(fun (request : start_config_rules_evaluation_request) ->
        Json_serializers.start_config_rules_evaluation_request_to_yojson request)
      ~shape_name:"StarlingDoveService.StartConfigRulesEvaluation" ~service
      ~output_deserializer:Json_deserializers.start_config_rules_evaluation_response_of_yojson
      ~error_deserializer

  let request context (request : start_config_rules_evaluation_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_config_rules_evaluation_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartConfigurationRecorder = struct
  let error_to_string = function
    | `NoAvailableDeliveryChannelException _ ->
        "com.amazonaws.configservice#NoAvailableDeliveryChannelException"
    | `NoSuchConfigurationRecorderException _ ->
        "com.amazonaws.configservice#NoSuchConfigurationRecorderException"
    | `UnmodifiableEntityException _ -> "com.amazonaws.configservice#UnmodifiableEntityException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "NoAvailableDeliveryChannelException" ->
          `NoAvailableDeliveryChannelException
            (Json_deserializers.no_available_delivery_channel_exception_of_yojson tree path)
      | _, "NoSuchConfigurationRecorderException" ->
          `NoSuchConfigurationRecorderException
            (Json_deserializers.no_such_configuration_recorder_exception_of_yojson tree path)
      | _, "UnmodifiableEntityException" ->
          `UnmodifiableEntityException
            (Json_deserializers.unmodifiable_entity_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_configuration_recorder_request) -> [])
      ~input_serializer:(fun (request : start_configuration_recorder_request) ->
        Json_serializers.start_configuration_recorder_request_to_yojson request)
      ~shape_name:"StarlingDoveService.StartConfigurationRecorder" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : start_configuration_recorder_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_configuration_recorder_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartRemediationExecution = struct
  let error_to_string = function
    | `InsufficientPermissionsException _ ->
        "com.amazonaws.configservice#InsufficientPermissionsException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.configservice#InvalidParameterValueException"
    | `NoSuchRemediationConfigurationException _ ->
        "com.amazonaws.configservice#NoSuchRemediationConfigurationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InsufficientPermissionsException" ->
          `InsufficientPermissionsException
            (Json_deserializers.insufficient_permissions_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "NoSuchRemediationConfigurationException" ->
          `NoSuchRemediationConfigurationException
            (Json_deserializers.no_such_remediation_configuration_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_remediation_execution_request) -> [])
      ~input_serializer:(fun (request : start_remediation_execution_request) ->
        Json_serializers.start_remediation_execution_request_to_yojson request)
      ~shape_name:"StarlingDoveService.StartRemediationExecution" ~service
      ~output_deserializer:Json_deserializers.start_remediation_execution_response_of_yojson
      ~error_deserializer

  let request context (request : start_remediation_execution_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_remediation_execution_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartResourceEvaluation = struct
  let error_to_string = function
    | `IdempotentParameterMismatch _ -> "com.amazonaws.configservice#IdempotentParameterMismatch"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.configservice#InvalidParameterValueException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "IdempotentParameterMismatch" ->
          `IdempotentParameterMismatch
            (Json_deserializers.idempotent_parameter_mismatch_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_resource_evaluation_request) -> [])
      ~input_serializer:(fun (request : start_resource_evaluation_request) ->
        Json_serializers.start_resource_evaluation_request_to_yojson request)
      ~shape_name:"StarlingDoveService.StartResourceEvaluation" ~service
      ~output_deserializer:Json_deserializers.start_resource_evaluation_response_of_yojson
      ~error_deserializer

  let request context (request : start_resource_evaluation_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_resource_evaluation_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopConfigurationRecorder = struct
  let error_to_string = function
    | `NoSuchConfigurationRecorderException _ ->
        "com.amazonaws.configservice#NoSuchConfigurationRecorderException"
    | `UnmodifiableEntityException _ -> "com.amazonaws.configservice#UnmodifiableEntityException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "NoSuchConfigurationRecorderException" ->
          `NoSuchConfigurationRecorderException
            (Json_deserializers.no_such_configuration_recorder_exception_of_yojson tree path)
      | _, "UnmodifiableEntityException" ->
          `UnmodifiableEntityException
            (Json_deserializers.unmodifiable_entity_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_configuration_recorder_request) -> [])
      ~input_serializer:(fun (request : stop_configuration_recorder_request) ->
        Json_serializers.stop_configuration_recorder_request_to_yojson request)
      ~shape_name:"StarlingDoveService.StopConfigurationRecorder" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : stop_configuration_recorder_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_configuration_recorder_request) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.configservice#ResourceNotFoundException"
    | `TooManyTagsException _ -> "com.amazonaws.configservice#TooManyTagsException"
    | `ValidationException _ -> "com.amazonaws.configservice#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "TooManyTagsException" ->
          `TooManyTagsException (Json_deserializers.too_many_tags_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : tag_resource_request) -> [])
      ~input_serializer:(fun (request : tag_resource_request) ->
        Json_serializers.tag_resource_request_to_yojson request)
      ~shape_name:"StarlingDoveService.TagResource" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.configservice#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.configservice#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : untag_resource_request) -> [])
      ~input_serializer:(fun (request : untag_resource_request) ->
        Json_serializers.untag_resource_request_to_yojson request)
      ~shape_name:"StarlingDoveService.UntagResource" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end
